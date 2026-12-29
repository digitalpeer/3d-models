// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <BOSL2/std.scad>

// Set `sizes` to an array of sizes you want, in the order you want. 

// metric
sizes = [1.5, 2, 2.5, 3, 4, 4.5, 5, 5.5, 6, 7, 8];

//standard
/*sizes = [
1.987, //5/64
2.394, //3/32
2.853, //7/64
3.184, //1/8
3.668, //9/64
3.98, //5/32
4.788, //3/16
5.572, //7/32
6.368 //1/4
];*/

/*
sizes = [
1.26,
1.49,
1.98,
2.49,
3.01,
3.98,
4.96,
5.99];
*/

/*
sizes = [
2.37,
3.14,
3.94,
4.74,
5.55,
6.34];
*/

// Rotatation for the hexagons [degrees]
angle = 90;

// Additional diameter for each hole [mm]
clearance = 0.25;

// Height of the part [mm]
height = 10;

// Wall width [mm]
wall_width=3;

// Spacing between each hole [mm]
spacing = 2;

$fn=100;

offsets = [for (i=0, a=0; i < len(sizes) ; a=a+sizes[i]+spacing, i=i+1)a];
echo (offsets);

difference()
{
    hull()
    for (i=[0:len(sizes)-1]) {
        echo(i);
        translate([offsets[i]+sizes[i]/2,0,0])
            cyl(h=height, d=sizes[i]+wall_width+clearance, chamfer=0.5, center=false);
    }
    for (i=[0:len(sizes)-1]) {
        echo(i);
        translate([offsets[i]+sizes[i]/2,0,-0.5])
            //cylinder(h=11, d=sizes[i], center=true);
            linear_extrude(height=height+1) rotate([0,0,angle]) hexagon(id=sizes[i]+clearance);
    }
}