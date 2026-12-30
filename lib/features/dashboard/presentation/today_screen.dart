import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/accessibility/scroll_registry.dart';
import '../../../core/cycle/prediction_engine.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../../../shared/components/cycle_widgets.dart';
import '../../../shared/models/models.dart';
import '../../calendar/presentation/day_summary_sheet.dart';
import '../../period_tracking/presentation/log_period_sheet.dart';
import '../../reminders/presentation/reminders_screen.dart';
import '../../symptoms/presentation/feelings_sheet.dart';
import '../../voice_assistant/application/voice_controller.dart';
import '../../voice_assistant/presentation/voice_sheet.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});
  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  final _scroll = TrackedScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  String _greeting(L l) {
    final h = DateTime.now().hour;
    return h < 12 ? l.goodMorning : (h < 17 ? l.goodAfternoon : l.goodEvening);
  }

  @override
  Widget build(BuildContext context) {
    _scroll.activate();
    final l = L.of(context);
    final c = context.bc;
    final prefs = ref.watch(prefsProvider);
    final f = ref.watch(forecastProvider);
    final now = ref.watch(clockProvider);
    final days = ref.watch(daysProvider).value ?? const <DateTime, DayEntry>{};
    final todayEntry = days[now] ?? DayEntry(day: now);
    final recorded = ref.watch(recordedDaysProvider);
    final predicted = PredictionEngine.predictedPeriodDays(f);
    final open = ref.watch(openPeriodProvider);
    final loc = l.localeName;
    final fmt = DateFormat.MMMd(loc);
    final name = prefs.nickname.trim();

    final subline = switch (f.status) {
      CycleStatus.onPeriod => l.dayOfPeriod(f.cycleDay ?? 1),
      _ when f.cycleDay != null => l.cycleDayLine(f.cycleDay!),
      _ => l.takeItEasy,
    };

    return Scaffold(
      body: PageWash(
        child: SafeArea(
          bottom: false,
          child: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              // Header
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Semantics(
                      header: true,
                      child: Text(name.isEmpty ? _greeting(l) : l.greetingName(_greeting(l), name), style: context.tt.headlineLarge),
                    ),
                    const SizedBox(height: 4),
                    Text('${DateFormat.MMMMEEEEd(loc).format(now)} · $subline', style: context.tt.bodyLarge?.copyWith(color: c.inkSoft)),
                  ]),
                ),
                _RoundIcon(icon: Icons.notifications_none_rounded, label: l.notifications, onTap: () => context.push('/reminders')),
              ]),
              const SizedBox(height: 18),
              WeekStrip(
                today: now,
                recorded: recorded,
                predicted: predicted,
                locale: loc,
                onTapDay: (d) => showDaySummary(context, d),
                dayLabel: (d, rec, pred) => [
                  DateFormat.MMMMEEEEd(loc).format(d),
                  if (d == now) l.cellToday,
                  if (rec) l.cellRecorded,
                  if (pred) l.cellPredicted,
                ].join(', '),
              ),
              const SizedBox(height: 20),
              Center(
                child: CycleRing(
                  cycleLength: f.cycleLength,
                  cycleDay: f.cycleDay,
                  periodLength: f.periodLength,
                  estimate: f.confidence == Confidence.learning,
                  semanticLabel: _ringSemantics(l, f, fmt),
                  size: MediaQuery.sizeOf(context).width.clamp(240, 320) * .86,
                  child: _RingCenter(f: f, l: l, showPhase: prefs.showPhases),
                ),
              ),
              const SizedBox(height: 18),
              _StatusBlock(f: f, l: l, fmt: fmt),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: open != null
                      ? FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: c.ink),
                          onPressed: () async {
                            final ok = await ref.read(actionsProvider).endPeriod(now);
                            if (!context.mounted) return;
                            toast(context, ok ? l.periodEndedSaved : l.rNoOpenPeriod, actionLabel: ok ? l.undo : null, onAction: () => ref.read(undoProvider.notifier).run());
                          },
                          icon: const Icon(Icons.check_circle_outline_rounded),
                          label: Text(l.periodEnded),
                        )
                      : FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: c.period, foregroundColor: c.isDark ? c.onDark : Colors.white),
                          onPressed: () => showLogPeriodSheet(context),
                          icon: const Icon(Icons.water_drop_rounded),
                          label: Text(l.logPeriod),
                        ),
                ),
              ]),
              if (open != null) ...[
                const SizedBox(height: 6),
                Center(child: Text(l.logEndHint, style: context.tt.bodyMedium)),
              ],
              const SizedBox(height: 28),
              SectionTitle(l.howFeeling, trailing: TextButton(onPressed: () => showFeelingsSheet(context), child: Text(l.logMore))),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(children: [
                  for (final m in Catalog.moods)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: BloomChip(
                        label: moodLabel(l, m),
                        emoji: Catalog.moodEmoji[m],
                        tint: c.mint,
                        selected: todayEntry.moods.contains(m),
                        onTap: () async {
                          final e = todayEntry.copy();
                          e.moods.contains(m) ? e.moods.remove(m) : e.moods.add(m);
                          await ref.read(actionsProvider).saveDay(e);
                        },
                      ),
                    ),
                ]),
              ),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final s in ['cramps', 'headache', 'bloating', 'back_pain'])
                  BloomChip(
                    label: symptomLabel(l, s),
                    emoji: Catalog.symptomEmoji[s],
                    selected: todayEntry.symptoms.containsKey(s),
                    onTap: () async {
                      final e = todayEntry.copy();
                      e.symptoms.containsKey(s) ? e.symptoms.remove(s) : e.symptoms[s] = null;
                      await ref.read(actionsProvider).saveDay(e);
                    },
                  ),
              ]),
              const SizedBox(height: 26),
              _Bubbles(entry: todayEntry, l: l),
              const SizedBox(height: 26),
              _NextReminder(l: l),
              const SizedBox(height: 22),
              _Cards(f: f, l: l),
              const SizedBox(height: 24),
              Center(
                child: Semantics(
                  button: true,
                  child: OutlinedButton.icon(
                    onPressed: () => showVoiceSheet(context, listenNow: true),
                    icon: Icon(Icons.mic_none_rounded, color: c.accent),
                    label: Text(l.askBloom),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  String _ringSemantics(L l, CycleForecast f, DateFormat fmt) {
    final parts = <String>[];
    if (f.cycleDay != null) parts.add(l.cycleDayLine(f.cycleDay!));
    parts.add(_statusSentence(l, f, fmt));
    return parts.join('. ');
  }
}

String _statusSentence(L l, CycleForecast f, DateFormat fmt) => switch (f.status) {
      CycleStatus.paused => l.pausedTitle,
      CycleStatus.noData => l.noDataTitle,
      CycleStatus.onPeriod => l.rOnPeriod(f.cycleDay ?? 1),
      CycleStatus.late => l.rLate(f.daysLate ?? 1),
      _ => f.next!.likely == null
          ? l.rNextWindow(fmt.format(f.next!.earliest), fmt.format(f.next!.latest))
          : l.rNextIn((f.daysUntilNext ?? 0).clamp(0, 999), fmt.format(f.next!.likely!)),
    };

class _RingCenter extends StatelessWidget {
  const _RingCenter({required this.f, required this.l, required this.showPhase});
  final CycleForecast f;
  final L l;
  final bool showPhase;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final phase = switch (f.phase) {
      Phase.menstrual => l.phaseMenstrual,
      Phase.follicular => l.phaseFollicular,
      Phase.ovulation => l.phaseOvulation,
      Phase.luteal => l.phaseLuteal,
      null => null,
    };
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        if (showPhase && phase != null && f.status != CycleStatus.paused) ...[
          Text(l.currentPhase, style: TextStyle(fontSize: 12, color: c.inkSoft, fontWeight: FontWeight.w600)),
          Text(phase.toUpperCase(), style: TextStyle(fontSize: 18, letterSpacing: .5, fontWeight: FontWeight.w900, color: f.phase == Phase.menstrual ? c.period : c.accent)),
          const SizedBox(height: 10),
        ],
        if (f.status == CycleStatus.onPeriod) ...[
          Text(l.onPeriodTitle(f.cycleDay ?? 1), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink)),
        ] else if (f.cycleLength != null) ...[
          Text(l.avgCycleShort, style: TextStyle(fontSize: 12, color: c.inkSoft, fontWeight: FontWeight.w600)),
          Text(l.daysCount(f.cycleLength!).toUpperCase(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink)),
        ] else if (f.cycleDay != null) ...[
          Text(l.cycleDayLine(f.cycleDay!), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c.ink)),
        ] else
          const BloomMark(size: 56),
      ]),
    );
  }
}

