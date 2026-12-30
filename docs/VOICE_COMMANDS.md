# Voice command registry

Parser: `lib/core/speech/intent_parser.dart` (rule-based, offline). Tests: `test/unit/intent_parser_test.dart`.
English, Tamil and Hindi phrases are matched in the same pass, so mixed speech ("period start ஆச்சு") still works.

| Intent | English examples | Tamil | Hindi | Confirmation |
|---|---|---|---|---|
| periodStarted | My period started today / yesterday / 3 days ago | எனக்கு இன்று மாதவிடாய் தொடங்கியது | मेरा पीरियड आज शुरू हुआ | Asks "Log period: Dec 15?" when more than 1 day ago; undo always offered |
| periodEnded | My period ended today | மாதவிடாய் முடிந்தது | पीरियड खत्म हो गया | Undo |
| nextPeriod | When is my next period? | என்னுடைய அடுத்த மாதவிடாய் எப்போது? | मेरा अगला पीरियड कब है? | — |
| daysLeft | How many days are left? | எத்தனை நாள்? | कितने दिन बचे हैं? | — |
| logSymptom | I have cramps / a headache / back pain | எனக்கு வயிற்று வலி இருக்கிறது | मुझे सिरदर्द है | Undo |
| logMood | I feel tired / happy / stressed | சோர்வா இருக்கு | मैं थकी हूँ | Undo |
| logFlow | My flow is heavy / light / very heavy | அதிக ரத்தப்போக்கு | फ्लो ज़्यादा है | Undo |
| logSpotting | I have spotting | ஸ்பாட்டிங் | स्पॉटिंग | Undo |
| setReminder | Remind me three days before · at seven in the morning | மூன்று நாட்களுக்கு முன்பு நினைவூட்டு | तीन दिन पहले याद दिलाना | Asks for missing days or time (multi-turn) |
| provideTime | Seven in the morning / 8:30 pm | காலை ஏழு மணி | सुबह सात बजे | Fills the pending slot |
| changeSound | Change my reminder sound | — | — | Opens sound picker |
| navigate | Show my calendar · Open settings · Open insights | காலண்டரை திற | कैलेंडर खोलो | — |
| readReport | Read my monthly report | அறிக்கை | रिपोर्ट | Spoken only with consent |
| privateModeOn | Enable private mode | தனிப்பட்ட | प्राइवेट मोड | Turning privacy ON needs none; turning it OFF is touch-only with a consent dialog |
| back / scrollDown / scrollUp | Go back · Scroll down · Scroll up | பின்னால் · கீழே · மேலே | पीछे · नीचे · ऊपर | — |
| save / cancel / undo | Save · Cancel · Undo | சேமி · ரத்து | सेव · रद्द | — |
| stopSpeaking / repeat / help | Stop speaking · Repeat · What can I say? | நிறுத்து · மீண்டும் சொல் · உதவி | चुप · दोबारा · मदद | — |

Never available by voice: deleting records, sharing/exporting, turning off privacy protections, changing the lock.

Spoken replies that mention the cycle are only read aloud after the user consents ("Speak cycle details out loud");
otherwise BloomCycle says "I've shown it on screen." and the text appears in the sheet.
