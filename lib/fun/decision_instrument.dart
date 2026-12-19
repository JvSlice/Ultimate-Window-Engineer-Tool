import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Vector illustration: the cradle, liquid, die and reflections are rendered
/// independently so the result isn't baked into an image.
class DecisionInstrument extends StatelessWidget {
  const DecisionInstrument({
    super.key,
    required this.progress,
    required this.revealed,
    required this.face,
    required this.accent,
  });

  final double progress;
  final bool revealed;
  final String? face;
  final Color accent;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _InstrumentPainter(progress, revealed, face, accent),
    ),
  );
}

class _InstrumentPainter extends CustomPainter {
  const _InstrumentPainter(
    this.progress,
    this.revealed,
    this.face,
    this.accent,
  );

  final double progress;
  final bool revealed;
  final String? face;
  final Color accent;

  bool get _working => face != null && progress < 1;

  void _metal(Canvas canvas, RRect shape, {bool warm = false}) {
    final bounds = shape.outerRect;
    canvas.drawRRect(
      shape,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: warm
              ? const [
                  Color(0xffddb983),
                  Color(0xff604c38),
                  Color(0xffe7c99f),
                  Color(0xff231e1a),
                ]
              : const [
                  Color(0xffc0c6c9),
                  Color(0xff373f45),
                  Color(0xff9ca5a9),
                  Color(0xff252d32),
                ],
          stops: const [0, .40, .60, 1],
        ).createShader(bounds),
    );
    canvas.drawRRect(
      shape,
      Paint()
        ..color = const Color(0x553d474e)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  void _bolt(Canvas c, Offset center, double radius) {
    c.drawCircle(center, radius, Paint()..color = const Color(0xff151819));
    c.drawCircle(
      center,
      radius - 1,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xffa3afb4), Color(0xff404a50), Color(0xff15181b)],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
    c.drawLine(
      center - const Offset(3, 2),
      center + const Offset(3, 2),
      Paint()
        ..color = const Color(0xff1a2428)
        ..strokeWidth = 2,
    );
  }

