import 'dart:convert';
import 'dart:io';

import 'package:bloomcycle/core/localization/words.dart';
import 'package:bloomcycle/core/speech/intent_parser.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> arb(String l) => jsonDecode(File('lib/core/localization/app_$l.arb').readAsStringSync()) as Map<String, dynamic>;

void main() {
  final hole = RegExp(r'\{\w+[,}]');
  Set<String> holes(String s) => hole.allMatches(s).map((m) => m[0]!.replaceAll(RegExp('[{,}]'), '')).toSet();
  final en = arb('en');

  test('every language has its files, and keeps the values of each text', () {
    expect(languages.length, 13);
    for (final l in languages.keys.where((l) => l != 'en')) {
      final a = arb(l);
      for (final k in a.keys.where((k) => !k.startsWith('@'))) {
        expect(en, contains(k), reason: '$l $k');
        final names = (en['@$k'] as Map?)?['placeholders'] as Map? ?? const {};
        for (final n in names.keys) {
          expect(holes(a[k] as String), contains(n), reason: '$l $k');
        }
      }
      final w = jsonDecode(File('assets/lang/$l.json').readAsStringSync()) as Map;
      expect(w, isNotEmpty, reason: l);
    }
  });

  test('the spoken examples shown in each language are understood in that language', () {
    final today = DateTime.utc(2026, 12, 22);
    final wrong = <String>[];
    for (final l in languages.keys) {
      final a = arb(l);
      void check(String k, bool Function(VoiceIntent) ok) {
        final said = (a[k] ?? en[k]) as String, i = IntentParser.parse(said, today: today, lang: l);
        if (!ok(i)) wrong.add('$l "$said" -> $i');
      }

      check('voiceEx1', (i) => i.type == IntentType.periodStarted && i.day == today);
      check('voiceEx2', (i) => i.type == IntentType.nextPeriod);
      check('voiceEx3', (i) => i.key == 'cramps');
      check('voiceEx4', (i) => i.type == IntentType.setReminder && i.offsetDays == 2);
    }
    expect(wrong, isEmpty);
  });
}
