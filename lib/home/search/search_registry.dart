import '../../app_theme.dart';
import '../../convert_it_page.dart';
import '../../conversions/area_conversion.dart';
import '../../conversions/unit_conversions.dart';
import '../../fabricate_it_page.dart';
import '../../fun/office_prank_page.dart';
import '../../fun_links_page.dart';
import '../../settings_page.dart';
import '../../window_testing_tools_page.dart';
import '../../reference/reference_home_page.dart';
import '../../release_notes/about_uwe_page.dart';
import '../../release_notes/version_history_page.dart';

// Fabrication
import '../../fabrication/drill_index_page.dart';
import '../../fabrication/drill_tap_Selector_page.dart';
import '../../fabrication/fastener_layout_calculator.dart';
import '../../fabrication/fraction_decimal_page.dart';
import '../../fabrication/lathe_speed_feed_page.dart';
import '../../fabrication/shielding_gas_page.dart';
import '../../fabrication/speed_feed_page.dart';
import '../../fabrication/stick_rod_page.dart';
import '../../fabrication/tig_tungsten_page.dart';
import '../../fabrication/weld_it_page.dart';
import '../../fabrication/weld_it/mig_setup_calc_page.dart';
import '../../fabrication/weld_it/stick_setup_calc_page.dart';
import '../../fabrication/weld_it/tig_setup_calc_page.dart';
import '../../fabrication/test_buck_calculator.dart';

// Window testing
import '../../window_testing_tools/astm_e1300_page.dart';
import '../../window_testing_tools/glass_deflection_page.dart';
import '../../window_testing_tools/rating_reference_page.dart';
import '../../window_testing_tools/structural_test_math_page.dart';
import '../../window_testing_tools/test_sequence_reference_page.dart';
import '../../window_testing_tools/spray_rack_pump_sizing_page.dart';

// Reference
import '../../reference/forklift_load_calculator_page.dart';
import '../../reference/forklift_suspended_boom_calculator_page.dart';
import '../../reference/fastener_torque_chart_page.dart';
import '../../reference/forge_calculator_page.dart';
import '../../reference/knife_bevel_calculator_page.dart';
import '../../reference/geometry_page.dart';
import '../../reference/geometry_2d_page.dart';
import '../../reference/geometry_3d_page.dart';
import '../../reference/geometry_shop_page.dart';
import '../../reference/materials/material_compare_page.dart';
import '../../reference/materials/material_reference_page.dart';
import '../../reference/physics_equations_page.dart';
import '../../reference/eletrical_tools/eletrical_reference_page.dart';
import '../../reference/eletrical_tools/eletrical_tools_page.dart';
import '../../reference/eletrical_tools/ohms_law_page.dart';
import '../../reference/eletrical_tools/power_law_page.dart';
import '../../reference/eletrical_tools/voltage_divider_page.dart';
import '../../reference/eletrical_tools/awg_reference_page.dart';
import '../../reference/eletrical_tools/battery_runtime_page.dart';
import '../../reference/eletrical_tools/appliance_power_reference_page.dart';
import '../../reference/physics/cantilever_beam_page.dart';
import '../../reference/physics/pulleys_page.dart';
import '../../reference/physics/section_i_page.dart';
import '../../reference/physics/thermal_expansion_page.dart';
import '../../reference/physics/torque_power_page.dart';
import '../../reference/physics/torque_wrench_extension_page.dart';
import '../../reference/physics/velocity_page.dart';
import '../../reference/rigging/cog_estimator_page.dart';
import '../../reference/rigging/hardware_reference_page.dart';
import '../../reference/rigging/hitch_type_reference.dart';
import '../../reference/rigging/rigging_home_page.dart';
import '../../reference/rigging/rigging_load_calculator_page.dart';
import '../../reference/rigging/sling_angle_reference.dart';
import '../../reference/rigging/sling_angle_visualizer.dart';
import '../../reference/rigging/unequal_load_page.dart';
import '../../reference/rigging/wll_calculator_page.dart';
import '../../reference/shapes/annulus_page.dart';
import '../../reference/shapes/circle_page.dart';
import '../../reference/shapes/rect_page.dart';
import '../../reference/shapes/right_triangle_page.dart';
import '../../reference/shapes/trapezoid_page.dart';
import '../../reference/shapes/triangle_solver_page.dart';
import '../../reference/shapes3d/box_page.dart';
import '../../reference/shapes3d/cone_page.dart';
import '../../reference/shapes3d/cylinder_page.dart';
import '../../reference/shapes3d/pipe_page.dart';
import '../../reference/shapes3d/sphere_page.dart';

import 'search_models.dart';

