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
  testWidgets('both tools open from FUN? on a phone; games remain', (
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

  test('search finds both tools with their joke names and labels them Fun', () {
    final registry = buildSearchRegistry(AppThemeController());
    final engine = MainMenuSearchEngine();
    for (final (query, prank) in [
      ('magic 8 ball', OfficePrank.decision),
      ('deadline dartboard', OfficePrank.schedule),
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
  });

  test('next release notes include both pranks', () {
    final releases = parseReleaseNotes(
      File('assets/release_notes.md').readAsStringSync(),
    );
    expect(releases.first.version, 'v1.0.13');
    expect(releases.first.buildNumber, '14');
    expect(
      releases.first.sections.single.entries.single,
      contains('Project Schedule Estimator'),
    );
  });
}
