# BloomCycle

*Bloom at your own rhythm.* — a voice-first, privacy-first period tracker by **BanianTree**, built with Flutter for Android and iOS.

- Log a period in two taps (**Log period → Save**) or one sentence ("My period started today").
- Honest, offline predictions from your own history: median cycle, wider ranges when cycles vary, **no built-in 28-day default**.
- Discreet reminders by default, 11 original sounds, spoken reminders, quiet hours, snooze, history and a reminder check-up.
- Encrypted on-device database, optional biometric/PIN lock, no account, no ads, no analytics, **no INTERNET permission on Android**.
- English, Tamil and Hindi (Tamil/Hindi awaiting professional review).

## Docs
| | |
|---|---|
| Product requirements & navigation | [docs/PRODUCT.md](docs/PRODUCT.md) |
| Design system (from the two reference shots) | [docs/DESIGN.md](docs/DESIGN.md) |
| Architecture, DB schema, prediction, voice, notifications | [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) |
| Voice command registry | [docs/VOICE_COMMANDS.md](docs/VOICE_COMMANDS.md) |
| Privacy design & threat model | [docs/PRIVACY.md](docs/PRIVACY.md) |
| Milestones & what's left before release | [docs/MILESTONES.md](docs/MILESTONES.md) |
| Store listing, declarations, checklist | [docs/store/](docs/store/) |

## Setup
Requirements: Flutter stable (3.50+), Xcode 16+ for iOS, Android SDK 37 + JDK 17+ for Android.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # Drift database code
flutter gen-l10n                                           # EN / TA / HI strings
```

## Run & build
```bash
flutter run                      # on a connected device
flutter build apk --release      # Android (configure signing first, see below)
flutter build ios --release      # iOS (needs a signing team)
```
Android release signing: the template still signs release builds with the debug key. Before Play upload, create an
upload keystore and add a `signingConfigs.release` block that reads it from Gradle properties or environment variables;
never commit the keystore.

## Tests
```bash
flutter test                                                       # unit + widget tests
flutter test test/screenshots --update-goldens --tags screenshots --run-skipped   # renders screens to PNG
```
Unit tests cover the prediction engine (regular, irregular, very short/long, missed logs, leap year, year end, paused,
fertile opt-in), the voice parser (EN/TA/HI), reminder planning (offsets, quiet hours, duplicates, daily repeats),
the database (cycles, day logs, export/import) and encrypted backups. Widget tests cover the Today screen, 200% text,
high contrast and tap-target/label guidelines.

## Regenerating assets
```bash
python3 tool/make_sounds.py   # 11 original reminder sounds (synthesised, no samples)
python3 tool/make_icons.py    # app icon, adaptive icon, iOS icons, feature graphic
```

## Structure
```
lib/app            app root, router, bottom-nav shell, state & actions
lib/core           cycle engine, database, notifications, speech, security, theme, localization
lib/features/*     onboarding, dashboard, calendar, period_tracking, symptoms, insights, reminders,
                   voice_assistant, privacy, reports, settings, wellness
lib/shared         components (ring, week strip, chips, bubbles, cards, mic) and models
```