  @override
  void paint(Canvas c, Size size) {
    c.save();
    c.scale(size.width / 360, size.height / 360);
    // Drafting-grid backdrop belongs to this illustration, not the whole app.
    final panel = RRect.fromRectAndRadius(
      const Rect.fromLTWH(1, 1, 358, 358),
      const Radius.circular(16),
    );
    c.clipRRect(panel);
    c.drawColor(const Color(0xff0b1115), BlendMode.src);
    final grid = Paint()
      ..color = accent.withValues(alpha: .10)
      ..strokeWidth = .5;
    for (var n = 0.0; n < 360; n += 18) {
      c.drawLine(Offset(n, 0), Offset(n, 360), grid);
      c.drawLine(Offset(0, n), Offset(360, n), grid);
    }
    c.drawOval(
      const Rect.fromLTWH(27, 312, 306, 39),
      Paint()
        ..color = const Color(0xe9000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );

    final left = Path()
      ..moveTo(41, 322)
      ..lineTo(57, 161)
      ..quadraticBezierTo(66, 150, 82, 158)
      ..lineTo(78, 313)
      ..lineTo(94, 323)
      ..close();
    c.drawPath(
      left,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xff313b41), Color(0xff9ca7ae), Color(0xff272f34)],
        ).createShader(const Rect.fromLTWH(41, 155, 46, 168)),
    );
    c.save();
    c.translate(360, 0);
    c.scale(-1, 1);
    c.drawPath(
      left,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xff546169), Color(0xffafb6b9), Color(0xff333d44)],
        ).createShader(const Rect.fromLTWH(42, 155, 54, 168)),
    );
    c.restore();

    const center = Offset(180, 175);
    final shake = _working ? math.pow(1 - progress, 2).toDouble() : 0.0;
    c.save();
    c.translate(center.dx, center.dy);
    c.rotate(math.sin(progress * 12 * math.pi) * shake * .13);
    c.translate(-center.dx, -center.dy);
    final sphere = Rect.fromCircle(center: center, radius: 137);
    c.drawCircle(
      center,
      137,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.53, -.66),
          radius: 1.10,
          colors: [
            Color(0xff485763),
            Color(0xff162026),
            Color(0xff050709),
            Color(0xff010305),
            Color(0xff253039),
          ],
          stops: [0, .25, .57, .85, 1],
        ).createShader(sphere),
    );
    c.drawCircle(
      center,
      136,
      Paint()
        ..color = const Color(0xff34404b)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    final reflection = Path()
      ..moveTo(63, 146)
      ..cubicTo(74, 86, 112, 59, 163, 52)
      ..quadraticBezierTo(112, 73, 86, 133)
      ..quadraticBezierTo(77, 148, 63, 146)
      ..close();
    c.drawPath(
      reflection,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x91edf9ff), Color(0x0a99c3d6)],
        ).createShader(sphere),
    );

    _drawWindow(c, const Offset(180, 179), shake);
    c.restore();

    for (final x in [62.0, 298.0]) {
      _metal(
        c,
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, 173), width: 22, height: 32),
          const Radius.circular(5),
        ),
      );
      _bolt(c, Offset(x, 173), 7);
    }
    _metal(
      c,
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(34, 308, 292, 28),
        const Radius.circular(8),
      ),
    );
    for (final x in [52.0, 308.0]) {
      _bolt(c, Offset(x, 319), 6);
    }
    _metal(
      c,
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(154, 23, 52, 12),
        const Radius.circular(4),
      ),
      warm: true,
    );
    final lamp = _working
        ? const Color(0xffffad47)
        : revealed
        ? accent
        : const Color(0xff60716f);
    final glow = _working
        ? .35 + .32 * math.sin(progress * 6 * math.pi).abs()
        : revealed
        ? .48
        : .13;
    c.drawCircle(
      const Offset(180, 19),
      10,
      Paint()
        ..color = lamp.withValues(alpha: glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(173, 10, 14, 15),
        const Radius.circular(6),
      ),
      Paint()..color = lamp,
    );
    c.restore();
  }

  void _drawWindow(Canvas c, Offset at, double shake) {
    const radius = 90.0;
    final rim = Rect.fromCircle(center: at, radius: radius + 7);
    c.drawCircle(
      at,
      radius + 7,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xff819198), Color(0xff05090b), Color(0xff43535e)],
        ).createShader(rim),
    );
    final glass = Rect.fromCircle(center: at, radius: radius);
    c.save();
    c.clipPath(Path()..addOval(glass));
    c.drawCircle(
      at,
      radius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(.02, .60),
          radius: .86,
          colors: [Color(0xff1765b2), Color(0xff092751), Color(0xff050e24)],
          stops: [0, .63, 1],
        ).createShader(glass),
    );
    final y = at.dy - 26;
    final wave = math.sin(progress * 8 * math.pi) * (revealed ? 0 : shake * 20);
    final surface = Path()
      ..moveTo(glass.left, y - wave)
      ..cubicTo(
        at.dx - 40,
        y + 9 + wave,
        at.dx + 45,
        y - 12 - wave * .5,
        glass.right,
        y + wave,
      );
    final liquid = Path.from(surface)
      ..lineTo(glass.right, glass.bottom)
      ..lineTo(glass.left, glass.bottom)
      ..close();
    c.drawPath(
      liquid,
      Paint()
        ..shader =
            const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x995aabff), Color(0x221c6bf0), Color(0x8e030d4d)],
              stops: [0, .35, 1],
            ).createShader(
              Rect.fromLTRB(glass.left, y - 15, glass.right, glass.bottom),
            ),
    );
    c.drawPath(
      surface,
      Paint()
        ..color = const Color(0xb57dd6ff)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    if (face != null) {
      final rising = (progress - .18).clamp(0.0, .82) / .82;
      final eased = Curves.easeOutCubic.transform(rising);
      final bob = _working
          ? math.sin(progress * 10 * math.pi) * (1 - progress)
          : 0.0;
      final flip = _working
          ? math.cos(progress * 7 * math.pi) * (1 - eased) + eased
          : 1.0;
      c.save();
      c.translate(at.dx + bob * 22, at.dy + 72 * (1 - eased) + bob * 10);
      c.rotate(-.08 + bob * 1.3);
      c.scale(math.max(.21, flip.abs()), 1);
      final die = Path()
        ..moveTo(0, -55)
        ..quadraticBezierTo(4, -55, 7, -48)
        ..lineTo(58, 37)
        ..quadraticBezierTo(63, 46, 55, 46)
        ..lineTo(-55, 46)
        ..quadraticBezierTo(-63, 46, -58, 37)
        ..lineTo(-7, -48)
        ..quadraticBezierTo(-4, -55, 0, -55)
        ..close();
      c.drawPath(
        die.shift(const Offset(2, 6)),
        Paint()..color = const Color(0xff123d78),
      );
      c.drawPath(
        die,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: revealed
                ? const [
                    Color(0xffa7dcff),
                    Color(0xff549fe7),
                    Color(0xff3078be),
                  ]
                : const [
                    Color(0xff4c91c7),
                    Color(0xff2261a0),
                    Color(0xff18446b),
                  ],
          ).createShader(const Rect.fromLTWH(-60, -55, 120, 102)),
      );
      c.drawPath(
        die,
        Paint()
          ..color = const Color(0x8888caff)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
      if (revealed) {
        final letters = TextPainter(
          text: TextSpan(
            text: face,
            style: const TextStyle(
              color: Color(0xff081f3b),
              fontFamily: 'Roboto',
              fontSize: 9.5,
              height: 1.08,
              letterSpacing: .3,
              fontWeight: FontWeight.w900,
            ),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        )..layout(minWidth: 94, maxWidth: 94);
        letters.paint(c, Offset(-47, 19 - letters.height / 2));
        letters.dispose();
      }
      c.restore();
    }

    for (var i = 0; i < 11; i++) {
      final x = at.dx + ((i * 53) % 137) - 68.0;
      final bob = shake * 14 * math.sin(progress * 13 + i);
      final height = y + 9 + ((i * 23) % 70) + bob;
      c.drawCircle(
        Offset(x, height),
        1 + (i % 4) * .4,
        Paint()
          ..color = const Color(0x8278c8ff)
          ..style = PaintingStyle.stroke
          ..strokeWidth = .7,
      );
    }
    c.drawCircle(
      at,
      radius,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x00000109), Color(0x00000109), Color(0xba01030c)],
          stops: [0, .77, 1],
        ).createShader(glass),
    );
    c.drawArc(
      glass.deflate(6),
      3.52,
      1.03,
      false,
      Paint()
        ..color = const Color(0x90a2cfff)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    c.drawArc(
      glass.deflate(6),
      .43,
      .54,
      false,
      Paint()
        ..color = const Color(0x66a2cfff)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    c.restore();
  }

  @override
  bool shouldRepaint(_InstrumentPainter old) =>
      old.progress != progress ||
      old.revealed != revealed ||
      old.face != face ||
      old.accent != accent;
}
