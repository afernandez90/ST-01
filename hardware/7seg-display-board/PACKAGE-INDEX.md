# Four-digit display board package index

This is the prototype review package. Its circuit architecture and layout use the repo’s ELS-50101AS reference map and the provisional 18 V resistor values. The large-display resistor choices must be replaced with measured values before ordering assembled boards.

## Included now

- `README.md` — circuit, connector pinouts, component assumptions, and release checks.
- `bom-provisional.csv` — provisional components and manufacturer part numbers for the connectors.
- `connection-matrix.csv` — SN74HC595-to-UDN2981A-to-display segment mapping.
- `schematic-provisional.svg` — readable functional schematic overview.
- `board-layout-concept.svg` — 170 × 110 mm placement concept inside the approximate enclosure space.
- `3d-layout-concept.scad` — illustrative OpenSCAD envelope model; component geometry is approximate.
- `large-display-measurement-guide.md` and `large-display-measurements.csv` — readings to collect from the hand-built display test.
- `datasheets/` — reference PDFs for the display, driver, and small test display.

## Finish after measurement

The manufacturer release should contain the KiCad project and schematic/board files, DRC report, Gerbers, drill files, BOM, placement file, assembly drawing, and a STEP model exported from the final board. Those manufacturing outputs are not in this review package yet; they should be generated from the final resistor values and a checked layout, not inferred from the concept SVG/SCAD files.

For assembly quoting, ask the board house whether it can source and assemble the DIP ICs, through-hole connectors, capacitors, and chosen resistor package. The 560 Ω / 1 W and 1.5 kΩ / 1 W values are intentionally marked provisional.
