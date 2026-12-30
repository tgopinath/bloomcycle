# BloomCycle design system

Direction: a soft lilac-to-white canvas, deep-navy type, one pink cycle ring, coral only where it means
"period", lavender as the everyday accent (selected chips, active tab), mint and lilac feature tiles.
Built from two reference shots the product owner shared — adapted, not copied:
- Ref A: week strip with a dark "today" pill, big cycle ring, round stat bubbles, pastel cards in a sideways scroll.
- Ref B: lavender tint, emoji chips grouped in white cards, hatched pill bars for past periods with a solid
  bar for the current one, mint/lilac tiles with a faint flower, a raised centre button in the bottom nav
  (BloomCycle's is the microphone).

## Colour tokens (Cherry Blossom, light)
| Token | Hex | Use | Contrast on surface |
|---|---|---|---|
| `ink` | `#1E2A45` | Headlines, primary text, today pill | 14.6 : 1 |
| `inkSoft` | `#5E6880` | Secondary text | 5.9 : 1 |
| `period` | `#C8414D` | Period text/buttons, recorded days | 5.2 : 1 |
| `periodBright` | `#EE6B73` | Ring arc, decorative only | — |
| `ringTrack` | `#FFE3E8` | Ring track, predicted fill | — |
| `bloom` | `#9C4A72` | Brand wordmark (spec #B85C83 darkened for 4.5:1 text) | 6.5 : 1 |
| `accent` | `#8A3FBF` | Active tab, links, selected outlines | 6.4 : 1 |
| `accentSoft` | `#F0DDFB` | Selected chip fill, current-period bar | — |
| `lilacWash` | `#F8EEFC` | Page gradient top | — |
| `mint` | `#CDEBDF` | "Next cycle" tile | — |
| `lavender` | `#EEE8FB` | Fertile estimate, calm cards | — |
| `peach` | `#FFF1DC` | Wellness cards | — |
| `sky` | `#E4F5FB` | Hydration | — |
| `sage` | `#E1F0E4` | Success surfaces; text `#2F6B4C` (5.9 : 1) | — |
| `background` | `#FFF8F9` | Page | — |
| `surface` | `#FFFFFF` | Cards, sheets | — |
| `error` | `#B3313F` | Errors | 5.6 : 1 |

Spec colours were checked against WCAG 2.2 AA. Changes: primary `#B85C83` (4.3:1 on white) → `#9C4A72`;
secondary text `#746873` kept as `inkSoft` variant only on white. Success `#397A59` kept (5.1:1).

Other themes share the same token names: Lavender Dream, Peach Bloom, Mint Garden, Ocean Breeze,
Minimal Cream, Midnight Bloom (dark), plus system Dark and High Contrast (pure `#000`/`#FFF`,
2px outlines, no tinted surfaces).

## Indicators never rely on colour
- Recorded period day: filled circle **+ drop glyph**.
- Predicted day / estimated bar: dashed outline + diagonal hatching (Ref B pattern).
- Spotting: small hollow dot. Symptoms: small filled dot. Reminder: bell.
- Fertile estimate: lavender fill + small leaf glyph.

## Type
Nunito (SIL OFL, bundled — no network font loading). Scale: 32/24/20/17/15/13, weights 800/700/600.
All sizes are `sp` and follow system text scaling; layouts wrap instead of truncating.

## Shape, space, motion
Radius 24 (cards), 32 (sheets), pill (buttons, chips). Spacing 4-pt grid, page padding 20.
Touch targets ≥ 48 dp. Shadows: one soft level (`0 8 24 rgba(30,42,69,.06)`).
Motion 200–400 ms ease-out; bloom on log, ripple on mic, ring sweep on load.
Reduced motion (system or in-app) → all of these become instant.

## Components (lib/shared/components)
`BloomButton` (primary/secondary/text) · `BloomIconButton` · `BloomCard` · `CycleRing` · `WeekStrip` ·
`CalendarCell` · `BloomChip` (symptom/mood, with severity) · `StatBubble` · `InfoCard` · `ReminderCard` ·
`VoiceButton` + `ListeningFlower` · `BloomSheet` · `BloomDialog` (confirm/destructive) · `BloomSwitchTile` ·
`EmptyState` · `toast()` · `BarList` (accessible chart) · `NotificationPreview`.
