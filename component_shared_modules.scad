clr_pcb = clr_close;
clr_component = clr_loose;
clr_component_z = 0.4;

function pin_dupont_header_co_crn_trans(pin_loc=[0,0,0]) = vec_to_array(pin_loc,4)+xyz_to_trans([1,1,0]*2.54/2);
function pin_jstxh_header_co_crn_trans(pin_loc=[0,0,0],rotate=0) = vec_to_array(pin_loc,4)+outset_xxyy_to_trans(2,3.7,2.5,2.5)*rotation_matrix(rotate);

pin_array_attach_center      = ident_xyz(  0,  0, 0);
pin_array_attach_topright    = ident_xyz( -1,  1, 0);
pin_array_attach_top         = ident_xyz(  0,  1, 0);
pin_array_attach_topleft     = ident_xyz(  1,  1, 0);
pin_array_attach_left        = ident_xyz(  1,  0, 0);
pin_array_attach_bottomleft  = ident_xyz(  1, -1, 0);
pin_array_attach_bottom      = ident_xyz(  0, -1, 0);
pin_array_attach_bottomright = ident_xyz( -1, -1, 0);
pin_array_attach_right       = ident_xyz( -1,  0, 0);

function pin_array(num_pins_x=4,num_pins_y=2,attach_ident=attach_center) = let(
    row_wid = (num_pins_x-1)*2.54,
    row_hgt = (num_pins_y-1)*2.54,
) concat(
    [for(x=[0:num_pins_x-1]) for(y=[0:num_pins_y-1]) [row_wid,0,0]/2*attach_ident*0+[-row_wid,-row_hgt,0]/2+[x,y,0]*2.54],
);

// function pin_array(num_pins_x=4,num_pins_y=2,attach_ident=attach_center) = let(
//     row_wid = (num_pins_x-1)*2.54,
//     row_hgt = (num_pins_y-1)*2.54,
// ) concat(
//     [for(x=[0:num_pins_x-1]) for(y=[0:num_pins_y-1]) [row_wid,row_hgt,0]/2*attach_ident-[row_wid,row_hgt,0]/2*0+[x,y,0]*2.54],
// );


function pin_array_row(num_pins=8,attach_ident=attach_center) = let(
    row_wid = (num_pins-1)*2.54,
) concat(
    [for(i=[0:num_pins-1]) [row_wid,0,0]/2*attach_ident+[-row_wid,0,0]/2+[i,0,0]*2.54],
);

function pin_array_column(num_pins=8,attach_ident=attach_center) = pin_array_row(num_pins,attach_ident)*rotation_matrix(90);

function pin_array_dil(num_pins=8,row_wid=3*2.54,attach_ident=attach_center) = let(
    row_hgt = (num_pins/2-1)*2.54,
    half_array = [for(i=[0:num_pins/2-1]) [row_wid,row_hgt,0]/2*attach_ident+[row_wid,-row_hgt,0]/2+[0,i,0]*2.54],
) concat(
    vec_to_array([0,row_hgt,0]*attach_ident,num_pins/2)+half_array*ident_xyz(-1,-1,0),
    half_array*ident_xyz(1,1,0),
);

module component_pcb_co(pcb_dim,crn_rad=0) {
    cylinder_bev_co_blind_downwards(crn_rad,pcb_dim[2],0,bev_m,clr_pcb,xyz_to_trans(pcb_dim/2)-outset_to_trans(crn_rad));
    
    if(crn_rad==0) for(it=xyz_to_trans(pcb_dim/2)) {
        cylinder_bev_co_blind_downwards(0,pcb_dim[2],0,bev_m,clr_loose,[it,it-[sign(it[0]),sign(it[1]),0]*clr_loose]);
    }
}

module component_top_component_co(top_component_trans,top_component_z,breakthrough_hgt) {
    if(len(top_component_trans)>0) for(cutout_i=[0:len(top_component_trans)-1]) {
        if(top_component_z[cutout_i]+clr_component_z > 0) {
            component_co_upwards(top_component_z[cutout_i]+clr_component_z,breakthrough_hgt,top_component_trans[cutout_i]);
        }
    }
}

