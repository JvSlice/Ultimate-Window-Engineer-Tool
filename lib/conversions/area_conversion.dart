import 'dart:math' as math;

enum AreaUnitGroup { imperial, metric, specialty }

enum AreaUnit {
  squareInches(
    'Square Inches',
    'in²',
    0.00064516,
    AreaUnitGroup.imperial,
    ['square inch', 'sq in', 'sq. in.', 'in2', 'inch2', 'inches squared'],
  ),
  squareFeet(
    'Square Feet',
    'ft²',
    0.09290304,
    AreaUnitGroup.imperial,
    ['square foot', 'sq ft', 'sq. ft.', 'ft2', 'foot squared', 'feet squared'],
  ),
  squareYards(
    'Square Yards',
    'yd²',
    0.83612736,
    AreaUnitGroup.imperial,
    ['square yard', 'sq yd', 'yd2', 'yard squared', 'yards squared'],
  ),
  squareMiles(
    'Square Miles',
    'mi²',
    2589988.110336,
    AreaUnitGroup.imperial,
    ['square mile', 'sq mi', 'mi2', 'mile squared', 'miles squared'],
  ),
  acres(
    'Acres',
    'ac',
    4046.8564224,
    AreaUnitGroup.imperial,
    ['acre', 'acres', 'ac.'],
  ),
  squareMillimeters(
    'Square Millimeters',
    'mm²',
    0.000001,
    AreaUnitGroup.metric,
    [
      'square millimeter',
      'square millimeters',
      'square millimetre',
      'square millimetres',
      'sq mm',
      'sq. mm',
      'mm2',
    ],
  ),
  squareCentimeters(
    'Square Centimeters',
    'cm²',
    0.0001,
    AreaUnitGroup.metric,
    [
      'square centimeter',
      'square centimeters',
      'square centimetre',
      'square centimetres',
      'sq cm',
      'sq. cm',
      'cm2',
    ],
  ),
  squareDecimeters(
    'Square Decimeters',
    'dm²',
    0.01,
    AreaUnitGroup.metric,
    [
      'square decimeter',
      'square decimeters',
      'square decimetre',
      'square decimetres',
      'sq dm',
      'sq. dm',
      'dm2',
    ],
  ),
  squareMeters(
    'Square Meters',
    'm²',
    1,
    AreaUnitGroup.metric,
    [
      'square meter',
      'square meters',
      'square metre',
      'square metres',
      'sq m',
      'sq. m',
      'm2',
    ],
  ),
  squareKilometers(
    'Square Kilometers',
    'km²',
    1000000,
    AreaUnitGroup.metric,
    [
      'square kilometer',
      'square kilometers',
      'square kilometre',
      'square kilometres',
      'sq km',
      'sq. km',
      'km2',
    ],
  ),
  hectares(
    'Hectares',
    'ha',
    10000,
    AreaUnitGroup.metric,
    ['hectare', 'hectares'],
  ),
  squareMicrometers(
    'Square Micrometers',
    'µm²',
    0.000000000001,
    AreaUnitGroup.specialty,
    [
      'square micrometer',
      'square micrometers',
      'square micrometre',
      'square micrometres',
      'sq um',
      'um2',
      'micron squared',
      'microns squared',
    ],
  ),
  squareMils(
    'Square Mils',
    'mil²',
    0.00000000064516,
    AreaUnitGroup.specialty,
    ['square mil', 'sq mil', 'mil2', 'mils squared'],
  ),
  circularMils(
    'Circular Mils',
    'cmil',
    0.00000000064516 * math.pi / 4,
    AreaUnitGroup.specialty,
    ['circular mil', 'circular mils', 'cma'],
  ),
  circularInches(
    'Circular Inches',
    'circ in',
    0.00064516 * math.pi / 4,
    AreaUnitGroup.specialty,
    ['circular inch', 'circular inches', 'circ. in.', 'circular in'],
  );

  final String label;
  final String symbol;
  final double squareMetersFactor;
  final AreaUnitGroup group;
  final List<String> aliases;

  const AreaUnit(
    this.label,
    this.symbol,
    this.squareMetersFactor,
    this.group,
    this.aliases,
  );

  String get menuLabel => '$label ($symbol)';
}

double convertArea(double value, AreaUnit from, AreaUnit to) {
  if (!value.isFinite) throw ArgumentError.value(value, 'value');
  return value * from.squareMetersFactor / to.squareMetersFactor;
}

String formatAreaValue(double value) {
  if (value == 0) return '0';
  if (!value.isFinite) return value.toString();

  final formatted = value.toStringAsPrecision(12);
  if (!formatted.contains('e')) {
    return _trimDecimalZeros(formatted);
  }

  final parts = formatted.split('e');
  final mantissa = _trimDecimalZeros(parts.first);
  return '${mantissa}e${parts.last}';
}

AreaUnit? findAreaUnit(String raw) {
  final normalized = _normalizeAreaUnit(raw);
  for (final unit in AreaUnit.values) {
    if (_normalizeAreaUnit(unit.label) == normalized ||
        _normalizeAreaUnit(unit.symbol) == normalized ||
        unit.aliases.any((alias) => _normalizeAreaUnit(alias) == normalized)) {
      return unit;
    }
  }
  return null;
}

String _normalizeAreaUnit(String value) => value
    .toLowerCase()
    .replaceAll('µ', 'u')
    .replaceAll('²', '2')
    .replaceAll(RegExp(r'[^a-z0-9]+'), '');

String _trimDecimalZeros(String value) {
  if (!value.contains('.')) return value;
  return value.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
}
