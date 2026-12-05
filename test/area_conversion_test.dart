import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ultimate_window_engineer_tool/convert_it_page.dart';
import 'package:ultimate_window_engineer_tool/conversions/area_conversion.dart';
import 'package:ultimate_window_engineer_tool/conversions/unit_conversions.dart';
import 'package:ultimate_window_engineer_tool/home/search/main_menu_search_engine.dart';

void main() {
  group('area conversions', () {
    test('defines all fifteen supported area units', () {
      expect(AreaUnit.values, hasLength(15));
    });

    test('builds one existing-style conversion tool for every unit pair', () {
      final tools = conversionTools
          .where((tool) => tool.category == ConversionCategory.area)
          .toList();
      expect(tools, hasLength(105));
      for (var fromIndex = 0; fromIndex < AreaUnit.values.length; fromIndex++) {
        for (
          var toIndex = fromIndex + 1;
          toIndex < AreaUnit.values.length;
          toIndex++
        ) {
          final from = AreaUnit.values[fromIndex];
          final to = AreaUnit.values[toIndex];
          expect(
            tools.any(
              (tool) =>
                  (tool.fromUnit == from.symbol && tool.toUnit == to.symbol) ||
                  (tool.fromUnit == to.symbol && tool.toUnit == from.symbol),
            ),
            isTrue,
            reason: '${from.symbol} and ${to.symbol} should have a conversion',
          );
        }
      }
    });

    test('uses the square feet to square inches pair as its first option', () {
      final defaultTool = conversionTools.firstWhere(
        (tool) => tool.category == ConversionCategory.area,
      );
      expect(defaultTool.label, 'Square Feet ↔ Square Inches');
      expect(defaultTool.convert(Direction.to, 1), '144 in²');
      expect(defaultTool.convert(Direction.from, 144), '1 ft²');
    });

    test('uses the requested reference conversions', () {
      expect(convertArea(1, AreaUnit.squareFeet, AreaUnit.squareInches), 144);
      expect(convertArea(4, AreaUnit.squareFeet, AreaUnit.squareInches), 576);
      expect(
        convertArea(1, AreaUnit.squareInches, AreaUnit.squareMillimeters),
        closeTo(645.16, 1e-10),
      );
      expect(convertArea(1, AreaUnit.squareYards, AreaUnit.squareFeet), 9);
      expect(convertArea(1, AreaUnit.acres, AreaUnit.squareFeet), 43560);
      expect(convertArea(1, AreaUnit.squareMiles, AreaUnit.acres), 640);
      expect(
        convertArea(1, AreaUnit.squareMiles, AreaUnit.squareFeet),
        closeTo(27878400, 1e-7),
      );
      expect(convertArea(1, AreaUnit.hectares, AreaUnit.squareMeters), 10000);
      expect(convertArea(1, AreaUnit.squareKilometers, AreaUnit.hectares), 100);
      expect(
        convertArea(1, AreaUnit.squareMeters, AreaUnit.squareMillimeters),
        1000000,
      );
      expect(
        convertArea(1, AreaUnit.squareCentimeters, AreaUnit.squareMillimeters),
        closeTo(100, 1e-12),
      );
      expect(
        convertArea(1, AreaUnit.squareInches, AreaUnit.squareMils),
        1000000,
      );
      expect(
        convertArea(1, AreaUnit.circularMils, AreaUnit.squareMils),
        closeTo(math.pi / 4, 1e-12),
      );
    });

    test('supports reverse and round-trip conversions', () {
      const input = 123.456;
      final converted = convertArea(
        input,
        AreaUnit.squareFeet,
        AreaUnit.squareMicrometers,
      );
      expect(
        convertArea(converted, AreaUnit.squareMicrometers, AreaUnit.squareFeet),
        closeTo(input, 1e-10),
      );
      expect(
        convertArea(144, AreaUnit.squareInches, AreaUnit.squareFeet),
        closeTo(1, 1e-12),
      );
    });

    test('handles zero, invalid, large, small, and scientific values', () {
      expect(convertArea(0, AreaUnit.squareFeet, AreaUnit.squareMiles), 0);
      expect(formatAreaValue(0), '0');
      expect(
        formatAreaValue(convertArea(1, AreaUnit.squareMeters, AreaUnit.squareMicrometers)),
        '1e+12',
      );
      final small = convertArea(
        1,
        AreaUnit.squareMicrometers,
        AreaUnit.squareMiles,
      );
      expect(small, greaterThan(0));
      expect(formatAreaValue(small), isNot('0'));
      expect(formatAreaValue(small), contains('e-'));
      expect(double.tryParse('1.25e-6'), 1.25e-6);
      expect(
        () => convertArea(double.nan, AreaUnit.squareFeet, AreaUnit.squareInches),
        throwsArgumentError,
      );
    });

    test('resolves unit names, symbols, and aliases', () {
      expect(findAreaUnit('Sq in'), AreaUnit.squareInches);
      expect(findAreaUnit('in²'), AreaUnit.squareInches);
      expect(findAreaUnit('square millimetres'), AreaUnit.squareMillimeters);
      expect(findAreaUnit('cmil'), AreaUnit.circularMils);
      expect(findAreaUnit('circular inches'), AreaUnit.circularInches);
      expect(findAreaUnit('ft'), isNull);
    });
  });

  group('area conversion search', () {
    final engine = MainMenuSearchEngine();

    test('converts any area units from an instant search query', () {
      final hits = engine.buildHits(
        query: '1 km2 to hectares',
        entries: const [],
        onOpenEntry: (_) {},
        onOpenConvertIt: () {},
      );
      expect(hits.first.title, '1 km2 → 100 ha');
    });

    test('supports scientific notation and engineering area units', () {
      final hits = engine.buildHits(
        query: '1e0 cmil to mil2',
        entries: const [],
        onOpenEntry: (_) {},
        onOpenConvertIt: () {},
      );
      expect(hits.first.title, startsWith('1 cmil → 0.785398163397 mil²'));
    });
  });

  testWidgets('Area retains the existing compact conversion layout on iPhone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ConvertItBody(
            accent: Colors.green,
            initialCategory: ConversionCategory.area,
          ),
        ),
      ),
    );

    expect(find.byType(DropdownButton<ConversionTool>), findsOneWidget);
    expect(find.text('To'), findsOneWidget);
    expect(find.text('From'), findsOneWidget);
    expect(find.byTooltip('Swap area units'), findsNothing);
    final valueField = find.byType(TextField).at(1);
    await tester.enterText(valueField, '1');
    await tester.tap(find.text('Run Conversion'));
    await tester.pumpAndSettle();
    expect(find.text('144 in²'), findsOneWidget);
  });
}