module component_btm_component_co(btm_component_trans,btm_component_z,breakthrough_hgt) {
    if(len(btm_component_trans)>0) for(cutout_i=[0:len(btm_component_trans)-1]) {
        if(btm_component_z[cutout_i]+clr_component_z > 0) {
            component_co_downwards(btm_component_z[cutout_i]+clr_component_z,breakthrough_hgt,btm_component_trans[cutout_i]);
        }
    }
}

module component_co_upwards(co_hgt,breakthrough_hgt,trans_arr) {
    if(co_hgt>=breakthrough_hgt) {
        cylinder_bev_co_through(0,breakthrough_hgt,bev_m,bev_m,clr_component,trans_arr*ident_xyz_xy);
    } else {
        cylinder_bev_co_blind_upwards(0,co_hgt,bev_m,0,clr_component,trans_arr);
    }
}


module component_co_downwards(neg_hgt,pos_hgt,trans_arr) {
    if(neg_hgt>=pos_hgt) {
        translate([0,0,-pos_hgt]) cylinder_bev_co_through(0,pos_hgt,bev_m,bev_m,clr_component,trans_arr);
    } else {
        cylinder_bev_co_blind_downwards(0,neg_hgt,0,bev_m,clr_component,trans_arr);
    }
}

module component_placeholder(pcb_dim,crn_rad,screw_loc,pin_loc,top_component_trans=[],top_component_z=[],pin_headers=false) {
    color("blue") pcb_placeholder(pcb_dim,crn_rad,screw_loc,pin_loc);
    
    if(len(pin_loc)>0) for(pin_i=[0:len(pin_loc)-1]) translate(pin_loc[pin_i]) {
        pin_header_placeholder();
    }
    
    color("gray") if(len(top_component_trans)>0) for(cutout_i=[0:len(top_component_trans)-1]) cylinder_bev_co_blind_upwards(0.01,top_component_z[cutout_i],0,0,clr_component,top_component_trans[cutout_i]);
}

module pcb_placeholder(pcb_dim,crn_rad,screw_loc=[],pin_loc=[]) {
    translate([0,0,-pcb_dim.z]) difference() {
        cylinder_bev(max(crn_rad,0.01),pcb_dim.z,0,0,xyz_to_trans(pcb_dim/2)-outset_to_trans(crn_rad));
        
        if(len(screw_loc)>0) for(it=screw_loc) cylinder_bev_co_through(1.5,pcb_dim.z,0.01,0.01,0,[it]);
        if(len(pin_loc)>0) for(it=pin_loc) cylinder_bev_co_through(0.8/2,pcb_dim.z,0.01,0.01,0.05,[it]);
    }
}

module pcb_hole_placeholder(pcb_dim,pin_it) {
    material_nickel() translate([0,0,-pcb_dim.z]+pin_it+[0,0,-0.05]) difference() {
        cylinder_bev(0.5,pcb_dim.z+2*0.05,0.05,0.05,xyz_to_trans([1,1,0]*(2/2-0.5)));
        cylinder_bev_co_through(0.8/2,pcb_dim.z+2*0.05,0.01,0.01);
    }
}

module pcb_hole_castellated_placeholder(pcb_dim,pin_it,pin_align) {
    material_nickel() translate([0,0,-pcb_dim.z]+[0,0,-0.05]) intersection() {
        cylinder_bev(0.05,pcb_dim.z+2*0.05,0.05,0.05,xyz_to_trans(pcb_dim/2));
        translate(pin_it) difference() {
            cylinder_bev(0.5,pcb_dim.z+2*0.05,0.05,0.05,xyz_to_trans([1,1,0]*(2/2-0.5))+xyz_to_trans([10,0,0],pin_align));
            cylinder_bev_co_through(0.8/2,pcb_dim.z+2*0.05,0.01,0.01,0);
            translate([sign(pin_it.x),0,0]*(pcb_dim.x/2-abs(pin_it.x))) cylinder_bev_co_through(0.8/2,pcb_dim.z+2*0.05,0.01,0.01,0);
        }
    }
}

