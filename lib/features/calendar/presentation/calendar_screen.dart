import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../core/accessibility/scroll_registry.dart';
import '../../../core/cycle/prediction_engine.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_planner.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utilities/day.dart';
import '../../../shared/components/components.dart';
import '../../reminders/presentation/reminders_screen.dart';
import 'day_summary_sheet.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _month = DateTime.utc(today().year, today().month);
  final _scroll = TrackedScrollController();
  int _dir = 1;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _shift(int m) => setState(() {
        _dir = m;
        _month = DateTime.utc(_month.year, _month.month + m);
      });

  @override
  Widget build(BuildContext context) {
    _scroll.activate();
    final l = L.of(context);
    final c = context.bc;
    final now = ref.watch(clockProvider);
    final f = ref.watch(forecastProvider);
    final recorded = ref.watch(recordedDaysProvider);
    final predicted = PredictionEngine.predictedPeriodDays(f, windows: 6);
    final days = ref.watch(daysProvider).value ?? const {};
    final prefs = ref.watch(prefsProvider);
    final reminders = ref.watch(remindersProvider).value ?? const [];
    final plan = ReminderPlanner.plan(reminders: [for (final r in reminders) specOf(r)], forecast: f, now: DateTime.now(), fertility: prefs.fertility);
    final reminderDays = {for (final p in plan) dayOf(DateTime.utc(p.fireAt.year, p.fireAt.month, p.fireAt.day))};
    final fertile = <DateTime>{};
    if (prefs.fertility && f.fertileStart != null) {
      for (var d = f.fertileStart!; !d.isAfter(f.fertileEnd!); d = addDays(d, 1)) {
        fertile.add(d);
      }
    }
    final loc = l.localeName;
    final first = _month;
    final firstWeekday = MaterialLocalizations.of(context).firstDayOfWeekIndex; // 0 = Sunday
    final lead = (first.weekday % 7 - firstWeekday) % 7;
    final daysInMonth = DateTime.utc(first.year, first.month + 1, 0).day;
    final cells = <DateTime?>[for (var i = 0; i < lead; i++) null, for (var d = 1; d <= daysInMonth; d++) DateTime.utc(first.year, first.month, d)];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final weekdays = [for (var i = 0; i < 7; i++) DateFormat.E(loc).format(DateTime.utc(2024, 1, 7 + (firstWeekday + i) % 7))];

    return Scaffold(
      appBar: AppBar(title: Text(l.calendarTitle)),
      body: PageWash(
        child: Focus(
          autofocus: true,
          onKeyEvent: (_, e) {
            if (e is! KeyDownEvent) return KeyEventResult.ignored;
            if (e.logicalKey == LogicalKeyboardKey.pageUp) {
              _shift(-1);
              return KeyEventResult.handled;
            }
            if (e.logicalKey == LogicalKeyboardKey.pageDown) {
              _shift(1);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onHorizontalDragEnd: (d) {
              if ((d.primaryVelocity ?? 0) < -200) _shift(1);
              if ((d.primaryVelocity ?? 0) > 200) _shift(-1);
            },
            child: ListView(controller: _scroll, padding: const EdgeInsets.fromLTRB(16, 0, 16, 120), children: [
              Row(children: [
                IconButton(onPressed: () => _shift(-1), tooltip: l.prevMonth, icon: const Icon(Icons.chevron_left_rounded)),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    header: true,
                    child: Text(DateFormat.yMMMM(loc).format(_month), textAlign: TextAlign.center, style: context.tt.titleLarge),
                  ),
                ),
                IconButton(onPressed: () => _shift(1), tooltip: l.nextMonth, icon: const Icon(Icons.chevron_right_rounded)),
              ]),
              Align(
                alignment: Alignment.center,
                child: TextButton(onPressed: () => setState(() => _month = DateTime.utc(now.year, now.month)), child: Text(l.jumpToday)),
              ),
              BloomCard(
                padding: const EdgeInsets.fromLTRB(8, 14, 8, 10),
                child: AnimatedSwitcher(
                  duration: motion(context, 260),
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(position: Tween(begin: Offset(.08 * _dir, 0), end: Offset.zero).animate(a), child: child),
                  ),
                  child: Column(key: ValueKey(_month), children: [
                    Row(children: [
                      for (final w in weekdays)
                        Expanded(child: ExcludeSemantics(child: Text(w.characters.take(2).toString(), textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: c.inkSoft)))),
                    ]),
                    const SizedBox(height: 6),
                    for (var r = 0; r < cells.length / 7; r++)
                      Row(children: [
                        for (var k = 0; k < 7; k++)
                          Expanded(
                            child: cells[r * 7 + k] == null
                                ? const SizedBox(height: 54)
                                : CalendarCell(
                                    day: cells[r * 7 + k]!,
                                    isToday: cells[r * 7 + k] == now,
                                    recorded: recorded.contains(cells[r * 7 + k]),
                                    predicted: predicted.contains(cells[r * 7 + k]) && !recorded.contains(cells[r * 7 + k]),
                                    spotting: days[cells[r * 7 + k]]?.spotting ?? false,
                                    logged: () {
                                      final e = days[cells[r * 7 + k]];
                                      return e != null && (e.symptoms.isNotEmpty || e.moods.isNotEmpty || (e.note ?? '').isNotEmpty || e.lifestyle.isNotEmpty);
                                    }(),
                                    reminder: reminderDays.contains(cells[r * 7 + k]),
                                    fertile: fertile.contains(cells[r * 7 + k]),
                                    l: l,
                                    onTap: () => showDaySummary(context, cells[r * 7 + k]!),
                                  ),
                          ),
                      ]),
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              _Legend(l: l, fertility: prefs.fertility),
            ]),
          ),
        ),
      ),
    );
  }
}

