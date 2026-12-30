<<<<<<< HEAD
# SehatSahulat

SehatSahulat is a bilingual OPD guidance UI: **right hospital, right queue,
first time**. It converts the supplied `sehatsahulat_design.html` into a
responsive Flutter experience for onboarding, sign-in, hospital guidance,
emergency navigation, OPD results, bilingual slips, and the hospital directory.

## Feature-Based Clean Architecture

```text
lib/
├── app/
│   ├── app.dart
│   └── injection_container.dart
├── core/
│   ├── constants/
│   ├── enums/
│   ├── router/
│   ├── theme/
│   └── widgets/
└── features/
    ├── onboarding/
    ├── auth/
    ├── shell/
    └── guidance/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        ├── data/
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        └── presentation/
            ├── providers/
            ├── screens/
            └── widgets/
```

The guidance feature uses pure-Dart entities, repository contracts, and use
cases. Provider manages presentation state, GetIt provides dependencies, and
GoRouter owns navigation. The demo repository supplies only static in-memory
data.

## Run the App

```shell
flutter pub get
flutter run -d chrome
# or
flutter run -d <device>
```

The app begins with the splash and onboarding flow. Use **Continue as guest**
to enter the main shell without authentication.

## Demo Cases

- **Case A · Chest Clinic Slip:** demonstrates a successful Pulmonology result,
  94% match information, bilingual OPD slip navigation, and static hospital
  route guidance.
- **Case B · Chest Pain Voice:** demonstrates the red-flag emergency screen,
  Rescue 1122 information, nearest-ER action, and the fixed demo snackbar.
- **Case C · Unreadable Slip:** demonstrates the low-confidence 42% state,
  manual department selection, and human help-desk review flow.

Language controls support English, Urdu, and Pashto presentation data;
the primary EN/UR toggle is preserved across the home screen.

## Validation

```shell
dart format lib test
flutter analyze
flutter test
```

## Demo Disclaimer

**UI prototype only — all data is static; no real backend, no real phone calls,
and no authentication.** Camera, microphone, maps, PDF/calendar export,
WhatsApp sharing, and AI answers are visual demo actions only. The app must not
be used as a diagnosis or real emergency triage system.
=======
# sehatapp
SehatApp - Healthcare Flutter Application
>>>>>>> 294463538bcf16a48ed45f9fdb6daac66b7d1d04
