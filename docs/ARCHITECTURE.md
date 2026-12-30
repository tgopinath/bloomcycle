# BloomCycle — Technical architecture

## Stack
Flutter 3.50 (stable) · Dart 3.14 · Riverpod 3 (state) · GoRouter (navigation) · Drift on SQLite3MultipleCiphers (encrypted SQLite, via the `sqlite3` build hook) ·
flutter_secure_storage (DB key, PIN hash) · local_auth (biometrics) · speech_to_text (native STT) ·
flutter_tts (native TTS) · flutter_local_notifications + timezone (offline reminders) · audioplayers (sound preview) ·
pdf + share_plus (reports) · cryptography (AES-GCM backups) · quick_actions (home-screen shortcuts). Billing is not added yet.
No analytics SDK, no crash-reporting SDK, no ad SDK, no network calls in the essential path.

## Layering (feature-first clean architecture)
```
lib/
  app/            app.dart (MaterialApp.router), router.dart, shell (bottom nav + mic)
  core/
    database/     Drift tables, DAOs, migrations, key management
    cycle/        prediction engine (pure Dart, no Flutter imports)
    speech/       SpeechService (STT), VoiceOutput (TTS), intent parser, command registry
    notifications/ReminderScheduler, channels, boot restore, quiet hours
    security/     AppLock (biometric/PIN), secure-window channel
    theme/        tokens, themes, typography
    localization/ ARB files (en, ta, hi) + generated delegates
    accessibility/ reduced motion, handedness, semantics helpers
    utilities/    dates, ids
  features/<feature>/  presentation (screens, sheets) · application (controllers/providers)
  shared/components/   reusable widgets (see DESIGN.md)
```
Cycles shorter than 21 or longer than 45 days are still predicted from the person's own history; Insights adds a gentle
"if this keeps happening, it's worth mentioning to a doctor" note, never an alarm.

Rule: `core/cycle` and `core/speech/intent_*` are pure Dart and unit-tested; widgets never touch Drift directly —
they read providers from `features/*/application`.

## Database schema (Drift, schemaVersion 1)
All ids are UUID v4 strings. Calendar days are stored as `yyyy-MM-dd` text (a period day is a local calendar date,
not an instant — this keeps records stable across time-zone changes). Instants (createdAt, firedAt) are UTC ISO-8601
plus the IANA zone name they were created in.

| Table | Key columns |
|---|---|
| `user_preferences` | singleton key/value: onboarding, estimates, theme, language, fertility opt-in, predictions paused + reason |
| `period_records` | id, start_day, end_day?, source (manual/voice), created_at, updated_at |
| `cycle_records` | derived cache: id, start_day, length_days, period_days (rebuilt in the same transaction as any period edit) |
| `cycle_predictions` | id, generated_at, start_day, earliest_day, latest_day, confidence, is_next |
| `daily_logs` | day (PK), flow?, spotting, note? |
| `symptom_entries` | id, day, symptom_key, severity?, custom_label? |
| `mood_entries` | id, day, mood_key |
| `lifestyle_entries` | id, day, kind (sleep/water/exercise/energy/appetite/cravings), value |
| `personal_notes` | id, day, body (kept out of exports unless selected) |
| `reminders` | id, kind, offset_days?, hour, minute, custom_day?, delivery, sound_key, enabled, label? |
| `reminder_history` | id, reminder_id, scheduled_for, action (delivered/opened/snoozed/dismissed), at |
| `voice_preferences` | singleton: enabled, rate, voice_name, speak_sensitive (consent flag) |
| `privacy_preferences` | singleton: explicit_notifications, lock_mode (none/biometric/pin), lock_timeout_s, hide_previews |
| `accessibility_preferences` | singleton: reduce_motion, handedness, high_contrast, text_scale_boost |
| `subscription_entitlements` | product_id, active, source, verified_at |
| `consent_records` | id, kind (spoken_health_info, explicit_notifications, share_export, fertility_view), granted, at |
| `backup_metadata` | id, created_at, kind (json/encrypted), record_count |

Deleting a period deletes its derived cycle rows, regenerates predictions and reschedules reminders in one
transaction. "Delete everything" drops the database file, the key, the PIN and every pending notification.

