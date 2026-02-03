# FRONTEND.md — Flutter Apps (Customer, Provider, Admin Web)

## 1) Apps Overview
We will build:
1. **customer_app (Flutter iOS/Android)**
2. **provider_app (Flutter iOS/Android)**
3. **admin_panel (Flutter Web)**

Shared packages in a monorepo:
- /packages/ui_kit (design system + components)
- /packages/api_client (typed API + models)
- /packages/shared (utils, validators, error types)

## 2) UI/UX Goals (Premium Feel)
- Delightful motion, clean spacing, clear hierarchy
- Skeleton loading + shimmer
- Bottom sheets for actions, crisp cards, consistent typography
- “One thumb” friendly navigation
- Strong empty states (illustrations/lottie)

### Recommended Flutter UI packages
- `go_router` (navigation)
- `flutter_riverpod` (state management) + `riverpod_generator`
- `freezed` + `json_serializable` (immutable models)
- `dio` (networking) + interceptors
- `cached_network_image` (images)
- `flutter_animate` (micro-animations)
- `lottie` (empty states / success)
- `rive` (optional mascot / onboarding delight)
- `shimmer` or `skeletonizer` (loading states)
- `modal_bottom_sheet` (premium bottom sheets)
- `google_fonts` (typography)
- `flutter_staggered_grid_view` (category grids)
- `intl` (dates/currency)
- `image_picker` (doc uploads)
- `permission_handler` (camera/location if needed)
- `firebase_messaging` (push notifications)
- `flutter_local_notifications` (optional for local)
- `hive` or `shared_preferences` (small local cache; auth handled by backend SDK)

## 3) Architecture
### Pattern
- Clean architecture-ish:
  - `presentation/` (screens, widgets, controllers)
  - `domain/` (entities, usecases, interfaces)
  - `data/` (repos, DTOs, API, cache)
- Feature-first structure recommended for velocity:
  - `features/auth/...`
  - `features/catalog/...`
  - `features/booking/...`
  - `features/profile/...`
  - `features/notifications/...`

### State management
- Riverpod Notifiers / AsyncNotifiers
- Global providers: session/auth, user profile, role, realtime subscriptions
- Feature providers: catalog, bookings, provider jobs, admin lists

### Navigation
- `go_router` with guarded routes:
  - Unauthed → Auth flow
  - Authed customer → customer shell
  - Authed provider → provider shell, but blocked if not approved
  - Admin panel web routes behind admin role

## 4) Design System (ui_kit)
### Core tokens
- Colors: neutral base + semantic colors (success/warn/error/info)
- Typography scale: H1/H2/H3/Body/Caption
- Spacing scale: 4/8/12/16/24/32
- Radius: 12–20
- Shadows: subtle elevation

### Reusable components (MVP)
- AppScaffold (gradient/solid background options)
- PrimaryButton / SecondaryButton / TextButton
- InputField (phone/otp/text)
- OTPInput (6-digit)
- LoadingOverlay + SkeletonCard
- ServiceCategoryCard + ServiceTile
- BookingStatusChip + Timeline
- AddressCard
- ProviderBadge (rating, completed jobs)
- EmptyState (lottie + CTA)
- BottomSheetContainer

## 5) Screen List (Customer App)
### Auth
1. Splash / Session restore
2. Phone input
3. OTP verify
4. (Optional) Create local PIN
5. (Optional) Enter PIN on app open

**Acceptance**
- OTP flow handles resend cooldown, wrong OTP, expired OTP
- Session persists across launches

### Home / Catalog
6. Customer Home (category grid, search bar, “active booking” banner)
7. Category detail (sub-services list)
8. Service detail (description, base price, duration, book CTA)

### Booking
9. Choose address (list + add new)
10. Add/edit address (form)
11. Choose time slot (date + slots)
12. Booking review + confirm
13. Booking tracking (status timeline, provider info once accepted)
14. Booking history (past bookings list)
15. Rate & review (post completion)

### Profile
16. Profile view/edit
17. Saved addresses
18. Notifications center
19. Settings (logout, delete account request)

## 6) Screen List (Provider App)
### Auth
Same OTP flow (role = provider)

### Onboarding & Approval
1. Provider onboarding wizard:
   - Profile details
   - Service categories selection
   - Document upload
   - Submit
2. Pending approval screen (read-only status, support contact)

### Jobs
3. Provider Home (availability toggle + job feed)
4. Job detail (accept/reject, customer notes, address, call)
5. Active job tracker (status update buttons)
6. Completed jobs list

### Earnings
7. Earnings summary + list

### Profile
8. Provider profile edit + docs status

## 7) Admin Panel (Flutter Web)
Routes:
- /login (admin OTP or email/password per backend decision)
- /dashboard
- /providers (pending/approved/suspended)
- /providers/:id (docs, approve/reject)
- /customers
- /services (categories/sub-services CRUD)
- /bookings (filters + details)
- /reports

UI patterns:
- Data tables with filters + debounced search
- Detail drawer panels
- Confirmation modals for destructive actions

## 8) Real-time & Push Notifications
### Real-time (in-app)
- Subscribe to bookings relevant to user:
  - Customer: their bookings
  - Provider: assigned bookings + available jobs (MVP may poll)
- Show instant status updates on booking detail

### Push (FCM)
- On booking created → notify eligible providers (optional MVP)
- On accepted → notify customer
- On status changes → notify customer + provider
- On approval decision → notify provider

## 9) Error Handling & UX Quality Bar
- Every async screen must have:
  - Loading state (skeleton)
  - Empty state (lottie)
  - Error state with retry
- Network layer:
  - Timeout + retry for idempotent requests
  - Standard error envelope parsing
- Forms:
  - Strong validation messages
  - Disabled CTA until valid

## 10) Testing
- Unit tests: validators, usecases, repositories
- Widget tests: key screens (OTP, booking flow, accept job)
- Integration tests (happy path):
  - Customer creates booking → provider accepts → completes → customer rates

## 11) Analytics & Observability (Recommended)
- Crash reporting (Firebase Crashlytics)
- Basic events:
  - signup_complete, booking_created, booking_cancelled, job_accepted, job_completed, review_submitted

## 12) Build & Release
- Flavors: dev/staging/prod
- Env config via `--dart-define` or `.env` loader
- CI: format, analyze, test, build APK/IPA
