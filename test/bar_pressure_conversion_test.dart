import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ultimate_window_engineer_tool/conversions/unit_conversions.dart';
import 'package:ultimate_window_engineer_tool/convert_it_page.dart';
import 'package:ultimate_window_engineer_tool/home/search/main_menu_search_engine.dart';

void main() {
  ConversionTool to(String unit) => conversionTools.singleWhere(
    (tool) =>
        tool.fromUnit == 'bar' &&
        tool.toUnit == unit &&
        tool.category == ConversionCategory.pressureAir,
  );

  test('converts bar to and from every pressure unit', () {
    const equivalents = {
      'psi': 14.50377378,
      'psf': 2088.54342333,
      'kPa': 100.0,
      'Pa': 100000.0,
      'in. w.c.': 401.48854735,
    };

    for (final entry in equivalents.entries) {
      final conversion = to(entry.key);
      expect(conversion.toFn(1), closeTo(entry.value, 1e-7));
      expect(conversion.fromFn(entry.value), closeTo(1, 1e-9));
      expect(conversion.fromFn(conversion.toFn(2.5)), closeTo(2.5, 1e-12));
    }
    expect(to('Pa').convert(Direction.from, 1), '0.00001 bar');
    expect(to('kPa').convert(Direction.from, 100), '1 bar');
    expect(to('psi').convert(Direction.to, 1), '14.503774 psi');
  });

  test('main search calculates a bar conversion directly', () {
    final hits = MainMenuSearchEngine().buildHits(
      query: '1 bar to psi',
      entries: const [],
      onOpenEntry: (_) {},
      onOpenConvertIt: () {},
    );
    expect(hits.first.title, '1 bar → 14.503774 psi');
  });

  testWidgets('the pressure converter displays the bar result', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: ConverItPage(initialToolLabel: 'bar ↔ PSI', initialValue: 1),
      ),
    );
    await tester.tap(find.text('Run Conversion'));
    await tester.pump();
    expect(find.text('14.503774 psi'), findsOneWidget);
  });
}