List<SearchEntry> buildSearchRegistry(AppThemeController themeController) {
  return [
    SearchEntry(
      title: 'Convert It',
      category: 'Conversions',
      description: 'Unit conversion hub for engineering measurements.',
      tags: [
        'convert',
        'conversion',
        'units',
        'psi',
        'psf',
        'in wc',
        'in w.c.',
        'iwc',
        'water column',
        'inches of water',
        'inches of water column',
        'kpa',
        'pa',
        'pressure',
        'test pressure',
        'air pressure',
        'water pressure',
        'length',
        'area',
        'volume',
        'temperature',
        'speed',
        'fps',
        'knots',
        'torque',
        'electrical',
      ],
      aliases: [
        'unit converter',
        'conversion calculator',
        'inches of water',
        'inch of water',
        'in water',
        'in wc',
        'in w.c.',
        'iwc',
        'water column',
        'inches water column',
      ],
      routeId: 'convert-it',
      builder: (_) => const ConverItPage(),
    ),
    SearchEntry(
      title: 'Fabricate It',
      category: 'Fabrication',
      description:
          'Fabrication tools hub for shop calculations and references.',
      tags: ['fabricate', 'fabrication', 'shop', 'machining', 'metal'],
      aliases: ['fabrication tools', 'shop tools'],
      routeId: 'fabricate-it',
      builder: (_) => const FabricateItPage(),
    ),
    SearchEntry(
      title: 'Reference It',
      category: 'Reference',
      description:
          'Reference hub for equations, materials, geometry, and tools.',
      tags: [
        'reference',
        'library',
        'lookup',
        'equations',
        'geometry',
        'materials',
        'electrical',
      ],
      aliases: ['reference library', 'engineering reference'],
      routeId: 'reference-it',
      builder: (_) => const ReferenceHomePage(),
    ),
    SearchEntry(
      title: 'Window Testing Tools',
      category: 'Window Testing',
      description:
          'Testing tools hub for glass, ratings, sequences, and pressure math.',
      tags: [
        'window testing',
        'test',
        'testing',
        'glass',
        'deflection',
        'rating',
        'sequence',
        'structural',
        'e1300',
      ],
      aliases: ['testing tools', 'window tests'],
      routeId: 'window-testing-tools',
      builder: (_) => const WindowTestingToolsPage(),
    ),
    SearchEntry(
      title: 'Drill Index',
      category: 'Fabrication',
      description: 'Letter, number, and fractional drill size reference.',
      tags: ['drill', 'index', 'bit', 'fractional drill', 'letter drill'],
      aliases: ['drill chart', 'drill sizes'],
      routeId: 'fabrication.drill-index',
      builder: (_) => const DrillIndexPage(),
    ),
    SearchEntry(
      title: 'Drill & Tap Selector',
      category: 'Fabrication',
      description: 'Tap drill, clearance, and thread engagement selector.',
      tags: [
        'tap',
        'tap drill',
        'drill tap',
        'clearance',
        'engagement',
        'thread',
        'threads',
        'screw',
        'fastener',
        'bolt',
        'sae',
        'metric',
        'hole',
      ],
      aliases: ['tap drill calculator', 'thread selector'],
      routeId: 'fabrication.drill-tap-selector',
      builder: (_) => const DrillTapSelectorPage(),
    ),
    SearchEntry(
      title: 'Speed & Feeds',
      category: 'Fabrication',
      description: 'RPM and IPM calculator for machining setup.',
      tags: ['speed', 'feed', 'feeds', 'rpm', 'ipm', 'sfm'],
      aliases: ['speeds and feeds', 'machining calculator'],
      routeId: 'fabrication.speed-feeds',
      builder: (_) => const SpeedFeedPage(),
    ),
    SearchEntry(
      title: 'Lathe Speed & Feed',
      category: 'Fabrication',
      description:
          'Turning RPM and feed-rate calculator with imperial and metric inputs.',
      tags: [
        'lathe',
        'turning',
        'turn',
        'rpm',
        'sfm',
        'speed',
        'feed',
        'feed rate',
        'surface speed',
        'spindle speed',
        'machining',
        'carbide',
        'hss',
      ],
      aliases: [
        'lathe calculator',
        'turning calculator',
        'spindle speed calculator',
        'lathe rpm',
        'lathe feed',
      ],
      routeId: 'fabrication.lathe-speed-feed',
      builder: (_) => const LatheSpeedFeedPage(),
    ),
    SearchEntry(
      title: 'Weld It',
      category: 'Fabrication',
      description: 'Welding settings and reference hub.',
      tags: ['weld', 'welding', 'mig', 'tig', 'stick'],
      aliases: ['welding tools', 'weld settings'],
      routeId: 'fabrication.weld-it',
      builder: (_) => const WeldItPage(),
    ),
    SearchEntry(
      title: 'TIG Tungsten',
      category: 'Fabrication',
      description: 'TIG tungsten electrode reference.',
      tags: ['tig tungsten', 'tungsten', 'electrode'],
      aliases: ['tungsten reference'],
      routeId: 'fabrication.tig-tungsten',
      builder: (_) => const TigTungstenPage(),
    ),
    SearchEntry(
      title: 'Shielding Gas',
      category: 'Fabrication',
      description: 'Shielding gas reference for welding setup.',
      tags: ['shielding gas', 'argon', 'co2', 'helium', 'gas mix'],
      aliases: ['welding gas', 'gas mix'],
      routeId: 'fabrication.shielding-gas',
      builder: (_) => const ShieldingGasPage(),
    ),
    SearchEntry(
      title: 'Stick Rods',
      category: 'Fabrication',
      description: 'Stick welding rod reference.',
      tags: ['stick rod', '7018', '6011', '6010', 'rod chart'],
      aliases: ['stick electrodes', 'welding rods'],
      routeId: 'fabrication.stick-rods',
      builder: (_) => const StickRodsPage(),
    ),
    SearchEntry(
      title: 'Fraction Calculator',
      category: 'Fabrication',
      description: 'Convert to and from fractions and decimals.',
      tags: [
        'fraction',
        'fractions',
        'decimal',
        'fraction calculator',
        'decimal to fraction',
        'fraction to decimal',
      ],
      aliases: ['decimal calculator', 'fraction decimal'],
      routeId: 'fabrication.fraction-calculator',
      builder: (_) => const FractionDecimalPage(),
    ),
    SearchEntry(
      title: 'Test Buck Calculator',
      category: 'Fabrication',
      description: 'Calculate lumber cut sizes for test bucks.',
      tags: [
        'test buck',
        'buck calculator',
        'lumber cuts',
        'rough opening buck',
        'caulk joint',
        'fab',
        'fabrication',
      ],
      aliases: ['buck cut calculator'],
      routeId: 'fabrication.test-buck-calculator',
      builder: (_) => const TestBuckCalculatorPage(),
    ),
    SearchEntry(
      title: 'Fastener Layout Calculator',
      category: 'Fabrication',
      description:
          'Calculate equal perimeter fastener and anchor spacing with cumulative layout dimensions.',
      tags: [
        'fastener layout',
        'fastener spacing',
        'anchor layout',
        'anchor spacing',
        'screw spacing',
        'screw layout',
        'window fasteners',
        'window anchors',
        'perimeter fasteners',
        'perimeter anchors',
        'fastener locations',
        'anchor locations',
        'on center',
        'oc spacing',
        'o.c. spacing',
        'buck fasteners',
        'window layout',
        '16 inch on center',
      ],
      aliases: [
        'fastener calculator',
        'anchor calculator',
        'window anchor layout',
        'buck anchor spacing',
      ],
      routeId: 'fabrication.fastener-layout-calculator',
      builder: (_) => const FastenerLayoutCalculatorPage(),
    ),
    SearchEntry(
      title: 'MIG Setup Calculator',
      category: 'Fabrication',
      description:
          'MIG voltage, wire speed, wire size, gas, and polarity setup.',
      tags: [
        'mig',
        'mig calc',
        'mig calculator',
        'mig setup',
        'mig settings',
        'wire speed',
        'voltage',
        'welding',
        'weld it',
        'gmaw',
      ],
      aliases: ['mig settings', 'gmaw calculator'],
      routeId: 'fabrication.mig-setup-calculator',
      builder: (_) => const MigSetupCalcPage(),
    ),
    SearchEntry(
      title: 'Stick Setup Calculator',
      category: 'Fabrication',
      description: 'Stick polarity, rod choices, and amperage setup.',
      tags: [
        'stick',
        'stick calc',
        'stick calculator',
        'stick setup',
        'stick settings',
        'rod',
        'rod choice',
        'electrode',
        'amp',
        'amps',
        'amperage',
        'smaw',
        'welding',
        'weld it',
      ],
      aliases: ['smaw calculator', 'stick settings'],
      routeId: 'fabrication.stick-setup-calculator',
      builder: (_) => const StickSetupCalcPage(),
    ),
    SearchEntry(
      title: 'TIG Setup Calculator',
      category: 'Fabrication',
      description:
          'TIG polarity, amps, tungsten type, and tungsten size setup.',
      tags: [
        'tig',
        'tig calc',
        'tig calculator',
        'tig setup',
        'tig settings',
        'tungsten',
        'tungsten size',
        'tungsten type',
        'gtaw',
        'amp',
        'amps',
        'amperage',
        'welding',
        'weld it',
      ],
      aliases: ['gtaw calculator', 'tig settings'],
      routeId: 'fabrication.tig-setup-calculator',
      builder: (_) => const TigSetupCalcPage(),
    ),
    SearchEntry(
      title: 'Glass & Deflection',
      category: 'Window Testing',
      description: 'Glass and deflection checks for window testing work.',
      tags: ['glass', 'deflection', 'glass deflection'],
      aliases: ['glass deflection'],
      routeId: 'window-testing.glass-deflection',
      builder: (_) => const GlassDeflectionPage(),
    ),
    SearchEntry(
      title: 'ASTM E1300',
      category: 'Window Testing',
      description: 'ASTM E1300 glass reference.',
      tags: ['e1300', 'astm e1300', 'glass standard'],
      aliases: ['glass standard', 'e1300 reference'],
      routeId: 'window-testing.astm-e1300',
      builder: (_) => const AstmE1300Page(),
    ),
    SearchEntry(
      title: 'Structural Test Math',
      category: 'Window Testing',
      description:
          'Structural testing calculations for load and pressure math.',
      tags: ['structural', 'test math', 'load', 'pressure math'],
      aliases: ['structural pressure', 'test calculations'],
      routeId: 'window-testing.structural-test-math',
      builder: (_) => const StructuralTestMathPage(),
    ),
    SearchEntry(
      title: 'Rating Reference',
      category: 'Window Testing',
      description: 'DP, PG, design pressure, and performance grade reference.',
      tags: ['rating', 'dp', 'pg', 'design pressure', 'performance grade'],
      aliases: ['dp reference', 'performance grade'],
      routeId: 'window-testing.rating-reference',
      builder: (_) => const RatingReferencePage(),
    ),
    SearchEntry(
      title: 'Test Sequence Reference',
      category: 'Window Testing',
      description: 'Testing order, sequence, and procedure reference.',
      tags: ['sequence', 'test sequence', 'procedure', 'order'],
      aliases: ['test procedure', 'testing sequence'],
      routeId: 'window-testing.test-sequence-reference',
      builder: (_) => const TestSequenceReferencePage(),
    ),
    SearchEntry(
      title: 'Spray Rack Pump Sizing',
      category: 'Window Testing',
      description: 'Estimate spray rack flow, pressure, and pump size.',
      tags: [
        'spray rack',
        'pump sizing',
        'water spray',
        'astm e331',
        'astm e1105',
        'spray nozzle',
        'window testing',
      ],
      aliases: ['water spray pump', 'spray rack calculator'],
      routeId: 'window-testing.spray-rack-pump-sizing',
      builder: (_) => const SprayRackPumpSizingPage(),
    ),
    SearchEntry(
      title: 'Physics Equations',
      category: 'Reference',
      description: 'Physics and engineering equations hub.',
      tags: ['physics', 'equations', 'beam', 'torque', 'velocity'],
      aliases: ['engineering equations'],
      routeId: 'reference.physics-equations',
      builder: (_) => const PhysicsEquationsPage(),
    ),
    SearchEntry(
      title: 'Forge Calculator',
      category: 'Reference',
      description:
          'Calculate starting stock cutoff length for forging with material loss.',
      tags: [
        'forge',
        'forging',
        'blacksmith',
        'bladesmith',
        'drawing out',
        'draw length',
        'cutoff length',
        'starting stock',
        'material volume',
        'stock calculation',
      ],
      aliases: ['forging calculator', 'forge stock calculator'],
      routeId: 'reference.forge-calculator',
      builder: (_) => const ForgeCalculatorPage(),
    ),
    SearchEntry(
      title: 'Knife Bevel & Grinding Setup',
      category: 'Reference It',
      description:
          'Calculate knife bevel angles and heights, calibrate a fixed-angle grinding block, and compare knife grinding jigs.',
      tags: [
        'knife',
        'blade',
        'bevel',
        'grind',
        'grinding',
        'hollow',
        'convex',
        'scandi',
        'saber',
        'chisel',
        'bladesmithing',
        'full flat grind',
        'knife grinding jig',
      ],
      aliases: [
        'knife bevel calculator',
        'bevel calculator',
        'grinding angle',
        'grinding block',
        'knife grinding jig',
        'grinding angle calculator',
        'blade grind setup',
        'belt grinder angle',
      ],
      routeId: 'reference.knife-bevel-calculator',
      builder: (_) => const KnifeBevelCalculatorPage(),
    ),
    SearchEntry(
      title: 'Torque & Power',
      category: 'Reference',
      description: 'Torque, horsepower, RPM, and power relationships.',
      tags: ['torque', 'horsepower', 'rpm torque', 'power torque'],
      aliases: ['torque calculator', 'horsepower calculator'],
      routeId: 'reference.physics.torque-power',
      builder: (_) => const TorquePowerPage(),
    ),
    SearchEntry(
      title: 'Torque Wrench Extension Calculator',
      category: 'Reference',
      description:
          'Calculate torque wrench settings for crowfoot and inline torque adapters.',
      tags: [
        'torque wrench',
        'torque extension',
        'crowfoot',
        'crows foot',
        'torque adapter',
        'wrench setting',
        'extension angle',
        'inline extension',
        '90 degree extension',
        'torque correction',
        'torque calculator',
        'in-lb',
        'ft-lb',
        'nm',
        'n m',
      ],
      aliases: [
        'crowfoot calculator',
        'torque wrench adapter',
        'torque wrench correction',
        'extension torque calculator',
      ],
      routeId: 'reference.physics.torque-wrench-extension',
      builder: (_) => const TorqueWrenchExtensionPage(),
    ),
    SearchEntry(
      title: 'Fastener Torque Chart',
      category: 'Reference',
      description:
          'General reference torque chart by fastener size, grade, and dry or lubricated condition.',
      tags: [
        'fastener torque',
        'bolt torque',
        'screw torque',
        'torque chart',
        'recommended torque',
        'grade 2',
        'grade 5',
        'grade 8',
        'stainless torque',
        'metric torque',
        'class 8.8',
        'class 10.9',
        'class 12.9',
        'dry torque',
        'lubricated torque',
        'plated torque',
      ],
      aliases: [
        'bolt torque chart',
        'fastener torque table',
        'recommended bolt torque',
        'screw torque chart',
      ],
      routeId: 'reference.fastener-torque-chart',
      builder: (_) => const FastenerTorqueChartPage(),
    ),
    SearchEntry(
      title: 'Cantilever Beam',
      category: 'Reference',
      description: 'Cantilever beam calculations.',
      tags: ['cantilever', 'beam', 'deflection beam'],
      aliases: ['beam deflection'],
      routeId: 'reference.physics.cantilever-beam',
      builder: (_) => const CantileverBeamPage(),
    ),
    SearchEntry(
      title: 'Pulleys',
      category: 'Reference',
      description: 'Pulley and mechanical advantage reference.',
      tags: ['pulley', 'pulleys', 'mechanical advantage'],
      aliases: ['pulley calculator'],
      routeId: 'reference.physics.pulleys',
      builder: (_) => const PulleyPage(),
    ),
    SearchEntry(
      title: 'Velocity & Accel',
      category: 'Reference',
      description: 'Motion formulas for velocity and acceleration.',
      tags: ['velocity', 'accel', 'acceleration', 'motion'],
      aliases: ['velocity acceleration', 'motion formulas'],
      routeId: 'reference.physics.velocity-accel',
      builder: (_) => const VelocityAccelPage(),
    ),
    SearchEntry(
      title: 'Section Properties (I)',
      category: 'Reference',
      description: 'Section property and moment of inertia formulas.',
      tags: ['section', 'moment of inertia', 'inertia', 'section properties'],
      aliases: ['section inertia', 'i properties'],
      routeId: 'reference.physics.section-properties',
      builder: (_) => const SectionIPage(),
    ),
    SearchEntry(
      title: 'Thermal Expansion',
      category: 'Reference',
      description: 'Thermal expansion calculator using material coefficients.',
      tags: ['thermal', 'temperature', 'heat', 'expansion', 'cte'],
      aliases: ['thermal expansion calculator', 'coefficient of expansion'],
      routeId: 'reference.physics.thermal-expansion',
      builder: (_) => const ThermalExpansionPage(),
    ),
    SearchEntry(
      title: 'Geometry',
      category: 'Reference',
      description: '2D, 3D, and shop geometry hub.',
      tags: ['geometry', 'shape', 'shapes', 'area', 'volume'],
      aliases: ['geometry tools'],
      routeId: 'reference.geometry',
      builder: (_) => const GeometryPage(),
    ),
    SearchEntry(
      title: '2D Shapes',
      category: 'Reference',
      description: '2D geometry tools for area and perimeter.',
      tags: ['2d', '2d geometry', 'area', 'perimeter'],
      aliases: ['area formulas'],
      routeId: 'reference.geometry.2d-shapes',
      builder: (_) => const Geometry2DPage(),
    ),
    SearchEntry(
      title: '3D Shapes',
      category: 'Reference',
      description: '3D geometry tools for volume and surface area.',
      tags: ['3d', '3d geometry', 'volume', 'surface area'],
      aliases: ['volume formulas'],
      routeId: 'reference.geometry.3d-shapes',
      builder: (_) => const Geometry3DPage(),
    ),
    SearchEntry(
      title: 'Shop Geometry',
      category: 'Reference',
      description: 'Shop geometry helper for layout math.',
      tags: ['shop geometry', 'layout geometry', 'shop math'],
      aliases: ['layout geometry'],
      routeId: 'reference.geometry.shop',
      builder: (_) => const GeometryShopPage(),
    ),
    SearchEntry(
      title: 'Circle',
      category: 'Reference',
      description: 'Circle formulas for diameter, radius, and circumference.',
      tags: ['circle', 'diameter', 'radius', 'circumference'],
      aliases: ['circle calculator'],
      routeId: 'reference.geometry.circle',
      builder: (_) => const CirclePage(),
    ),
    SearchEntry(
      title: 'Rectangle',
      category: 'Reference',
      description: 'Rectangle and square formulas.',
      tags: ['rectangle', 'rect', 'square'],
      aliases: ['rectangle calculator'],
      routeId: 'reference.geometry.rectangle',
      builder: (_) => const RectPage(),
    ),
    SearchEntry(
      title: 'Right Triangle',
      category: 'Reference',
      description: 'Right triangle formulas and Pythagorean helper.',
      tags: ['right triangle', 'triangle', 'pythagorean'],
      aliases: ['pythagorean calculator'],
      routeId: 'reference.geometry.right-triangle',
      builder: (_) => const RightTrianglePage(),
    ),
    SearchEntry(
      title: 'Trapezoid',
      category: 'Reference',
      description: 'Trapezoid formulas.',
      tags: ['trapezoid'],
      aliases: ['trapezoid calculator'],
      routeId: 'reference.geometry.trapezoid',
      builder: (_) => const TrapezoidPage(),
    ),
    SearchEntry(
      title: 'Annulus',
      category: 'Reference',
      description: 'Annulus and ring area formulas.',
      tags: ['annulus', 'ring area'],
      aliases: ['ring area'],
      routeId: 'reference.geometry.annulus',
      builder: (_) => const AnnulusPage(),
    ),
    SearchEntry(
      title: 'Triangle Solver',
      category: 'Reference',
      description: 'General triangle solver for angles and sides.',
      tags: ['triangle solver', 'angles', 'sides'],
      aliases: ['triangle calculator'],
      routeId: 'reference.geometry.triangle-solver',
      builder: (_) => const TriangleSolverPage(),
    ),
    SearchEntry(
      title: 'Box',
      category: 'Reference',
      description: 'Box volume and surface area formulas.',
      tags: ['box', 'cube', 'rectangular prism'],
      aliases: ['cube calculator', 'rectangular prism'],
      routeId: 'reference.geometry.box',
      builder: (_) => const BoxPage(),
    ),
    SearchEntry(
      title: 'Cone',
      category: 'Reference',
      description: 'Cone volume and surface area formulas.',
      tags: ['cone'],
      aliases: ['cone calculator'],
      routeId: 'reference.geometry.cone',
      builder: (_) => const ConePage(),
    ),
    SearchEntry(
      title: 'Cylinder',
      category: 'Reference',
      description: 'Cylinder volume and surface area formulas.',
      tags: ['cylinder'],
      aliases: ['cylinder calculator'],
      routeId: 'reference.geometry.cylinder',
      builder: (_) => const CylinderPage(),
    ),
    SearchEntry(
      title: 'Pipe',
      category: 'Reference',
      description: 'Pipe and tube formulas.',
      tags: ['pipe', 'tube'],
      aliases: ['tube calculator'],
      routeId: 'reference.geometry.pipe',
      builder: (_) => const PipePage(),
    ),
    SearchEntry(
      title: 'Sphere',
      category: 'Reference',
      description: 'Sphere volume and surface area formulas.',
      tags: ['sphere', 'ball'],
      aliases: ['sphere calculator'],
      routeId: 'reference.geometry.sphere',
      builder: (_) => const SpherePage(),
    ),
    SearchEntry(
      title: 'Material Reference',
      category: 'Reference',
      description: 'Material property reference.',
      tags: ['material', 'materials', 'steel', 'aluminum', 'plastic'],
      aliases: ['material properties', 'material data'],
      routeId: 'reference.material-reference',
      builder: (_) => const MaterialReferencePage(),
    ),
    SearchEntry(
      title: 'Compare Materials',
      category: 'Reference',
      description:
          'Compare up to three material property records side-by-side.',
      tags: [
        'compare materials',
        'material compare',
        'material comparison',
        'materials',
        'machinability',
        'density',
        'strength',
        'thermal expansion',
      ],
      aliases: ['compare material properties', 'material table'],
      routeId: 'reference.material-compare',
      builder: (_) => const MaterialComparePage(),
    ),
    SearchEntry(
      title: 'Electrical Tools',
      category: 'Reference',
      description: 'Electrical calculators and reference tools hub.',
      tags: [
        'electrical',
        'electric',
        'wire',
        'awg',
        'voltage',
        'power',
        'amps',
        'watts',
      ],
      aliases: ['electrical hub', 'electric tools'],
      routeId: 'reference.electrical-tools',
      builder: (_) => const ElectricalToolsPage(),
    ),
    SearchEntry(
      title: 'Electrical Reference',
      category: 'Reference',
      description: 'Electrical formulas and reference hub.',
      tags: ['electrical', 'electric', 'wire', 'awg', 'voltage'],
      aliases: ['electric reference'],
      routeId: 'reference.electrical-reference',
      builder: (_) => const ElectricalReferencePage(),
    ),
    SearchEntry(
      title: 'Ohms Law',
      category: 'Reference',
      description: 'Voltage, current, and resistance calculations.',
      tags: ['ohms', 'ohm', 'resistance', 'current', 'voltage'],
      aliases: ["ohm's law", 'ohms law calculator'],
      routeId: 'reference.electrical.ohms-law',
      builder: (_) => const OhmsLawPage(),
    ),
    SearchEntry(
      title: 'Power Law',
      category: 'Reference',
      description: 'Power, volts, amps, and watts relationships.',
      tags: ['power law', 'watts', 'amps', 'volts', 'power'],
      aliases: ['watts calculator'],
      routeId: 'reference.electrical.power-law',
      builder: (_) => const PowerLawPage(),
    ),
    SearchEntry(
      title: 'Voltage Divider',
      category: 'Reference',
      description: 'Two resistor voltage divider tool.',
      tags: ['divider', 'voltage divider', 'resistor divider'],
      aliases: ['resistor divider'],
      routeId: 'reference.electrical.voltage-divider',
      builder: (_) => const VoltageDividerPage(),
    ),
    SearchEntry(
      title: 'AWG Quick Reference',
      category: 'Reference',
      description: 'Wire gauge quick reference.',
      tags: ['awg', 'wire gauge', 'wire size', 'gauge'],
      aliases: ['awg chart', 'wire size chart'],
      routeId: 'reference.electrical.awg-reference',
      builder: (_) => const AwgReferencePage(),
    ),
    SearchEntry(
      title: 'Battery Runtime',
      category: 'Reference',
      description: 'Battery runtime calculator.',
      tags: ['battery', 'runtime', 'amp hour', 'ah'],
      aliases: ['battery calculator', 'amp hour calculator'],
      routeId: 'reference.electrical.battery-runtime',
      builder: (_) => const BatteryRuntimePage(),
    ),
    SearchEntry(
      title: 'Common Appliance Power Usage',
      category: 'Reference',
      description:
          'Typical running amps, startup amps, watts, voltage, and breaker sizes for common appliances.',
      tags: [
        'appliance',
        'appliances',
        'amp draw',
        'startup amps',
        'surge amps',
        'running amps',
        'watts',
        'power usage',
        'electrical load',
        'generator sizing',
        'inverter',
        'household appliances',
        'refrigerator',
        'freezer',
        'microwave',
        'dishwasher',
        'garbage disposal',
        'coffee maker',
        'kettle',
        'toaster',
        'oven',
        'range',
        'air fryer',
        'washing machine',
        'dryer',
        'window ac',
        'portable ac',
        'central ac',
        'air conditioner',
        'furnace blower',
        'heat pump',
        'space heater',
        'dehumidifier',
        'humidifier',
        'air compressor',
        'shop vacuum',
        'table saw',
        'miter saw',
        'circular saw',
        'drill press',
        'bench grinder',
        'welder',
        'pressure washer',
        'television',
        'computer',
        'gaming pc',
        'laptop charger',
        'monitor',
        'printer',
        'ceiling fan',
        'box fan',
        'led lighting',
        'vacuum cleaner',
        'sump pump',
        'well pump',
        'sewage ejector pump',
        'lawn mower',
        'string trimmer',
        'leaf blower',
        'hair dryer',
        'curling iron',
        'iron',
        'phone charger',
        'battery charger',
        'cpap',
      ],
      aliases: [
        'appliance watts',
        'appliance amp draw',
        'household power usage',
        'generator load reference',
        'surge watt reference',
        'startup watt reference',
        'electrical load reference',
      ],
      routeId: 'reference.electrical.appliance-power',
      builder: (_) => const AppliancePowerReferencePage(),
    ),
    SearchEntry(
      title: 'Fork Lift Load Calculator',
      category: 'Reference',
      description: 'Fork lift load calculator for lift capacity checks.',
      tags: ['fork lift', 'forklift', 'load', 'capacity', 'calculator'],
      aliases: ['forklift load calculator'],
      routeId: 'reference.forklift-load-calculator',
      builder: (_) => const ForkliftLoadCalculatorPage(),
    ),
    SearchEntry(
      title: 'Fork Lift Suspended Boom Calculator',
      category: 'Reference',
      description: 'Fork lift suspended boom calculator.',
      tags: ['fork lift', 'forklift', 'suspended boom', 'load', 'capacity'],
      aliases: ['forklift boom calculator', 'suspended boom calculator'],
      routeId: 'reference.forklift-suspended-boom-calculator',
      builder: (_) => const ForkliftSuspendedBoomCalculatorPage(),
    ),
    SearchEntry(
      title: 'Rigging Tools',
      category: 'Reference',
      description: 'Rigging calculators and reference tools hub.',
      tags: [
        'rigging',
        'sling',
        'basket hitch',
        'choker hitch',
        'vertical hitch',
        'lifting angle',
        'load angle',
        'rigging calculator',
      ],
      aliases: ['lifting tools', 'rigging reference'],
      routeId: 'reference.rigging',
      builder: (_) => const RiggingHomePage(),
    ),
    SearchEntry(
      title: 'Rigging Load Calculator',
      category: 'Reference',
      description:
          'Rigging load calculator for legs, angle, and hitch effects.',
      tags: ['rigging', 'sling', 'load', 'angle', 'hitch', 'lifting'],
      aliases: ['sling load calculator'],
      routeId: 'reference.rigging.load-calculator',
      builder: (_) => const RiggingLoadCalculatorPage(),
    ),
    SearchEntry(
      title: 'Rigging WLL Calculator',
      category: 'Reference',
      description: 'Working load limit and pass/fail check.',
      tags: [
        'rigging wll',
        'working load limit',
        'sling capacity',
        'chain sling',
        'wire rope sling',
        'web sling',
        'rigging pass fail',
      ],
      aliases: ['wll calculator', 'working load limit calculator'],
      routeId: 'reference.rigging.wll-calculator',
      builder: (_) => const RiggingWllCalculatorPage(),
    ),
    SearchEntry(
      title: 'Unequal Loading Calculator',
      category: 'Reference',
      description: 'Off-center rigging load and imbalance calculator.',
      tags: ['rigging', 'unequal loading', 'off center load', 'imbalance'],
      aliases: ['unequal leg loading', 'off center load calculator'],
      routeId: 'reference.rigging.unequal-loading',
      builder: (_) => const RiggingUnequalLoadingPage(),
    ),
    SearchEntry(
      title: 'Rigging Hitch Reference',
      category: 'Reference',
      description: 'Rigging hitch type reference.',
      tags: [
        'rigging',
        'hitch',
        'basket hitch',
        'choker hitch',
        'vertical hitch',
      ],
      aliases: ['hitch types', 'rigging hitch'],
      routeId: 'reference.rigging.hitch-reference',
      builder: (_) => const RiggingHitchReferencePage(),
    ),
    SearchEntry(
      title: 'Rigging Hardware Reference',
      category: 'Reference',
      description: 'Common hardware used for rigging.',
      tags: ['rigging', 'hardware', 'shackle', 'hook', 'lifting'],
      aliases: ['rigging hardware'],
      routeId: 'reference.rigging.hardware-reference',
      builder: (_) => const RiggingHardwareReferencePage(),
    ),
    SearchEntry(
      title: 'Rigging Angle Reference',
      category: 'Reference',
      description: 'Load factor by rigging angle quick reference chart.',
      tags: ['rigging', 'angle', 'load factor', 'sling angle'],
      aliases: ['rigging angle chart', 'sling angle chart'],
      routeId: 'reference.rigging.angle-reference',
      builder: (_) => const RiggingAngleChartPage(),
    ),
    SearchEntry(
      title: 'COG Estimator',
      category: 'Reference',
      description: 'Center of gravity estimator.',
      tags: ['rigging', 'cog', 'center of gravity', 'load balance'],
      aliases: ['center of gravity estimator'],
      routeId: 'reference.rigging.cog-estimator',
      builder: (_) => const RiggingCOGEstimatorPage(),
    ),
    SearchEntry(
      title: 'Angle Visualizer',
      category: 'Reference',
      description: 'Visualize rigging angle effects on load.',
      tags: ['rigging', 'angle', 'visualizer', 'sling angle', 'load'],
      aliases: ['sling angle visualizer'],
      routeId: 'reference.rigging.angle-visualizer',
      builder: (_) => const RiggingAngleVisualizerPage(),
    ),
    SearchEntry(
      title: 'FUN?',
      category: 'Tools',
      description: 'Fun links.',
      tags: ['fun', 'games', 'links'],
      aliases: ['fun links'],
      routeId: 'fun-links',
      builder: (_) => const FunLinksPage(),
    ),
    SearchEntry(
      title: OfficePrank.decision.title,
      category: 'Fun',
      description:
          'A magic eight ball for office satire, not engineering advice.',
      tags: ['fun', 'satire', 'prank', 'eight ball'],
      aliases: ['magic eight ball', 'magic 8 ball'],
      routeId: 'fun.decision-advisor',
      builder: (_) => const OfficePrankPage(prank: OfficePrank.decision),
    ),
    SearchEntry(
      title: OfficePrank.schedule.title,
      category: 'Fun',
      description:
          'A deadline dartboard for office satire, not real scheduling.',
      tags: ['fun', 'satire', 'prank', 'dartboard'],
      aliases: ['deadline dartboard', 'project deadline dartboard'],
      routeId: 'fun.schedule-estimator',
      builder: (_) => const OfficePrankPage(prank: OfficePrank.schedule),
    ),
    SearchEntry(
      title: OfficePrank.excuse.title,
      category: 'Fun',
      description: 'A corporate office satire excuse generator.',
      tags: ['fun', 'satire', 'prank', 'excuse', 'corporate'],
      aliases: [
        'corporate excuse generator',
        'excuse generator',
        'office excuses',
      ],
      routeId: 'fun.corporate-response-advisor',
      builder: (_) => const OfficePrankPage(prank: OfficePrank.excuse),
    ),
    SearchEntry(
      title: 'Settings',
      category: 'Tools',
      description: 'App settings and theme controls.',
      tags: ['settings', 'theme', 'accent', 'color'],
      aliases: ['theme settings'],
      routeId: 'settings',
      builder: (_) => SettingsPage(themeController: themeController),
    ),
    SearchEntry(
      title: 'About UWE',
      category: 'Settings',
      description: 'Application version, build, and release information.',
      tags: ['about', 'version', 'build', 'release', 'settings'],
      aliases: ['about app', 'app info'],
      routeId: 'settings.about-uwe',
      builder: (_) => const AboutUwePage(),
    ),
    SearchEntry(
      title: 'Version History',
      category: 'Settings',
      description: 'Release notes and version history for UWE.',
      tags: ['version', 'history', 'release notes', 'changelog', 'updates'],
      aliases: ['release history', 'what is new', 'whats new'],
      routeId: 'settings.version-history',
      builder: (_) => const VersionHistoryPage(),
    ),
    ..._conversionSearchEntries(),
    ..._applianceSearchEntries(),
  ];
}

