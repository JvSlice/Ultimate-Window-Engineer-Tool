import 'package:flutter_test/flutter_test.dart';
import 'package:ultimate_window_engineer_tool/fun/shake_detector.dart';

void main() {
  test('one strong alternating shake produces one trigger per cooldown', () {
    final shake = ShakeDetector();
    expect(shake.add(0, 0, 19, 100), isFalse);
    expect(shake.add(0, 0, -20, 168), isFalse);
    expect(shake.add(0, 0, 18, 235), isTrue);
    expect(shake.add(0, 0, -16, 300), isFalse);
    expect(shake.add(0, 0, 21, 370), isFalse);
    expect(shake.add(0, 0, -17, 439), isFalse);
    expect(shake.add(18, 0, 0, 2000), isFalse);
    expect(shake.add(-20, 0, 0, 2069), isFalse);
    expect(shake.add(21, 0, 0, 2138), isTrue);
  });

  test('rejects walking, lone bumps, one-way impulses and slow movement', () {
    final shake = ShakeDetector();
    for (var i = 0; i < 20; i++) {
      expect(shake.add(0, i.isEven ? 5 : -5, 0, i * 70.0), isFalse);
    }
    expect(shake.add(26, 0, 0, 1500), isFalse);
    expect(shake.add(26, 0, 0, 1560), isFalse);
    expect(shake.add(26, 0, 0, 1620), isFalse);
    expect(shake.add(-20, 0, 0, 2250), isFalse);
    expect(shake.add(20, 0, 0, 2900), isFalse);
    expect(shake.add(double.nan, 0, 0, 3000), isFalse);
  });

  test('gravity-only fallback ignores rest and tilt but detects a shake', () {
    final shake = ShakeDetector();
    for (var i = 0; i < 20; i++) {
      expect(
        shake.add(i / 4, 0, 9.8, i * 45.0, includesGravity: true),
        isFalse,
      );
    }
    expect(shake.add(0, 27, 9.8, 1000, includesGravity: true), isFalse);
    expect(shake.add(0, -22, 9.8, 1070, includesGravity: true), isFalse);
    expect(shake.add(0, 26, 9.8, 1140, includesGravity: true), isTrue);
  });
}