module pin_header_placeholder(header_material_name="plastic_black") {
    header_hgt = 2.5;

    material_by_name(header_material_name) cylinder_bev(0.4,header_hgt,0.2,0.2,xyz_to_trans([1,1,0]*2.54/2)-outset_to_trans(0.4),$fn=4);

    pin_r = 0.65/2/cos(45);
    material_nickel() translate([0,0,-3]) rotate([0,0,45]) cylinder_bev(pin_r,3+header_hgt+6,pin_r/2,pin_r/2,$fn=4);

    translate([0,0,header_hgt]) children();
}

module pin_header_placeholder_upwards(header_material_name="plastic_black") {
    pin_header_placeholder(header_material_name) children();
}

module pin_header_placeholder_downwards(header_material_name="plastic_black") {
    mirror([0,0,1]) pin_header_placeholder(header_material_name) children();
}

module pin_header_right_angle_placeholder(second_row=false,header_material_name="plastic_black") {
    header_hgt = 2.5;

    material_by_name(header_material_name) cylinder_bev(0.4,header_hgt,0.2,0.2,xyz_to_trans([1,1,0]*2.54/2)-outset_to_trans(0.4),$fn=4);

    pin_r = 0.65/2/cos(45);
    let(radius=pin_r+0.25,angle=90) {
        material_nickel() translate([0,0,-3]) rotate([0,0,45]) cylinder_bev(pin_r,3+(4+(second_row?2.54:0)-radius),pin_r/2,0,$fn=4);

        translate([0,0,4+(second_row?2.54:0)-radius]) rotate([0,0,-90]) translate([-1,0,0]*(radius+pin_r)) {
            material_nickel() rotate([90,0,0]) rotate_extrude(angle=angle) translate([radius+pin_r,0]) {
                rotate([0,0,45]) circle(r=pin_r,$fn=4);
            }

            rotate([0,-angle,0]) translate([1,0,0]*(radius+pin_r)) {
                material_nickel() rotate([0,0,45]) cylinder_bev(pin_r,-radius+(second_row?2.54:0)+7.2,0,pin_r/2,$fn=4);

                translate([0,0,(second_row?2.54:0)]) children();
            }
        }
    }
}

module pin_header_right_angle_placeholder_upwards(second_row=false,header_material_name="plastic_black") {
    pin_header_right_angle_placeholder(second_row,header_material_name) children();
}

module pin_header_right_angle_placeholder_downwards(second_row=false,header_material_name="plastic_black") {
    mirror([0,0,1]) pin_header_right_angle_placeholder(second_row,header_material_name) children();
}

module dupont_header_placeholder(connector_rotation=0) rotate([0,0,connector_rotation]) {
    dupont_dim=[1,1,0]*2.54+[0,0,14];

    material_plastic_black() {
        difference() {
            translate(-dupont_dim/2*ident_xyz_xy) cube(dupont_dim);
            let(cube_dim=dupont_dim-[2,2,0]*0.4) translate(-cube_dim/2*ident_xyz_xy+[0,0,4]) cube(cube_dim);
            rotate([0,0,45]) cylinder_bev_co_blind_upwards(1/2/cos(45),5,2.54/2-0.1-1/2,$fn=4);

            let(cube_dim=[dupont_dim.x-2*0.4,5,5]) translate(-cube_dim/2*ident_xyz_x+[0,0,5]) cube(cube_dim);
        }
        let(cube_dim=[dupont_dim.x-2*(0.4+0.2),0.4,5]) translate(-cube_dim/2*ident_xyz(1,2,0)+[0,dupont_dim.y/2,6.6]) cube(cube_dim);
    }

