# BACKEND.md — Architecture, Data Model, APIs, Security

## 1) Backend Overview (Recommended)
A backend that supports:
- Phone OTP authentication
- Role-based access control
- Realtime updates
- File uploads for provider documents
- Admin panel management APIs
- Push notification triggers

### Recommended stack (MVP-friendly + scalable)
- **Postgres** database
- **Auth** with phone OTP
- **Object Storage** for documents/profile images
- **Realtime** (db change streams)
- **Serverless Functions** for workflows (notifications, approvals, dispatch)
- **FCM** for push notifications

(Implementation can be Supabase-like or equivalent managed stack. The docs below assume a Postgres + RLS + serverless functions model.)

## 2) Core Concepts
### Roles
- `customer`
- `provider`
- `admin`

Roles are stored in a `profiles.role` field and enforced via:
- Database Row Level Security (RLS)
- Serverless function authorization checks

### Booking lifecycle
Single source of truth:
- `bookings.status` current status
- `booking_events` append-only timeline for audit

## 3) Database Schema (MVP)
> Use UUIDs for primary keys. Use created_at/updated_at timestamps everywhere.

### 3.1 Users & Profiles
**profiles**
- id (uuid, PK, == auth user id)
- role (text: customer/provider/admin)
- phone (text, unique)
- full_name (text)
- photo_url (text, nullable)
- is_suspended (bool default false)
- created_at, updated_at

**customer_profiles** (optional split; can be merged into profiles)
- id (uuid, PK, FK profiles.id)
- email (text nullable)

**provider_profiles**
- id (uuid, PK, FK profiles.id)
- bio (text)
- service_area (text)  // MVP: city/area name
- is_approved (bool default false)
- is_online (bool default false)
- avg_rating (numeric default 0)
- total_jobs (int default 0)
- created_at, updated_at

### 3.2 Addresses
**addresses**
- id (uuid, PK)
- user_id (uuid, FK profiles.id)
- label (text: Home/Office/Other)
- line1, line2, landmark (text)
- city, state, postal_code (text)
- lat, lng (numeric nullable) // optional MVP
- is_default (bool default false)
- created_at, updated_at

### 3.3 Service Catalog
**service_categories**
- id (uuid, PK)
- name (text)
- icon_url (text nullable)
- sort_order (int default 0)
- is_active (bool default true)
- created_at, updated_at

**services** (sub-services)
- id (uuid, PK)
- category_id (uuid, FK service_categories.id)
- name (text)
- description (text)
- base_price (numeric)          // MVP display
- pricing_note (text nullable)  // “starting from”
- est_duration_minutes (int)
- is_active (bool default true)
- created_at, updated_at

### 3.4 Provider Services & Documents
**provider_services**
- id (uuid, PK)
- provider_id (uuid, FK provider_profiles.id)
- service_id (uuid, FK services.id)
- is_active (bool default true)

**provider_documents**
- id (uuid, PK)
- provider_id (uuid, FK provider_profiles.id)
- doc_type (text) // e.g., "ID", "Certificate"
- file_url (text)
- status (text: pending/accepted/rejected)
- rejection_reason (text nullable)
- created_at, updated_at

### 3.5 Bookings
**bookings**
- id (uuid, PK)
- customer_id (uuid, FK profiles.id)
- provider_id (uuid nullable, FK provider_profiles.id)
- service_id (uuid, FK services.id)
- address_id (uuid, FK addresses.id)
- scheduled_date (date)
- time_slot_start (time)
- time_slot_end (time)
- notes (text nullable)
- payment_method (text default 'cash')
- price_estimate (numeric nullable)
- final_price (numeric nullable) // set on completion (admin/provider)
- status (text: pending/accepted/in_progress/completed/cancelled/rejected)
- cancellation_reason (text nullable)
- created_at, updated_at

**booking_events** (append-only)
- id (uuid, PK)
- booking_id (uuid, FK bookings.id)
- actor_role (text: customer/provider/admin/system)
- actor_id (uuid nullable)
- from_status (text)
- to_status (text)
- metadata (jsonb nullable) // notes, timestamps, reasons
- created_at

### 3.6 Reviews
**reviews**
- id (uuid, PK)
- booking_id (uuid, FK bookings.id, unique)
- customer_id (uuid)
- provider_id (uuid)
- rating (int 1..5)
- comment (text nullable)
- created_at

### 3.7 Notifications
**notifications**
- id (uuid, PK)
- user_id (uuid, FK profiles.id)
- title (text)
- body (text)
- type (text) // booking_update, approval, etc.
- data (jsonb nullable) // booking_id etc.
- is_read (bool default false)
- created_at

**device_tokens**
- id (uuid, PK)
- user_id (uuid)
- fcm_token (text)
- platform (text: ios/android/web)
- last_seen_at (timestamp)
- created_at

## 4) Security Model (RLS + RBAC)
### Key rules
- Customers can read/write only their own profile + addresses + bookings + notifications.
- Providers can read their own profile/docs/services, and:
  - Read bookings assigned to them
  - Update booking status only for assigned bookings
  - Cannot accept jobs unless approved + online
