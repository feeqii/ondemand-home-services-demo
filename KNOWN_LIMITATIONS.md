# Known Limitations (Demo)

- OTP authentication is mocked (no SMS).
- Backend is in‑memory (DemoBackend) and resets on app restart.
- Payments are cash‑only placeholders (no gateways).
- No real geolocation, routing, or provider matching logic.
- Push notifications are simulated via in‑app notifications only.
- Provider onboarding/doc uploads are UI‑only.
- Admin service management is read‑only for demo speed.
- No real persistence or multi‑user sessions.

## Next Steps
- Replace DemoBackend with real API + realtime (Supabase/Firebase).
- Implement OTP + role-based auth.
- Add payments, maps, and dispatch logic.
- Persist data with local cache + backend.