class _StatusBlock extends StatelessWidget {
  const _StatusBlock({required this.f, required this.l, required this.fmt});
  final CycleForecast f;
  final L l;
  final DateFormat fmt;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    Text big(String s, {Color? color}) => Text(s, textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: color ?? c.ink, height: 1.1));
    Text small(String s) => Text(s, textAlign: TextAlign.center, style: context.tt.bodyLarge?.copyWith(color: c.inkSoft));
    final children = <Widget>[];
    switch (f.status) {
      case CycleStatus.paused:
        children.addAll([big(l.pausedTitle), const SizedBox(height: 6), small(l.pausedBody)]);
      case CycleStatus.noData:
        children.addAll([big(l.noDataTitle), const SizedBox(height: 6), small(l.noDataBody)]);
      case CycleStatus.onPeriod:
        children.addAll([small(l.takeItEasy)]);
      case CycleStatus.late:
        children.addAll([big(l.maybeLate), const SizedBox(height: 6), small(l.lateBy(f.daysLate ?? 1))]);
      case CycleStatus.upcoming:
      case CycleStatus.due:
        final n = f.next!;
        if (n.likely == null) {
          children.addAll([small(l.nextWindow), big(l.rangeDates(fmt.format(n.earliest), fmt.format(n.latest)))]);
        } else if (f.status == CycleStatus.due) {
          children.addAll([big(l.expectedSoon), const SizedBox(height: 4), small(l.nextAround(fmt.format(n.likely!)))]);
        } else {
          children.addAll([
            small(l.nextExpectedIn),
            big(l.daysCount(f.daysUntilNext ?? 0), color: c.period),
            const SizedBox(height: 2),
            small('${l.nextAround(fmt.format(n.likely!))} · ${l.rangeDates(fmt.format(n.earliest), fmt.format(n.latest))}'),
          ]);
        }
    }
    final note = switch (f.confidence) {
      _ when f.status == CycleStatus.paused || f.status == CycleStatus.noData => null,
      Confidence.learning => l.learningNote,
      _ when f.irregular => l.irregularNote,
      _ => l.estimateNote,
    };
    return Semantics(
      container: true,
      child: Column(children: [
        ...children,
        if (note != null) ...[
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.info_outline_rounded, size: 16, color: c.inkSoft),
            const SizedBox(width: 6),
            Flexible(child: Text(note, textAlign: TextAlign.center, style: context.tt.bodyMedium?.copyWith(fontSize: 13))),
          ]),
        ],
      ]),
    );
  }
}

