import 'dart:typed_data';
import 'file_saver_stub.dart'
    if (dart.library.js_interop) 'file_saver_web.dart';

void downloadBytes(Uint8List bytes, String fileName) {
  savePdfBytes(bytes, fileName);
}

void downloadFile(String url, String fileName) {
  savePdfFile(url, fileName);
}
