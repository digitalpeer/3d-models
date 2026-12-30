// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <rollers.scad>;
// smooth out cylinders
$fa = 1;
$fs = 0.5;

// Bearing roller
// bearing outer diameter (= bore): 57
// width: 14mm x3

inner_r = (57/2);
outer_r = inner_r + 11;
groove_r = inner_r + 3;

grooved_roller(inner_r, outer_r, groove_r);