    material_nickel() let(cube_dim=[1.7,1.7,10.2]) translate(-cube_dim/2*ident_xyz_xy+[0,0,2])  {
        cube(cube_dim-[0,0.5,0]);
        cube(cube_dim*ident_xyz_xy+[0,0,1]);
        translate([0,0,3.5]) cube(cube_dim*ident_xyz_xy+[0,0,1]);
        translate([0,0,cube_dim.z-1.4]) cube(cube_dim*ident_xyz_xy+[0,0,1.4]);
    }

    translate([0,0,dupont_dim.z-4]) children();
}

module jstxh_header_placeholder(pin_i,pin_n=4,connector_rotation=0) rotate([0,0,90+connector_rotation]) {
    material_plastic_white() let(jstxh_dim=[5,5.7,6.9]) translate([0,jstxh_dim.y/2-2,0]+[0,0,0.01]) intersection() {
        difference() {
            translate(-jstxh_dim/2*ident_xyz_xy) cube(jstxh_dim);
            let(cube_dim=[3.7,4.4,10]) translate(-cube_dim/2*ident_xyz_xy+[0,0,1.4]) cube(cube_dim);
            let(cube_dim=[10,1.1,10]) translate(-cube_dim/2*ident_xyz_x+[0,-4.4/2,3.5]) cube(cube_dim);

            if(pin_i==0) let(cube_dim=[1.7,5,10]) translate(-cube_dim/2*ident_xyz(2,2,0)+[0.6,0,3.2]) cube(cube_dim);
            if(pin_i==pin_n-1) let(cube_dim=[1.7,5,10]) translate(-cube_dim/2*ident_xyz(0,2,0)+[-0.6,0,3.2]) cube(cube_dim);
        }
        union() {
            let(cube_dim=[2.54+2*0.01,10,10]) translate(-cube_dim/2*ident_xyz_xy) cube(cube_dim);
            if(pin_i==0) let(cube_dim=[5,10,10]) translate(-cube_dim/2*ident_xyz(0,1,0)) cube(cube_dim);
            if(pin_i==pin_n-1) let(cube_dim=[5,10,10]) translate(-cube_dim/2*ident_xyz(2,1,0)) cube(cube_dim);
        }
    }

    pin_r = 0.62/2/cos(45);
    material_nickel() translate([0,0,-3]) rotate([0,0,45]) cylinder_bev(pin_r,8.95,pin_r/2,pin_r/2,$fn=4);

    // translate([0,0,header_hgt]) children();
}

module usbc_placeholder(pcb_dim,socket_outset=1.2) {
    usbc_dim = [8.94,3.16,0];
    usbc_crn_r = 1.2;
    usbc_crn_trans = vec_to_array([0,-usbc_dim.y/2,0],4)+xyz_to_trans(usbc_dim/2);

    translate([0,pcb_dim.y/2-7.35+socket_outset,0]) {
        rotate([-90,0,0]) {
            material_nickel() difference() {
                union() {
                    cylinder_bev(usbc_crn_r,7.35,0.1,0.1,usbc_crn_trans-outset_to_trans(usbc_crn_r));
                    cylinder_bev(0.1,7.35-2.6,0.1,0.1,usbc_crn_trans-outset_xxyy_to_trans(0.1,0.1,usbc_dim.y/2,0));
                }
                cylinder_bev_co_through(usbc_crn_r-0.4,7.35,0.1,0.1,0,usbc_crn_trans-outset_to_trans(usbc_crn_r));
            }
            material_plastic_black() {
                cylinder_bev(usbc_crn_r-0.4,1,0.1,0.1,usbc_crn_trans-outset_to_trans(usbc_crn_r));
                translate([0,0,1]) cylinder_bev_stud(0.4,-1+7.35,0.2,0.2,vec_to_array([0,-usbc_dim.y/2,0],4)+xyz_to_trans([6.69,1.2,0]/2)-outset_to_trans(0.4));
            }
        }

        material_nickel() reflect_x() translate([8.65/2,0,0]+[0,0,-pcb_dim.z]+[0,0,-0.05]) {
            translate([0,1.1/2,0]) cylinder_bev(0.6,pcb_dim.z+2*0.05,0.05,0.05,list_y_to_vec([-1,1]*1.1/2));
            translate([0,1.1/2+4.2,0]) cylinder_bev(0.6,pcb_dim.z+2*0.05,0.05,0.05,list_y_to_vec([-1,1]*0.8/2));
        }
    }
}

