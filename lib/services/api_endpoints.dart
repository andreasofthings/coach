/// Canonical endpoint URLs used by the app.
///
/// Hosts and paths are kept byte-for-byte as the providers used them before
/// the extraction. Note the inconsistency that is intentionally preserved
/// (design D6): the coach API and profile live under `www.pramari.de`, while
/// the Wagtail CMS does not use the `www` prefix and has no `/coach` segment.
class Api {
  Api._();

  /// Coach REST API, version 1. Pass paths with their trailing slash,
  /// e.g. `Api.coachV1('workshops/')` or `Api.coachV1('workshops/$id/')`.
  static const String coachV1Base = 'https://www.pramari.de/coach/api/v1';

  /// Coach REST API, version 2 (user profile). Trailing slash added by
  /// [profileV2], matching the `$_baseUrl/` calls it replaces.
  static const String profileV2Base = 'https://www.pramari.de/coach/api/v2/profile';

  /// Wagtail CMS API, version 2 (innovation method library). Not used by the
  /// migrated providers yet; `MethodProvider` still builds its own URL.
  static const String cmsV2Base = 'https://pramari.de/api/v2';

  static Uri coachV1(String path) => Uri.parse('$coachV1Base/$path');

  static Uri profileV2() => Uri.parse('$profileV2Base/');

  static Uri cmsV2(String path) => Uri.parse('$cmsV2Base/$path');
}
