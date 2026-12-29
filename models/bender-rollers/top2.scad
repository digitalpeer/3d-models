// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
// smooth out cylinders
$fa = 1;
$fs = 0.5;

// Brake Caliper
// outer diameter: 57
// width: 

inner_r = (57/2);
outer_r = inner_r + 14;
groove_r = inner_r + 5;
groove_w = 8.6;
total_w = 14*3;

sizes = [
    [ outer_r, (total_w/2)-(groove_w/2) ], 
    [ groove_r + 5.3, 1.6, groove_r + 3.5], 
    [ groove_r, groove_w - 1.6],
    [ outer_r, (total_w/2)-(groove_w/2) ] 
];

// radius, height(, radius2)
// All cylinders are to be stacked above each other (with
// an additional spacing of 1 unit).
module stack_cylinders(size_vector, idx = 0) {
    if (idx < len(size_vector)) {
        radius = size_vector[idx][0];
        height = size_vector[idx][1];
        if (len(size_vector[idx]) > 2) {
            radius2 = size_vector[idx][2];
            cylinder(r1 = radius, h = height + 0.01, r2 = radius2);
        } else {
            cylinder(r = radius, h = height + 0.01);
        }

        translate([0, 0, height - 0.01]) {
            stack_cylinders(size_vector, idx + 1);
        }
    }
}

difference() {
    stack_cylinders(sizes);
    cylinder(r = inner_r, h = 1000, center = true);
}