import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../../shared/models/models.dart';
import '../application/insights.dart';

class CycleHistoryScreen extends ConsumerWidget {
  const CycleHistoryScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final rows = ref.watch(insightsProvider(0)).rows.reversed.toList();
    final fmt = DateFormat.yMMMd(l.localeName);
    return Scaffold(
      appBar: AppBar(title: Text(l.cycleHistory)),
      body: rows.isEmpty
          ? EmptyState(emoji: '🌸', title: l.noDataTitle, body: l.noDataBody)
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: rows.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final r = rows[i];
                return BloomCard(
                  onTap: () => context.push('/period/${r.period.id}'),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  child: Row(children: [
                    Icon(Icons.water_drop_rounded, color: c.period),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(fmt.format(r.period.start), style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 16)),
                        Text(
                          [
                            r.periodDays == null ? l.ongoing : l.periodLasted(r.periodDays!),
                            if (r.length != null) '${l.colCycle}: ${l.daysCount(r.length!)}',
                          ].join(' · '),
                          style: context.tt.bodyMedium,
                        ),
                      ]),
                    ),
                    Icon(Icons.chevron_right_rounded, color: c.inkSoft),
                  ]),
                );
              },
            ),
    );
  }
}

class EditPeriodScreen extends ConsumerStatefulWidget {
  const EditPeriodScreen({super.key, required this.id});
  final String id;
  @override
  ConsumerState<EditPeriodScreen> createState() => _EditPeriodScreenState();
}

class _EditPeriodScreenState extends ConsumerState<EditPeriodScreen> {
  DateTime? _start, _end;
  bool _loaded = false;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final p = (ref.watch(periodsProvider).value ?? const <Period>[]).where((x) => x.id == widget.id).firstOrNull;
    if (p == null) return Scaffold(appBar: AppBar(), body: Center(child: Text(l.daySummaryEmpty)));
    if (!_loaded) {
      _start = p.start;
      _end = p.end;
      _loaded = true;
    }
    final fmt = DateFormat.yMMMMd(l.localeName);
    Future<DateTime?> pick(DateTime init, DateTime first) =>
        showDatePicker(context: context, initialDate: init, firstDate: first, lastDate: today()).then((d) => d == null ? null : dayOf(d));
    return Scaffold(
      appBar: AppBar(title: Text(l.editPeriod)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        BloomCard(
          child: Column(children: [
            ListTile(
              leading: Icon(Icons.play_arrow_rounded, color: c.period),
              title: Text(l.startDate),
              subtitle: Text(fmt.format(_start!)),
              trailing: const Icon(Icons.edit_calendar_rounded),
              onTap: () async {
                final d = await pick(_start!, DateTime(2000));
                if (d != null) setState(() => _start = d);
              },
            ),
            const Divider(),
            ListTile(
              leading: Icon(Icons.stop_rounded, color: c.period),
              title: Text(l.endDate),
              subtitle: Text(_end == null ? l.noEndYet : fmt.format(_end!)),
              trailing: const Icon(Icons.edit_calendar_rounded),
              onTap: () async {
                final d = await pick(_end ?? _start!, _start!);
                if (d != null) setState(() => _end = d);
              },
            ),
            if (_end != null) TextButton(onPressed: () => setState(() => _end = null), child: Text(l.noEndYet)),
          ]),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () async {
            if (_end != null && _end!.isBefore(_start!)) _end = _start;
            await ref.read(actionsProvider).updatePeriod(p.id, _start!, _end);
            if (context.mounted) {
              toast(context, l.saved);
              context.pop();
            }
          },
          child: Text(l.save),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(foregroundColor: c.error),
          onPressed: () async {
            final ok = await confirmDialog(context, title: l.deletePeriodQ, body: l.deletePeriodBody, confirm: l.delete, destructive: true);
            if (!ok) return;
            await ref.read(actionsProvider).deletePeriod(p.id);
            if (!context.mounted) return;
            context.pop();
            toast(context, l.periodDeleted, actionLabel: l.undo, onAction: () => ref.read(undoProvider.notifier).run());
          },
          icon: const Icon(Icons.delete_outline_rounded),
          label: Text(l.delete),
        ),
      ]),
    );
  }
}
