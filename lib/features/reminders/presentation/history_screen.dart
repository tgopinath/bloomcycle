import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import 'reminders_screen.dart';

final _historyProvider = StreamProvider<List<ReminderHistoryData>>((ref) => ref.watch(dbProvider).watchHistory());

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final items = ref.watch(_historyProvider).value ?? const [];
    final reminders = {for (final r in ref.watch(remindersProvider).value ?? const <Reminder>[]) r.id: r};
    return Scaffold(
      appBar: AppBar(title: Text(l.notificationHistory)),
      body: items.isEmpty
          ? EmptyState(emoji: '🕊️', title: l.historyEmpty)
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final h = items[i];
                final r = reminders[h.reminderId];
                final kind = r?.kind ?? h.label;
                return BloomCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(children: [
                    ExcludeSemantics(child: Text(reminderEmoji(kind), style: const TextStyle(fontSize: 22))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(h.reminderId == 'test' ? l.sendTest : reminderKindLabel(l, kind, r?.label), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                        Text(DateFormat.yMMMd(l.localeName).add_jm().format(h.at.toLocal()), style: context.tt.bodyMedium),
                      ]),
                    ),
                    Text(switch (h.action) { 'opened' => l.histOpened, 'snoozed' => l.histSnoozed, 'dismissed' => l.histDismissed, _ => l.histDelivered },
                        style: TextStyle(fontWeight: FontWeight.w700, color: c.accent)),
                  ]),
                );
              },
            ),
    );
  }
}
