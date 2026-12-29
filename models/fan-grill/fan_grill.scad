// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <honeycomb-openscad/honeycomb.scad>

/* [Settings] */
fan_size = 60; // [140:140mm, 120:120mm, 80:80mm, 60:60mm, 40:40mm]
// Thickness of grill
thick = 1.1; 
// Mounting hole diameter
hole_d = 4.3; 
font_size = 20; 
display_text = "rout";
display_font = "Kings";
grid_dia = 8;
grid_wall = 0.45;

module __Customizer_Limit__ () {}  // Hide following assignments from Customizer.

$fa = 1;
$fs = 0.5;

screw_distance = fan_size==140 ? 124.5 : fan_size==120 ? 105 : fan_size==80 ? 71.5 : fan_size==60 ? 50 : 32;
fan_d = fan_size==140 ? 136 : fan_size==120 ? 116 : fan_size==80 ? 76 : fan_size==60 ? 56 : 36;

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