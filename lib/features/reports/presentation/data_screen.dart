import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/actions.dart';
import '../../../app/app.dart';
import '../../../app/state.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/security/app_lock.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../../shared/models/models.dart';
import '../application/report_builder.dart';

/// Erases all data on this phone and returns to onboarding. Used by "Delete all" and "Forgot PIN".
Future<void> eraseEverything(BuildContext context, WidgetRef ref) async {
  final l = L.of(context);
  await ReminderScheduler.instance.cancelEverything();
  await AppLock.instance.clearPin();
  await ref.read(dbProvider).wipeEverything();
  await ref.read(prefsProvider.notifier).set({'onboarded': false, 'privacy.lock': 'none'});
  ref.read(lockProvider.notifier).unlock();
  final tmp = await getTemporaryDirectory();
  for (final f in tmp.listSync().whereType<File>().where((f) => p.basename(f.path).startsWith('BloomCycle'))) {
    await f.delete();
  }
  if (context.mounted) {
    toast(context, l.deleteAllDone);
    GoRouter.of(context).go('/onboarding');
  }
}

class DataScreen extends ConsumerStatefulWidget {
  const DataScreen({super.key});
  @override
  ConsumerState<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends ConsumerState<DataScreen> {
  String _format = 'pdf';
  int _months = 6;
  bool _periods = true, _cycles = true, _flow = true, _symptoms = true, _notes = false;
  bool _busy = false;

  Future<File> _write(String name, List<int> bytes) async {
    final dir = await getTemporaryDirectory();
    final f = File(p.join(dir.path, name));
    await f.writeAsBytes(bytes, flush: true);
    return f;
  }

  Future<void> _share(File f, String mime) async {
    final l = L.of(context);
    final ok = await confirmDialog(context, title: l.exportConfirmTitle, body: l.exportConfirmBody, confirm: l.continueLabel);
    if (!ok) {
      await f.delete();
      return;
    }
    await ref.read(dbProvider).recordConsent('share_export', true);
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: mime)], subject: l.reportTitle));
  }

  Future<void> _export() async {
    setState(() => _busy = true);
    try {
      final l = L.of(context);
      final db = ref.read(dbProvider);
      final stamp = DateFormat('yyyyMMdd').format(DateTime.now());
      final now = today();
      final from = _months == 0 ? DateTime.utc(1900) : DateTime.utc(now.year, now.month - _months, now.day);
      final o = ReportOptions(from: from, to: now, periods: _periods, cycles: _cycles, flow: _flow, symptoms: _symptoms, notes: _notes);
      final custom = {for (final s in await db.select(db.customSymptoms).get()) s.id: s.label};
      // The PDF font has Latin and Cyrillic letters only; other scripts get the report in English.
      final latin = !const {'ta', 'hi', 'zh', 'ja', 'ko', 'ar'}.contains(l.localeName);
      final b = ReportBuilder(_format == 'pdf' && !latin ? lookupL(const Locale('en')) : l, await db.allPeriods(), await db.allDays(), custom);
      switch (_format) {
        case 'pdf':
          await _share(await _write('BloomCycle-report-$stamp.pdf', await b.pdf(o)), 'application/pdf');
        case 'csv':
          await _share(await _write('BloomCycle-$stamp.csv', utf8.encode(b.csv(o))), 'text/csv');
        default:
          final data = await db.exportAll();
          if (!_notes) data['notes'] = [];
          await db.recordBackup('json', (data['periods'] as List).length);
          await _share(await _write('BloomCycle-backup-$stamp.json', utf8.encode(prettyJson(data))), 'application/json');
      }
    } catch (_) {
      if (mounted) toast(context, L.of(context).errorGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String?> _askPassphrase({required bool confirm}) async {
    final l = L.of(context);
    final ctl = TextEditingController();
    String? err;
    return showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: Text(l.backupPassphrase),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            if (confirm) Text(l.backupPassphraseHint, style: ctx.tt.bodyMedium),
            const SizedBox(height: 10),
            TextField(controller: ctl, obscureText: true, autofocus: true, decoration: InputDecoration(errorText: err)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
            FilledButton(
              onPressed: () {
                if (confirm && ctl.text.length < 8) {
                  setD(() => err = l.passwordTooShort);
                  return;
                }
                Navigator.pop(ctx, ctl.text);
              },
              child: Text(l.continueLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _backup() async {
    final pass = await _askPassphrase(confirm: true);
    if (pass == null) return;
    setState(() => _busy = true);
    try {
      final db = ref.read(dbProvider);
      final data = await db.exportAll();
      final bytes = await BackupCrypto.encrypt(jsonEncode(data), pass);
      await db.recordBackup('encrypted', (data['periods'] as List).length);
      final stamp = DateFormat('yyyyMMdd').format(DateTime.now());
      await _share(await _write('BloomCycle-backup-$stamp.bloomcycle', bytes), 'application/octet-stream');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final l = L.of(context);
    final files = await FilePicker.pickFiles();
    if (files.isEmpty || files.first.path == null) return;
    final bytes = await File(files.first.path!).readAsBytes();
    String? pass = '';
    if (utf8.decode(bytes, allowMalformed: true).contains('bloomcycle-encrypted-backup')) {
      pass = await _askPassphrase(confirm: false);
      if (pass == null) return;
    }
    if (!mounted) return;
    final ok = await confirmDialog(context, title: l.restoreConfirmTitle, body: l.restoreConfirmBody, confirm: l.continueLabel, destructive: true);
    if (!ok) return;
    setState(() => _busy = true);
    try {
      final json = await BackupCrypto.decrypt(bytes, pass);
      final n = await ref.read(dbProvider).importAll(jsonDecode(json) as Map<String, dynamic>);
      final prefs = await ref.read(dbProvider).allPrefs();
      await ref.read(prefsProvider.notifier).set(prefs);
      await ref.read(actionsProvider).reschedule();
      if (mounted) toast(context, l.restoreDone(n));
    } catch (_) {
      if (mounted) toast(context, l.restoreFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteAll() async {
    final l = L.of(context);
    final ctl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: Text(l.deleteAllTitle),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.deleteAllBody),
            const SizedBox(height: 14),
            Text(l.deleteAllType, style: const TextStyle(fontWeight: FontWeight.w700)),
            TextField(controller: ctl, onChanged: (_) => setD(() {})),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: context.bc.error, minimumSize: const Size(64, 48)),
              onPressed: ctl.text.trim().toUpperCase() == 'DELETE' ? () => Navigator.pop(ctx, true) : null,
              child: Text(l.delete),
            ),
          ],
        ),
      ),
    );
    if (ok == true && mounted) await eraseEverything(context, ref);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    return Scaffold(
      appBar: AppBar(title: Text(l.yourData)),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
          if (_busy) const LinearProgressIndicator(),
          SectionTitle(l.exportTitle),
          BloomCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.exportFormat, style: context.tt.titleMedium),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                BloomChip(label: l.fmtPdf, emoji: '📄', selected: _format == 'pdf', onTap: () => setState(() => _format = 'pdf')),
                BloomChip(label: l.fmtCsv, emoji: '📊', selected: _format == 'csv', onTap: () => setState(() => _format = 'csv')),
                BloomChip(label: l.fmtJson, emoji: '🗂️', selected: _format == 'json', onTap: () => setState(() => _format = 'json')),
              ]),
              if (_format != 'json') ...[
                const SizedBox(height: 16),
                Text(l.exportRange, style: context.tt.titleMedium),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final m in [(3, l.range3), (6, l.range6), (12, l.range12), (0, l.rangeEverything)])
                    BloomChip(label: m.$2, selected: _months == m.$1, onTap: () => setState(() => _months = m.$1)),
                ]),
                const SizedBox(height: 12),
                Text(l.exportInclude, style: context.tt.titleMedium),
                CheckboxListTile(contentPadding: EdgeInsets.zero, value: _periods, onChanged: (v) => setState(() => _periods = v!), title: Text(l.incPeriods)),
                CheckboxListTile(contentPadding: EdgeInsets.zero, value: _cycles, onChanged: (v) => setState(() => _cycles = v!), title: Text(l.incCycles)),
                CheckboxListTile(contentPadding: EdgeInsets.zero, value: _flow, onChanged: (v) => setState(() => _flow = v!), title: Text(l.incFlow)),
                CheckboxListTile(contentPadding: EdgeInsets.zero, value: _symptoms, onChanged: (v) => setState(() => _symptoms = v!), title: Text(l.incSymptoms)),
              ],
              CheckboxListTile(contentPadding: EdgeInsets.zero, value: _notes, onChanged: (v) => setState(() => _notes = v!), title: Text(l.incNotes)),
              const SizedBox(height: 4),
              Text(l.reportDisclaimer, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
              const SizedBox(height: 12),
              SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _export, icon: const Icon(Icons.ios_share_rounded), label: Text(l.exportButton))),
            ]),
          ),
          const SizedBox(height: 16),
          SectionTitle(l.backupRestore),
          BloomCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.backupHint, style: context.tt.bodyMedium),
              const SizedBox(height: 12),
              SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: _backup, icon: const Icon(Icons.lock_outline_rounded), label: Text(l.createBackup))),
              const SizedBox(height: 8),
              SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: _restore, icon: const Icon(Icons.settings_backup_restore_rounded), label: Text(l.restoreBackup))),
            ]),
          ),
          const SizedBox(height: 16),
          BloomCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.deleteAll, style: context.tt.titleMedium?.copyWith(color: c.error)),
              const SizedBox(height: 4),
              Text(l.deleteAllHint, style: context.tt.bodyMedium),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: c.error, side: BorderSide(color: c.error)),
                onPressed: _deleteAll,
                icon: const Icon(Icons.delete_forever_rounded),
                label: Text(l.deleteAll),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

// Keeps the Period import used for type inference in ReportBuilder callers.
typedef PeriodList = List<Period>;
