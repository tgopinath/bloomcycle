import 'package:bloomcycle/core/speech/intent_parser.dart';
import 'package:bloomcycle/shared/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime.utc(2026, 12, 22);
  VoiceIntent p(String s) => IntentParser.parse(s, today: today);

  group('English', () {
    test('period started today / yesterday', () {
      expect(p('My period started today').type, IntentType.periodStarted);
      expect(p('My period started today').day, DateTime.utc(2026, 12, 22));
      expect(p('My period started yesterday.').day, DateTime.utc(2026, 12, 21));
      expect(p('I got my period 3 days ago').day, DateTime.utc(2026, 12, 19));
    });
    test('period ended', () => expect(p('My period ended today').type, IntentType.periodEnded));
    test('questions', () {
      expect(p('When is my next period?').type, IntentType.nextPeriod);
      expect(p('How many days are left?').type, IntentType.daysLeft);
    });
    test('symptoms and moods', () {
      expect(p('I have cramps').key, 'cramps');
      expect(p('I have a headache').key, 'headache');
      expect(p('I feel tired today').type, IntentType.logMood);
      expect(p('I feel tired today').key, 'tired');
      expect(p('My flow is heavy').flow, FlowLevel.heavy);
      expect(p('very heavy flow today').flow, FlowLevel.veryHeavy);
    });
    test('reminders', () {
      final a = p('Remind me three days before my period');
      expect(a.type, IntentType.setReminder);
      expect(a.offsetDays, 3);
      expect(a.hour, isNull);
      final b = p('Remind me at seven in the morning');
      expect((b.hour, b.minute), (7, 0));
      final c = p('remind me 2 days before at 8:30 pm');
      expect((c.offsetDays, c.hour, c.minute), (2, 20, 30));
      expect(p('Remind me two days before.').offsetDays, 2);
      expect(p('Change my reminder sound').type, IntentType.changeSound);
    });
    test('bare time answers a follow-up', () {
      final t = p('Seven in the morning.');
      expect(t.type, IntentType.provideTime);
      expect((t.hour, t.minute), (7, 0));
      expect(p('7 pm').hour, 19);
    });
    test('navigation and control', () {
      expect(p('Show my calendar').key, 'calendar');
      expect(p('Open settings').key, 'settings');
      expect(p('Read my monthly report').type, IntentType.readReport);
      expect(p('Enable private mode').type, IntentType.privateModeOn);
      expect(p('Go back').type, IntentType.back);
      expect(p('Scroll down').type, IntentType.scrollDown);
      expect(p('Scroll up').type, IntentType.scrollUp);
      expect(p('Save').type, IntentType.save);
      expect(p('Cancel').type, IntentType.cancel);
      expect(p('Undo').type, IntentType.undo);
      expect(p('Stop speaking').type, IntentType.stopSpeaking);
      expect(p('yes').type, IntentType.yes);
      expect(p('blah blah').type, IntentType.unknown);
    });
  });

  group('Tamil', () {
    test('commands from the spec', () {
      expect(p('எனக்கு இன்று மாதவிடாய் தொடங்கியது.').type, IntentType.periodStarted);
      expect(p('என்னுடைய அடுத்த மாதவிடாய் எப்போது?').type, IntentType.nextPeriod);
      expect(p('எனக்கு வயிற்று வலி இருக்கிறது.').key, 'cramps');
      final r = p('மூன்று நாட்களுக்கு முன்பு நினைவூட்டு.');
      expect((r.type, r.offsetDays), (IntentType.setReminder, 3));
      expect(p('காலண்டரை திற.').key, 'calendar');
      expect(p('நேற்று மாதவிடாய் தொடங்கியது').day, DateTime.utc(2026, 12, 21));
    });
  });

  group('Hindi', () {
    test('core commands', () {
      expect(p('मेरा पीरियड आज शुरू हुआ').type, IntentType.periodStarted);
      expect(p('मेरा अगला पीरियड कब है?').type, IntentType.nextPeriod);
      expect(p('मुझे सिरदर्द है').key, 'headache');
      expect(p('तीन दिन पहले याद दिलाना').offsetDays, 3);
      expect(p('सुबह सात बजे').hour, 7);
      expect(p('कैलेंडर खोलो').key, 'calendar');
    });
  });
}
