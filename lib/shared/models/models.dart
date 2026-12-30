import '../../core/cycle/prediction_engine.dart';
import '../../core/utilities/day.dart';

enum FlowLevel { light, medium, heavy, veryHeavy }

FlowLevel? flowFromKey(String? k) => switch (k) {
      'light' => FlowLevel.light,
      'medium' => FlowLevel.medium,
      'heavy' => FlowLevel.heavy,
      'very_heavy' => FlowLevel.veryHeavy,
      _ => null,
    };

String flowKey(FlowLevel f) => switch (f) {
      FlowLevel.light => 'light',
      FlowLevel.medium => 'medium',
      FlowLevel.heavy => 'heavy',
      FlowLevel.veryHeavy => 'very_heavy',
    };

class Period {
  const Period({required this.id, required this.start, this.end, this.source = 'manual'});
  final String id;
  final DateTime start;
  final DateTime? end;
  final String source;
  bool get isOpen => end == null;
  bool contains(DateTime d) {
    final x = dayOf(d);
    if (x.isBefore(start)) return false;
    if (end == null) return daysBetween(start, x) < 10; // open period: show up to 10 days
    return !x.isAfter(end!);
  }

  PeriodSpan get span => PeriodSpan(start, end);
}

class DayEntry {
  DayEntry({
    required this.day,
    this.flow,
    this.spotting = false,
    Set<String>? moods,
    Map<String, int?>? symptoms,
    Map<String, double>? lifestyle,
    this.note,
  })  : moods = moods ?? {},
        symptoms = symptoms ?? {},
        lifestyle = lifestyle ?? {};

  final DateTime day;
  FlowLevel? flow;
  bool spotting;
  final Set<String> moods;

  /// symptom key -> severity (1–3) or null.
  final Map<String, int?> symptoms;

  /// sleep (hours), water (glasses), exercise (minutes), energy (1–3), appetite (1–3), cravings (0/1)
  final Map<String, double> lifestyle;
  String? note;

  bool get isEmpty =>
      flow == null && !spotting && moods.isEmpty && symptoms.isEmpty && lifestyle.isEmpty && (note == null || note!.trim().isEmpty);

  DayEntry copy() => DayEntry(
        day: day,
        flow: flow,
        spotting: spotting,
        moods: {...moods},
        symptoms: {...symptoms},
        lifestyle: {...lifestyle},
        note: note,
      );
}

class Catalog {
  static const moods = ['happy', 'calm', 'energetic', 'emotional', 'sad', 'irritated', 'stressed', 'tired'];
  static const moodEmoji = {
    'happy': '😊',
    'calm': '😌',
    'energetic': '⚡',
    'emotional': '🥹',
    'sad': '😢',
    'irritated': '😤',
    'stressed': '😣',
    'tired': '😴',
  };
  static const symptoms = ['cramps', 'headache', 'back_pain', 'bloating', 'acne', 'fatigue', 'nausea', 'breast_tenderness', 'dizziness'];
  static const symptomEmoji = {
    'cramps': '🌀',
    'headache': '🤕',
    'back_pain': '🦴',
    'bloating': '🎈',
    'acne': '🔴',
    'fatigue': '🪫',
    'nausea': '🤢',
    'breast_tenderness': '💗',
    'dizziness': '💫',
  };
  static const flowEmoji = {
    FlowLevel.light: '💧',
    FlowLevel.medium: '💧💧',
    FlowLevel.heavy: '💧💧💧',
    FlowLevel.veryHeavy: '🌊',
  };
}