class _Bubbles extends ConsumerWidget {
  const _Bubbles({required this.entry, required this.l});
  final DayEntry entry;
  final L l;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final water = entry.lifestyle['water']?.round() ?? 0;
    final sleep = entry.lifestyle['sleep'];
    final energy = entry.lifestyle['energy']?.round();
    Future<void> save(void Function(DayEntry) f) async {
      final e = entry.copy();
      f(e);
      await ref.read(actionsProvider).saveDay(e, offerUndo: false);
    }

    final big = MediaQuery.textScalerOf(context).scale(1) > 1.15;
    final children = <Widget>[
      StatBubble(
        emoji: '💧',
        label: l.water,
        value: water == 0 ? '+' : l.glasses(water),
        onTap: () => save((e) => e.lifestyle['water'] = water + 1.0),
      ),
      Padding(
        padding: EdgeInsets.only(top: big ? 0 : 34),
        child: StatBubble(
          emoji: '😴',
          label: l.sleep,
          value: sleep == null ? l.tapToLog : l.hoursShort(sleep.toStringAsFixed(sleep % 1 == 0 ? 0 : 1)),
          onTap: () => showFeelingsSheet(context),
        ),
      ),
      StatBubble(
        emoji: '⚡',
        label: l.energy,
        value: switch (energy) { 1 => l.energyLow, 2 => l.energyOk, 3 => l.energyHigh, _ => l.tapToLog },
        onTap: () => save((e) {
          final next = ((energy ?? 0) % 3) + 1;
          e.lifestyle['energy'] = next.toDouble();
        }),
      ),
    ];
    // Staggered row like the reference; wraps onto two lines at large text sizes.
    if (big) return Wrap(alignment: WrapAlignment.center, spacing: 14, runSpacing: 14, children: children);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: children);
  }
}

