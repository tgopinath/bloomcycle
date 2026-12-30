# BloomCycle — Product requirements (MVP)

*Bloom at your own rhythm.* Published by BanianTree.

## Who it is for
Teens, young adults and adult women — including people who have never tracked a period.
No account, no email, no date of birth. Works fully offline.

## Product principles (ranked)
1. **Simple on the surface.** Open → understand → log → leave, in seconds.
2. **Private by default.** Data stays on the phone, encrypted. Notifications are discreet unless the user opts in.
3. **Voice-first, never voice-only.** Every voice action has a touch equivalent.
4. **Honest estimates.** Predictions are always labelled as estimates, with a range and a plain-language confidence note.
5. **Kind language.** No streaks, no guilt, no diagnosis, no assumptions about sexual activity.

## MVP scope (shipped in this build)
| Area | What ships |
|---|---|
| Onboarding | 6 screens: welcome, last period date, period length (or "not sure"), cycle length (or "not sure"), reminder style, ready. All skippable except welcome. |
| Today | Greeting + date, week strip, cycle ring (phase, day N, next estimate, range), **Log period** (1 tap opens sheet, 2nd tap saves), feelings chips, quick-stat bubbles (water / sleep / energy), next reminder, "Just ask BloomCycle" mic. |
| Period tracking | Start, end, edit, delete (with confirmation + undo), backdate, flow per day (light/medium/heavy/very heavy), spotting separate from flow. Predictions never become records automatically. |
| Prediction | Offline, median-based engine with variability ranges, confidence levels, pause switch, optional phases and fertile window (off by default). |
| Symptoms & mood | 8 moods, 9 physical symptoms + custom, severity, lifestyle (sleep, water, exercise, energy, appetite, cravings), private note. |
| Calendar | Month grid: recorded (solid), predicted (dashed outline), spotting (dot), symptoms (small dot), reminders (bell), fertile estimate (optional, lavender). Tap a day → summary sheet with edit. |
| Insights | Average cycle, average period, variability, recent cycles bar list, common symptoms, mood/energy patterns, 3/6/12-month ranges, "Listen" button, accessible text descriptions. |
| Voice | Tap-to-speak, live transcript, flower ripple, text fallback, TTS answers, repeat/stop, speed + voice selection, multi-turn reminder flow, EN/TA/HI command phrases. |
| Reminders | Upcoming period (7/5/3/2/1/0 days before), period-end check-in, daily log, hydration, medication, wellness, custom. Sound / voice / vibration / silent, 11 original sounds with preview, snooze, quiet hours, history, diagnostics, auto-reschedule on prediction change, time-zone aware. |
| Privacy | Discreet notifications by default, explicit consent for spoken menstrual info, biometric / PIN lock, lock timeout, hidden recent-app preview, export (PDF/CSV/JSON), encrypted backup + restore, full deletion. |
| Wellness | Short articles (first period, comfort, hydration, sleep, emotions, irregular periods, products, when to see a doctor). Marked "pending medical review". |
| Languages | English, Tamil, Hindi (Tamil/Hindi marked for professional review before release). |

## Deliberately not in the MVP
- Partner sharing (future, opt-in only — see `PRIVACY.md`).
- Cloud sync (premium, future).
- Paid plans: not built yet. Everything, including all 7 themes, is free in this build, so no button leads to a paywall that doesn't work. Billing (Play Billing / StoreKit, ₹99 / ₹599 / ₹1,499 experiments) is a Phase 5 task.
- PDF reports render in English; Tamil/Hindi PDFs need a bundled Indic font (CSV/JSON are fully Unicode).
- Wake-word / always-listening voice (never planned).

## Navigation
```
Splash → (first run) Onboarding ×6 → Today
Bottom nav: Today · Calendar · Insights · Settings      + floating mic (all tabs)
Today ── Log period sheet · Log feelings sheet · Voice sheet · Reminders
Calendar ── Day summary sheet → Edit period / Log feelings
Insights ── Cycle history → Edit period
Settings ── Reminders → Create reminder → Sound picker
         ── Notification history · Reminder diagnostics
         ── Voice settings · Appearance (theme, text, motion, handedness)
         ── Language · Privacy & security · Your data (export, backup, restore, delete)
         ── Cycle settings (pause predictions, fertile window, lengths)
         ── Learn (wellness) · Help · Privacy policy · Medical disclaimer · Terms
```
Sheets are used for logging and day details so the user never loses their place.

## Acceptance checks
- Log a period: Today → **Log period** → **Save** = 2 taps. Voice: "My period started today" = 1 command.
- Every screen readable at 200% text size; every action reachable without voice; no state shown by colour alone.
- No sensitive word on the lock screen unless the user turned explicit notifications on.
