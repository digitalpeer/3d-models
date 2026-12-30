// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <rollers.scad>;
include <stack_cylinders.scad>;
// smooth out cylinders
$fa = 1;
$fs = 0.5;

// Bearing roller
// bearing outer diameter (= bore): 57
// width: 14mm x3

inner_r = (57/2);
outer_r = inner_r + 14;
groove_r = inner_r + 5;

// Custom 4-section stack: the middle two entries add a tapered relief
// ring and a shallower groove section on top of the plain pattern.
// radius, height(, radius2)
sizes = [
    [ outer_r, (total_w/2)-(groove_w/2) ],
    [ groove_r + 5.3, 1.6, groove_r + 3.5],
    [ groove_r, groove_w - 1.6],
    [ outer_r, (total_w/2)-(groove_w/2) ]
];

difference() {
    stack_cylinders(sizes);
    cylinder(r = inner_r, h = 1000, center = true);
}
