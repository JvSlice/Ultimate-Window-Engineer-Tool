import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../terminal_scaffold.dart';
import 'decision_instrument.dart';
import 'shake_source.dart';

enum OfficePrank {
  decision(
    title: 'Engineering Decision Advisor',
    action: 'Run Analysis',
    intro:
        'Think of a yes-or-no question. Submit it to the Department of Engineering Judgment.',
    working: 'Consulting the tolerance stack…',
    disclaimer: 'Office satire. Not engineering advice or approval.',
  ),
  schedule(
    title: 'Project Schedule Estimator',
    action: 'Generate Estimate',
    intro: 'A schedule forecast powered by one dart and zero project data.',
    working: 'Applying the schedule model…',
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
    duration: Duration(milliseconds: _isDecision ? 1500 : 700),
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
                    maxWidth: _isDecision ? 330 : 246,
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
                          return CustomPaint(
                            painter: _ScheduleBoardPainter(
                              accent: colors.primary,
                              hit: _selected,
                              travel: _running ? _motion.value : 1,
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

class _ScheduleBoardPainter extends CustomPainter {
  const _ScheduleBoardPainter({
    required this.accent,
    required this.hit,
    required this.travel,
  });

  final Color accent;
  final int? hit;
  final double travel;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.42;
    final board = Rect.fromCircle(center: center, radius: radius);
    final sweep = 2 * math.pi / _wedges.length;
    final arrived = travel >= 1;
    const first = -math.pi / 2;
    Offset atAngle(double angle, double distance) =>
        center + Offset(math.cos(angle), math.sin(angle)) * distance;

    for (var i = 0; i < _wedges.length; i++) {
      final start = first + i * sweep;
      final chosen = arrived && hit == i;
      canvas.drawArc(
        board,
        start,
        sweep,
        true,
        Paint()
          ..color = chosen
              ? accent.withValues(alpha: 0.54)
              : (i.isEven ? const Color(0xff132a25) : const Color(0xff20262c)),
      );
      canvas.drawArc(
        board,
        start,
        sweep,
        true,
        Paint()
          ..color = accent.withValues(alpha: 0.70)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      final label = TextPainter(
        text: TextSpan(
          text: _wedges[i].label,
          style: TextStyle(
            color: Colors.white,
            fontSize: radius * 0.105,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      label.paint(
        canvas,
        atAngle(start + sweep / 2, radius * 0.68) -
            Offset(label.width / 2, label.height / 2),
      );
      label.dispose();
    }

    canvas.drawCircle(
      center,
      radius * 0.23,
      Paint()..color = const Color(0xff6e2b34),
    );
    canvas.drawCircle(
      center,
      radius * 0.10,
      Paint()
        ..color = arrived && hit == _wedges.length
            ? accent
            : const Color(0xfff59194),
    );

    final targetIndex = hit;
    if (targetIndex == null) return;
    final target = targetIndex == _wedges.length
        ? center
        : atAngle(first + (targetIndex + 0.5) * sweep, radius * 0.36);
    final launch = center + Offset(radius * 0.79, radius * 0.94);
    final progress = Curves.easeIn.transform(travel);
    final tip = Offset.lerp(launch, target, progress)!;
    final shaft = Offset(radius * 0.27, radius * 0.18);
    final tail = tip + shaft;
    canvas.drawLine(
      tip,
      tail,
      Paint()
        ..color = const Color(0xffffe6a0)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      Path()
        ..moveTo(tail.dx, tail.dy)
        ..lineTo(tail.dx + radius * 0.03, tail.dy - radius * 0.10)
        ..lineTo(tail.dx - radius * 0.08, tail.dy - radius * 0.06)
        ..lineTo(tail.dx - radius * 0.06, tail.dy + radius * 0.04)
        ..close(),
      Paint()..color = const Color(0xffffb64e),
    );
    canvas.drawCircle(tip, 2.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _ScheduleBoardPainter oldDelegate) =>
      accent != oldDelegate.accent ||
      hit != oldDelegate.hit ||
      travel != oldDelegate.travel;
}
