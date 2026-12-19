import 'analytics_stub.dart'
    if (dart.library.js_interop) 'analytics_web.dart' as impl;

/// GA4 event tracking (web only; no-op elsewhere).
class Analytics {
  Analytics._();

  static void _event(String name, [Map<String, Object?> params = const {}]) {
    try {
      impl.trackEvent(name, params);
    } catch (_) {
      // Analytics must never break the UI.
    }
  }

  static void resumeDownload() => _event('resume_download');

  static void contactClick(String method) =>
      _event('contact_click', {'method': method});

  static void projectDemoClick(String project) =>
      _event('project_demo_click', {'project_name': project});
}
