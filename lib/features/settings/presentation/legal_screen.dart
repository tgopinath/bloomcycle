import 'package:material_ui/material_ui.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/localization/words.dart';

/// In-app drafts. Full drafts for the stores live in docs/store/. Both need legal review before release.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.doc});
  final String doc;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    String w(String s) => Words.of(l.localeName, s);
    final (title, sections) = switch (doc) {
      'privacy' => (l.privacyPolicy, _privacy),
      'terms' => (l.terms, _terms),
      'medical' => (l.medicalDisclaimer, _medical),
      _ => (l.help, [('', l.helpBody), ..._help]),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 4, 20, 40), children: [
        if (doc != 'help') Text(w('Draft · December 2026 · pending legal review'), style: context.tt.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
        for (final s in sections) ...[
          if (s.$1.isNotEmpty) ...[const SizedBox(height: 18), Semantics(header: true, child: Text(w(s.$1), style: context.tt.titleMedium))],
          const SizedBox(height: 6),
          Text(w(s.$2), style: context.tt.bodyLarge?.copyWith(color: c.ink, height: 1.5)),
        ],
      ]),
    );
  }
}

const _privacy = [
  ('Summary', 'BloomCycle is published by BanianTree. Your health records stay on your phone, encrypted. We do not have accounts, servers that hold your data, ads, analytics or trackers.'),
  ('What is stored', 'Period dates, flow, spotting, moods, symptoms, lifestyle notes, private notes, reminders and settings — only on this device, in an encrypted database. The encryption key is kept in your phone\'s secure storage.'),
  ('Voice', 'When you use voice, your phone\'s speech service turns speech into text. If your phone supports on-device recognition, audio stays on the phone; otherwise Apple or Google may process it under their own privacy terms. BloomCycle never records, stores or sends audio or transcripts.'),
  ('Sharing', 'Nothing leaves your phone unless you create an export or backup and choose where to send it. Each export asks for confirmation.'),
  ('Children and teens', 'BloomCycle has no social features, no messaging, no advertising and never shares anyone\'s records with parents, partners or anyone else.'),
  ('Your rights', 'You can export your data at any time (PDF, CSV or JSON) and erase everything from Settings › Your data › Delete all my data.'),
  ('Contact', 'support@baniantreee.com'),
];

const _terms = [
  ('Use of the app', 'BloomCycle is a personal wellness tracker. You may use it for your own, non-commercial purposes.'),
  ('Estimates', 'Predictions are estimates based on what you log. They are not guaranteed and must not be used as contraception or to confirm ovulation or pregnancy.'),
  ('Your data', 'You own your data. Keep backups if you want to move to a new phone; BanianTree cannot recover data we never hold.'),
  ('Changes', 'We may update these terms; the app will show the new version.'),
];

const _medical = [
  ('Not medical advice', 'BloomCycle helps you record and understand your own observations. It does not diagnose, treat or prevent any condition, and it does not replace advice from a qualified health professional.'),
  ('Estimates', 'Period and fertile-window dates are calendar-based estimates and can be wrong by several days. Do not use them for contraception.'),
  ('Get help', 'See a doctor for severe pain, fainting, very heavy bleeding, bleeding when you might be pregnant, or anything that worries you. In an emergency, contact your local emergency number.'),
];

const _help = [
  ('Logging', 'Tap "Log period" on Today, then Save. Or tap the microphone and say "My period started today".'),
  ('Reminders not arriving?', 'Open Settings › Reminder check-up. Allow notifications, and on Android allow "Alarms & reminders" and unrestricted battery use for BloomCycle.'),
  ('Voice not working?', 'Allow microphone access, check that your phone supports speech for your language, or use "Type instead".'),
];
