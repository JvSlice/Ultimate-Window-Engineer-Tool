import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../terminal_scaffold.dart';
import 'decision_instrument.dart';
import 'shake_source.dart';

enum OfficePrank {
  decision(
    title: 'Engineering Decision Advisor',
    action: 'Run Analysis',
    intro: 'Think of a yes-or-no question. Submit it to the Department of Engineering Judgment.',
    working: 'Consulting the tolerance stack…',
    disclaimer: 'Office satire. Not engineering advice or approval.',
  ),
  schedule(
    title: 'Project Schedule Estimator',
    action: 'Generate Estimate',
    intro: 'A schedule forecast powered by one dart and zero project data.',
    working: 'Calculating the trajectory…',
    disclaimer: 'Office satire. Not a real estimate or commitment.',
  );

  const OfficePrank({
    required this.title,
    required this.action,
    required this.intro,
    required this.working,
    required this.disclaimer,
  });

  final String title;
  final String action;
  final String intro;
  final String working;
  final String disclaimer;
}

const _decisions = [
  'Yes, pending three signatures.',
  'No. The spreadsheet is just formatted convincingly.',
  'Outlook good. Nobody has opened the drawing yet.',
  'Ask again after the one person who knows gets back from lunch.',
  'Reply hazy. The model is in millimeters and the drawing is in inches.',
  'Probably. Now define “finished.”',
  'The prototype says yes. The tolerance stack says no.',
  'Yes, if “temporary” means the next ten years.',
];

// Short die faces echo the full answers in the accessible result panel.
const _dieFaces = [
  'YES.\nPENDING THREE\nSIGNATURES.',
  'NO.\nNICE SPREADSHEET.',
  'OUTLOOK\nGOOD.',
  'ASK AFTER\nLUNCH.',
  'REPLY\nHAZY.',
  'PROBABLY.',
  'CHECK THE\nTOLERANCES.',
  'YES.\nTEMPORARILY.',
];

const _wedges = [
  (label: 'FRIDAY', estimate: 'Friday, allegedly.'),
  (label: 'PURCH.', estimate: 'After Procurement replies.'),
  (label: 'Q4', estimate: 'Q4. Year TBD.'),
  (
    label: 'MONDAY',
    estimate: 'Next Monday. No specific Monday was identified.',
  ),
  (
    label: 'REV C',
    estimate: 'Two weeks after the drawing stops being revised.',
  ),
  (label: 'TBD', estimate: 'Right after the meeting to schedule the meeting.'),
];

class OfficePrankPage extends StatefulWidget {
  const OfficePrankPage({
    super.key,
    required this.prank,
    this.random,
    this.shakeListener,
  });

  final OfficePrank prank;
  final math.Random? random;
  final Future<VoidCallback?> Function(VoidCallback)? shakeListener;

  @override
  State<OfficePrankPage> createState() => _OfficePrankPageState();
}

