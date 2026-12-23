import 'package:bvis/models/binary.dart';
import 'package:flutter_test/flutter_test.dart';

/// Testing cases for the decimal-to-binary converter.
void main() {
  group('int.toBinary()', () {
    const cases = <int, String>{
      0: '0',
      1: '1',
      2: '10',
      5: '101',
      8: '1000',
      13: '1101',
      25: '11001',
      255: '11111111',
    };

    for (final entry in cases.entries) {
      test("${entry.key} converts to ${entry.value}", () {
        expect(entry.key.toBinary(), entry.value);
      });
    }
  });
}
