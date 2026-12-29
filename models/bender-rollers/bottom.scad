// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <stack_cylinders.scad>;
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
groove_w = 8.6;
total_w = 14*3;

// [ radius, height ]
// All cylinders are to be stacked above each other (with
// an additional spacing of 1 unit).
sizes = [ 
    [ outer_r, (total_w/2)-(groove_w/2) ], 
    [ groove_r, groove_w ], 
    [ outer_r, (total_w/2)-(groove_w/2) ] 
];

difference() {
    stack_cylinders(sizes);
    cylinder(r = inner_r, h = 1000, center = true);
}