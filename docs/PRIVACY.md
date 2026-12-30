# BloomCycle — Privacy design & threat model

## Data inventory
| Data | Where | Leaves the phone? |
|---|---|---|
| Period dates, flow, symptoms, moods, lifestyle, notes | Encrypted SQLite on device | Only in an export/backup the user creates and shares |
| Preferences | Same database | No |
| DB key, PIN hash | Keychain / Android Keystore | No |
| Voice audio | OS speech recogniser, in memory | On-device when available; otherwise the OS provider (Apple / Google) processes it — the app says which |
| Voice transcripts | Memory only | No, never stored |

No account, no analytics, no crash reporter, no ads, no third-party SDK that sends data.

## Threats and mitigations
| Threat | Mitigation |
|---|---|
| Someone glances at the lock screen | Discreet text by default ("A little reminder for you."), Android `visibility: private`, explicit text only after opt-in |
| Someone hears a spoken reply | Spoken menstrual info needs explicit consent; default spoken reminder is "Hi, you have a BloomCycle reminder." |
| Someone opens the unlocked phone | Optional biometric / PIN lock with timeout; recent-apps preview hidden (Android FLAG_SECURE, iOS privacy cover) |
| Phone stolen / file copied | SQLCipher AES-256 with a Keystore/Keychain-held key; no plaintext cache |
| Backup file intercepted | Encrypted backups: AES-GCM 256 with a PBKDF2 (210k rounds) key from the user's passphrase |
| Accidental sharing | Every export shows exactly what's included and asks for confirmation; only the OS share sheet is used |
| Teen data shared with others | No sharing features in MVP; partner sharing (future) is opt-in per category and revocable |
| Legal requests to a vendor | BanianTree holds no copy of anyone's data |
| Platform backups | Android `allowBackup=false`; DB excluded from iCloud backup |

## Consent records
Spoken health info, explicit notifications, fertility view and each export are written to `consent_records`
(what, yes/no, when) so the user can review and withdraw them in Privacy & security.

## Regulations
Designed with GDPR (data minimisation, export, erasure) and India's DPDP Act (consent, purpose limitation,
children's data — no tracking or targeted advertising) in mind. **Not a legal compliance claim**: a qualified
review is required before publishing, including age-related rules in each store region.
