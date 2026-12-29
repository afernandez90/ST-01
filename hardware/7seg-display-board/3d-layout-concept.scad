// Provisional 3D envelope model for visual review. Not a manufacturing STEP model.
// Board size and connector position are approximate. Components are illustrative blocks.
$fn = 28;
board_x = 170;
board_y = 110;
board_t = 1.6;

module header10(x,y,label) {
    color([0.06,0.52,0.30]) translate([x,y,board_t]) cube([46,10,11]);
    color([0.12,0.12,0.12]) translate([x+3,y+3,board_t+9]) cube([40,4,2]);
    color([0.9,0.9,0.85]) translate([x+4,y+11,board_t+0.5]) linear_extrude(0.3) text(label,size=3);
}
module headerN(x,y,pins,label) {
    color([0.06,0.52,0.30]) translate([x,y,board_t]) cube([pins*5.08,10,11]);
    color([0.9,0.9,0.85]) translate([x+1,y+11,board_t+0.5]) linear_extrude(0.3) text(label,size=3);
}
module digit_channel(x,label) {
    // One functional channel envelope, separated from its neighbors.
    color([0.85,0.88,0.95]) translate([x,27,board_t]) cube([30,56,1.0]);
    color([0.12,0.12,0.13]) translate([x+2,31,board_t+1]) cube([22,7.6,5]);
    color([0.12,0.12,0.13]) translate([x+2,43,board_t+1]) cube([22,7.6,5]);
    // Eight 1 W axial resistor bodies are shown as a compact illustrative bank.
    for (i=[0:7]) {
        color([0.78,0.64,0.44]) translate([x+3+(i%4)*6.2,58+floor(i/4)*10,board_t+3]) rotate([90,0,0]) cylinder(h=5,d=4.2);
    }
    color([0.08,0.08,0.08]) translate([x+2,76,board_t+1]) cube([10,1,1]);
    color([0.92,0.92,0.86]) translate([x+3,76.2,board_t+2.2]) linear_extrude(0.3) text(label,size=3);
}

color([0.05,0.38,0.22]) cube([board_x,board_y,board_t]);
header10(8,3,"J3 thousands");
header10(62,3,"J4 hundreds");
header10(8,97,"J5 tens");
header10(62,97,"J6 units");
headerN(125,8,6,"J1 Mega control");
headerN(125,24,2,"J2 +18 V input");
digit_channel(8,"THOUSANDS");
digit_channel(43,"HUNDREDS");
digit_channel(78,"TENS");
digit_channel(113,"UNITS");

// Render with OpenSCAD for a concept preview. For true STEP/assembly geometry,
// use the finalized KiCad board and the exact manufacturer connector models.
