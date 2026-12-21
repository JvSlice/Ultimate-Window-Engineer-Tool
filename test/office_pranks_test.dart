import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ultimate_window_engineer_tool/app_theme.dart';
import 'package:ultimate_window_engineer_tool/fun/office_prank_page.dart';
import 'package:ultimate_window_engineer_tool/home/main_menu_page.dart';
import 'package:ultimate_window_engineer_tool/home/search/main_menu_search_engine.dart';
import 'package:ultimate_window_engineer_tool/home/search/search_registry.dart';
import 'package:ultimate_window_engineer_tool/release_notes/release_notes_parser.dart';

class _FixedRandom implements math.Random {
  _FixedRandom(this.index);

  final int index;

  @override
  int nextInt(int max) => index % max;

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

void main() {
  testWidgets('all office tools open from FUN? on a phone; games remain', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 780);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(home: MainMenuPage(themeController: AppThemeController())),
    );
    await tester.tap(find.text('FUN?'));
    await tester.pumpAndSettle();

    for (final name in [
      'Revenge of the Wookiee',
      'Holo Chess / Dejarik',
      'Viking Chess',
    ]) {
      expect(find.text(name), findsOneWidget);
    }

    for (final prank in OfficePrank.values) {
      await tester.tap(find.text(prank.title));
      await tester.pumpAndSettle();
      expect(find.text(prank.disclaimer), findsOneWidget);
      await tester.tap(find.text(prank.action));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(prank.working), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text(prank.working), findsNothing);
      expect(find.text('Awaiting input.'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.text('Fun Links'), findsOneWidget);
    }
  });

  testWidgets(
    'eight ball reveals a result and reruns without an immediate repeat',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          home: OfficePrankPage(
            prank: OfficePrank.decision,
            random: _FixedRandom(0),
          ),
        ),
      );
      final action = find.text('Run Analysis');
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text('Yes, pending three signatures.'), findsOneWidget);
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(
        find.text('No. The spreadsheet is just formatted convincingly.'),
        findsOneWidget,
      );
      expect(find.text('Yes, pending three signatures.'), findsNothing);
    },
  );

  testWidgets(
    'dartboard bullseye is Yesterday and reduced motion skips the wait',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: child!,
          ),
          home: OfficePrankPage(
            prank: OfficePrank.schedule,
            random: _FixedRandom(6),
          ),
        ),
      );
      await tester.tap(find.text('Generate Estimate'));
      await tester.pump();
      expect(find.text('Yesterday.'), findsOneWidget);
      expect(find.text(OfficePrank.schedule.working), findsNothing);
    },
  );

  testWidgets('dart flies on a short phone viewport and reveals only once', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 667);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        home: OfficePrankPage(
          prank: OfficePrank.schedule,
          random: _FixedRandom(0),
        ),
      ),
    );
    final button = find.widgetWithText(OutlinedButton, 'Generate Estimate');
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 420));
    expect(find.text(OfficePrank.schedule.working), findsOneWidget);
    expect(tester.widget<OutlinedButton>(button).onPressed, isNull);
    expect(find.text('Friday, allegedly.'), findsNothing);
    await tester.pumpAndSettle();
    expect(find.text('Friday, allegedly.'), findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('After Procurement replies.'), findsOneWidget);
    expect(find.text('Friday, allegedly.'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('corporate memo animates, locks input, and does not repeat', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 667);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        home: OfficePrankPage(
          prank: OfficePrank.excuse,
          random: _FixedRandom(0),
        ),
      ),
    );
    final button = find.widgetWithText(OutlinedButton, 'Generate Excuse');
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(OfficePrank.excuse.working), findsOneWidget);
    expect(tester.widget<OutlinedButton>(button).onPressed, isNull);
    expect(find.textContaining('unscheduled alignment'), findsNothing);
    await tester.pumpAndSettle();
    expect(find.textContaining('unscheduled alignment'), findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.textContaining('meeting minutes'), findsOneWidget);
    expect(find.textContaining('unscheduled alignment'), findsNothing);
    expect(find.text('Enable Shake'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('corporate memo honors reduced motion', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: OfficePrankPage(
          prank: OfficePrank.excuse,
          random: _FixedRandom(23),
        ),
      ),
    );
    await tester.tap(find.text('Generate Excuse'));
    await tester.pump();
    expect(find.textContaining('compliance matrix'), findsOneWidget);
    expect(find.text(OfficePrank.excuse.working), findsNothing);
  });

  testWidgets('shake opt-in shares the button reveal and detaches on exit', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    VoidCallback? onShake;
    var count = 0;
    var stopped = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: OfficePrankPage(
          prank: OfficePrank.decision,
          random: _FixedRandom(0),
          shakeListener: (callback) async {
            count++;
            onShake = callback;
            return () => stopped++;
          },
        ),
      ),
    );

    expect(count, 0);
    await tester.ensureVisible(find.text('Enable Shake'));
    await tester.tap(find.text('Enable Shake'));
    await tester.pumpAndSettle();
    expect(count, 1);
    expect(find.text('Disable Shake'), findsOneWidget);
    onShake!();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(OfficePrank.decision.working), findsOneWidget);
    onShake!(); // A second impulse cannot replace an in-flight result.
    await tester.pumpAndSettle();
    expect(find.text('Yes, pending three signatures.'), findsOneWidget);

    await tester.ensureVisible(find.text('Run Analysis'));
    await tester.tap(find.text('Run Analysis'));
    await tester.pumpAndSettle();
    expect(
      find.text('No. The spreadsheet is just formatted convincingly.'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('Disable Shake'));
    await tester.tap(find.text('Disable Shake'));
    await tester.pumpAndSettle();
    expect(stopped, 1);
    onShake!();
    await tester.pumpAndSettle();
    expect(
      find.text('No. The spreadsheet is just formatted convincingly.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Enable Shake'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const MaterialApp(home: SizedBox.shrink()));
    expect(stopped, 2);
    onShake!();
    expect(tester.takeException(), isNull);
  });

  testWidgets('blocked motion keeps the reduced-motion button working', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: OfficePrankPage(
          prank: OfficePrank.decision,
          random: _FixedRandom(0),
          shakeListener: (_) async => null,
        ),
      ),
    );
    await tester.ensureVisible(find.text('Enable Shake'));
    await tester.tap(find.text('Enable Shake'));
    await tester.pumpAndSettle();
    expect(
      find.text('Motion is unavailable. Run Analysis still works.'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('Run Analysis'));
    await tester.tap(find.text('Run Analysis'));
    await tester.pump();
    expect(find.text('Yes, pending three signatures.'), findsOneWidget);
    expect(find.text(OfficePrank.decision.working), findsNothing);
  });

  test(
    'search finds all office tools by their joke names and labels them Fun',
    () {
      final registry = buildSearchRegistry(AppThemeController());
      final engine = MainMenuSearchEngine();
      for (final (query, prank) in [
        ('magic 8 ball', OfficePrank.decision),
        ('deadline dartboard', OfficePrank.schedule),
        ('corporate excuse generator', OfficePrank.excuse),
      ]) {
        final hits = engine.buildHits(
          query: query,
          entries: registry,
          onOpenEntry: (_) {},
          onOpenConvertIt: () {},
        );
        expect(hits.first.title, prank.title);
        expect(
          registry.singleWhere((entry) => entry.title == prank.title).category,
          'Fun',
        );
      }
    },
  );

  test('release notes describe the dartboard and earlier prank upgrades', () {
    final releases = parseReleaseNotes(
      File('assets/release_notes.md').readAsStringSync(),
    );
    expect(releases.first.version, 'v1.0.16');
    expect(releases.first.buildNumber, '17');
    expect(
      releases.first.sections.single.entries.single,
      contains('Corporate Response Advisor'),
    );
    expect(
      releases[1].sections.single.entries.single,
      contains('animated dart flight'),
    );
    expect(
      releases[2].sections.single.entries.single,
      contains('enable shake'),
    );
    expect(
      releases[3].sections.single.entries.single,
      contains('Project Schedule Estimator'),
    );
  });
}
