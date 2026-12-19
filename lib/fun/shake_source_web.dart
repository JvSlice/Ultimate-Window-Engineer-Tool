import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'shake_detector.dart';

@JS('DeviceMotionEvent')
external JSObject? get _motionClass;

@JS('document')
external JSObject get _document;

@JS('document.hidden')
external bool get _documentHidden;

extension type _MotionEvent._(JSObject _) implements JSObject {
  external _Acceleration? get acceleration;
  external _Acceleration? get accelerationIncludingGravity;
  external double get timeStamp;
}

extension type _Acceleration._(JSObject _) implements JSObject {
  external double? get x;
  external double? get y;
  external double? get z;

  (double, double, double)? get axes {
    final (a, b, c) = (x, y, z);
    return a == null || b == null || c == null ? null : (a, b, c);
  }
}

bool get shakeAvailable => _motionClass != null;

Future<void Function()?> listenForShake(void Function() onShake) async {
  final motionClass = _motionClass;
  if (motionClass == null) return null;
  try {
    const permission = 'requestPermission';
    if (motionClass.hasProperty(permission.toJS).toDart) {
      // Invoke synchronously from the actual button tap, before the first await.
      final grant = motionClass.callMethod<JSPromise<JSString>>(
        permission.toJS,
      );
      if ((await grant.toDart).toDart != 'granted') return null;
    }
    var detector = ShakeDetector();
    final visibilityListener = ((JSObject _) {
      detector = ShakeDetector();
    }).toJS;
    final listener = ((_MotionEvent event) {
      if (_documentHidden) return;
      final linear = event.acceleration?.axes;
      final axes = linear ?? event.accelerationIncludingGravity?.axes;
      if (axes == null) return;
      final (x, y, z) = axes;
      if (detector.add(
        x,
        y,
        z,
        event.timeStamp,
        includesGravity: linear == null,
      )) {
        onShake();
      }
    }).toJS;
    globalContext.callMethod<JSAny?>(
      'addEventListener'.toJS,
      'devicemotion'.toJS,
      listener,
    );
    _document.callMethod<JSAny?>(
      'addEventListener'.toJS,
      'visibilitychange'.toJS,
      visibilityListener,
    );
    return () {
      globalContext.callMethod<JSAny?>(
        'removeEventListener'.toJS,
        'devicemotion'.toJS,
        listener,
      );
      _document.callMethod<JSAny?>(
        'removeEventListener'.toJS,
        'visibilitychange'.toJS,
        visibilityListener,
      );
    };
  } catch (_) {
    return null;
  }
}
