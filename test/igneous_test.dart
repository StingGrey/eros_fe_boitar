import 'package:eros_fe/common/controller/user_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('normalizeIgneous', () {
    test('keeps a plain value', () {
      expect(normalizeIgneous('abc123def'), 'abc123def');
    });

    test('trims spaces and trailing semicolon', () {
      expect(normalizeIgneous('  abc123def; \n'), 'abc123def');
    });

    test('extracts value from name=value text', () {
      expect(normalizeIgneous('igneous=abc123def'), 'abc123def');
      expect(
        normalizeIgneous('ipb_member_id=1\nigneous=abc123def\nsk=xyz'),
        'abc123def',
      );
      expect(normalizeIgneous('igneous: abc123def'), 'abc123def');
    });

    test('rejects empty and mystery', () {
      expect(normalizeIgneous(''), isNull);
      expect(normalizeIgneous('   '), isNull);
      expect(normalizeIgneous('mystery'), isNull);
      expect(normalizeIgneous('igneous=mystery'), isNull);
    });
  });
}
