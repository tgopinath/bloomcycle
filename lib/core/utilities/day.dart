/// Calendar-day helpers. A period day is a local calendar date, not an instant,
/// so we keep days as UTC-midnight DateTimes: arithmetic never crosses DST.
DateTime dayOf(DateTime d) => DateTime.utc(d.year, d.month, d.day);

DateTime today() => dayOf(DateTime.now());

int daysBetween(DateTime a, DateTime b) => dayOf(b).difference(dayOf(a)).inDays;

DateTime addDays(DateTime d, int n) => DateTime.utc(d.year, d.month, d.day + n);

String dayKey(DateTime d) {
  final x = dayOf(d);
  return '${x.year.toString().padLeft(4, '0')}-${x.month.toString().padLeft(2, '0')}-${x.day.toString().padLeft(2, '0')}';
}

DateTime parseDayKey(String s) {
  final p = s.split('-').map(int.parse).toList();
  return DateTime.utc(p[0], p[1], p[2]);
}

bool sameDay(DateTime a, DateTime b) => dayOf(a) == dayOf(b);
