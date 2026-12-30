import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/app_localizations.dart';
import '../core/theme/tokens.dart';
import '../features/voice_assistant/application/voice_controller.dart';
import '../features/voice_assistant/presentation/voice_sheet.dart';
import '../shared/components/cycle_widgets.dart';
import 'state.dart';

/// Bottom navigation with the mic as the raised centre action (reference B).
/// Left-/right-handed settings move the mic to that side for one-handed reach.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final hand = ref.watch(prefsProvider).raw['a11y.hand'] ?? 'center';
    final listening = ref.watch(voiceProvider.select((s) => s.status == VoiceStatus.listening));
    final items = [
      (Icons.spa_outlined, Icons.spa_rounded, l.navToday),
      (Icons.calendar_month_outlined, Icons.calendar_month_rounded, l.navCalendar),
      (Icons.insights_outlined, Icons.insights_rounded, l.navInsights),
      (Icons.tune_outlined, Icons.tune_rounded, l.navSettings),
    ];
    Widget tab(int i) {
      final selected = shell.currentIndex == i;
      final it = items[i];
      return Expanded(
        child: Semantics(
          selected: selected,
          button: true,
          label: it.$3,
          excludeSemantics: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => shell.goBranch(i, initialLocation: i == shell.currentIndex),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(color: selected ? c.accentSoft : Colors.transparent, borderRadius: BorderRadius.circular(14)),
                  child: Icon(selected ? it.$2 : it.$1, color: selected ? c.accent : c.inkSoft, size: 24),
                ),
                const SizedBox(height: 4),
                Text(it.$3,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, fontWeight: selected ? FontWeight.w800 : FontWeight.w600, color: selected ? c.accent : c.inkSoft)),
              ]),
            ),
          ),
        ),
      );
    }

    final mic = VoiceButton(label: l.voiceButtonLabel, listening: listening, onPressed: () => showVoiceSheet(context, listenNow: true), size: 60);
    final bar = Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.outline, width: c.highContrast ? 2 : 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(children: [
            if (hand == 'left') const SizedBox(width: 96),
            tab(0),
            tab(1),
            if (hand == 'center') const SizedBox(width: 84),
            tab(2),
            tab(3),
            if (hand == 'right') const SizedBox(width: 96),
          ]),
        ),
      ),
    );

    return Scaffold(
      body: shell,
      extendBody: false,
      bottomNavigationBar: bar,
      floatingActionButton: Padding(padding: const EdgeInsets.only(top: 28), child: mic),
      floatingActionButtonLocation: switch (hand) {
        'left' => FloatingActionButtonLocation.startDocked,
        'right' => FloatingActionButtonLocation.endDocked,
        _ => FloatingActionButtonLocation.centerDocked,
      },
    );
  }
}
