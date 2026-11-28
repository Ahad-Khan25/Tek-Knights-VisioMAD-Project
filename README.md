# Campus Navigator — Multi-University Role-Based Campus Map & RAG Assistant

One Flutter (Material 3) mobile application with **Role-Based Access (`admin` & `user`)** and **Multi-University Tenant Isolation** (`university_id`), built with **Supabase** (Auth, PostgreSQL + `pgvector` + `pg_trgm`, Row-Level Security, Realtime, Edge Functions) and **flutter_map** (OpenStreetMap).

---

## 1. Google OAuth & Mobile App Credentials

Use these exact values when creating your Google Cloud OAuth Client IDs and configuring Supabase Google Auth:

| Setting | Value |
|---|---|
| **Android Package Name (`applicationId`)** | `io.supabase.campusnav` |
| **Android Debug SHA-1 Certificate Fingerprint** | `05:3D:CC:58:7D:DF:C4:03:9B:66:57:F4:9B:A2:EE:D0:E7:C8:48:91` |
| **Android Debug SHA-256 Certificate Fingerprint** | `33:17:5A:87:A8:C2:8E:C4:F1:F1:27:77:CB:97:7C:7C:10:C3:60:30:C0:2B:22:48:8A:DD:8B:B0:EE:DC:A4:BF` |
| **iOS Bundle Identifier (`PRODUCT_BUNDLE_IDENTIFIER`)** | `io.supabase.campusnav` |
| **App Deep-Link Redirect URI (Android & iOS)** | `io.supabase.campusnav://login-callback/` |
| **Supabase OAuth Callback URL (Web Client Redirect URI)** | `https://fkbdrrojdglxvpzqxuid.supabase.co/auth/v1/callback` |

### Setting Up Google Sign-In in Supabase
1. In **Google Cloud Console -> APIs & Services -> Credentials**:
   - Create a **Web application** OAuth Client ID with Authorized Redirect URI:
     `https://fkbdrrojdglxvpzqxuid.supabase.co/auth/v1/callback`
   - Copy its **Client ID** and **Client Secret** into **Supabase Dashboard -> Authentication -> Providers -> Google**.
   - Create an **Android** OAuth Client ID with Package Name `io.supabase.campusnav` and SHA-1 `05:3D:CC:58:7D:DF:C4:03:9B:66:57:F4:9B:A2:EE:D0:E7:C8:48:91`.
   - Create an **iOS** OAuth Client ID with Bundle ID `io.supabase.campusnav`.
2. In **Supabase Dashboard -> Authentication -> URL Configuration**:
   - Add `io.supabase.campusnav://login-callback/` to **Redirect URLs**.

---

## 2. Database Setup (`supabase/schema.sql`, `supabase/seed.sql`, `002_location_capture.sql`)

1. Open the **Supabase SQL Editor** for project `fkbdrrojdglxvpzqxuid`.
2. Run [`supabase/schema.sql`](file:///C:/Users/khana/OneDrive/Desktop/Tek-Knights-VisioMAD-Project/supabase/schema.sql) (includes `vector` & `pg_trgm` extensions, multi-university tables, `locations` capture columns, triggers, RPCs `mark_thread_read` and `match_kb_chunks`, strict RLS policies, and Realtime publication).
3. If upgrading an earlier database, run [`supabase/migrations/002_location_capture.sql`](file:///C:/Users/khana/OneDrive/Desktop/Tek-Knights-VisioMAD-Project/supabase/migrations/002_location_capture.sql).
4. In [`supabase/seed.sql`](file:///C:/Users/khana/OneDrive/Desktop/Tek-Knights-VisioMAD-Project/supabase/seed.sql), uncomment the `INSERT INTO public.admin_allowlist (email, university_id)` line at the top, put your admin email and university (`uni-fast-isb`), and run `supabase/seed.sql`.

---

## 3. Deploying "Ask Navigator" (RAG Edge Function) & Ingesting Knowledge Base

1. Set the Edge Function secrets in Supabase (never commit secrets to Git):
   ```bash
   supabase secrets set GEMINI_API_KEY="your-gemini-api-key"
   supabase functions deploy ask-navigator
   ```
2. Ingest the Markdown docs in `knowledge/*.md` (`01-overview-and-auth.md`, `02-admin-management-and-routes.md`, `03-user-browsing-and-navigation.md`, `04-troubleshooting-and-faq.md`, `admin-capture-location.md`) into `kb_chunks`:
   ```powershell
   $env:SUPABASE_URL="https://fkbdrrojdglxvpzqxuid.supabase.co"
   $env:SUPABASE_SERVICE_ROLE_KEY="your-service-role-key"
   $env:GEMINI_API_KEY="your-gemini-api-key"
   dart run tool/ingest_kb.dart
   ```
   *(To verify chunking offline without API keys, run `dart run tool/ingest_kb.dart --dry-run`.)*

---

## 4. Running the App, Tests & Release APK

```powershell
# Install dependencies
flutter pub get

# Static analysis & security checks
flutter analyze
dart run tool/security_check.dart

# Run all 63+ unit tests (LocationParser 48 cases, averageFixes, LocationCaptureController, GeoUtils Navigation Engine)
flutter test

# Run the app
flutter run

# Build release APK
flutter build apk --release
```