class CalendarCell extends StatelessWidget {
  const CalendarCell({
    super.key,
    required this.day,
    required this.isToday,
    required this.recorded,
    required this.predicted,
    required this.spotting,
    required this.logged,
    required this.reminder,
    required this.fertile,
    required this.l,
    required this.onTap,
  });
  final DateTime day;
  final bool isToday, recorded, predicted, spotting, logged, reminder, fertile;
  final L l;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    final label = [
      DateFormat.MMMMEEEEd(l.localeName).format(day),
      if (isToday) l.cellToday,
      if (recorded) l.cellRecorded,
      if (predicted) l.cellPredicted,
      if (spotting) l.cellSpotting,
      if (logged) l.cellLogged,
      if (reminder) l.legendReminder,
      if (fertile) l.legendFertile,
    ].join(', ');
    Widget circle = Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: recorded ? c.periodBright.withValues(alpha: c.highContrast ? 1 : .9) : (fertile ? c.lavender : null),
        border: isToday ? Border.all(color: c.ink, width: 2.5) : null,
      ),
      child: Text('${day.day}',
          style: TextStyle(fontWeight: isToday || recorded ? FontWeight.w900 : FontWeight.w600, color: recorded ? (c.highContrast ? c.surface : Colors.white) : c.ink, fontSize: 15)),
    );
    if (predicted) {
      circle = CustomPaint(foregroundPainter: HatchPainter(c.period.withValues(alpha: .55), gap: 5), child: circle);
    }
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Stack(clipBehavior: Clip.none, children: [
              circle,
              if (recorded) Positioned(right: -2, top: -2, child: Icon(Icons.water_drop, size: 11, color: c.period)),
              if (fertile && !recorded) Positioned(right: -2, top: -2, child: Icon(Icons.eco_rounded, size: 11, color: c.accent)),
            ]),
            const SizedBox(height: 2),
            SizedBox(
              height: 8,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (spotting) Container(width: 6, height: 6, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.period, width: 1.5))),
                if (logged) Container(width: 6, height: 6, margin: const EdgeInsets.symmetric(horizontal: 1), decoration: BoxDecoration(shape: BoxShape.circle, color: c.accent)),
                if (reminder) Icon(Icons.notifications_rounded, size: 8, color: c.inkSoft),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.l, required this.fertility});
  final L l;
  final bool fertility;
  @override
  Widget build(BuildContext context) {
    final c = context.bc;
    Widget item(Widget mark, String text) => Row(mainAxisSize: MainAxisSize.min, children: [SizedBox(width: 22, height: 22, child: Center(child: mark)), const SizedBox(width: 6), Text(text, style: TextStyle(color: c.ink, fontSize: 13, fontWeight: FontWeight.w600))]);
    return BloomCard(
      padding: const EdgeInsets.all(14),
      child: Wrap(spacing: 16, runSpacing: 10, children: [
        item(Stack(clipBehavior: Clip.none, children: [Container(width: 18, height: 18, decoration: BoxDecoration(shape: BoxShape.circle, color: c.periodBright)), Positioned(right: -4, top: -4, child: Icon(Icons.water_drop, size: 9, color: c.period))]), l.legendRecorded),
        item(CustomPaint(size: const Size.square(18), painter: HatchPainter(c.period.withValues(alpha: .6), gap: 4)), l.legendPredicted),
        item(Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.period, width: 1.5))), l.legendSpotting),
        item(Container(width: 7, height: 7, decoration: BoxDecoration(shape: BoxShape.circle, color: c.accent)), l.legendSymptoms),
        item(Icon(Icons.notifications_rounded, size: 12, color: c.inkSoft), l.legendReminder),
        if (fertility) item(Icon(Icons.eco_rounded, size: 14, color: c.accent), l.legendFertile),
      ]),
    );
  }
}
