import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/localization/app_localizations.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/models/models.dart';
import '../../voice_assistant/application/voice_controller.dart';

class ReportOptions {
  const ReportOptions({required this.from, required this.to, this.periods = true, this.cycles = true, this.flow = true, this.symptoms = true, this.notes = false});
  final DateTime from, to;
  final bool periods, cycles, flow, symptoms, notes;
}

class ReportBuilder {
  ReportBuilder(this.l, this.periods, this.days, this.custom);
  final L l;
  final List<Period> periods;
  final Map<DateTime, DayEntry> days;
  final Map<String, String> custom;

  bool _in(DateTime d, ReportOptions o) => !d.isBefore(o.from) && !d.isAfter(o.to);

  List<List<String>> periodRows(ReportOptions o) {
    final rows = <List<String>>[];
    for (var i = 0; i < periods.length; i++) {
      final p = periods[i];
      if (!_in(p.start, o)) continue;
      final end = p.end;
      FlowLevel? heaviest;
      if (o.flow) {
        final last = end ?? addDays(p.start, 9);
        for (var d = p.start; !d.isAfter(last); d = addDays(d, 1)) {
          final f = days[d]?.flow;
          if (f != null && (heaviest == null || f.index > heaviest.index)) heaviest = f;
        }
      }
      rows.add([
        dayKey(p.start),
        end == null ? '' : dayKey(end),
        if (o.cycles) end == null ? '' : '${daysBetween(p.start, end) + 1}',
        if (o.cycles) i + 1 < periods.length ? '${daysBetween(p.start, periods[i + 1].start)}' : '',
        if (o.flow) heaviest == null ? '' : flowLabel(l, heaviest),
      ]);
    }
    return rows;
  }

  List<String> periodHeader(ReportOptions o) => [l.colStart, l.colEnd, if (o.cycles) l.colDays, if (o.cycles) l.colCycle, if (o.flow) l.colFlow];

  List<List<String>> dayRows(ReportOptions o) {
    final keys = days.keys.where((d) => _in(d, o)).toList()..sort();
    return [
      for (final d in keys)
        if (days[d]!.symptoms.isNotEmpty || days[d]!.moods.isNotEmpty || (o.notes && (days[d]!.note ?? '').isNotEmpty) || (o.flow && (days[d]!.flow != null || days[d]!.spotting)))
          [
            dayKey(d),
            if (o.flow) [if (days[d]!.flow != null) flowLabel(l, days[d]!.flow!), if (days[d]!.spotting) l.spotting].join(', '),
            if (o.symptoms) days[d]!.symptoms.keys.map((s) => symptomLabel(l, s, custom: custom)).join(', '),
            if (o.symptoms) days[d]!.moods.map((m) => moodLabel(l, m)).join(', '),
            if (o.notes) days[d]!.note ?? '',
          ]
    ];
  }

  List<String> dayHeader(ReportOptions o) => ['Date', if (o.flow) l.flow, if (o.symptoms) l.symptoms, if (o.symptoms) l.mood, if (o.notes) l.notes];

  String csv(ReportOptions o) {
    String esc(String s) => '"${s.replaceAll('"', '""')}"';
    final b = StringBuffer('﻿# ${l.reportDisclaimer}\n');
    if (o.periods) {
      b.writeln(periodHeader(o).map(esc).join(','));
      for (final r in periodRows(o)) {
        b.writeln(r.map(esc).join(','));
      }
      b.writeln();
    }
    if (o.symptoms || o.notes || o.flow) {
      b.writeln(dayHeader(o).map(esc).join(','));
      for (final r in dayRows(o)) {
        b.writeln(r.map(esc).join(','));
      }
    }
    return b.toString();
  }

