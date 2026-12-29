// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
// Pipe cap — cover for in-ground pipes (yard pipe caps).
// Stepped cap with cross-slits at the base; dimensions in mm.
// (Header previously read "Depth collar for WEN DP1050 drill press" —
//  copy-paste error from the drill-press collar; corrected 2026-12-28.)

include <stack_cylinders.scad>;

// smooth out cylinders
$fa = 1;
$fs = 0.5;

// z-fighting tolerance
epsilon = 0.15;

out_d = 72.92;
in_d = 61.80;
bottom_height=30;
top_height=8;
thick=10;

sizes_out = [
    [ out_d/2+thick, bottom_height ],
    [ out_d/2+thick*2, top_height ]
];


sizes_in = [
    [ (out_d/2)+epsilon, bottom_height-thick ],
    [ out_d/2-(out_d-in_d), thick ],
];

difference() {
    
    stack_cylinders(sizes_out);
    #stack_cylinders(sizes_in);
    
    translate([-thick/2,-(out_d+thick*2)/2,bottom_height-thick]){
        #cube([thick,out_d+thick*2,thick]);
    }
    
    rotate([0,0,90])
    translate([-thick/2,-(out_d+thick*2)/2,bottom_height-thick]){
        #cube([thick,out_d+thick*2,thick]);
    }
}
