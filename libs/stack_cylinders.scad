// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
// radius, height(, radius2(, color))
// All cylinders are to be stacked above each other (with
// an additional spacing of fluff).
module stack_cylinders(size_vector, idx = 0, fluff = 0.01) {
    if (idx < len(size_vector)) {
        radius = size_vector[idx][0];
        height = size_vector[idx][1];
        if (len(size_vector[idx]) > 2) {
            radius2 = size_vector[idx][2];
            if (is_undef(size_vector[idx][3])) {
                cylinder(r1 = radius, h = height + fluff, r2 = radius2);
            } else {
                color(size_vector[idx][3]) cylinder(r1 = radius, h = height + fluff, r2 = radius2);
            }
                
        } else {
            if (is_undef(size_vector[idx][3])) {
                cylinder(r = radius, h = height + fluff);
            } else {
                color(size_vector[idx][3]) cylinder(r = radius, h = height + fluff);
            }
        }

        translate([0, 0, height - fluff]) {
            stack_cylinders(size_vector, idx + 1);
        }
    }
}
