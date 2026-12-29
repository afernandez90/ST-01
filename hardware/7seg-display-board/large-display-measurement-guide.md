# Large-display current measurements

Use this sheet to validate the actual 5-inch displays before the PCB resistor values are finalized. Start with one display on a current-limited bench supply and one segment at a time. The 560 Ω / 1 W A–G resistors and 1.5 kΩ / 1 W DP resistor are provisional starting values from the reference design.

## Record

For each segment, record the actual pin, supply voltage, resistor value, voltage across the resistor, and voltage at the UDN output in [large-display-measurements.csv](large-display-measurements.csv). Then calculate:

- Segment current: `I (mA) = 1000 × V_R / R`
- Resistor dissipation: `P (W) = V_R × V_R / R`
- UDN output drop: `Vdrop = Vrail − Vout`

Measure `V_R` directly across the series resistor while that segment is on. Measure `Vout` from the active UDN output to circuit ground. Record the rail voltage at the UDN supply pin under load, not only the unloaded PSU setting.

## Check the full digit

After the individual segment readings, show `8.` so all eight outputs are on together. Record total rail current and check the resistor and driver temperatures after several minutes at the intended brightness. Repeat on each display if their manufacturer or batch differs. The final resistor values must keep each segment current and resistor/UDN dissipation within the display and driver ratings.

Verify the actual display’s common pins and segment pin map at a low test current before applying the 18 V rail. The reference map in the CSV is not a substitute for checking the delivered part.
