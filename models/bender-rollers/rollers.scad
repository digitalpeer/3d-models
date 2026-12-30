// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
// Shared geometry for the bender-rollers model (bottom/top/top2 entries).
//
// Each entry is a grooved roller that wraps a stack of bearings:
// a through bore, two end flanges, and a central groove between them.
include <stack_cylinders.scad>;

// Dimensions shared by all three entries.
bearing_w = 14;       // width of one bearing
groove_w = 8.6;       // axial width of the groove between the flanges
total_w = bearing_w*3;

// Grooved roller: [flange, groove, flange] stack, bored through.
//   bore_r   — radius of the central through-hole
//   flange_r — outer radius of the end flanges
//   groove_r — radius of the groove floor between the flanges
module grooved_roller(bore_r, flange_r, groove_r) {
    difference() {
        stack_cylinders([
            [ flange_r, (total_w/2)-(groove_w/2) ],
            [ groove_r, groove_w ],
            [ flange_r, (total_w/2)-(groove_w/2) ]
        ]);
        cylinder(r = bore_r, h = 1000, center = true);
    }
}
