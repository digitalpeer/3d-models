// Own code by Joshua Henderson, CC-BY-SA 4.0 (see repo LICENSE).
include <stack_cylinders.scad>;

/*
   side A       middle     side B 
begin     end           end      begin
|-------------\
|              ---------\
|                        ------------|
|                                    |
|                                    |
|                        ------------|
|              ---------/
|-------------/        
*/
  
// side A male or female
a_male = false;
// side A beginning diameter
a_begin_dia = 45;
// side A ending diameter
a_end_dia = 45;
// side A length
a_len = 47;
// side B male or female
b_male = true;
// side B beginning diameter
b_begin_dia = 35.1;
// side B ending diameter
b_end_dia = 35.8;
// side B length
b_len = 30;
// thickness of shell
thick = 2.5;
// how long the transition should be between the two sides
middle_len = 20;

/* [Hidden] */
$fa = 1;
$fs = 0.5;

module adapter_model()
{
    out_a_begin_r = a_male ? a_begin_dia/2 : a_begin_dia/2 + thick;
    out_a_end_r = a_male ? a_end_dia/2 : a_end_dia/2 + thick;
    out_b_begin_r = b_male ? b_end_dia/2 : b_end_dia/2 + thick;
    out_b_end_r = b_male ? b_begin_dia/2 : b_begin_dia/2 + thick;

    outer_sizes = [
        [ out_a_begin_r, a_len, out_a_end_r ],
        [ out_a_end_r, middle_len, out_b_begin_r ],
        [ out_b_begin_r, b_len, out_b_end_r ]
    ];

    in_a_begin_r = a_male ? out_a_begin_r - thick : a_begin_dia/2;
    in_a_end_r = a_male ? out_a_end_r - thick : a_end_dia/2;
    in_b_begin_r = b_male ? out_b_begin_r - thick : b_end_dia/2;
    in_b_end_r = b_male ? out_b_end_r - thick : b_begin_dia/2;
    
    inner_sizes = [
        [ in_a_begin_r, a_len, in_a_end_r ],
        [ in_a_end_r, middle_len, in_b_begin_r ],
        [ in_b_begin_r, b_len, in_b_end_r ]
    ];

    difference() {
        
        // outside
        union() {
            stack_cylinders(outer_sizes);
        }
                        
        //inside
        union() {
            stack_cylinders(inner_sizes);
        }
    }
}

adapter_model();