- Admin can read/write everything.

### Suggested RLS policies (high level)
- `profiles`: user can select/update where id = auth.uid(); admin full
- `addresses`: user can CRUD where user_id = auth.uid(); admin full
- `bookings`:
  - customer: select where customer_id = auth.uid()
  - provider: select where provider_id = auth.uid()
  - admin: select all
  - insert: customer only
  - update:
    - customer can update only cancellation fields when status = pending
    - provider can update only status to accepted/in_progress/completed when provider_id matches
    - admin can update all
- `provider_documents`: provider select own; admin select all; provider insert own; admin update status
- `notifications`: user select own; user update is_read

## 5) Serverless Functions / Workflows (MVP)
### 5.1 Create Booking (customer)
- Validate service is active
- Validate address belongs to customer
- Create booking with status = pending
- Append booking_event
- Trigger notifications:
  - Customer: “Booking requested”
  - Eligible providers: “New job available” (optional MVP)

### 5.2 Provider Accept Job
- Validate provider is approved + online
- Booking must be pending
- Lock booking row (transaction) to prevent double acceptance
- Set provider_id, status=accepted
- Append booking_event
- Notify customer: “Provider accepted”

### 5.3 Provider Status Updates
- Accepted → In Progress → Completed
- On completed:
  - Set completed timestamp in metadata
  - Notify customer: “Job completed — rate now”
  - Update provider stats (total_jobs, avg_rating) via background job or function

### 5.4 Admin Approvals
- Approve provider:
  - set provider_profiles.is_approved=true
  - notify provider
- Reject provider:
  - keep is_approved=false, store reason in provider profile or latest doc

### 5.5 Push Notifications
- Maintain device tokens
- Function `send_push(user_id, title, body, data)` uses FCM
- All booking status changes call push + insert into notifications table

## 6) API Surface (Agent-Friendly)
You can expose APIs via:
- Auto-generated REST for tables (PostgREST style)
- Or a thin custom REST layer (recommended for workflows)

### 6.1 Auth
- OTP send/verify handled by Auth provider SDK (phone OTP)
- After login, client fetches `profiles` to determine role

### 6.2 Customer APIs
- GET /catalog/categories
- GET /catalog/services?category_id=
- GET /catalog/search?q=
- CRUD /addresses
- POST /bookings (create)
- GET /bookings (list, filter by status)
- GET /bookings/:id (detail)
- PATCH /bookings/:id/cancel (customer only, pending only)
- POST /reviews (one per completed booking)
- GET /notifications
- PATCH /notifications/:id/read

### 6.3 Provider APIs
- POST /provider/onboarding (profile + selected services + docs references)
- GET /provider/status (approved? online?)
- PATCH /provider/availability (online/offline)
- GET /provider/jobs (available + assigned)
- POST /provider/jobs/:id/accept
- POST /provider/jobs/:id/reject (optional)
- PATCH /provider/jobs/:id/status (in_progress/completed)
- GET /provider/earnings

### 6.4 Admin APIs
- GET /admin/dashboard
- GET /admin/providers?status=pending|approved|suspended
- POST /admin/providers/:id/approve
- POST /admin/providers/:id/reject
- CRUD /admin/categories
- CRUD /admin/services
- GET /admin/bookings?filters...
- PATCH /admin/bookings/:id/assign_provider
- GET /admin/reports/bookings
- GET /admin/reports/providers

## 7) Pricing Rules (MVP)
MVP uses:
- `services.base_price` + `pricing_note`
- `bookings.price_estimate` copied at booking time
- `bookings.final_price` set at completion (provider or admin)

Future-ready:
- Add `service_addons` table (name, price)
- Add `pricing_rules` table (min/max, by area, by time)

## 8) Realtime Updates
- Client subscribes to:
  - Bookings for the current user (customer/provider)
  - Booking events for detail timeline
- Admin panel can subscribe to recent bookings stream

## 9) Storage (Documents & Images)
Buckets:
- `profile_photos/`
- `provider_docs/`

Rules:
- Provider can upload to a path scoped to their user id
- Admin can read all provider docs
- Customers never see raw docs

## 10) Observability & Reliability
- Structured logs for functions (request_id, user_id, action)
- Rate limiting:
  - OTP request limits
  - booking create limits per user per hour
- Dead-letter / retry queue for push failures (optional MVP)
- DB indexes:
  - bookings(customer_id, status, created_at)
  - bookings(provider_id, status, created_at)
  - services(category_id, is_active)
  - provider_services(provider_id, service_id)

## 11) Data Validation & Edge Cases
- Double-accept prevention (transaction + row lock)
- Cancellation allowed only if pending
- Provider cannot go online unless approved
- Soft delete users; preserve booking history
- Time slot collisions: prevent duplicate booking at same slot per customer (optional MVP)

## 12) Environments & Secrets
- dev / staging / prod
- Secrets:
  - FCM server key / service account
  - SMS provider keys (if not bundled with auth provider)
  - Admin bootstrap credentials

## 13) Admin Bootstrap
- Seed an initial admin user (manual DB insert)
- Admin role enforced by server checks
