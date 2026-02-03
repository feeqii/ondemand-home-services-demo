# Manual Test Plan (End-to-End)

## Auth + Role Switch
1. Launch app → Phone screen shows `Welcome back`.
2. Enter any number → `Continue`.
3. OTP screen appears → `Continue`.
4. Role Picker appears with 3 cards.

## Customer Flow (Browse → Book → Track → Rate)
1. Choose **Customer**.
2. Home shows category grid + optional active booking banner.
3. Open a category → services list.
4. Open a service → details page.
5. Tap **Book service** → address picker.
6. Select an address → review screen.
7. Pick date & time slot, add notes → **Confirm booking**.
8. Booking detail shows timeline and status chip.

## Admin Flow (Approve + Demo Controls)
1. Use role switcher → **Admin**.
2. Dashboard KPIs load.
3. Tap **Approve provider** in Demo Controls.
4. Tap **Create sample booking** (optional).

## Provider Flow (Accept → Start → Complete)
1. Role switcher → **Provider**.
2. Toggle **Online** (enabled after approval).
3. Jobs tab lists pending jobs.
4. Accept job → Start → Complete.

## Customer Rating + Notifications
1. Role switcher → **Customer**.
2. Bookings tab → open completed booking.
3. **Rate your provider** → submit review.
4. Notifications tab shows booking updates.

## Pass Criteria
- All navigation flows are reachable without crashes.
- Status changes update across roles in near‑real time.
- Provider approval unlocks Online toggle + job feed.
- Rating submission returns to Customer home.