module usbc_wall_co(pcb_dim,wall_dist=clr_pcb,wall_thk=4,wall_inset=4-w6) {
    usbc_crn_trans = xy1xy2_to_trans(list_x_to_vec([-1,1]*9/2)+list_y_to_vec([0,-3.2]));

    //usb c cutout
    translate([0,pcb_dim.y/2+wall_dist,0]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) cylinder_oh_bev_co_through(1,wall_thk-wall_inset,0,0,clr_component,usbc_crn_trans-outset_to_trans(1));
        
        intersection() {
            translate([0,0,-wall_dist]) cylinder_oh_bev_co_through(1,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usbc_crn_trans-outset_to_trans(1));
            translate(-[1,2,1]*50/2+[0,pcb_dim.z,0]) cube([50,50,50]);
        }
        
        if(wall_inset>0) translate([0,0,wall_thk]) {
            if(wall_inset<=2*bev_m) cylinder_bev_co_blind_downwards(2,wall_inset,wall_inset,0,clr_loose,usbc_crn_trans+outset_to_trans(12/2-3.2/2-2));
            
            if(wall_inset>2*bev_m) cylinder_oh_bev_co_blind_downwards(2,wall_inset,bev_m,bev_m,clr_loose,usbc_crn_trans+outset_to_trans(12/2-3.2/2-2),0,true);
        }
    }
}


module usbmicro_placeholder(pcb_dim,socket_outset=0.4) {
    usbmicro_dim = [7.5,2.4,0];
    usbmicro_crn_r = 0.4;
    usbmicro_diag_inset = 0.5;
    usbmicro_crn_trans = concat(
        vec_to_array([0,-usbmicro_dim.y/2,0],4)+xyz_to_trans(usbmicro_dim/2)-outset_to_trans(usbmicro_crn_r)-outset_xxyy_to_trans(0,0,0,1)*usbmicro_diag_inset,
        vec_to_array([0,-usbmicro_crn_r,0],2)+list_x_to_vec([-1,1]*(usbmicro_dim.x/2-usbmicro_crn_r-usbmicro_diag_inset)),
    );

    usbmicro_len = 6;

    translate([0,pcb_dim.y/2-usbmicro_len+socket_outset,0]) {
        rotate([-90,0,0]) {
            material_nickel() difference() {
                union() {
                    cylinder_bev(usbmicro_crn_r,usbmicro_len,0.1,0.1,usbmicro_crn_trans);
                    translate([0,0,usbmicro_len-0.4-0.4]) cylinder_bev(usbmicro_crn_r+0.4,0.4+0.4,0.4,0.1,usbmicro_crn_trans);

                    // #cylinder_bev(0.1,usbmicro_len-2.6,0.1,0.1,usbmicro_crn_trans-outset_xxyy_to_trans(0.1,0.1,0,0));
                }
                cylinder_bev_co_through(max(usbmicro_crn_r-0.4,0.01),usbmicro_len,0.1,0.1+0.4,0,usbmicro_crn_trans);
            }
            material_plastic_black() {
                cylinder_bev(max(usbmicro_crn_r-0.4,0.01),1,0,0,usbmicro_crn_trans);
                translate([0,0,1]) cylinder_bev_stud(0.4,-1+usbmicro_len,0.2,0.2,vec_to_array([0,-usbmicro_dim.y/2,0],4)+xyz_to_trans([4,1.2,0]/2)-outset_to_trans(0.4));
            }
        }

        // material_nickel() reflect_x() translate([8.65/2,0,0]+[0,0,-pcb_dim.z]+[0,0,-0.05]) {
        //     translate([0,1.1/2,0]) cylinder_bev(0.6,pcb_dim.z+2*0.05,0.05,0.05,list_y_to_vec([-1,1]*1.1/2));
        //     translate([0,1.1/2+4.2,0]) cylinder_bev(0.6,pcb_dim.z+2*0.05,0.05,0.05,list_y_to_vec([-1,1]*0.8/2));
        // }
    }
}

