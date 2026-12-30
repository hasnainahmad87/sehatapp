# SehatSahulat UI design and integration notes

## Implemented screens

- [x] Splash: SehatSahulat mark, bilingual wordmark, short loading indicator.
- [x] Onboarding: three slides for slips/symptoms, hospital guidance, and
  emergency/privacy; language selector and skip action.
- [x] Login: Pakistan country code, phone field, demo OTP navigation, guest path,
  and privacy note.
- [x] OTP: four digit entry fields, resend placeholder, change-number action.
- [x] Home:
  - [x] Privacy hero and LRH/KTH/HMC context.
  - [x] Referral slip / camera / gallery UI.
  - [x] Voice record / audio picker UI and free-text symptom field.
  - [x] Age, district, and hospital controls.
  - [x] Check action and all three design sample cases.
  - [x] Responsible AI notice and assistant prompt placeholder.
- [x] Emergency: red-flag sample screen, Rescue 1122 and nearest-ER actions,
  doctor checklist, and Urdu/Pashto notice.
- [x] OPD result: confidence, hospital and department, bilingual names, OPD
  time, gate, sample map, expandable explanation, low-confidence help-desk state.
- [x] OPD slip: sample patient/hospital/visit details, bilingual labels, bring
  list, and print/calendar/share placeholders.
- [x] Hospital directory: All/LRH/KTH/HMC filter, sample verification states,
  OPD hours, and safety notes.
- [x] Shared shell: language toggle, emergency shortcut, navigation disclaimer,
  and four-tab navigation.

## Architecture map

- `app/`
  - `app.dart`: Material 3 app theme, router, and language direction.
  - `injection_container.dart`: GetIt registrations.
- `core/`
  - `constants/`: app constants and current UI copy.
  - `enums/`: selected UI language.
  - `router/`: centralized route names and GoRouter setup.
  - `theme/`: centralized color palette and theme.
  - `widgets/`: reusable buttons, cards, language picker, headings, and status
    labels.
- `features/guidance/domain/`
  - `entities/`: hospital and guidance result objects.
  - `repositories/`: data access contract.
  - `usecases/`: hospital listing and demo red-flag/result selection.
- `features/guidance/data/`
  - `models/`: JSON-ready DTOs with entity conversion.
  - `datasources/`: in-memory `DemoGuidanceDataSource`.
  - `repositories/`: implementation of the domain contract.
- `features/guidance/presentation/`
  - `providers/`: screen state and sample-case selection.
  - `screens/`: home, emergency, route/result, slip, and directory.
- `features/auth/`, `features/onboarding/`, and `features/shell/`: their
  respective UI flows.

## Demo-only behavior

- [ ] Phone number and OTP do not authenticate or contact a service.
- [ ] Hospital data and OPD result are static sample content, not verified
  clinical or operational data.
- [ ] Symptom checks only demonstrate the supplied design's local red-flag
  screen; they are not a triage system, diagnosis, or safe clinical decision
  support.
- [ ] Recording only changes the UI state and inserts demo text; it does not
  request microphone permission or capture audio.
- [ ] Camera, gallery, audio upload, maps, calling, PDF/print, calendar, sharing,
  and assistant actions show local demo feedback only.
- [ ] No server, database, local persistence, analytics, or file storage is
  included.

## Backend / production integration checklist

- [ ] Confirm product scope, clinical safety owner, privacy requirements, and
  approved user-facing emergency wording.
- [ ] Replace demo hospital and OPD schedule source with approved, maintained
  directory data; record provenance and update/verification timestamps.
- [ ] Define secure authentication and OTP delivery, validation, expiry, retry,
  and rate limiting.
- [ ] Implement referral capture with explicit camera/gallery permissions,
  file-size/type validation, upload consent, and short-lived in-memory handling
  where required.
- [ ] Implement audio capture/upload/transcription with explicit permissions,
  supported-language handling, and retention/deletion rules.
- [ ] Have clinical stakeholders define and validate red-flag rules; run them
  before any department-routing service and provide safe fallback behavior.
- [ ] Add department-routing and confidence APIs with human-review states; do
  not treat model output as a diagnosis.
- [ ] Add location and directions only after permission, accuracy, and
  emergency fallback behavior are defined.
- [ ] Connect OPD slip generation, printing/PDF, calendar, and sharing to
  validated result data and user consent.
- [ ] Replace placeholder strings with complete Urdu, Pashto, and English
  localization and add properly licensed local font assets.
- [ ] Add privacy/security review, accessibility review, responsive device
  checks, and integration tests before release.

## Follow-up implementation notes

- The HTML mockup uses externally loaded Plus Jakarta Sans and Noto Urdu/Arabic
  fonts; this app currently uses platform fallbacks. Add licensed, bundled font
  assets when approved.
- Hospital names, service hours, dates, and confidence values are mock data
  carried over to make the screen designs visible. They must be validated or
  replaced before any public deployment.