class _OfficePrankPageState extends State<OfficePrankPage>
    with SingleTickerProviderStateMixin {
  late final _random = widget.random ?? math.Random();
  late final _motion = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _isDecision ? 1500 : 1350),
  );

  int? _selected;
  bool _running = false;
  bool _requestingShake = false;
  bool _shakeUnavailable = false;
  VoidCallback? _stopShake;

  bool get _canOfferShake =>
      _isDecision && (widget.shakeListener != null || shakeAvailable);

  Future<void> _toggleShake() async {
    if (_requestingShake) return;
    final stop = _stopShake;
    if (stop != null) {
      stop();
      setState(() => _stopShake = null);
      return;
    }
    setState(() {
      _requestingShake = true;
      _shakeUnavailable = false;
    });
    final unsubscribe = await (widget.shakeListener ?? listenForShake)(() {
      if (mounted &&
          _stopShake != null &&
          (ModalRoute.isCurrentOf(context) ?? true)) {
        _run();
      }
    });
    if (!mounted) {
      unsubscribe?.call();
      return;
    }
    setState(() {
      _requestingShake = false;
      _stopShake = unsubscribe;
      _shakeUnavailable = unsubscribe == null;
    });
  }

  bool get _isDecision => widget.prank == OfficePrank.decision;
  int get _outcomeCount => _isDecision ? _decisions.length : _wedges.length + 1;

  String? get _result {
    final selected = _selected;
    if (selected == null) return null;
    if (_isDecision) return _decisions[selected];
    if (selected == _wedges.length) return 'Yesterday.';
    return _wedges[selected].estimate;
  }

  Future<void> _run() async {
    if (_running) return;
    final previous = _selected;
    // Sample every other outcome equally so reruns don't repeat immediately.
    var next = _random.nextInt(_outcomeCount - (previous == null ? 0 : 1));
    if (previous != null && next >= previous) next++;

    final animate = !MediaQuery.disableAnimationsOf(context);
    setState(() {
      _selected = next;
      _running = animate;
    });
    if (!animate) {
      _motion.value = 1;
      return;
    }
    try {
      await _motion.forward(from: 0).orCancel;
    } on TickerCanceled {
      // The visitor left the page before the reveal.
      return;
    }
    if (mounted) setState(() => _running = false);
  }

  @override
  void dispose() {
    _stopShake?.call();
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prank = widget.prank;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final result = _result;
    return TerminalScaffold(
      title: prank.title,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Text(
                'FUN / NOT A REAL TOOL',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 10),
              Text(prank.intro, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 16),
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: _isDecision
                        ? 330
                        : math.min(
                            330.0,
                            MediaQuery.sizeOf(context).height * .45,
                          ),
                  ),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ExcludeSemantics(
                      child: AnimatedBuilder(
                        animation: _motion,
                        builder: (_, child) {
                          if (_isDecision) {
                            return DecisionInstrument(
                              progress: _running ? _motion.value : 1,
                              revealed: result != null && !_running,
                              face: _selected == null
                                  ? null
                                  : _dieFaces[_selected!],
                              accent: colors.primary,
                            );
                          }
                          return RepaintBoundary(
                            child: CustomPaint(
                              painter: _ScheduleBoardPainter(
                                accent: colors.primary,
                                hit: _selected,
                                travel: _running ? _motion.value : 1,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _running ? null : _run,
                icon: Icon(
                  _isDecision ? Icons.science_outlined : Icons.my_location,
                ),
                label: Text(prank.action),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
              ),
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.08),
                    border: Border.all(
                      color: colors.primary.withValues(alpha: 0.45),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      _running ? prank.working : (result ?? 'Awaiting input.'),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (_isDecision && result != null && !_running) ...[
                Text(
                  'CONFIDENCE: ADMINISTRATIVE',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              if (_canOfferShake) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: _requestingShake ? null : _toggleShake,
                    icon: const Icon(Icons.vibration),
                    label: Text(
                      _requestingShake
                          ? 'Waiting for motion permission…'
                          : _stopShake == null
                          ? 'Enable Shake'
                          : 'Disable Shake',
                    ),
                  ),
                ),
                if (_shakeUnavailable || _stopShake != null)
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      _shakeUnavailable
                          ? 'Motion is unavailable. Run Analysis still works.'
                          : 'Shake your device or tap Run Analysis.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                const SizedBox(height: 8),
              ],
              Text(prank.disclaimer, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

/// A shop-wall dartboard with six deadline sectors and a special bullseye.
class _ScheduleBoardPainter extends CustomPainter {
  const _ScheduleBoardPainter({
    required this.accent,
    required this.hit,
    required this.travel,
  });

  final Color accent;
  final int? hit;
  final double travel;
  static const _center = Offset(180, 183);
  static const _radius = 126.0;
  static const _first = -math.pi / 2;
  static const _sweep = 2 * math.pi / 6;
  static const _impact = .73;

  Offset _polar(double angle, double radius) =>
      _center + Offset(math.cos(angle), math.sin(angle)) * radius;

  Path _ringSegment(double start, double sweep, double inner, double outer) {
    return Path()
      ..moveTo(_polar(start, outer).dx, _polar(start, outer).dy)
      ..arcTo(
        Rect.fromCircle(center: _center, radius: outer),
        start,
        sweep,
        false,
      )
      ..lineTo(_polar(start + sweep, inner).dx, _polar(start + sweep, inner).dy)
      ..arcTo(
        Rect.fromCircle(center: _center, radius: inner),
        start + sweep,
        -sweep,
        false,
      )
      ..close();
  }

  void _label(
    Canvas c,
    String text,
    Offset center,
    double size,
    Color color, {
    FontWeight weight = FontWeight.w800,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'Roboto',
          fontSize: size,
          color: color,
          fontWeight: weight,
          letterSpacing: .35,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout();
    painter.paint(c, center - Offset(painter.width / 2, painter.height / 2));
    painter.dispose();
  }

  void _screw(Canvas c, Offset at) {
    c.drawCircle(at, 5, Paint()..color = const Color(0xff252017));
    c.drawCircle(
      at,
      4,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xffe7d0a2), Color(0xff6e5b3c)],
        ).createShader(Rect.fromCircle(center: at, radius: 4)),
    );
    c.drawLine(
      at - const Offset(2.5, 1),
      at + const Offset(2.5, 1),
      Paint()
        ..color = const Color(0xff382e22)
        ..strokeWidth = 1.2,
    );
  }

  @override
  void paint(Canvas c, Size size) {
    c.save();
    c.scale(size.width / 360, size.height / 360);
    final frame = RRect.fromRectAndRadius(
      const Rect.fromLTWH(1, 1, 358, 358),
      const Radius.circular(14),
    );
    c.clipRRect(frame);
    c.drawRRect(
      frame,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xff33251c), Color(0xff100e0b), Color(0xff61432c)],
        ).createShader(frame.outerRect),
    );
    final backing = RRect.fromRectAndRadius(
      const Rect.fromLTWH(9, 9, 342, 342),
      const Radius.circular(10),
    );
    c.drawRRect(
      backing,
      Paint()
        ..shader = const RadialGradient(
          radius: .9,
          colors: [Color(0xff534937), Color(0xff302b24), Color(0xff181611)],
        ).createShader(backing.outerRect),
    );
    c.save();
    c.clipRRect(backing);
    // Deterministic cork flecks and fiber marks. No random choices per frame.
    final grain = math.Random(193);
    for (var i = 0; i < 260; i++) {
      final x = 10 + grain.nextDouble() * 340;
      final y = 10 + grain.nextDouble() * 340;
      final length = 1 + grain.nextDouble() * 4;
      c.drawLine(
        Offset(x, y),
        Offset(x + length, y + grain.nextDouble() * 2),
        Paint()
          ..color = i.isEven ? const Color(0x289a8261) : const Color(0x35070302)
          ..strokeWidth = .8,
      );
    }
    c.restore();
    for (final p in [
      const Offset(18, 18),
      const Offset(342, 18),
      const Offset(18, 342),
      const Offset(342, 342),
    ]) {
      _screw(c, p);
    }
    final plate = RRect.fromRectAndRadius(
      const Rect.fromLTWH(45, 12, 270, 25),
      const Radius.circular(4),
    );
    c.drawRRect(
      plate,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xffd5bd8f), Color(0xff82704e), Color(0xffb8a17b)],
        ).createShader(plate.outerRect),
    );
    _label(
      c,
      'PROJECT DEADLINE BOARD',
      const Offset(180, 24.5),
      12,
      const Color(0xff211b16),
    );
    _screw(c, const Offset(53, 24.5));
    _screw(c, const Offset(307, 24.5));
    _label(
      c,
      'APPROVED BY GRAVITY',
      const Offset(180, 337),
      9,
      const Color(0xffcfbda1),
    );

    final arrived = hit != null && travel >= _impact;
    final impactAge = ((travel - _impact) / (1 - _impact)).clamp(0.0, 1.0);
    final tremor = arrived
        ? math.sin(impactAge * 6 * math.pi) * (1 - impactAge) * 1.8
        : 0.0;
    c.save();
    c.translate(tremor, -tremor * .45);
    c.drawCircle(
      _center + const Offset(3, 8),
      139,
      Paint()
        ..color = const Color(0xb5000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawCircle(
      _center,
      139,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xff857968), Color(0xff191919), Color(0xff534a3d)],
        ).createShader(Rect.fromCircle(center: _center, radius: 139)),
    );
    c.drawCircle(_center, 134, Paint()..color = const Color(0xff111412));
    c.drawCircle(
      _center,
      130,
      Paint()
        ..color = const Color(0xffa99e88)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    for (var i = 0; i < _wedges.length; i++) {
      final angle = _first + i * _sweep;
      final dark = i.isOdd;
      final section = _ringSegment(angle, _sweep, 22, _radius);
      c.drawPath(
        section,
        Paint()
          ..color = dark ? const Color(0xff303632) : const Color(0xffd5cbb0),
      );
      for (final ring in [(113.0, 126.0), (68.0, 77.0)]) {
        c.drawPath(
          _ringSegment(angle, _sweep, ring.$1, ring.$2),
          Paint()
            ..color = dark ? const Color(0xff285f45) : const Color(0xff8f3230),
        );
      }
      if (arrived && hit == i) {
        c.drawPath(section, Paint()..color = accent.withValues(alpha: .20));
        c.drawPath(
          section,
          Paint()
            ..color = accent
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }
    // Sparse short fibers give the playing surface a slightly worn feel.
    final fibers = math.Random(241);
    for (var i = 0; i < 280; i++) {
      final angle = fibers.nextDouble() * 2 * math.pi;
      final r = 24 + fibers.nextDouble() * 101;
      final pos = _polar(angle, r);
      c.drawLine(
        pos,
        pos + Offset(fibers.nextDouble() * 2 - 1, 1 + fibers.nextDouble() * 2),
        Paint()
          ..color = i.isEven ? const Color(0x26060000) : const Color(0x22ffffff)
          ..strokeWidth = .65,
      );
    }
    final wire = Paint()
      ..color = const Color(0xffb6b1a3)
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < _wedges.length; i++) {
      final a = _first + i * _sweep;
      c.drawLine(_polar(a, 22), _polar(a, _radius), wire);
      final labelAt = _polar(a + _sweep / 2, 95);
      final color = i.isOdd ? const Color(0xffeee8d9) : const Color(0xff28251e);
      _label(c, _wedges[i].label, labelAt, 10.8, color);
    }
    for (final ring in [22.0, 68.0, 77.0, 113.0, 126.0]) {
      c.drawCircle(_center, ring, wire);
    }
    c.drawCircle(_center, 21.5, Paint()..color = const Color(0xff2a684e));
    c.drawCircle(_center, 11, Paint()..color = const Color(0xffaf393b));
    c.drawCircle(_center, 11, wire);
    if (arrived && hit == _wedges.length) {
      c.drawCircle(_center, 22, Paint()..color = accent.withValues(alpha: .24));
      c.drawCircle(
        _center,
        22,
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );
    }

    if (hit != null) {
      // The impact is always in the same sector as the chosen joke.
      final target = hit == _wedges.length
          ? _center
          : _polar(_first + (hit! + .5) * _sweep, 48);
      final flight = (travel / _impact).clamp(0.0, 1.0);
      final t = Curves.easeInOutCubic.transform(flight);
      final start = const Offset(315, 351);
      final tip =
          Offset.lerp(start, target, t)! +
          Offset(0, -51 * math.sin(math.pi * t));
      final scale = 1.75 - .75 * t;
      final angle =
          .68 +
          (arrived
              ? .16 * math.sin(impactAge * 7 * math.pi) * (1 - impactAge)
              : -.21 * math.sin(t * math.pi));
      if (arrived && impactAge < 1) {
        c.drawCircle(
          target,
          3 + impactAge * 19,
          Paint()
            ..color = accent.withValues(alpha: .7 * (1 - impactAge))
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
      }
      if (arrived) {
        c.drawLine(
          target + const Offset(2, 3),
          target + const Offset(78, 54),
          Paint()
            ..color = const Color(0x70000000)
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
        );
      }
      _dart(c, tip, scale, angle);
    }
    c.restore();
    c.restore();
  }

  void _dart(Canvas c, Offset tip, double scale, double angle) {
    c.save();
    c.translate(tip.dx, tip.dy);
    c.rotate(angle);
    c.scale(scale, scale);
    final point = Path()
      ..moveTo(0, 0)
      ..lineTo(18, -1.6)
      ..lineTo(18, 1.6)
      ..close();
    c.drawPath(point, Paint()..color = const Color(0xffc6c9c6));
    final barrel = RRect.fromRectAndRadius(
      const Rect.fromLTWH(15, -4.8, 32, 9.6),
      const Radius.circular(3),
    );
    c.drawRRect(
      barrel,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xfff3deb0), Color(0xff967344), Color(0xff463623)],
        ).createShader(barrel.outerRect),
    );
    for (var x = 20.0; x < 45; x += 3.6) {
      c.drawLine(
        Offset(x, -4),
        Offset(x, 4),
        Paint()
          ..color = const Color(0xff57442a)
          ..strokeWidth = .85,
      );
    }
    c.drawLine(
      const Offset(47, 0),
      const Offset(74, 0),
      Paint()
        ..color = const Color(0xffb8b7ab)
        ..strokeWidth = 3.1,
    );
    final upper = Path()
      ..moveTo(64, 0)
      ..lineTo(72, -12)
      ..lineTo(87, -8)
      ..lineTo(81, 0)
      ..close();
    final lower = Path()
      ..moveTo(64, 0)
      ..lineTo(74, 11)
      ..lineTo(87, 7)
      ..lineTo(81, 0)
      ..close();
    c.drawPath(upper, Paint()..color = const Color(0xffc05236));
    c.drawPath(lower, Paint()..color = const Color(0xff733129));
    c.drawLine(
      const Offset(67, 0),
      const Offset(86, -8),
      Paint()
        ..color = const Color(0xffefaa83)
        ..strokeWidth = .8,
    );
    c.restore();
  }

  @override
  bool shouldRepaint(covariant _ScheduleBoardPainter oldDelegate) =>
      accent != oldDelegate.accent ||
      hit != oldDelegate.hit ||
      travel != oldDelegate.travel;
}
