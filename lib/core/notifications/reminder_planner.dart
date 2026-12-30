import '../cycle/prediction_engine.dart';
import '../utilities/day.dart';

/// Pure planning logic for reminders: what should fire, when. No plugin calls here, so it is unit-tested.
class ReminderSpec {
  const ReminderSpec({
    required this.id,
    required this.kind,
    required this.hour,
    required this.minute,
    this.offsetDays,
    this.customDay,
    this.enabled = true,
    this.label,
  });
  final String id;
  final String kind;
  final int hour, minute;
  final int? offsetDays;
  final DateTime? customDay;
  final bool enabled;
  final String? label;
}

class PlannedNotification {
  const PlannedNotification({required this.id, required this.reminderId, required this.fireAt, required this.kind, this.daysBefore, this.repeatDaily = false});
  final int id;
  final String reminderId;

  /// Local wall-clock time.
  final DateTime fireAt;
  final String kind;
  final int? daysBefore;
  final bool repeatDaily;
}

class ReminderPlanner {
  static const maxScheduled = 48; // iOS allows 64 pending; leave headroom.
  static const dailyKinds = {'daily_log', 'hydration', 'medication', 'wellness'};
  static const periodKinds = {'upcoming_period', 'period_start'};

  /// Stable FNV-1a hash -> positive 31-bit notification id, so rescheduling never duplicates.
  static int stableId(String s) {
    var h = 0x811c9dc5;
    for (final c in s.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0xffffffff;
    }
    return h & 0x7fffffff;
  }

  static DateTime applyQuietHours(DateTime t, int? qs, int? qe) {
    if (qs == null || qe == null || qs == qe) return t;
    final m = t.hour * 60 + t.minute;
    final inQuiet = qs < qe ? (m >= qs && m < qe) : (m >= qs || m < qe);
    if (!inQuiet) return t;
    var moved = DateTime(t.year, t.month, t.day, qe ~/ 60, qe % 60);
    if (!moved.isAfter(t)) moved = moved.add(const Duration(days: 1));
    return moved;
  }

  static List<PlannedNotification> plan({
    required List<ReminderSpec> reminders,
    required CycleForecast forecast,
    required DateTime now, // local
    DateTime? openPeriodStart,
    int? quietStart,
    int? quietEnd,
    bool fertility = false,
  }) {
    final out = <PlannedNotification>[];
    DateTime at(DateTime day, ReminderSpec r) =>
        applyQuietHours(DateTime(day.year, day.month, day.day, r.hour, r.minute), quietStart, quietEnd);

    for (final r in reminders.where((r) => r.enabled)) {
      if (dailyKinds.contains(r.kind) || (r.kind == 'custom' && r.customDay == null)) {
        var first = at(now, r);
        if (!first.isAfter(now)) first = at(addDays(dayOf(now), 1), r);
        out.add(PlannedNotification(id: stableId('${r.id}|daily'), reminderId: r.id, fireAt: first, kind: r.kind, repeatDaily: true));
        continue;
      }
      if (r.kind == 'custom' && r.customDay != null) {
        final t = at(r.customDay!, r);
        if (t.isAfter(now)) out.add(PlannedNotification(id: stableId('${r.id}|${dayKey(t)}'), reminderId: r.id, fireAt: t, kind: r.kind));
        continue;
      }
      if (!forecast.hasPrediction && r.kind != 'period_end_checkin') continue;
      if (periodKinds.contains(r.kind)) {
        final offset = r.kind == 'period_start' ? 0 : (r.offsetDays ?? 2);
        for (final w in forecast.upcoming.take(3)) {
          // With only a broad window we anchor on its first day: better early than late.
          final anchor = w.likely ?? w.earliest;
          final t = at(addDays(anchor, -offset), r);
          if (t.isAfter(now)) {
            out.add(PlannedNotification(id: stableId('${r.id}|${dayKey(anchor)}'), reminderId: r.id, fireAt: t, kind: r.kind, daysBefore: offset));
          }
        }
      } else if (r.kind == 'period_end_checkin' && openPeriodStart != null) {
        final t = at(addDays(openPeriodStart, forecast.periodLength), r);
        if (t.isAfter(now)) out.add(PlannedNotification(id: stableId('${r.id}|${dayKey(openPeriodStart)}'), reminderId: r.id, fireAt: t, kind: r.kind));
      } else if (r.kind == 'fertile' && fertility && forecast.fertileStart != null) {
        final t = at(addDays(forecast.fertileStart!, -(r.offsetDays ?? 0)), r);
        if (t.isAfter(now)) out.add(PlannedNotification(id: stableId('${r.id}|${dayKey(forecast.fertileStart!)}'), reminderId: r.id, fireAt: t, kind: r.kind));
      }
    }
    out.sort((a, b) => a.fireAt.compareTo(b.fireAt));
    // Remove accidental duplicates (same id) and keep within OS limits.
    final seen = <int>{};
    return out.where((p) => seen.add(p.id)).take(maxScheduled).toList();
  }
}
