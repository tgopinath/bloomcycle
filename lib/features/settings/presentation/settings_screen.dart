import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../core/accessibility/scroll_registry.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../../../core/localization/words.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});
  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _scroll = TrackedScrollController();
  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scroll.activate();
    final l = L.of(context);
    final p = ref.watch(prefsProvider);
    Widget group(String title, List<Widget> tiles) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SectionTitle(title),
            BloomCard(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: Column(children: tiles)),
          ]),
        );
    final langName = languages[p.locale] ?? l.languageSystem;
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: PageWash(
        child: ListView(controller: _scroll, padding: const EdgeInsets.fromLTRB(16, 4, 16, 120), children: [
          group(l.secCycle, [
            NavTile(icon: Icons.loop_rounded, title: l.cycleSettings, subtitle: p.paused ? l.pausedTitle : null, onTap: () => context.push('/settings/cycle')),
            NavTile(icon: Icons.history_rounded, title: l.cycleHistory, onTap: () => context.push('/cycle-history')),
          ]),
          group(l.secReminders, [
            NavTile(icon: Icons.alarm_rounded, title: l.remindersTitle, onTap: () => context.push('/reminders')),
            NavTile(icon: Icons.music_note_rounded, title: l.soundsTitle, onTap: () => context.push('/sounds')),
            NavTile(icon: Icons.health_and_safety_outlined, title: l.diagnostics, onTap: () => context.push('/diagnostics')),
          ]),
          group(l.secVoice, [
            NavTile(icon: Icons.record_voice_over_outlined, title: l.voiceSettings, onTap: () => context.push('/settings/voice')),
          ]),
          group(l.secLook, [
            NavTile(icon: Icons.palette_outlined, title: l.appearance, onTap: () => context.push('/settings/appearance')),
            NavTile(icon: Icons.translate_rounded, title: l.language, subtitle: langName, onTap: () => _pickLanguage(context, ref, l)),
          ]),
          group(l.secPrivacy, [
            NavTile(icon: Icons.lock_outline_rounded, title: l.privacySecurity, onTap: () => context.push('/settings/privacy')),
            NavTile(icon: Icons.folder_open_rounded, title: l.yourData, subtitle: l.exportTitle, onTap: () => context.push('/settings/data')),
          ]),
          group(l.secLearn, [
            NavTile(icon: Icons.menu_book_rounded, title: l.learnTitle, onTap: () => context.push('/learn')),
          ]),
          group(l.secAbout, [
            NavTile(icon: Icons.help_outline_rounded, title: l.help, onTap: () => context.push('/legal/help')),
            NavTile(icon: Icons.policy_outlined, title: l.privacyPolicy, onTap: () => context.push('/legal/privacy')),
            NavTile(icon: Icons.medical_information_outlined, title: l.medicalDisclaimer, onTap: () => context.push('/legal/medical')),
            NavTile(icon: Icons.gavel_rounded, title: l.terms, onTap: () => context.push('/legal/terms')),
          ]),
          const SizedBox(height: 8),
          Center(child: Column(children: [const BloomMark(size: 40), const SizedBox(height: 6), Text('${l.appName} · ${l.version('0.9.0')}', style: context.tt.bodyMedium), Text(l.byBanianTree, style: context.tt.bodyMedium)])),
        ]),
      ),
    );
  }

  Future<void> _pickLanguage(BuildContext context, WidgetRef ref, L l) async {
    final current = ref.read(prefsProvider).locale;
    final v = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: ListView(shrinkWrap: true, children: [
          for (final o in [('system', l.languageSystem), for (final e in languages.entries) (e.key, e.value)])
            ListTile(
              title: Text(o.$2),
              trailing: current == o.$1 ? const Icon(Icons.check_rounded) : null,
              onTap: () => Navigator.pop(ctx, o.$1),
            ),
          Padding(padding: const EdgeInsets.all(16), child: Text(l.translationNote, style: ctx.tt.bodyMedium)),
        ]),
      ),
    );
    if (v != null) await ref.read(prefsProvider.notifier).set({'locale': v});
  }
}
