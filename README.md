# OnDemand Home Services Demo (Flutter)

A single Flutter app that supports Customer, Provider, and Admin modes with a built-in demo backend and real-time style updates. Built for a 5‑minute end-to-end walkthrough.

## Requirements
- Flutter 3.35+
- iOS Simulator / Android Emulator (or a connected device)

## Run
```bash
flutter pub get
flutter run
```

## Analyze
```bash
flutter analyze
```

## Demo Flow Highlights
- Fake OTP login
- Role Picker (Customer / Provider / Admin)
- Role Switcher in the app header to jump between modes
- In-app DemoBackend with seeded data + streams

## Project Structure
- `lib/app/` app entry, router, theme
- `lib/core/` shared UI + utilities
- `lib/data/` demo backend + repositories
- `lib/features/` auth + customer + provider + admin
- `lib/models/` app models

## Notes
- All data is local in-memory (seeded at app start)
- Cash on service only (UI ready for online later)
- Admin screen includes a Demo Controls panel for quick status changes
