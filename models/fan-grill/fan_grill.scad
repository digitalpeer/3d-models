// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <honeycomb-openscad/honeycomb.scad>

/* [Settings] */
fan_size = 60; // [140:140mm, 120:120mm, 80:80mm, 60:60mm, 40:40mm]
// Thickness of grill
thick = 1.1;
// Mounting hole diameter
hole_d = 4.3;
font_size = 20;
display_text = "fan";
display_font = "Kings";
grid_dia = 8;
grid_wall = 0.45;

module __Customizer_Limit__ () {}  // Hide following assignments from Customizer.

$fa = 1;
$fs = 0.5;

// [fan_size, screw_distance, fan_d] for each supported fan size.
fan_table = [
    [140, 124.5, 136],
    [120, 105, 116],
    [80, 71.5, 76],
    [60, 50, 56],
    [40, 32, 36],
];

// Row matching fan_size; unknown sizes fall back to the 40 mm row
// (same behavior as the original ternary chain's default).
function fan_fit(size, fallback) =
    let (hit = search(size, [for (row = fan_table) row[0]]))
    len(hit) > 0 ? fan_table[hit[0]] : fallback;

fit = fan_fit(fan_size, fan_table[4]);
screw_distance = fit[1];
fan_d = fit[2];

// Creates holes at the 4 corners of the x,y square
module corner_holes(x,y,thick,hole_r)
{
    translate([0,0,0]) cylinder(r=hole_r,h=thick);
    translate([x,0,0]) cylinder(r=hole_r,h=thick);
    translate([x,y,0]) cylinder(r=hole_r,h=thick);
    translate([0,y,0]) cylinder(r=hole_r,h=thick);
}

module _fan_grill_frame()
{
    difference() {
        cube(size = [fan_size,fan_size,thick]);

        translate([(fan_size-fan_d)/2,(fan_size-fan_d)/2,0])
            translate([fan_d/2,fan_d/2,0])
                cylinder(r=fan_d/2,h=thick);
    }

    linear_extrude(thick)
        honeycomb(fan_size, fan_size, grid_dia, grid_wall, whole_only=false);

    translate([fan_size/2,fan_size/2,0])
        linear_extrude(thick+1)
            text(display_text, size = font_size, font = display_font, halign = "center", valign = "center");
}

module fan_grill_model()
{
    difference() {

        _fan_grill_frame();

        translate([(fan_size-screw_distance)/2,(fan_size-screw_distance)/2,0])
            corner_holes(screw_distance,
                        screw_distance,
                        thick,
                        hole_d/2);
    }
}

fan_grill_model();
