import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';

class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final p = ref.watch(prefsProvider);
    final set = ref.read(prefsProvider.notifier).set;
    final names = {
      'cherry_blossom': l.thCherry,
      'lavender_dream': l.thLavender,
      'peach_bloom': l.thPeach,
      'mint_garden': l.thMint,
      'ocean_breeze': l.thOcean,
      'minimal_cream': l.thCream,
      'midnight_bloom': l.thMidnight,
    };
    final hand = p.raw['a11y.hand'] ?? 'center';
    return Scaffold(
      appBar: AppBar(title: Text(l.appearance)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        SectionTitle(l.theme),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.3,
          children: [
            for (final t in themes)
              Semantics(
                selected: p.themeId == t.id,
                button: true,
                label: names[t.id],
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => set({'theme': t.id}),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: t.colors.washTop,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: p.themeId == t.id ? c.ink : c.outline, width: p.themeId == t.id ? 2.5 : 1),
                    ),
                    child: Row(children: [
                      CustomPaint(size: const Size.square(30), painter: BloomMarkPainter(ring: t.colors.period, petal: t.colors.accent)),
                      const SizedBox(width: 10),
                      Expanded(child: Text(names[t.id]!, style: TextStyle(fontWeight: FontWeight.w800, color: t.colors.ink), maxLines: 2)),
                    ]),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.darkMode, style: context.tt.titleMedium),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: [
              for (final m in [('system', l.modeSystem), ('light', l.modeLight), ('dark', l.modeDark)])
                BloomChip(label: m.$2, selected: p.mode == m.$1, onTap: () => set({'mode': m.$1})),
            ]),
            const Divider(height: 28),
            BloomSwitchTile(title: l.highContrast, value: p.highContrast, onChanged: (v) => set({'hc': v})),
            BloomSwitchTile(title: l.reduceMotion, value: p.reduceMotion, onChanged: (v) => set({'a11y.reduceMotion': v})),
            const Divider(height: 28),
            Text(l.handedness, style: context.tt.titleMedium),
            const SizedBox(height: 8),
            Wrap(spacing: 8, children: [
              for (final h in [('left', l.leftHand), ('center', l.centerHand), ('right', l.rightHand)])
                BloomChip(label: h.$2, selected: hand == h.$1, onTap: () => set({'a11y.hand': h.$1})),
            ]),
            const SizedBox(height: 14),
            Text(l.textSizeNote, style: context.tt.bodyMedium),
          ]),
        ),
      ]),
    );
  }
}