List<SearchEntry> _conversionSearchEntries() {
  final areaTerms = AreaUnit.values
      .expand((unit) => [unit.label, unit.symbol, ...unit.aliases])
      .toSet()
      .toList(growable: false);
  final entries = <SearchEntry>[
    SearchEntry(
      title: 'Area',
      category: 'Conversion',
      description:
          'Directly convert between imperial, metric, land, and engineering area units.',
      tags: ['area', 'square area', ...areaTerms],
      aliases: areaTerms,
      exactTerms: ['area', ...areaTerms],
      routeId: 'conversion.area',
      resultType: 'conversion',
      priority: 28,
      builder: (_) => const ConverItPage(
        initialCategory: ConversionCategory.area,
      ),
    ),
  ];

  for (final tool in conversionTools) {
    if (tool.category == ConversionCategory.area) continue;
    entries.add(
      SearchEntry(
        title: tool.label,
        category: 'Conversion',
        description:
            'Convert ${tool.fromUnit} and ${tool.toUnit} in ${_searchCategoryLabel(tool.category)}.',
        tags: [
          _searchCategoryLabel(tool.category),
          tool.fromUnit,
          tool.toUnit,
          ...tool.aliases,
        ],
        aliases: [
          '${tool.fromUnit} to ${tool.toUnit}',
          '${tool.toUnit} to ${tool.fromUnit}',
          ...tool.aliases,
        ],
        exactTerms: [tool.label, tool.fromUnit, tool.toUnit, ...tool.aliases],
        routeId: 'conversion.${tool.label}',
        resultType: 'conversion',
        priority: 24,
        builder: (_) => ConverItPage(
          initialCategory: tool.category,
          initialToolLabel: tool.label,
        ),
      ),
    );

    entries.addAll([
      _unitSearchEntry(
        tool: tool,
        unit: tool.fromUnit,
        direction: Direction.to,
      ),
      _unitSearchEntry(
        tool: tool,
        unit: tool.toUnit,
        direction: Direction.from,
      ),
    ]);
  }

  return entries;
}