  /// PDF uses the bundled Latin font; Tamil/Hindi PDFs need an Indic font (see docs/MILESTONES.md).
  Future<Uint8List> pdf(ReportOptions o) async {
    final font = pw.Font.ttf(await rootBundle.load('assets/fonts/Nunito.ttf'));
    final theme = pw.ThemeData.withFont(base: font, bold: font);
    final doc = pw.Document(theme: theme, title: l.reportTitle, author: 'BloomCycle');
    final ink = PdfColor.fromInt(0xFF1E2A45), soft = PdfColor.fromInt(0xFF5E6880), accent = PdfColor.fromInt(0xFF8A3FBF);
    final fmt = DateFormat.yMMMd(l.localeName);
    pw.Widget table(List<String> head, List<List<String>> rows) => pw.TableHelper.fromTextArray(
          headers: head,
          data: rows,
          headerStyle: pw.TextStyle(color: PdfColors.white, fontSize: 10, fontWeight: pw.FontWeight.bold),
          headerDecoration: pw.BoxDecoration(color: accent),
          cellStyle: pw.TextStyle(fontSize: 9.5, color: ink),
          cellAlignment: pw.Alignment.centerLeft,
          oddRowDecoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFF8EEFC)),
        );
    doc.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      build: (ctx) => [
        pw.Text(l.reportTitle, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: ink)),
        pw.SizedBox(height: 4),
        pw.Text(l.reportGenerated(fmt.format(DateTime.now())), style: pw.TextStyle(color: soft, fontSize: 10)),
        pw.Text(l.reportPeriod(fmt.format(o.from), fmt.format(o.to)), style: pw.TextStyle(color: soft, fontSize: 10)),
        pw.SizedBox(height: 8),
        pw.Container(
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(color: PdfColor.fromInt(0xFFFFF1DC), borderRadius: pw.BorderRadius.circular(6)),
          child: pw.Text(l.reportDisclaimer, style: pw.TextStyle(fontSize: 10, color: ink)),
        ),
        pw.SizedBox(height: 16),
        if (o.periods) ...[
          pw.Text(l.incPeriods, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: ink)),
          pw.SizedBox(height: 6),
          table(periodHeader(o), periodRows(o)),
          pw.SizedBox(height: 16),
        ],
        if (o.symptoms || o.notes) ...[
          pw.Text(l.incSymptoms, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: ink)),
          pw.SizedBox(height: 6),
          table(dayHeader(o), dayRows(o)),
        ],
      ],
      footer: (ctx) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('BloomCycle · ${ctx.pageNumber}/${ctx.pagesCount}', style: pw.TextStyle(fontSize: 8, color: soft)),
      ),
    ));
    return doc.save();
  }
}

/// AES-256-GCM with a PBKDF2-HMAC-SHA256 key (210,000 rounds) from the user's passphrase.
class BackupCrypto {
  static const _iterations = 210000;
  static final _algo = AesGcm.with256bits();

  static Future<Uint8List> encrypt(String json, String passphrase) async {
    final salt = SecretKeyData.random(length: 16).bytes;
    final key = await Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: _iterations, bits: 256)
        .deriveKeyFromPassword(password: passphrase, nonce: salt);
    final box = await _algo.encrypt(utf8.encode(json), secretKey: key);
    final out = {
      'format': 'bloomcycle-encrypted-backup',
      'v': 1,
      'kdf': 'pbkdf2-sha256',
      'iter': _iterations,
      'salt': base64Encode(salt),
      'nonce': base64Encode(box.nonce),
      'mac': base64Encode(box.mac.bytes),
      'data': base64Encode(box.cipherText),
    };
    return Uint8List.fromList(utf8.encode(jsonEncode(out)));
  }

  static Future<String> decrypt(Uint8List bytes, String passphrase) async {
    final j = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    if (j['format'] != 'bloomcycle-encrypted-backup') {
      // Plain JSON backup.
      return utf8.decode(bytes);
    }
    final key = await Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: j['iter'] as int, bits: 256)
        .deriveKeyFromPassword(password: passphrase, nonce: base64Decode(j['salt'] as String));
    final clear = await _algo.decrypt(
      SecretBox(base64Decode(j['data'] as String), nonce: base64Decode(j['nonce'] as String), mac: Mac(base64Decode(j['mac'] as String))),
      secretKey: key,
    );
    return utf8.decode(clear);
  }
}
