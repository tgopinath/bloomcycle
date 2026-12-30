# Publishing checklist

- [ ] Medical review of Learn articles, care notes and the medical disclaimer
- [ ] Professional review of Tamil and Hindi health wording
- [ ] Legal review: privacy policy, terms, medical disclaimer (in-app drafts in `lib/features/settings/presentation/legal_screen.dart`)
- [ ] Upload keystore created and stored privately; release signing config added
- [ ] Physical devices: low-end Android, Pixel/Samsung, iPhone — reminders (sound/voice/vibration/silent), reboot, time-zone change, Focus/silent mode, snooze from lock screen
- [ ] TalkBack + VoiceOver pass; 200% text pass; keyboard/switch access pass
- [ ] Usability sessions with consenting users on fictional data
- [ ] Screenshots (phone + tablet) from a real device in EN/TA/HI; feature graphic is `docs/store/feature_graphic_1024x500.png`
- [ ] Play: Data safety, Health declaration, content rating, target audience, exact-alarm declaration
- [ ] App Store: App Privacy, age rating, review notes
- [ ] Billing: not built yet — add Play Billing / StoreKit with restore before offering Premium
- [ ] Security review (DB key handling, backup crypto, FLAG_SECURE, notification visibility)