SearchEntry _unitSearchEntry({
  required ConversionTool tool,
  required String unit,
  required Direction direction,
}) {
  final unitAliases = _unitAliases(unit);
  final category = _searchCategoryLabel(tool.category);

  return SearchEntry(
    title: _unitTitle(unit),
    category: 'Unit · $category Conversion',
    description: 'Convert $unit with ${tool.label}.',
    tags: [category, unit, tool.label, tool.fromUnit, tool.toUnit],
    aliases: [unit, ...unitAliases],
    exactTerms: [unit, ...unitAliases],
    routeId: 'unit.${tool.label}.$unit',
    resultType: 'unit',
    parentTitle: tool.label,
    priority: 36,
    builder: (_) => ConverItPage(
      initialCategory: tool.category,
      initialToolLabel: tool.label,
      initialSearch: unit,
      initialDirection: direction,
    ),
  );
}

List<SearchEntry> _applianceSearchEntries() {
  return [
    for (final item in applianceSearchItems())
      SearchEntry(
        title: item.name,
        category: 'Reference Entry · Common Appliance Power Usage',
        description: item.description,
        tags: [
          item.group,
          item.name,
          'appliance',
          'amps',
          'watts',
          'power usage',
          ...item.aliases,
        ],
        aliases: item.aliases,
        exactTerms: [item.name, ...item.aliases],
        routeId: 'reference.appliance-power.${item.name}',
        resultType: 'reference entry',
        parentTitle: 'Common Appliance Power Usage',
        priority: 40,
        builder: (_) => AppliancePowerReferencePage(initialFilter: item.name),
      ),
  ];
}