Encryption: a random 256-bit key is generated on first launch and kept in Keychain / Android Keystore via
flutter_secure_storage; Drift opens the database through SQLite3MultipleCiphers (`PRAGMA hexkey`, default ChaCha20-Poly1305 cipher).
The three preference entities (Voice/Privacy/Accessibility) are stored as namespaced keys (`voice.*`, `privacy.*`, `a11y.*`)
in `preferences`; `custom_symptoms` and `scheduled_notifications` are two extra tables.

## Cycle prediction engine (`core/cycle/prediction_engine.dart`)
Inputs: recorded periods (start, end), user estimates (cycle, period length — either may be "not sure"), today,
paused flag, fertility opt-in.
1. Cycle lengths = gaps between consecutive recorded starts; gaps < 15 or > 90 days are ignored for the average
   (likely a missed log) but still shown in history.
2. Use the last 6 valid cycles. Centre = **median**; spread = max(|recent − median|) clipped to 1–10 days.
3. Everyone's rhythm is different, so there is **no built-in 28-day default**:
   - user gave a cycle estimate, no history yet → that estimate ± 4 days, marked "learning";
   - user chose "I'm not sure" and nothing is logged → no single date at all: a broad window of 21–38 days after the
     last start ("Somewhere between Jan 12 and Jan 29 — we're still learning your rhythm");
   - one recorded cycle → that length ± 5 days.
4. Range half-width: ≥ 4 valid regular cycles → max(1, spread/2); 2–3 → max(2, spread); 0–1 → 4–5;
   irregular (max − min ≥ 8) → spread + 2. Bigger uncertainty = bigger range, never false precision.
5. Period length = median of recorded durations, else estimate, else 5.
6. Next start = last start + centre. If today is past the latest day of the range, status = "late" (the app says
   "Your period may be a little late" and never rolls the date forward silently).
7. Optional phases (day 1…n), ovulation estimate = next start − 14, fertile window = ovulation −5…+1, only when the
   user turned fertility estimates on, always labelled "estimate — not for contraception".
8. Paused → no predictions, no prediction-based reminders.

## Voice architecture
```
Mic tap → SpeechService.listen(locale) ─ partial results → live transcript
        → final text → IntentParser.parse(text, locale, context) → VoiceIntent
        → VoiceController.execute(intent) → state change + VoiceReply(text, sensitive?)
        → VoiceOutput.speak(reply) (skips sensitive replies unless consented; screen text always shown)
```
- STT: platform recognisers through `speech_to_text`; `onDevice: true` is requested where supported, so audio
  stays on the phone on iOS 13+ / Android 13+ with offline packs. The app tells the user which mode is in use.
  No audio or transcript is stored.
- IntentParser: rule-based, per-language phrase tables (`intent_lexicon.dart`) + number/time/relative-date parsing.
  Deterministic and testable; no cloud NLU.
- Dialogue state: a pending slot (e.g. reminder needs a time) is kept for one follow-up turn.
- Safety: delete / share / turn-off-privacy intents always end in an on-screen confirmation.
- Shortcuts: Android static shortcuts and iOS quick actions ("Log period", "Ask BloomCycle"). Siri App Intents
  and Google Assistant App Actions are listed as follow-ups (need native intent definitions and store review).

## Notification architecture
- One Android channel per sound (`bc_<sound>`), plus `bc_vibrate` and `bc_silent`; channel sound comes from
  `res/raw`. iOS uses the bundled `.caf` sound name.
- `ReminderScheduler.rescheduleAll()` runs after every period/reminder/prefs change, on app resume and when the
  time zone changes. It cancels BloomCycle's pending notifications and schedules the next occurrences with
  deterministic ids (hash of reminder id + date), so it never duplicates. Total kept ≤ 48 (iOS cap is 64).
- Android: `inexactAllowWhileIdle` by default; exact timing only if the user grants "Alarms & reminders".
  `ScheduledNotificationBootReceiver` restores schedules after reboot. POST_NOTIFICATIONS is asked when the user
  first saves a reminder, not at launch.
- Quiet hours move a reminder to the end of the quiet window.
- Snooze (1 h) / Dismiss are notification actions handled in a background isolate.
- Spoken reminders: the OS can't run TTS for a closed app. The notification plays a chime; tapping it opens the
  app and speaks the reminder (discreet text unless spoken health info is consented).
- History: each scheduled fire time that passes is recorded on next launch as "delivered"; taps/snoozes are
  recorded as they happen.
