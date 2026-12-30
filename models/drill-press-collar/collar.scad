// Code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
// Depth collar for WEN DP1050 drill press (part DP1050-072)
// https://wenproducts.com/products/dp1050-072-scale-collar-for-wen-dp1050

include <stack_cylinders.scad>;
// https://github.com/JohK/nutsnbolts
include <nutsnbolts/cyl_head_bolt.scad>;

// smooth out cylinders
$fa = 1;
$fs = 0.5;

// z-fighting tolerance
epsilon = 0.02;

od_r = 64.3/2;
id_small_r = 48/2;
id_large_r = 52/2;
id_small_height = 2;
height = 13.8;
id_bolt_hole_r = 6.6/2;
arm_height = 8;
finger_slit_width = 2;
washer_r = 22/2;
arm_hole_center_x = 45-(16/2);
arm_hole_center_y = -13;
finger_width = 8.2;   // X thickness of each finger tab
finger_len = 22;       // reach of the fingers past the body, in +Y
finger_hole_y = 39.2; // Y of the finger cross-bolt hole and nut pocket

sizes = [
    [ od_r, height ]
];

difference() {

    union() {
        // main cylinder
        stack_cylinders(sizes);

        // arm
        hull(){
            large_cylinder_r = 28/2;
            small_cylinder_r = 20/2;
            translate([0,-od_r + large_cylinder_r,0])
                cylinder(r=large_cylinder_r,h=arm_height);
            translate([arm_hole_center_x,arm_hole_center_y,0])
                cylinder(r=small_cylinder_r,h=arm_height);
        }

        // fingers
        translate([-finger_slit_width/2 - finger_width, id_large_r, 0]) cube([finger_width, finger_len, height]);
        translate([finger_slit_width/2, id_large_r, 0]) cube([finger_width, finger_len, height]);
    }

    // inner cylinders
    cylinder(r = id_large_r, h = (height-id_small_height)*2, center = true);
    cylinder(r = id_small_r, h = (height+epsilon)*2, center = true);

    // arm washer slot
    translate([arm_hole_center_x,arm_hole_center_y,arm_height]){
        cylinder(h=6, r=washer_r);
    }

    // arm through hole
    translate([arm_hole_center_x,arm_hole_center_y,0]){
        cylinder(h=arm_height+2, r=id_bolt_hole_r);
    }

    // finger slit
    translate([-finger_slit_width/2,0,0]){
        cube([finger_slit_width, 50, height+0.1]);
    }

    // fingers through hole (cylinder axis runs along X, spanning both fingers)
    translate([-10, finger_hole_y, height/2]){
        rotate([90,0,90]){
            cylinder(h=20, r=id_bolt_hole_r);
        }
    }

    // fingers recessed nut
    translate([5, finger_hole_y, height/2]){
        rotate([30,0,0]) {
            rotate([180,90,0]) {
                nutcatch_parallel("M6", clh=0.1);
            }
        }
    }
}

