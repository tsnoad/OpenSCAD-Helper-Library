
module viewport_arrow(line_length=20,point_offset=0,width=1,arrow_color="black",white_outline=true) {
    // rotate($vpr) translate([0,point_offset,50]) {
    viewport_translate([0,point_offset,0],50,true) {
        if(white_outline) color("white") {
            cylinder_bev(width*0.5,0.5,0,0,xyz_to_trans([width,line_length,0]/2,gravity_top)-outset_xxyy_to_trans(0,0,width,0));

            cylinder_bev(width*0.5,0.5,0,0,[[0,0,0],[-tan(30),1,0],[tan(30),1,0]]*width*3);
        }

        color(arrow_color) {
            cylinder_bev(0.01,1,0,0,xyz_to_trans([width,line_length,0]/2,gravity_top)-outset_xxyy_to_trans(0,0,width,0));

            cylinder_bev(0.01,1,0,0,[[0,0,0],[-tan(30),1,0],[tan(30),1,0]]*width*3);
        }
    }
}

module viewport_translate(translate_input=[0,0,0],z_position=0,already_aligned=false) {
    rotate($vpr) translate(translate_input+[0,0,z_position]) if(already_aligned) {
        children();
    } else {
        rotate([-$vpr.x,0,0]) rotate([0,0,-$vpr.z]) children();
    }
}