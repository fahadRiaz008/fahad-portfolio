import 'dart:js_interop';

@JS('gtag')
external void _gtag(String command, String eventName, JSAny params);

void trackEvent(String name, Map<String, Object?> params) {
  _gtag('event', name, params.jsify()!);
}
