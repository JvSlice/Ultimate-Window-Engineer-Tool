# Ultimate Window Engineer Release Notes

## v1.0.16

Released: 2026-12-21

Build: 17

### Added

* Added the Corporate Response Advisor under FUN?, a corporate excuse generator with an animated memo printer and 24 ridiculous office responses. Office satire only.

## v1.0.15

Released: 2026-12-19

Build: 16

### Improved

* Upgraded the Project Schedule Estimator under FUN? with a vintage office dartboard, animated dart flight and an impact reveal. Deadlines are still office satire, not real estimates.

## v1.0.14

Released: 2026-12-18

Build: 15

### Improved

* Engineering Decision Advisor now looks like a lab instrument, with a tumbling die in blue liquid. Tap Run Analysis, or enable shake on a supported phone. The button works without motion access.

## v1.0.13

Released: 2026-12-18

Build: 14

### Added

* Added Engineering Decision Advisor (a magic eight ball) and Project Schedule Estimator (a deadline dartboard) under FUN?. Both are office satire, not real decision or scheduling tools.

## v1.0.12

Released: 2026-12-17

Build: 13

### Added

* Added two-way bar conversions for PSI, PSF, kPa, Pa, and inches of water column under Convert It > Pressure / Air.

## v1.0.11

Released: 2026-12-04

Build: 12

### Added

* Expanded the Area converter with direct conversions across imperial, metric, land, and engineering area units.

## v1.0.10

Released: 2026-11-17

Build: 11

### Added

* Added a link to Viking Chess under Fun Links.

## v1.0.9

Released: 2026-11-02

Build: 10

### Improved

* Added clearer spacing between Reference It tools and knife grind controls.
* Improved fixed-angle grinding setup readability with a larger angle readout, less crowded drawing labels, and a component legend.

## v1.0.8

Released: 2026-11-02

Build: 9

### Improved

* Refined Knife Bevel calculations for the verified fixed-angle block and flat-platen setup, including an optional measured-angle calibration override.
* Redesigned the blade and grinding setup drawings, improved mobile spacing, and added bevel coverage, remaining flat height, and block comparisons.
* Saved grinding blocks now retain nominal and measured angles; older saved blocks continue to load without applying the retired contact offset.

## v1.0.7

Released: 2026-10-29

Build: 8

### Added

* Added a Knife Bevel & Grinding Setup calculator with Imperial and Metric inputs, target-bevel and existing-block modes, and dimensioned blade geometry.
* Added straight, hollow, convex, and single-sided grind calculations, saved local grinding blocks, and setup comparisons.
* Added the calculator to Reference It and search. The version change splash summarizes these updates on first launch.

## v1.0.6

Released: 2026-10-22

Build: 7

### Added

* Added a Forge Calculator under Reference It to find starting stock cutoff length from finished dimensions and stock cross-section.
* Added Imperial and Metric input, adjustable material loss, live results, and approximate fractional-inch display to the Forge Calculator.
* Added Forge Calculator to search with blacksmithing, drawing-out, cutoff-length, and stock terms.
* Added a selectable Black & Copper theme with a near-black background and copper accents.

## v1.0.5

Released: 2026-08-06

Build: 6

### Added

* Added a privacy-focused anonymous analytics foundation to help guide future UWE improvements.
* Added an Analytics preference in Settings so anonymous usage analytics can be disabled.
* Added a Lathe Speed & Feed Calculator for turning RPM and feed-rate starting points in Imperial and Metric units.
* Added Brass and Copper to the centralized Material Properties database.
* Added a Material Compare page for reviewing up to three material property records side-by-side.

### Improved

* Analytics now tracks high-level app usage such as page views, tool opens, searches, and conversions without collecting engineering inputs or raw search text.

### Fixed

* Fixed the ASTM E1300 reference calculator so Monolithic mode shows and calculates single-lite glass instead of using IGU lite inputs.
* Fixed the Fraction Calculator input so users can type shop fractions such as 7/16 and 3 7/16.

## v1.0.4

Released: 2026-08-05

Build: 5

### Improved

* Search now takes you more directly to conversions, calculators, and specific reference information.
* Improved global search to prioritize direct tools, units, aliases, and reference entries over weak description matches.
* Appliance and conversion search results can now open with relevant filter or unit context already selected where supported.

## v1.0.3

Released: 2026-08-05

Build: 4

### Changed

* Restructured the Test Buck Calculator so users choose Single Buck or Double Buck before viewing results.
* Single Buck mode now shows only single buck cuts and summary values.
* Double Buck mode now labels the single-buck values as Inner Buck and double-buck values as Outer Buck.

## v1.0.2

Released: 2026-07-14

Build: 3

### Added

* Added a Fastener Torque Chart for general bolt torque references by size, grade, and thread condition.
* Added a Torque Wrench Extension Calculator for crowfoot and torque-adapter setting corrections.
* Added a Fastener Layout Calculator that creates equal perimeter anchor spacing and can load dimensions directly from the Test Buck Calculator.

### Changed

* Fabricate It now scrolls on shorter screens so all fabrication tools remain accessible.
* Improved the version splash page on phones so the Continue button can be reached by scrolling.
* Improved the Fastener Layout Calculator diagram so horizontal and vertical side runs are clearer.
* Updated Fastener Layout Calculator spacing displays to round to the nearest 1/16 in.
* Expanded the Fastener Torque Chart to use Drill & Tap Selector thread sizes with thread, grade, and search filters.

## v1.0.0

Released: 2026-07-03

Build: 1

### Added

* Inches of water column pressure conversions under Convert It > Pressure / Air.
* Version History page under Settings > About UWE.
* Markdown-based release notes loaded from a single asset file.
* Current app version and build display.
* Version change splash page with a first-open change summary.
* Common Appliance Power Usage reference under Electrical Tools.

### Changed

* Added a standard release note workflow for future updates.
* App startup now checks whether the current version has already been shown.

### Improved

* Settings now has a place for application information.
* Users can tap the splash page to skip directly to the main menu.
* Reference It and Electrical Tools now use the same green terminal button and panel styling as Rigging Tools.

### Fixed

* Added missing Rigging Tools button under Reference It.
* Removed stale duplicate rigging hub buttons.
* Fixed overflow on Reference It and Rigging Tools hub pages on shorter screens.
* Fixed overflow on Rigging Load, WLL, and COG calculator pages.
* Fixed mobile web viewport sizing so page content and back buttons stay on screen.
* Improved main menu 2x2 grid sizing on narrow screens.

### Known Issues

* Analyzer currently reports existing project-wide warnings unrelated to release notes.