String _unitTitle(String unit) {
  final normalized = unit.trim();
  const titles = <String, String>{
    'cups': 'Cups',
    'gal': 'Gallons',
    'L': 'Liters',
    'mL': 'Milliliters',
    'fl oz': 'Fluid Ounces',
    'psi': 'PSI',
    'psf': 'PSF',
    'in. w.c.': 'Inches of Water Column',
    'in': 'Inches',
    'ft': 'Feet',
    'mph': 'MPH',
    'kt': 'Knots',
    'ft·lbf': 'Foot-Pounds',
    'in·lbf': 'Inch-Pounds',
    'N·m': 'Newton-Meters',
  };
  return titles[normalized] ?? normalized;
}

List<String> _unitAliases(String unit) {
  switch (unit) {
    case 'cups':
      return const [
        'cup',
        'cups',
        'measuring cup',
        'kitchen cup',
        'us cup',
        'volume cup',
      ];
    case 'gal':
      return const ['gallon', 'gallons', 'gal'];
    case 'L':
      return const ['liter', 'liters', 'litre', 'litres'];
    case 'psi':
      return const ['psi', 'pounds per square inch', 'lb/in2'];
    case 'psf':
      return const ['psf', 'pounds per square foot', 'lb/ft2'];
    case 'in. w.c.':
      return const [
        'in wc',
        'in. w.c.',
        'iwc',
        'inch water',
        'inches water',
        'inch of water',
        'inches of water',
        'water column',
        'inches of water column',
      ];
    case 'in':
      return const ['inch', 'inches', 'in'];
    case 'ft':
      return const ['foot', 'feet', 'ft'];
    case 'ft·lbf':
      return const ['ft lb', 'ft-lb', 'foot pound', 'foot-pounds'];
    case 'in·lbf':
      return const ['in lb', 'in-lb', 'inch pound', 'inch-pounds'];
    case 'N·m':
      return const ['nm', 'n m', 'newton meter', 'newton-meters'];
  }
  return const [];
}

String _searchCategoryLabel(ConversionCategory category) {
  if (category == ConversionCategory.cooking) return 'Volume';
  return categoryLabel(category);
}