class _NextReminder extends ConsumerWidget {
  const _NextReminder({required this.l});
  final L l;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.bc;
    final reminders = ref.watch(remindersProvider).value ?? const [];
    final f = ref.watch(forecastProvider);
    final prefs = ref.watch(prefsProvider);
    final open = ref.watch(openPeriodProvider);
    final plan = ReminderPlanner.plan(
      reminders: [for (final r in reminders) specOf(r)],
      forecast: f,
      now: DateTime.now(),
      openPeriodStart: open?.start,
      quietStart: prefs.quietStart,
      quietEnd: prefs.quietEnd,
      fertility: prefs.fertility,
    );
    final next = plan.firstOrNull;
    final r = next == null ? null : reminders.firstWhere((x) => x.id == next.reminderId);
    return BloomCard(
      onTap: () => context.push(r == null ? '/reminders/edit' : '/reminders'),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: c.lavender, borderRadius: BorderRadius.circular(14)),
          child: Icon(Icons.alarm_rounded, color: c.accent),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.upcomingReminder, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
            Text(
              r == null ? l.addReminder : '${reminderKindLabel(l, r.kind, r.label)} · ${DateFormat.MMMd(l.localeName).add_jm().format(next!.fireAt)}',
              style: TextStyle(fontWeight: FontWeight.w800, color: c.ink, fontSize: 15),
            ),
          ]),
        ),
        Icon(r == null ? Icons.add_rounded : Icons.chevron_right_rounded, color: c.inkSoft),
      ]),
    );
  }
}

class _Cards extends StatelessWidget {
  const _Cards({required this.f, required this.l});
  final CycleForecast f;
  final L l;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final cards = <Widget>[
      if (f.status == CycleStatus.late) InfoCard(emoji: '🌿', title: l.maybeLate, body: l.lateGentle, color: c.peach),
      if (f.unusualLength) InfoCard(emoji: '🩺', title: l.seeDoctorTitle, body: l.insightUnusual, color: c.peach, onTap: () => context.push('/learn/doctor')),
      InfoCard(emoji: '💧', title: l.nHydration, body: l.takeItEasy, color: c.sky, onTap: () => context.push('/learn/hydration')),
      InfoCard(emoji: '🌸', title: l.learnTitle, body: l.reviewPending, color: c.lavender, onTap: () => context.push('/learn')),
      if (f.confidence == Confidence.learning && f.status != CycleStatus.noData) InfoCard(emoji: '🌱', title: l.noDataTitle, body: l.learningNote, color: c.sage),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(children: [for (final w in cards) Padding(padding: const EdgeInsets.only(right: 12), child: w)]),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: c.highContrast ? BorderSide(color: c.outline, width: 2) : BorderSide.none),
      child: IconButton(onPressed: onTap, tooltip: label, icon: Icon(icon, color: c.ink), constraints: const BoxConstraints(minWidth: 48, minHeight: 48)),
    );
  }
}
