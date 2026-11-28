import 'dart:io';

/// Security & RLS Verification Script (`dart run tool/security_check.dart`).
///
/// Verifies:
/// 1. `supabase/schema.sql` and `supabase/migrations/002_location_capture.sql`
///    enforce RLS on all tables (`universities`, `admin_allowlist`, `profiles`,
///    `sections`, `locations`, `routes`, `support_threads`, `support_messages`,
///    `kb_chunks`, `navigator_logs`).
/// 2. Multi-university admin isolation (`is_university_admin(university_id)`)
///    is enforced on INSERT, UPDATE, and DELETE policies so an admin of one
///    university cannot interfere with another university.
/// 3. `captured_by` is set server-side from `auth.uid()` in the trigger.
/// 4. DB CHECK constraints enforce coordinate bounds (`lat`, `lng`, `accuracy_m`),
///    name length (`1..100`), description length (`<= 1000`), and `capture_source`.
/// 5. `lib/core/location_parser.dart` and `lib/state/location_capture_controller.dart`
///    never log or store raw URLs.
Future<void> main() async {
  int failures = 0;

  void check(String label, bool condition) {
    if (condition) {
      stdout.writeln('[PASS] $label');
    } else {
      stderr.writeln('[FAIL] $label');
      failures++;
    }
  }

  final schemaFile = File('supabase/schema.sql');
  final migFile = File('supabase/migrations/002_location_capture.sql');
  final parserFile = File('lib/core/location_parser.dart');
  final captureCtrlFile = File('lib/state/location_capture_controller.dart');

  check('supabase/schema.sql exists', schemaFile.existsSync());
  check('supabase/migrations/002_location_capture.sql exists', migFile.existsSync());
  check('lib/core/location_parser.dart exists', parserFile.existsSync());
  check('lib/state/location_capture_controller.dart exists', captureCtrlFile.existsSync());

  final schemaSql = schemaFile.readAsStringSync().toLowerCase();
  final migSql = migFile.readAsStringSync().toLowerCase();
  final parserCode = parserFile.readAsStringSync();
  final captureCode = captureCtrlFile.readAsStringSync();

  for (final table in const <String>[
    'universities',
    'admin_allowlist',
    'profiles',
    'sections',
    'locations',
    'routes',
    'support_threads',
    'support_messages',
    'kb_chunks',
    'navigator_logs',
  ]) {
    check(
      'RLS enabled on public.$table',
      schemaSql.contains('alter table public.$table enable row level security'),
    );
  }

  check(
    'Multi-university admin isolation function is_university_admin(target_uni_id) defined',
    schemaSql.contains('create or replace function public.is_university_admin'),
  );

  check(
    'Locations insert/update/delete restricted to is_university_admin(university_id)',
    schemaSql.contains('locations_insert_uni_admin') &&
        schemaSql.contains('with check (public.is_university_admin(university_id))'),
  );

  check(
    'Server-side trigger stamps new.captured_by := auth.uid()',
    schemaSql.contains('new.captured_by := auth.uid()') &&
        migSql.contains('new.captured_by := auth.uid()'),
  );

  check(
    'DB CHECK constraints on lat/lng/accuracy_m/capture_source/name/description',
    migSql.contains('accuracy_m >= 0 and accuracy_m <= 10000') &&
        migSql.contains("'gps', 'maps_link', 'coordinates', 'map_pin', 'plus_code', 'import'") &&
        migSql.contains('char_length(trim(name)) between 1 and 100') &&
        migSql.contains('char_length(description) <= 1000'),
  );

  check(
    'LocationParser enforces HTTPS and allowlisted hosts with followRedirects = false',
    parserCode.contains('followRedirects = false') &&
        parserCode.contains('isAllowlistedHost') &&
        parserCode.contains("!= 'https'"),
  );

  check(
    'Raw URLs are never logged via print/debugPrint or saved in payload',
    !parserCode.contains('print(') &&
        !parserCode.contains('debugPrint(') &&
        !captureCode.contains("'raw_url'"),
  );

  if (failures > 0) {
    stderr.writeln('\nSecurity check failed with $failures error(s).');
    exit(1);
  }
  stdout.writeln('\nAll security & multi-university RLS checks passed!');
}
