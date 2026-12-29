# Four-digit LED display driver PCB — provisional design

This document defines the first PCB revision for driving four external, single-digit, common-cathode seven-segment displays from the ST-01 Mega controller. It is an engineering draft for review. The board layout and large-display resistor values remain provisional pending the physical display current measurements.

## Enclosure target

The specified enclosure is an IP65 ABS box with external dimensions 300 × 250 × 120 mm. The user estimates about **200 × 150 mm** of usable PCB space and wants to reserve room for the Mega, power supplies and wiring. Target a **170 × 110 mm preferred outline**, with **200 × 150 mm as the hard limit**. Keep through-hole parts horizontal and board-mounted parts low profile. Put the 18 V power input and display connectors on accessible board edges. No enclosure mounting-hole pattern is required; the PCB only needs to fit the available area.

## Architecture

- Four static digit channels, one SN74HC595N and one UDN2981A per digit.
- Display order in the shift-register chain: Mega → thousands → hundreds → tens → units.
- Each display has eight separately current-limited segment outputs (A–G and DP) and both common cathode pins connected to ground.
- The Mega’s four display-control signals enter as DATA (D51), CLOCK (D52), LATCH (D49) and /OE (D48), together with +5 V logic and GND on a 6-pin controller connector. The four digit bytes are shifted through the register chain; there is no separate 8-bit bus for each display.
- The separately generated +18 V segment rail enters on a 2-pin connector with GND. Grounds join on the board. The +5 V and +18 V positive rails remain separate.
- One keyed or clearly labeled 10-way cable connection per display, using a 5.08 mm Phoenix Contact COMBICON header so each display harness can unplug for service. The harness must be wired pin-for-pin using the connector labels in the connection matrix.

## Provisional large-display map

The Etnal ELS-50101AS reference drawing maps display pins as follows:

| Display pin | Signal |
|---:|---|
| 1, 8 | Common cathode / GND |
| 2 | E |
| 3 | D |
| 4 | C |
| 5 | DP |
| 6 | B |
| 7 | A |
| 9 | F |
| 10 | G |

The display cable connector should be labeled by display pin number as well as signal name. Verify the actual unit before connecting power.

Each board display connector is wired in the same numerical order as the display’s 10 pins:

| Board connector pin | Signal / display connection |
|---:|---|
| 1 | GND → display pin 1 |
| 2 | E → display pin 2 through its resistor |
| 3 | D → display pin 3 through its resistor |
| 4 | C → display pin 4 through its resistor |
| 5 | DP → display pin 5 through its resistor |
| 6 | B → display pin 6 through its resistor |
| 7 | A → display pin 7 through its resistor |
| 8 | GND → display pin 8 |
| 9 | F → display pin 9 through its resistor |
| 10 | G → display pin 10 through its resistor |

## Provisional large-display components

| Designators | Quantity | Part / value | Assembly note |
|---|---:|---|---|
| U1–U4 | 4 | SN74HC595N, DIP-16 | Socket recommended for prototype; through-hole |
| U5–U8 | 4 | UDN2981A, DIP-18 | Socket recommended for prototype; through-hole |
| R1–R28 | 28 | 560 Ω, 1 W, axial | One in series with each A–G output; provisional value |
| R29–R32 | 4 | 1.5 kΩ, 1 W, axial | One in series with each DP output; provisional value |
| R33–R64 | 32 | 10 kΩ, 0.25 W, axial | UDN input pull-downs, one per input |
| R65 | 1 | 10 kΩ, 0.25 W, axial | Shared /OE pull-up to +5 V |
| C1–C8 | 8 | 100 nF, ceramic, ≥50 V | One at each IC supply pair |
| C9, C10 | 2 | 100 µF, electrolytic, ≥35 V | At +5 V and +18 V board inputs; observe polarity |
| J1 | 1 | Phoenix Contact 1836228, 6-position PCB header | Controller: +5 V, GND, DATA, CLOCK, LATCH, /OE; mating plug 1836118 |
| J2 | 1 | Phoenix Contact 1836189, 2-position PCB header | Power: +18 V, GND; mating plug 1836079 |
| J3–J6 | 4 | Phoenix Contact 1836260, 10-position PCB header | Four separate 10-pin cable outputs, 40 pins total; mating plug 1836150 |

The 560 Ω and 1.5 kΩ values come from the repo’s large-display reference design and are starting values only. Keep the through-hole resistor footprints replaceable in the first revision. Confirm segment current and resistor dissipation with the actual display before locking the production BOM. Do not populate a different value without recalculating it from the measured segment voltage, driver drop, and target current.

## Controller connections

| Board input | Mega pin / source |
|---|---|
| J1.1 +5 V | Mega regulated 5 V logic rail |
| J1.2 GND | Mega ground |
| J1.3 DATA | D51 / MOSI |
| J1.4 CLOCK | D52 / SCK |
| J1.5 LATCH | D49 |
| J1.6 /OE | D48 |
| J2.1 +18 V | Separately generated segment rail |
| J2.2 GND | Common ground with Mega and display cathodes |

Keep the 18 V display rail off all SN74HC595N and Mega pins. The 18 V rail is only for UDN2981A supply and display segment current paths. Ground is common between the Mega and both board supply inputs.

## Required checks before release

1. Receive and identify the actual 5-inch displays; verify common-cathode polarity and all ten pins with a current-limited test.
2. Measure segment current, UDN2981A output drop, resistor dissipation, and full-digit package dissipation using the [measurement guide](large-display-measurement-guide.md) and [worksheet](large-display-measurements.csv).
3. Confirm +18 V rail regulation under the full expected load. The boost converter remains outside this board unless the enclosure and thermal design explicitly call for it.
4. Confirm the selected 5.08 mm pluggable connectors fit the cable harness and enclosure entry.
5. For PCBA, confirm the manufacturer can source and assemble the through-hole DIP ICs, axial resistors, capacitors, and Phoenix connectors; provide alternates if not.
6. Complete the KiCad schematic, placement, routing, ERC/DRC, 3D assembly check, and export Gerber, drill, BOM, and centroid files after display current measurements are available.

## Reference

- [ST-01 display electrical specification](../../docs/VISUALIZADORES.md)
- [Etnal ELS-50101A/B datasheet](datasheets/ELS-50101A-B-Etnal.pdf)
- [Allegro UDN2981A datasheet](datasheets/UDN2981A-Allegro.pdf)
- [XLITX CL5611AH datasheet](datasheets/CL5611AH-XLITX.pdf)
