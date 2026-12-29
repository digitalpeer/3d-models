// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
/* [lithophane] */
// width of the lithophane
litho_width=180; 
// height of the lithophane
litho_height=238;
// thickness of the lithophane
litho_depth=4;

/* [frame] */
// how deep should the space be behind the lithophane
space_behind_litho = 10;
// wall thickness of frame
thick=2.5;
// extra space for fit of lithophane
fit_epsilon=1.4;
// how much the window overlaps the lithophane
window_overlap = 4;

// add a hole in the bottom corner
wire_hole = false;
// add a hole in the top center for hanging
hang_hole = true;
// add a hole for the USB-C plug
usbc_hole = true;

/* [Hidden] */
$fa = 1;
$fs = 0.5;
$fn = 250;
back_angle    = 15;  // Tilt angle back from vertical (degrees)

stand_thickness = 10;
shelf_depth = 35;
stand_height = litho_height/2;
    
module frame_stand_model()
{
    hull() {
        cube([stand_thickness, stand_thickness, stand_thickness]);
        cube([stand_thickness, shelf_depth, stand_thickness]);
        translate([0,0,stand_thickness])
        rotate([-back_angle, 0, 0])
        {
            cube([stand_thickness, stand_thickness, stand_height]);
        }
    }

    translate([0,0,stand_thickness])
        rotate([-back_angle, 0, 0])
        {
            translate([stand_thickness/2,-thick-0.1,stand_height-10])
                rotate([-90, 0, 0])    
                    cylinder(r=3,h=thick+0.1);
            
            translate([stand_thickness/2,-thick-0.1,stand_height-30])
                rotate([-90, 0, 0])    
                    cylinder(r=3,h=thick+0.1);        
        }
}

/* [Hidden] */
width=litho_width+(thick*2);
height=litho_height+(thick*2);
depth=(litho_depth*3)+space_behind_litho;

module frame_stand_models()
{
    translate([width/5,0,-thick-0.1])
        rotate([-90+back_angle,0,0])
            frame_stand_model();

    translate([width-stand_thickness-(width/5),0,-thick-0.1])
        rotate([-90+back_angle,0,0])
            frame_stand_model();
}

slit_width=litho_width+fit_epsilon;
slit_height=height-thick;
slit_depth=litho_depth+fit_epsilon;

module tab(tab_height, wide=10)
{
    depth=3.5;
    
    translate([0,wide,0])
    rotate([90,0,0])
    linear_extrude(wide, center = false, convexity = 50, $fn=30)
        polygon([
            [0,0],
            [0,tab_height],
            [depth,0],
            ]);

    translate([-thick,wide/2,tab_height/2]) 
        rotate([0,90,0])
            cylinder(r=5/2,h=thick);    
}

led_thick = 1;

module tabs(tab_height)
{
    // left
    translate([thick+window_overlap,height/2-10/2,thick+led_thick])
        tab(tab_height-led_thick);
        
    // bottom
    translate([width/2-10/2,thick+window_overlap,thick+led_thick])
    translate([10,0,0])
    rotate([0,0,90])
        tab(tab_height-led_thick);    
        
    // right
    translate([width-thick-window_overlap,height/2-10/2,thick+led_thick])
    translate([0,10,0])
    rotate([0,0,180])
        tab(tab_height-led_thick);
        
    // top
    translate([width/2-10/2,height-thick-window_overlap,thick+led_thick])
    rotate([0,0,-90])
        tab(tab_height-led_thick);    
}

hollow_width=litho_width-(window_overlap*2);
hollow_height=litho_height-(window_overlap*2);
hollow_depth=depth-(thick*2)-slit_depth;

module frame_model()
{
    difference() {
        
        // main block    
        cube(size = [width,height,depth]);
        
        // slit
        translate([(width/2)-(slit_width/2),
                    0,
                    depth-thick-litho_depth-fit_epsilon]) 
            cube(size = [slit_width,slit_height,slit_depth]);

        // window
        translate([(width/2)-((litho_width-(window_overlap*2))/2),
                    (height/2)-((litho_height-(window_overlap*2))/2), 
                    depth-thick]) 
            cube(size = [litho_width-(window_overlap*2),
                        litho_height-(window_overlap*2),
                        thick]);
        
        // hollow
        translate([(width/2)-(hollow_width/2), 
                    (height/2)-(hollow_height/2), 
                    thick]) 
            cube(size = [hollow_width,hollow_height,hollow_depth]);
            
        if (wire_hole) {
            // wire hole    
            translate([width-13,13,0]) 
                cylinder(r=5/2,h=height);    
        }

        if (hang_hole) {
            // hang hole
            translate([width/2,height-(height/5),0]) 
                cylinder(r=6/2,h=height);        
        }
        
        if (usbc_hole) {
            usb_offset = 3;
            translate([width/2,window_overlap+thick+2+usb_offset,0]) 
            hull() {
                translate([-4,0,0]) 
                    cylinder(r=2,h=height);
                translate([4,0,0]) 
                    cylinder(r=2,h=height);
            }
        }
        
        #frame_stand_models();
        
        #tabs(hollow_depth);
    }
    
    // slit bumber to keep litho from falling out
    translate([(width/2)-20/2,
                    0,
                    depth-thick-litho_depth-fit_epsilon]) 
            cube(size = [20,1,1.5]);
}

frame_model();

if ($preview) {
    frame_stand_models();
    tabs(hollow_depth);
}

translate([width*1.25,0,0])
    tab(hollow_depth-led_thick);    

translate([width*1.5,0,0])
    frame_stand_model();
