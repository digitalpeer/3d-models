// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <rollers.scad>;
// smooth out cylinders
$fa = 1;
$fs = 0.5;

// Bearings
// inner diameter: 17mm
// outer diameter: 47
// width: 14mm x3

inner_r = (47/2);
outer_r = inner_r + 14;
groove_r = inner_r + 5;

grooved_roller(inner_r, outer_r, groove_r);
