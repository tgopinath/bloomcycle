# Store declarations (drafts — verify against current policies before submitting)

## Google Play — Data safety
- Data collected: **None** (all data is processed on device; the app has no INTERNET permission).
- Data shared: **None**.
- Encryption in transit: not applicable (no transmission). Data deletion: in-app "Delete all my data".
- Note: if speech recognition uses Google's online service on a device, that is processed by the OS provider, not by BloomCycle; state this in the privacy policy.

## Google Play — Health apps declaration
- Category: Period tracking / menstrual health. Not a medical device. No clinical claims.
- Target audience: 13+ (review Families policy before including under-13s; currently **not** targeting children).

## Google Play — Permissions
| Permission | Why |
|---|---|
| RECORD_AUDIO | Voice commands, only while the mic is tapped |
| POST_NOTIFICATIONS | Reminders the user creates |
| SCHEDULE_EXACT_ALARM | Optional exact timing for user-created reminders (user grants in Settings). Check Play's exact-alarm policy; if not accepted, remove and rely on inexact alarms. |
| RECEIVE_BOOT_COMPLETED | Restore reminders after restart |
| USE_BIOMETRIC | Optional app lock |

## Apple — App Privacy
- Data Not Collected.
- Usage descriptions: microphone, speech recognition, Face ID (see ios/Runner/Info.plist).
- Encryption: uses standard encryption only (ITSAppUsesNonExemptEncryption = false).

## Reviewer instructions
No login needed. On first launch, complete the 6-step welcome (any answers). To see predictions quickly: Calendar → tap a
day ~30 and ~60 days ago → "Period started this day". Voice: tap the mic and say "When is my next period?" or use
"Type instead". Reminder check-up: Settings → Reminder check-up → Send a test reminder.

## Closed testing
1. Upload an AAB signed with the upload key to Internal testing. 2. Add testers by email list. 3. Ask testers to use
fictional data only and to test: reminders after reboot, voice in their language, 200% text, TalkBack/VoiceOver.
