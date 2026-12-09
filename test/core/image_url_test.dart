import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/utils/image_url.dart';

void main() {
  final origin = AppConfig.origin;

  test('origin is the API base without /api/v1', () {
    expect(origin.endsWith('/api/v1'), isFalse);
    expect(AppConfig.apiBase.startsWith(origin), isTrue);
  });

  test('empty and data URIs give null', () {
    expect(imageUrl(null), isNull);
    expect(imageUrl('  '), isNull);
    expect(imageUrl('data:image/png;base64,AAAA'), isNull);
  });

  test('relative paths are prefixed with the server origin', () {
    expect(imageUrl('/uploads/a.jpg'), '$origin/uploads/a.jpg');
    expect(imageUrl('uploads/a.jpg'), '$origin/uploads/a.jpg');
  });

  test('localhost uploads are re-pointed to the real server', () {
    expect(imageUrl('http://localhost:8000/uploads/p/1.png'), '$origin/uploads/p/1.png');
    expect(imageUrl('https://other.host/uploads/x.webp'), '$origin/uploads/x.webp');
  });

  test('absolute and protocol-relative URLs are kept', () {
    expect(imageUrl('https://cdn.example.com/a.jpg'), 'https://cdn.example.com/a.jpg');
    expect(imageUrl('//cdn.example.com/a.jpg'), 'https://cdn.example.com/a.jpg');
  });
}
