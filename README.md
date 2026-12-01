# Doctrip — patient app (Flutter)

A Flutter build of the **Doctrip mobile prototype** (`../Doctrip Prototype (1).html`): all 21 patient screens, from
onboarding to payment, with working navigation, validation, booking state and the hospital-side lifecycle.

## Run it

```bash
flutter pub get
flutter run                 # a connected Android/iOS device or emulator
flutter run -d chrome       # web; on wide windows the app sits in a phone-sized frame
flutter test                # unit tests + end-to-end journey tests
```

Requires Flutter 3.35+ (Dart 3.9). Verified on Flutter 3.35.5 and 3.47.4: analyzer clean, all tests pass, and web
and Android release builds succeed. iOS builds need a full Xcode install and CocoaPods.

```bash
flutter build apk --release --split-per-abi   # smaller per-architecture APKs in build/app/outputs/flutter-apk/
```

### Build switches

| Flag | Default | Effect |
| --- | --- | --- |
| `--dart-define=PHASE2=true` | `false` | Unlocks Compare Hospitals, Travel & Stay, Visa Assistance tiles and video consultation. |
| `--dart-define=GUEST=true` | `false` | Forces guest browsing. |
| `--dart-define=DEMO=false` | `true` | Hides demo helpers ("Simulate the hold expiring", "Show the failure state", OTP hint). |

## What works

- **Auth**: sign in, sign up with field validation and password strength, OTP (auto-submits at six digits, 30s resend),
  guest mode. The session survives app restarts.
- **Guest booking gate**: guests browse freely; at "Continue" on the slot picker they sign in and land back on
  Details with their doctor and slot kept.
- **Discovery**: global search across treatments, hospitals and doctors, with recent searches. Specialty and package
  browsing (with a loading skeleton), hospitals filtered by treatment, specialty, rating and accreditation, saved
  hospitals, and hospital detail tabs: overview, doctors, treatments, facilities with a "Get directions" link to maps,
  and reviews. Doctor profiles.
- **Booking (4 steps)**: department chips and sorting, slot rules (24-hour notice, each consultant's weekdays and
  times, auto-snap to the first open slot), patient details with validation, **real document upload**
  (PDF/JPG/PNG, 10 MB limit), review with price breakdown and confirmation.
- **After submitting**: live status timeline. The hospital reviews the request, then confirms a day. The slot is held
  for **4 hours** with a countdown, then you pay, retry a declined payment, suggest a new date, cancel, or get a refund
  after paying. The hold expires if not paid. Events also appear in Notifications.
- **Account**: My bookings (Upcoming / Completed / Cancelled), booking detail and receipt, support chat with quick
  replies, attachments and simulated replies, profile editing, logout and delete account.

## Mocked for now

There is no backend yet. Everything below is simulated on-device and is isolated so an API can replace it:

| Area | Where | Simulation |
| --- | --- | --- |
| Catalogue (treatments, hospitals, doctors) | `lib/data/catalog.dart` | Static seed data |
| Auth | `lib/state/session_controller.dart` | Any credentials / any 6 digits; profile stored in `shared_preferences` (never passwords) |
| Hospital review and confirmation, payments | `lib/state/bookings_controller.dart` | Timers (1.8s review, 4.2s confirm, 2.2s payment) |
| Support replies | `lib/state/app_controllers.dart` | Keyword-based canned replies after 1.6s |

Bookings, chat and notifications live in memory and reset on restart. Dates are relative to today (a 14-day booking
window), so the seeded bookings always look current.

## Changes from the prototype

The prototype hard-wires one hospital (Aster Medcity), one doctor profile and fixed May 2024 dates. To make the flows
work end to end:

- There are four hospitals with their own consultants. Hospital detail, doctor profile and booking all follow what you
  picked.
- Picking a treatment or specialty opens the hospitals that offer it, rather than jumping straight to Aster Medcity.
- Each booking has its own ID, timeline, hold and payment. New requests appear in My bookings.
- Internal spec notes in the prototype copy (SRS references) are rewritten as patient-facing text.
- Doctor and hospital photos were empty drop-in slots in the prototype, so they render as initials and gradient tiles.

## Project layout

```
lib/
  main.dart, app/          app shell, routes, navigation helpers, cross-screen flows
  core/                    design tokens (theme), formatting, config flags, Phosphor icon set
  data/                    models and seed catalogue
  state/                   ChangeNotifier controllers (session, draft, bookings, notifications, chat, saved)
  widgets/                 design-system components mirroring the prototype's .m-* classes
  screens/                 auth · home · discovery · booking · bookings · account
assets/                    Plus Jakarta Sans, Phosphor icon fonts, prototype photos
test/                      logic tests and end-to-end widget journeys
```

## Credits

Photos: Shixart1985 (CC BY 2.0), Musheer1999 (CC BY-SA 4.0), Richard Balikian MD (CC BY 4.0), Hilahalumit
(CC BY-SA 4.0), Rhoda Baer / NCI (public domain), via Wikimedia Commons. Icons: Phosphor Icons (MIT).
Font: Plus Jakarta Sans (OFL).
# backend
