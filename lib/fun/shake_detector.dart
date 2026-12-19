// Three strong, alternating impulses distinguish a shake from a bump or tilt.
class ShakeDetector {
  static const _threshold = 12.0;
  static const _windowMs = 550.0;
  static const _minSpacingMs = 45.0;
  static const _cooldownMs = 1750.0;

  (double, double, double)? _last;
  (double, double, double)? _gravity;
  double _started = 0;
  double _lastAt = 0;
  double _readyAt = 0;
  int _count = 0;

  bool add(
    double x,
    double y,
    double z,
    double millis, {
    bool includesGravity = false,
  }) {
    if (![x, y, z, millis].every((n) => n.isFinite)) return false;
    if (includesGravity) {
      final (gx, gy, gz) = _gravity ?? (x, y, z);
      _gravity = (
        gx + 0.12 * (x - gx),
        gy + 0.12 * (y - gy),
        gz + 0.12 * (z - gz),
      );
      x -= gx;
      y -= gy;
      z -= gz;
    }
    if (millis < _readyAt || x * x + y * y + z * z < _threshold * _threshold) {
      return false;
    }
    if (_count == 0 || millis - _started > _windowMs) {
      _started = millis;
      _lastAt = millis;
      _last = (x, y, z);
      _count = 1;
      return false;
    }
    if (millis - _lastAt < _minSpacingMs) return false;
    final (lx, ly, lz) = _last!;
    // The turn must be mostly back along the last impulse, on any axis.
    final dot = x * lx + y * ly + z * lz;
    if (dot >= 0 ||
        dot * dot <
            0.25 * (x * x + y * y + z * z) * (lx * lx + ly * ly + lz * lz)) {
      return false;
    }
    _last = (x, y, z);
    _lastAt = millis;
    if (++_count < 3) return false;
    _count = 0;
    _readyAt = millis + _cooldownMs;
    return true;
  }
}