module module_with_wall_co_intersect(pcb_dim,wall_dist=clr_pcb) {
    intersection() {
        children();
        translate(-[1,2,1]*50+[0,pcb_dim.y/2+wall_dist,0]) cube([2,2,2]*50);
    }
}

module module_with_wall_co_flipped_port_intersect(pcb_dim,wall_dist=clr_pcb,port_hgt=3.2) {
    intersection() {
        children();
        translate([0,0,-pcb_dim.z]) {
            translate(-[1,1,0]*50+[0,0,-port_hgt-clr_component_z]) cube([2,2,2]*50);
            translate(-[1,0,1]*50+[0,pcb_dim.y/2+wall_dist+bev_m,0]) cube([2,2,2]*50);
        }
    }   
}

module usbc_module_intersect(pcb_dim,wall_dist=clr_pcb) {
    module_with_wall_co_intersect(pcb_dim,wall_dist) children();
}

module usbc_module_flipped_port_intersect(pcb_dim,wall_dist=clr_pcb) {
    module_with_wall_co_flipped_port_intersect(pcb_dim,wall_dist,3.2) children();
}

wall_symbol_console = 1;
wall_symbol_thunderbolt = 2;

module wall_symbol(wall_symbol=wall_symbol_console,symbol_crn_r=0.4,symbol_dep=0.4,symbol_char_hgt=2.4) rotate([-90,0,0]) {
    //border around symbol
    difference() {
        crn_trans = xyz_to_trans([1.6,1,0]*symbol_char_hgt+[1,1,0]*1);
        cylinder_bev_stud(1+symbol_crn_r,symbol_dep,symbol_dep,0,crn_trans);
        translate([0,0,symbol_dep]) cylinder_bev_co_blind_downwards(1-symbol_crn_r,symbol_dep,symbol_dep-0.01,0.01,0,crn_trans);
    }

    if(wall_symbol == wall_symbol_console) {
        reflect_y() cylinder_bev_stud(symbol_crn_r,symbol_dep,symbol_dep,0,[[1.6-tan(45),0,0],[1.6,1,0]]*symbol_char_hgt);
        cylinder_bev_stud(symbol_crn_r,symbol_dep,symbol_dep,0,[[0,1,0],[-1.6,1,0]]*symbol_char_hgt);
    }

    if(wall_symbol == wall_symbol_thunderbolt) {
        duplicate_radial_by_n(2) cylinder_bev_stud(symbol_crn_r,symbol_dep,symbol_dep,0,[[-tan(36),0,0],[0,1,0],[-tan(5),0,0]]*symbol_char_hgt);
    }
}

module wire_extrude_straight(cross_section_vertices=points_reg_polygon_point($fn)*2,straight_len=10) {
    linear_extrude(height=straight_len) polygon(cross_section_vertices);
    translate([0,0,straight_len]) children();
}

module wire_extrude_corner(cross_section_vertices=points_reg_polygon_point($fn)*2,corner_r=0.5,corner_a=90) {
    translate([sign(corner_a),0,0]*corner_r) {
        rotate([0,0,180]) rotate([90,0,0]) rotate_extrude(angle=corner_a) translate([sign(corner_a),0]*corner_r) polygon(cross_section_vertices);
        rotate([0,corner_a,0]) translate([-sign(corner_a),0,0]*corner_r) children();
    }
}