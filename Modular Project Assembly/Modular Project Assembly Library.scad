operation_union = 1;
operation_difference = -1;
operation_union_nonintersect = 2;
operation_placeholder = 3;
operation_bom = 99;

//generate a list of the xy points of the corners of the case
function case_crn_vertices(case_dim,case_crn_r) = xyz_to_trans(case_dim/2)-outset_to_trans(case_crn_r);


base_bottom_type_solid = 1;
base_bottom_type_open = 2;
base_bottom_type_closed = 3;
base_bottom_type_open_with_trigrid = 4;
base_bottom_type_closed_with_trigrid = 5;

base_format_normal = 1;
base_format_radio = 2;
base_format = base_format_normal;

base_bottom_lip_inset = max(4-case_wall_thk,0);
// echo(base_bottom_lip_inset);
base_bottom_skin_thk = 0.8;
base_bottom_grid_thk = 2;

bottom_base_antiwarp_grid = false;

base_bottom_grid_size = 20;
base_bottom_grid_offset = [0,0,0];

function base_crn_inside_r(crn_r=case_crn_r,wall_thk=case_wall_thk) = max(crn_r-wall_thk,bev_m);
function base_crn_inside_inset(crn_r=case_crn_r,wall_thk=case_wall_thk) = let(lip_inside_r=base_crn_inside_r(crn_r,wall_thk)) lip_inside_r-(crn_r-wall_thk);

function base_bottom_lip_crn_inside_r(crn_r=case_crn_r,wall_thk=case_wall_thk,bottom_lip_inset=base_bottom_lip_inset) = max(crn_r-wall_thk-bottom_lip_inset,bev_m);
function base_bottom_lip_crn_inside_inset(crn_r=case_crn_r,wall_thk=case_wall_thk,bottom_lip_inset=base_bottom_lip_inset) = let(lip_inside_r=base_bottom_lip_crn_inside_r(crn_r,wall_thk,bottom_lip_inset)) lip_inside_r-(crn_r-wall_thk-bottom_lip_inset);

module template_part_base(part_name=part_base,base_z=0,base_hgt=20,base_bottom_type=base_bottom_type_open) difference() {
    fn_mult = (case_crn_r > 50 ? 4 : 1);

    union() {
        translate([0,0,base_z]) difference() {
            cylinder_bev(case_crn_r,base_hgt,bev_m,bev_m,case_crn_vertices,$fn=$fn*fn_mult);
            
            if(base_bottom_type != base_bottom_type_solid) {
                case_crn_inside_r = base_crn_inside_r();
                case_crn_inside_inset = base_crn_inside_inset();

                if(base_bottom_lip_inset > 0) {
                    translate([0,0,base_hgt]) cylinder_bev_co_blind_downwards(case_crn_inside_r,base_hgt-base_bottom_skin_thk,bev_m,bev_m,0,case_crn_vertices-outset_to_trans(case_crn_inside_inset),$fn=$fn*fn_mult);

                    case_bottom_lip_crn_inside_r = base_bottom_lip_crn_inside_r();
                    case_bottom_lip_crn_inside_inset = base_bottom_lip_crn_inside_inset();

                    cylinder_bev_co_through(case_bottom_lip_crn_inside_r,base_bottom_skin_thk,bev_m,bev_s,0,case_crn_vertices-outset_to_trans(case_bottom_lip_crn_inside_inset),$fn=$fn*fn_mult);
                } else {
                    cylinder_bev_co_through(case_crn_inside_r,base_hgt,bev_m,bev_m,0,case_crn_vertices-outset_to_trans(case_crn_inside_inset),$fn=$fn*fn_mult);
                }
            }

            if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
                translate([0,0,-0.01]-[1,1,0]*200) cube([2,2,0]*200+[0,0,0.01+0.2]);
            }
        }

        if(base_bottom_type == base_bottom_type_open_with_trigrid) translate([0,0,base_z]) difference() {
            cylinder_bev(case_crn_r,base_bottom_grid_thk,bev_m,bev_m,case_crn_vertices,$fn=$fn*fn_mult);

            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r+(4-w6)/2,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
                let(trigrid_co_h=base_bottom_skin_thk,bev_btm=bev_m,bev_top=bev_s) {
                    trigrid_trans(trigrid_r,trigrid_hh,extent) {
                        cylinder_bev_co_through(trigrid_r,trigrid_co_h,bev_btm,bev_top,0,trigrid_triangle_points(trigrid_r,trigrid_hh,4));
                    }
                }
            }
        }

        if(base_bottom_type == base_bottom_type_closed_with_trigrid) translate([0,0,base_z]) difference() {
            cylinder_bev(case_crn_r,base_bottom_grid_thk,bev_m,bev_m,case_crn_vertices,$fn=$fn*fn_mult);

            grid_hgt = 2;
            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
            }

            if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
                translate([0,0,-0.01]-[1,1,0]*200) cube([2,2,0]*200+[0,0,0.01+0.2]);
            }
        }

        if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
            translate([0,0,base_z]) intersection() {
                cylinder_bev(case_crn_r,base_bottom_skin_thk,bev_m,0,case_crn_vertices,$fn=$fn*fn_mult);
                let(trigrid_r=0.2+0.1,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                    let(trigrid_co_h=0.2,bev_btm=0.2,bev_top=0) {
                        trigrid_trans(trigrid_r,trigrid_hh,extent) {
                            translate([0,0,trigrid_co_h]) mirror([0,0,1]) cylinder_bev_stud(trigrid_r,trigrid_co_h,bev_btm,bev_top,trigrid_triangle_points(trigrid_r,trigrid_hh,0.4));
                        }
                    }
                }
            }
        }
        
            
        intersection() {
            features(part_name,operation_union);
            translate([0,0,base_z]) cylinder_bev(case_crn_r,base_hgt,bev_m,bev_m,case_crn_vertices,$fn=$fn*fn_mult);
        }

        features(part_name,operation_union_nonintersect);
    }


    features(part_name,operation_difference);
}

module base_with_shoulders_bev(crn_r=case_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m) {
    // case_crn_vertices = xyz_to_trans(case_dim/2)-outset_to_trans(crn_r+crn_inset);
    case_crn_vertices = case_crn_vertices-outset_to_trans(-case_crn_r+crn_r+crn_inset);
    shoulder_crn_vertices = vec_to_array([0,case_dim.y/2,0],4)+xyz_to_trans([case_dim.x,case_shoulder_len,0]/2+[case_shoulder_wid,0,0],attach_bottom)-outset_xxyy_to_trans(1,1,0,1)*(crn_r+crn_inset);

    cylinder_bev(crn_r,shape_hgt,bev_btm,bev_top,case_crn_vertices);
    cylinder_bev(crn_r,shape_hgt,bev_btm,bev_top,shoulder_crn_vertices);

    translate([0,case_dim.y/2-case_shoulder_len,0]) reflect_x() let(step_h0=case_dim.x/2,step_h1=step_h0+case_shoulder_wid,step_l_in=case_shoulder_step_len,round_r0=2,round_r1=case_shoulder_r) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d(step_h0-crn_inset,step_h1-crn_inset,step_l_in,round_r0+crn_inset,round_r1-crn_inset,shape_hgt,bev_btm,bev_top);
}

module base_with_shoulders_bev_co_through(crn_r=case_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m) {
    // case_crn_vertices = xyz_to_trans(case_dim/2)-outset_to_trans(crn_r+crn_inset);
    case_crn_vertices = case_crn_vertices-outset_to_trans(-case_crn_r+crn_r+crn_inset);
    shoulder_crn_vertices = vec_to_array([0,case_dim.y/2,0],4)+xyz_to_trans([case_dim.x,case_shoulder_len,0]/2+[case_shoulder_wid,0,0],attach_bottom)-outset_xxyy_to_trans(1,1,0,1)*(crn_r+crn_inset);

    cylinder_bev_co_through(crn_r,shape_hgt,bev_btm,bev_top,0,case_crn_vertices);
    cylinder_bev_co_through(crn_r,shape_hgt,bev_btm,bev_top,0,shoulder_crn_vertices);

    translate([0,case_dim.y/2-case_shoulder_len,0]) reflect_x() let(step_h0=case_dim.x/2,step_h1=step_h0+case_shoulder_wid,step_l_in=case_shoulder_step_len,round_r0=2,round_r1=case_shoulder_r) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d_co_through(step_h0-crn_inset,step_h1-crn_inset,step_l_in,round_r0+crn_inset,round_r1-crn_inset,shape_hgt,bev_btm,bev_top);
}

module base_with_shoulders_bev_co_blind_downwards(crn_r=case_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m) {
    // case_crn_vertices = xyz_to_trans(case_dim/2)-outset_to_trans(crn_r+crn_inset);
    case_crn_vertices = case_crn_vertices-outset_to_trans(-case_crn_r+crn_r+crn_inset);
    shoulder_crn_vertices = vec_to_array([0,case_dim.y/2,0],4)+xyz_to_trans([case_dim.x,case_shoulder_len,0]/2+[case_shoulder_wid,0,0],attach_bottom)-outset_xxyy_to_trans(1,1,0,1)*(crn_r+crn_inset);

    cylinder_bev_co_blind_downwards(crn_r,shape_hgt,bev_btm,bev_top,0,case_crn_vertices);
    cylinder_bev_co_blind_downwards(crn_r,shape_hgt,bev_btm,bev_top,0,shoulder_crn_vertices);

    translate([0,case_dim.y/2-case_shoulder_len,0]) reflect_x() let(step_h0=case_dim.x/2,step_h1=step_h0+case_shoulder_wid,step_l_in=case_shoulder_step_len,round_r0=2,round_r1=case_shoulder_r) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d_co_blind_downwards(step_h0-crn_inset,step_h1-crn_inset,step_l_in,round_r0+crn_inset,round_r1-crn_inset,shape_hgt,bev_btm,bev_top);
}


module base_with_shoulders_bev_rad(crn_r=case_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m) {
    case_crn_vertices = case_crn_vertices-outset_to_trans(-case_crn_r+crn_r+crn_inset);
    shoulder_crn_vertices = vec_to_array([0,case_dim.y/2,0],4)+xyz_to_trans([case_dim.x,case_shoulder_len,0]/2+[case_shoulder_wid,0,0],attach_bottom)-outset_xxyy_to_trans(1,1,0,1)*(crn_r+crn_inset);

    cylinder_bev_rad(crn_r,shape_hgt,bev_btm,bev_top,case_crn_vertices);
    cylinder_bev_rad(crn_r,shape_hgt,bev_btm,bev_top,shoulder_crn_vertices);

    translate([0,case_dim.y/2-case_shoulder_len,0]) reflect_x() let(step_h0=case_dim.x/2,step_h1=step_h0+case_shoulder_wid,step_l_in=case_shoulder_step_len,round_r0=2,round_r1=case_shoulder_r) round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d_rad(step_h0-crn_inset,step_h1-crn_inset,step_l_in,round_r0+crn_inset,round_r1-crn_inset,shape_hgt,bev_btm,bev_top);
}

module template_part_base_with_shoulders(part_name=part_base,base_z=0,base_hgt=20,base_bottom_type=base_bottom_type_open) difference() {
    union() {
        translate([0,0,base_z]) difference() {
            if(base_format == base_format_normal) base_with_shoulders_bev(case_crn_r,0,base_hgt,bev_m,bev_m);

            if(base_format == base_format_radio) {
                intersection() {
                    union() {
                        base_with_shoulders_bev(case_crn_r,0,base_hgt,bev_m,bev_m);

                        cylinder_bev(2,base_hgt,bev_m,bev_m,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(0,0,50,0));

                        cylinder_bev(2,base_hgt,bev_m,bev_m,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(case_shoulder_wid,case_shoulder_wid,-(case_dim.y-case_shoulder_len),50));
                    }

                    translate([0,-case_dim.y/2,0]) rotate([-90,0,0]) {
                        cylinder_bev(2,case_dim.y,bev_m,bev_m,xyz_to_trans([case_dim.x/2,100,0])-outset_to_trans(2));

                        translate([0,0,(case_dim.y-case_shoulder_len)-case_shoulder_step_len]) cylinder_bev(2,case_shoulder_len+case_shoulder_step_len,bev_m,bev_m,xyz_to_trans([case_dim.x/2+case_shoulder_wid,100,0])-outset_to_trans(2));
                    }

                    cylinder_bev(2,base_hgt,bev_m,bev_m,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(50,50,0,0));
                }
            }
            
            if(base_bottom_type != base_bottom_type_solid) {
                case_crn_inside_r = base_crn_inside_r();
                case_crn_inside_inset = base_crn_inside_inset();

                if(base_bottom_lip_inset > 0) {
                    translate([0,0,base_hgt]) base_with_shoulders_bev_co_blind_downwards(case_crn_inside_r,case_wall_thk+case_crn_inside_inset,base_hgt-base_bottom_skin_thk,bev_m,bev_m);

                    case_bottom_lip_crn_inside_r = base_bottom_lip_crn_inside_r();
                    case_bottom_lip_crn_inside_inset = base_bottom_lip_crn_inside_inset();

                    base_with_shoulders_bev_co_through(case_bottom_lip_crn_inside_r,case_wall_thk+base_bottom_lip_inset+case_bottom_lip_crn_inside_inset,base_bottom_skin_thk,bev_m,bev_s);
                } else {
                    // cylinder_bev_co_through(case_crn_inside_r,base_hgt,bev_m,bev_m,0,case_crn_vertices-outset_to_trans(case_crn_inside_inset));
                }
            }

            if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
                translate([0,0,-0.01]-[1,1,0]*200) cube([2,2,0]*200+[0,0,0.01+0.2]);
            }
        }

        if(base_bottom_type == base_bottom_type_open_with_trigrid) translate([0,0,base_z]) difference() {
            base_with_shoulders_bev(case_crn_r,0,base_bottom_grid_thk,bev_m,bev_m);

            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r+(4-w6)/2,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
                let(trigrid_co_h=base_bottom_skin_thk,bev_btm=bev_m,bev_top=bev_s) {
                    trigrid_trans(trigrid_r,trigrid_hh,extent) {
                        cylinder_bev_co_through(trigrid_r,trigrid_co_h,bev_btm,bev_top,0,trigrid_triangle_points(trigrid_r,trigrid_hh,4));
                    }
                }
            }
        }

        // if(base_bottom_type == base_bottom_type_closed_with_trigrid) translate([0,0,base_z]) difference() {
        //     cylinder_bev(case_crn_r,base_bottom_grid_thk,bev_m,bev_m,case_crn_vertices);

        //     grid_hgt = 2;
        //     translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
        //         translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
        //     }

        //     if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
        //         translate([0,0,-0.01]-[1,1,0]*200) cube([2,2,0]*200+[0,0,0.01+0.2]);
        //     }
        // }

        // if(bottom_base_antiwarp_grid && (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid)) {
        //     translate([0,0,base_z]) intersection() {
        //         cylinder_bev(case_crn_r,base_bottom_skin_thk,bev_m,0,case_crn_vertices);
        //         let(trigrid_r=0.2+0.1,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
        //             let(trigrid_co_h=0.2,bev_btm=0.2,bev_top=0) {
        //                 trigrid_trans(trigrid_r,trigrid_hh,extent) {
        //                     translate([0,0,trigrid_co_h]) mirror([0,0,1]) cylinder_bev_stud(trigrid_r,trigrid_co_h,bev_btm,bev_top,trigrid_triangle_points(trigrid_r,trigrid_hh,0.4));
        //                 }
        //             }
        //         }
        //     }
        // }
        
            
        intersection() {
            features(part_name,operation_union);
            translate([0,0,base_z]) base_with_shoulders_bev(case_crn_r,0,base_hgt,bev_m,bev_m);
        }

        features(part_name,operation_union_nonintersect);
    }


    features(part_name,operation_difference);
}

module base_cylinder_bev(rad,hgt,bev_btm=0,bev_top=0,trans_arr=[[0,0,0]]) {
    // if(base_bottom_type == base_bottom_type_solid) {
    //     cylinder_bev(rad,hgt,bev_btm,bev_top,trans_arr);
    // } else if (base_bottom_type == base_bottom_type_closed || base_bottom_type == base_bottom_type_closed_with_trigrid) {
    // } else if (base_bottom_type == base_bottom_type_open || base_bottom_type == base_bottom_type_open_with_trigrid) {
        cylinder_bev(rad+base_bottom_lip_inset,base_bottom_skin_thk,bev_btm,bev_s,trans_arr);
        translate([0,0,base_bottom_skin_thk]) cylinder_bev_stud(rad,-base_bottom_skin_thk+hgt,bev_m,bev_top,trans_arr);
    // }
}

// module template_part_base_union() {
//     children();
// }

module template_part_tray(part_name=part_tray,tray_z=0,tray_hgt=6,base_bottom_type=base_bottom_type_open) difference() {
    union() {
        translate([0,0,tray_z]) difference() {
            cylinder_bev(tray_crn_r,tray_hgt,bev_m,bev_m,tray_crn_vertices);
            
            if(base_bottom_type != base_bottom_type_solid) {
                tray_crn_r_inside_r = base_crn_inside_r(tray_crn_r,tray_wall_thk);
                tray_crn_r_inside_inset = base_crn_inside_inset(tray_crn_r,tray_wall_thk);

                // echo(tray_crn_r_inside_r,tray_crn_r_inside_inset);

                if(base_bottom_lip_inset > 0) {
                    translate([0,0,tray_hgt]) cylinder_bev_co_blind_downwards(tray_crn_r_inside_r,tray_hgt-base_bottom_skin_thk,bev_m,bev_m,0,tray_crn_vertices-outset_to_trans(tray_crn_r_inside_inset));

                    tray_crn_r_lip_inside_r = base_bottom_lip_crn_inside_r(tray_crn_r,tray_wall_thk,base_bottom_lip_inset);
                    tray_crn_r_lip_inside_inset = base_bottom_lip_crn_inside_inset(tray_crn_r,tray_wall_thk,base_bottom_lip_inset);

                    cylinder_bev_co_through(tray_crn_r_lip_inside_r,base_bottom_skin_thk,bev_m,bev_s,0,tray_crn_vertices-outset_to_trans(tray_crn_r_lip_inside_inset));
                } else {
                    cylinder_bev_co_through(tray_crn_r_inside_r,tray_hgt,bev_m,bev_m,0,tray_crn_vertices-outset_to_trans(tray_crn_r_inside_inset));
                }
            }
        }

        if(base_bottom_type == base_bottom_type_open_with_trigrid) translate([0,0,tray_z]) difference() {
            cylinder_bev(tray_crn_r,base_bottom_grid_thk,bev_m,bev_m,tray_crn_vertices);

            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r+(4-w6)/2,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
                let(trigrid_co_h=base_bottom_skin_thk,bev_btm=bev_m,bev_top=bev_s) {
                    trigrid_trans(trigrid_r,trigrid_hh,extent) {
                        cylinder_bev_co_through(trigrid_r,trigrid_co_h,bev_btm,bev_top,0,trigrid_triangle_points(trigrid_r,trigrid_hh,4));
                    }
                }
            }
        }

        if(base_bottom_type == base_bottom_type_closed_with_trigrid) translate([0,0,base_z]) difference() {
            cylinder_bev(tray_crn_r,base_bottom_grid_thk,bev_m,bev_m,tray_crn_vertices);

            grid_hgt = 2;
            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
            }
        }

        intersection() {
            features(part_name,operation_union);
            translate([0,0,tray_z]) cylinder_bev(tray_crn_r,tray_hgt,bev_m,bev_m,tray_crn_vertices);
        }
        features(part_name,operation_union_nonintersect);
    }

    features(part_name,operation_difference);
}

tray_shape_operation_union = 1;
tray_shape_operation_difference = 2;

tray_shape_l_shaped_cutout_topright    = ident_xyz(  1,  1, 0);
tray_shape_l_shaped_cutout_topleft     = ident_xyz( -1,  1, 0);
tray_shape_l_shaped_cutout_bottomleft  = ident_xyz( -1, -1, 0);
tray_shape_l_shaped_cutout_bottomright = ident_xyz(  1, -1, 0);

module tray_shape_l_shaped_bev(crn_r=tray_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m,l_inset_x=20,l_inset_y=20,tray_shape_l_shaped_cutout=tray_shape_l_shaped_cutout_topright,tray_crn_vertices_adjust=vec_to_array([0,0,0],len(tray_crn_vertices))) {
    tray_shape_vert_crn_vertices = tray_crn_vertices+tray_crn_vertices_adjust-outset_xxyy_to_trans((tray_shape_l_shaped_cutout.x.x<0?1:0),(tray_shape_l_shaped_cutout.x.x>0?1:0),0,0)*l_inset_x;
    tray_shape_horiz_crn_vertices = tray_crn_vertices+tray_crn_vertices_adjust-outset_xxyy_to_trans(0,0,(tray_shape_l_shaped_cutout.y.y<0?1:0),(tray_shape_l_shaped_cutout.y.y>0?1:0))*l_inset_y;

    cylinder_bev(crn_r,shape_hgt,bev_btm,bev_top,tray_shape_vert_crn_vertices-outset_to_trans(crn_inset));
    cylinder_bev(crn_r,shape_hgt,bev_btm,bev_top,tray_shape_horiz_crn_vertices-outset_to_trans(crn_inset));

    tray_fillet_r = 5;

    translate((tray_crn_vertices[0]+tray_crn_vertices_adjust[0]+[1,1,0]*tray_crn_r-[l_inset_x,l_inset_y,0])*tray_shape_l_shaped_cutout) {
        let(rad=tray_fillet_r+tray_clr,hgt=shape_hgt) rotate([0,0,135+atan2(tray_shape_l_shaped_cutout.y.y,tray_shape_l_shaped_cutout.x.x)]) translate(-[1,1,0]*rad) rotate_extrude(angle=90) polygon([
            [rad+5,0],
            [rad+bev_btm,0],
            [rad,bev_btm],
            [rad,hgt-bev_top],
            [rad+bev_top,hgt],
            [rad+5,hgt],
        ]);
    }
}


module tray_shape_l_shaped_bev_co_through(crn_r=tray_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m,l_inset_x=20,l_inset_y=20,tray_shape_l_shaped_cutout=tray_shape_l_shaped_cutout_topright) {
    tray_shape_vert_crn_vertices = tray_crn_vertices-outset_xxyy_to_trans((tray_shape_l_shaped_cutout.x.x<0?1:0),(tray_shape_l_shaped_cutout.x.x>0?1:0),0,0)*l_inset_x;
    tray_shape_horiz_crn_vertices = tray_crn_vertices-outset_xxyy_to_trans(0,0,(tray_shape_l_shaped_cutout.y.y<0?1:0),(tray_shape_l_shaped_cutout.y.y>0?1:0))*l_inset_y;

    cylinder_bev_co_through(crn_r,shape_hgt,bev_btm,bev_top,0,tray_shape_vert_crn_vertices-outset_to_trans(crn_inset));
    cylinder_bev_co_through(crn_r,shape_hgt,bev_btm,bev_top,0,tray_shape_horiz_crn_vertices-outset_to_trans(crn_inset));

    tray_fillet_r = 5;

    translate((tray_crn_vertices[0]+[1,1,0]*(crn_r-crn_inset)-[l_inset_x,l_inset_y,0])*tray_shape_l_shaped_cutout) {
        let(rad=tray_fillet_r+crn_inset+tray_clr+tray_wall_thk,hgt=shape_hgt) translate(-[1,1,0]*rad) rotate_extrude(angle=90) polygon([
            [rad+5,-0.01],
            [rad-bev_btm,-0.01],
            [rad,bev_btm],
            [rad,hgt-bev_top],
            [rad-bev_top,hgt+0.01],
            [rad+5,hgt+0.01],
        ]);
    }
}

module tray_shape_l_shaped_bev_co_blind_downwards(crn_r=tray_crn_r,crn_inset=0,shape_hgt=6,bev_btm=bev_m,bev_top=bev_m,l_inset_x=20,l_inset_y=20,tray_shape_l_shaped_cutout=tray_shape_l_shaped_cutout_topright) {
    tray_shape_vert_crn_vertices = tray_crn_vertices-outset_xxyy_to_trans((tray_shape_l_shaped_cutout.x.x<0?1:0),(tray_shape_l_shaped_cutout.x.x>0?1:0),0,0)*l_inset_x;
    tray_shape_horiz_crn_vertices = tray_crn_vertices-outset_xxyy_to_trans(0,0,(tray_shape_l_shaped_cutout.y.y<0?1:0),(tray_shape_l_shaped_cutout.y.y>0?1:0))*l_inset_y;

    cylinder_bev_co_blind_downwards(crn_r,shape_hgt,bev_btm,bev_top,0,tray_shape_vert_crn_vertices-outset_to_trans(crn_inset));
    cylinder_bev_co_blind_downwards(crn_r,shape_hgt,bev_btm,bev_top,0,tray_shape_horiz_crn_vertices-outset_to_trans(crn_inset));

    tray_fillet_r = 5;

    // echo(crn_inset);

    translate((tray_crn_vertices[0]+[1,1,0]*(crn_r-crn_inset)-[l_inset_x,l_inset_y,0])*tray_shape_l_shaped_cutout) {
        let(rad=tray_fillet_r+crn_inset+tray_clr+tray_wall_thk,hgt=shape_hgt) translate(-[1,1,0]*rad) rotate_extrude(angle=90) polygon([
            [rad+5,-hgt],
            [rad+bev_btm,-hgt],
            [rad,-hgt+bev_btm],
            [rad,-bev_top],
            [rad-bev_top,0.01],
            [rad+5,0.01],
        ]);
    }
}


module template_part_tray_l_shaped(part_name=part_tray,tray_z=0,tray_hgt=6,l_inset_x=20,l_inset_y=20,tray_shape_l_shaped_cutout=tray_shape_l_shaped_cutout_topright,base_bottom_type=base_bottom_type_open) difference() {
    union() {
        translate([0,0,tray_z]) difference() {
            tray_shape_l_shaped_bev(tray_crn_r,0,tray_hgt,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);

            if(base_bottom_type != base_bottom_type_solid) {
                tray_crn_r_inside_r = max(tray_crn_r-tray_wall_thk,bev_m);
                tray_crn_r_inside_inset = tray_crn_r_inside_r-(tray_crn_r-tray_wall_thk);

                if(base_bottom_lip_inset > 0) {
                    translate([0,0,tray_hgt]) tray_shape_l_shaped_bev_co_blind_downwards(tray_crn_r_inside_r,tray_crn_r_inside_inset,tray_hgt-base_bottom_skin_thk,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);


                    case_bottom_lip_crn_inside_r = max(tray_crn_r-tray_wall_thk-base_bottom_lip_inset,bev_m);
                    case_bottom_lip_crn_inside_inset = case_bottom_lip_crn_inside_r-(tray_crn_r-tray_wall_thk-base_bottom_lip_inset);

                    tray_shape_l_shaped_bev_co_through(case_bottom_lip_crn_inside_r,case_bottom_lip_crn_inside_inset,base_bottom_skin_thk,bev_m,bev_s,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);
                } else {

                    tray_shape_l_shaped_bev_co_through(tray_crn_r_inside_inset,tray_crn_r_inside_inset,tray_hgt,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);
                }
            }

        }

        if(base_bottom_type == base_bottom_type_open_with_trigrid) translate([0,0,tray_z]) difference() {
            tray_shape_l_shaped_bev(tray_crn_r,0,base_bottom_grid_thk,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);

            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r+(4-w6)/2,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
                let(trigrid_co_h=base_bottom_skin_thk,bev_btm=bev_m,bev_top=bev_s) {
                    trigrid_trans(trigrid_r,trigrid_hh,extent) {
                        cylinder_bev_co_through(trigrid_r,trigrid_co_h,bev_btm,bev_top,0,trigrid_triangle_points(trigrid_r,trigrid_hh,4));
                    }
                }
            }
        }

        if(base_bottom_type == base_bottom_type_closed_with_trigrid) translate([0,0,tray_z]) difference() {
            tray_shape_l_shaped_bev(tray_crn_r,0,base_bottom_grid_thk,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);

            grid_hgt = 2;
            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
            }
        }

        intersection() {
            features(part_name,operation_union);
            translate([0,0,tray_z]) tray_shape_l_shaped_bev(tray_crn_r,0,tray_hgt,bev_m,bev_m,l_inset_x,l_inset_y,tray_shape_l_shaped_cutout);
        }
        features(part_name,operation_union_nonintersect);
    }

    features(part_name,operation_difference);
}


module template_part_tray_with_shoulder(part_name=part_tray,tray_z=0,tray_hgt=6,base_bottom_type=base_bottom_type_open) difference() {
    union() {
        translate([0,0,tray_z]) difference() {
            base_with_shoulders_bev(tray_crn_r,case_wall_thk+tray_clr,tray_hgt,bev_m,bev_m);
            
            if(base_bottom_type != base_bottom_type_solid) {
                tray_crn_r_inside_r = base_crn_inside_r(tray_crn_r,tray_wall_thk);
                tray_crn_r_inside_inset = base_crn_inside_inset(tray_crn_r,tray_wall_thk);

                if(base_bottom_lip_inset > 0) {
                    translate([0,0,tray_hgt]) base_with_shoulders_bev_co_blind_downwards(tray_crn_r_inside_r,(tray_wall_thk+tray_clr+tray_wall_thk)+tray_crn_r_inside_inset,tray_hgt-base_bottom_skin_thk,bev_m,bev_m);

                    tray_crn_r_lip_inside_r = base_bottom_lip_crn_inside_r(tray_crn_r,tray_wall_thk,base_bottom_lip_inset);
                    tray_crn_r_lip_inside_inset = base_bottom_lip_crn_inside_inset(tray_crn_r,tray_wall_thk,base_bottom_lip_inset);

                    base_with_shoulders_bev_co_through(tray_crn_r_lip_inside_r,(tray_wall_thk+tray_clr+tray_wall_thk)+base_bottom_lip_inset+tray_crn_r_lip_inside_inset,base_bottom_skin_thk,bev_m,bev_s);

                } else {
                    cylinder_bev_co_through(tray_crn_r_inside_r,tray_hgt,bev_m,bev_m,0,tray_crn_vertices-outset_to_trans(tray_crn_r_inside_inset));
                }
            }
        }

        if(base_bottom_type == base_bottom_type_open_with_trigrid) translate([0,0,tray_z]) difference() {
            cylinder_bev(tray_crn_r,base_bottom_grid_thk,bev_m,bev_m,tray_crn_vertices);

            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r+(4-w6)/2,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
                let(trigrid_co_h=base_bottom_skin_thk,bev_btm=bev_m,bev_top=bev_s) {
                    trigrid_trans(trigrid_r,trigrid_hh,extent) {
                        cylinder_bev_co_through(trigrid_r,trigrid_co_h,bev_btm,bev_top,0,trigrid_triangle_points(trigrid_r,trigrid_hh,4));
                    }
                }
            }
        }

        if(base_bottom_type == base_bottom_type_closed_with_trigrid) translate([0,0,tray_z]) difference() {
            base_with_shoulders_bev(tray_crn_r,case_wall_thk+tray_clr,tray_hgt,bev_m,bev_m);

            grid_hgt = 2;
            translate(base_bottom_grid_offset) let(trigrid_r=0.5,trigrid_hh=base_bottom_grid_size,extent=max(case_dim.x,case_dim.y)) {
                translate([0,0,base_bottom_grid_thk]) trigrid_co_blind_downwards(trigrid_r,trigrid_hh,extent,base_bottom_grid_thk-base_bottom_skin_thk,bev_m,bev_m);
            }
        }

        intersection() {
            features(part_name,operation_union);
            translate([0,0,tray_z]) base_with_shoulders_bev(tray_crn_r,case_wall_thk+tray_clr,tray_hgt,bev_m,bev_m);
        }
        features(part_name,operation_union_nonintersect);
    }

    features(part_name,operation_difference);
}

module template_part_top(part_name=part_top,top_z=0,top_hgt=4) difference() {
    union() {
        intersection() {
            features(part_name,operation_union);
            translate([0,0,top_z]) cylinder_bev(case_crn_r,top_hgt,bev_m,bev_m,case_crn_vertices);
        }
        features(part_name,operation_union_nonintersect);
    }
    features(part_name,operation_difference);
}

module template_part_top_with_shoulders(part_name=part_top,top_z=0,top_hgt=4) difference() {
    union() {
        translate([0,0,top_z]) mirror([0,0,(!is_undef(part_bottom) && part_name == part_bottom ? 1 : 0)]) difference() {
            if(base_format == base_format_normal) base_with_shoulders_bev(case_crn_r,0,base_hgt,bev_m,bev_m);

            if(base_format == base_format_radio) intersection() {
                union() {
                    base_with_shoulders_bev(case_crn_r,0,top_hgt,bev_m,0);

                    cylinder_bev(2,top_hgt,bev_m,0,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(0,0,50,0));

                    cylinder_bev(2,top_hgt,bev_m,0,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(case_shoulder_wid,case_shoulder_wid,-(case_dim.y-case_shoulder_len),50));
                }

                cylinder_bev(2,top_hgt,bev_m,0,case_crn_vertices(case_dim,2)+outset_xxyy_to_trans(50,50,0,0));

                union() {
                    base_with_shoulders_bev_rad(case_crn_r,0,top_hgt,0,2);

                    translate([0,-case_dim.y/2,0]) rotate([-90,0,0]) {
                        cylinder_bev(2,case_dim.y,bev_m,bev_m,xyz_to_trans([case_dim.x/2,top_hgt,0])-outset_to_trans(2));

                        translate([0,0,(case_dim.y-case_shoulder_len)]) cylinder_bev(2,case_shoulder_len,0,bev_m,xyz_to_trans([case_dim.x/2+case_shoulder_wid,top_hgt,0])-outset_to_trans(2));
                    }
                }
            }
        }

        intersection() {
            features(part_name,operation_union);
            translate([0,0,top_z]) cylinder_bev(case_crn_r,top_hgt,bev_m,bev_m,case_crn_vertices);
        }
        features(part_name,operation_union_nonintersect);
    }
    features(part_name,operation_difference);
}


feature_align_to_case_center      = ident_xyz(  0,  0, 0);
feature_align_to_case_topright    = ident_xyz(  1,  1, 0);
feature_align_to_case_top         = ident_xyz(  0,  1, 0);
feature_align_to_case_topleft     = ident_xyz( -1,  1, 0);
feature_align_to_case_left        = ident_xyz( -1,  0, 0);
feature_align_to_case_bottomleft  = ident_xyz( -1, -1, 0);
feature_align_to_case_bottom      = ident_xyz(  0, -1, 0);
feature_align_to_case_bottomright = ident_xyz(  1, -1, 0);
feature_align_to_case_right       = ident_xyz(  1,  0, 0);

function feature_align_to_case_vector(feature_dim,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) = assert(feature_rotate % 90 == 0, "⚠️ Feature rotation must be in 90 degree increments.") let(

    feature_dim_rotated = let(dim_vector_rot=feature_dim*rotation_matrix(feature_rotate)) [for(i=[0,1,2]) abs(dim_vector_rot[i])],
    position_to_case = (case_dim/2-[1,1,0]*(case_wall_thk+position_inset))*feature_align_to_case,
    position_feature_to_reference = feature_dim_rotated/2*feature_align_to_case*ident_xyz(-1,-1,0),

) position_adjust+position_to_case+position_feature_to_reference;

module feature_align_to_case(feature_dim,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    assert(feature_rotate % 90 == 0, "⚠️ Feature rotation must be in 90 degree increments.");

    feature_dim_rotated = let(dim_vector_rot=feature_dim*rotation_matrix(feature_rotate)) [for(i=[0,1,2]) abs(dim_vector_rot[i])];
    position_to_case = (case_dim/2-[1,1,0]*(case_wall_thk+position_inset))*feature_align_to_case;
    position_feature_to_reference = feature_dim_rotated/2*feature_align_to_case*ident_xyz(-1,-1,0);

    translate(position_adjust+position_to_case+position_feature_to_reference) rotate([0,0,feature_rotate]) children();
}

module template_aligned_feature_base_boss(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,feature_dim,feature_crn_r) {
    if(part == part_base) {
        if(operation == operation_union) {
            feature_align_tmp = [feature_align_to_case.x.x,feature_align_to_case.y.y,0]*rotation_matrix(feature_rotate);
            feature_align_rotated = ident_xyz(feature_align_tmp.x,feature_align_tmp.y,0);

            boss_align_outset = outset_xxyy_to_trans((feature_align_rotated.x.x<0?1:0),(feature_align_rotated.x.x>0?1:0),(feature_align_rotated.y.y<0?1:0),(feature_align_rotated.y.y>0?1:0))*position_inset;

            cylinder_bev(feature_crn_r+4,boss_hgt,bev_m,bev_m,xyz_to_trans(feature_dim/2)-outset_to_trans(feature_crn_r)+boss_align_outset);
        }
    }
}

module template_aligned_feature_base(
    part,
    operation,
    boss_hgt,
    feature_align_to_case,
    position_inset,
    feature_rotate,
    feature_dim,
    feature_crn_r,
    pin_loc=[],
    screw_trans=[],
    btm_component_trans=[],
    btm_component_z=[]
) {
    template_aligned_feature_base_boss(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,feature_dim,feature_crn_r);

    if(part == part_base) {
        if(operation == operation_difference) translate([0,0,boss_hgt]) {
            component_pcb_co(feature_dim,feature_crn_r);

            if(len(pin_loc)>0) for(it=pin_loc) component_co_downwards(2+feature_dim.z,boss_hgt,pin_dupont_header_co_crn_trans(it));

            if(len(btm_component_trans)>0) component_btm_component_co(btm_component_trans,btm_component_z,boss_hgt);
        }

        if(len(screw_trans)>0) for(it=screw_trans) {
            if(operation == operation_difference) {
                if(boss_hgt > 6 + 1 + 0.8) {
                    cylinder_bev_co_blind_downwards(1.25,6+1,0.5,bev_m+feature_dim.z,0,[it+[0,0,boss_hgt]]);
                } else {
                    cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+feature_dim.z,0,[it]);
                }
            }
            if(operation == operation_placeholder) translate(it+[0,0,boss_hgt]) material_stainless_steel() screw_m3_torx_placeholder(6);
        }
    }

    if(!is_undef(part_base_feature_lid) && part == part_base_feature_lid) {
        if(operation == operation_difference) translate([0,0,boss_hgt]) {
            if(len(pin_loc)>0) for(it=pin_loc) component_co_upwards(base_feature_lid_hgt,base_feature_lid_hgt,pin_dupont_header_co_crn_trans(it)+outset_xxyy_to_trans((it.x>0?1:0),(it.x<0?1:0),0,0)*2);
        }
    }
}

module template_aligned_feature_inverted_base(
    part,
    operation,
    boss_hgt,
    feature_align_to_case,
    position_inset,
    feature_rotate,
    feature_dim,
    feature_crn_r,
    pin_loc=[],
    screw_trans=[],
    top_component_trans=[],
    top_component_z=[]
) {
    template_aligned_feature_base_boss(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,feature_dim,feature_crn_r);

    if(part == part_base) {
        if(operation == operation_difference) translate([0,0,boss_hgt]) {
            component_pcb_co(feature_dim,feature_crn_r);

            if(len(pin_loc)>0) for(it=pin_loc*ident_xyz(-1,1,0)) component_co_downwards(2+feature_dim.z,boss_hgt,pin_dupont_header_co_crn_trans(it));

            if(len(top_component_trans)>0) component_btm_component_co([for(i=[0:len(top_component_trans)-1]) top_component_trans[i]*ident_xyz(-1,1,0)],[for(i=[0:len(top_component_z)-1]) top_component_z[i]+feature_dim.z],boss_hgt);
        }

        if(len(screw_trans)>0) for(it=screw_trans*ident_xyz(-1,1,0)) {
            if(operation == operation_difference) {
                if(boss_hgt > 6 + 1 + 0.8) {
                    cylinder_bev_co_blind_downwards(1.25,6+1,0.5,bev_m+feature_dim.z,0,[it+[0,0,boss_hgt]]);
                } else {
                    cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+feature_dim.z,0,[it]);
                }
            }
            if(operation == operation_placeholder) translate(it) material_stainless_steel() screw_m3_torx_placeholder(6);
        }
    }

    if(!is_undef(part_base_feature_lid) && part == part_base_feature_lid) {
        if(operation == operation_difference) translate([0,0,boss_hgt]) {
            if(len(pin_loc)>0) for(it=pin_loc*ident_xyz(-1,1,0)) component_co_upwards(base_feature_lid_hgt,base_feature_lid_hgt,pin_dupont_header_co_crn_trans(it)+outset_xxyy_to_trans((it.x>0?1:0),(it.x<0?1:0),0,0)*2);
        }
    }
}

feature_base_screw_align_topright    = feature_align_to_case_topright;
feature_base_screw_align_top         = feature_align_to_case_top;
feature_base_screw_align_topleft     = feature_align_to_case_topleft;
feature_base_screw_align_left        = feature_align_to_case_left;
feature_base_screw_align_bottomleft  = feature_align_to_case_bottomleft;
feature_base_screw_align_bottom      = feature_align_to_case_bottom;
feature_base_screw_align_bottomright = feature_align_to_case_bottomright;
feature_base_screw_align_right       = feature_align_to_case_right;

module template_aligned_feature_base_screws(
    part,
    operation,
    boss_hgt,
    feature_dim,
    screw_align_list=[
        feature_base_screw_align_left,
        feature_base_screw_align_right,
    ],
    screw_position_adjust_list = [],
) {
    screw_offset = clr_pcb+clr_close+1.5;

    for(i=[0:len(screw_align_list)-1]) let(
        it_align=screw_align_list[i],
        screw_position_adjust=(!is_undef(screw_position_adjust_list[i]) && len(screw_position_adjust_list[i]) == 3 ? screw_position_adjust_list[i] : [0,0,0]),
        it=(feature_dim/2+[1,1,0]*screw_offset)*it_align+screw_position_adjust,
    ) if(part == part_base) {
        if(operation == operation_union) {
            cylinder_bev(1.5+clr_close+w6,boss_hgt,bev_m,bev_m,[it]);
        }
        if(operation == operation_difference) {

            if(boss_hgt > 6 + 1 + 0.8) {
                cylinder_bev_co_blind_downwards(1.25,6+1,0.5,bev_m,0,[it+[0,0,boss_hgt]]);
            } else {
                cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m,0,[it]);
            }

            translate([0,0,boss_hgt]) {
                cylinder_bev_co_blind_downwards(1.5,feature_dim.z,1.5+clr_close-1.25,bev_m,clr_close,[it,it-[1,1,0]*5*it_align]);

                cylinder_bev(3+clr_close,4+2,bev_m,2,[it]);
            }
        }
        if(operation == operation_placeholder) translate(it+[0,0,boss_hgt]) washer_m3(0.5,"plastic_white") material_stainless_steel() screw_m3_torx_placeholder(6);
    }
}

module template_aligned_feature_base_screws_withlid(
    part,
    operation,
    boss_hgt,
    feature_dim,
    screw_align_list=[
        feature_base_screw_align_left,
        feature_base_screw_align_right,
    ],
    screw_position_adjust_list = [],
) {
    screw_offset = max(clr_pcb+w6+1.25,clr_pcb+w6+3+clr_close);

    for(i=[0:len(screw_align_list)-1]) let(
        it_align=screw_align_list[i],
        screw_position_adjust=(!is_undef(screw_position_adjust_list[i]) && len(screw_position_adjust_list[i]) == 3 ? screw_position_adjust_list[i] : [0,0,0]),
        it=(feature_dim/2+[1,1,0]*screw_offset)*it_align+screw_position_adjust,
    ) {
        if(part == part_base) {
            if(operation == operation_union) {
                base_cylinder_bev(3+clr_close+w6,boss_hgt,bev_m,bev_m,[it,it-[1,1,0]*5*it_align]);
            }
            if(operation == operation_difference) {
                translate(it) counterbore_bev_co_through(3,1.5,boss_hgt-4,boss_hgt,bev_s,bev_m,clr_close);
            }
            if(operation == operation_placeholder) translate(it+[0,0,boss_hgt-4]) rotate([0,180,0]) material_stainless_steel() screw_m3_torx_placeholder(8);
        }

        if(!is_undef(part_base_feature_lid) && part == part_base_feature_lid) translate([0,0,boss_hgt]) {
            if(operation == operation_union) {
                cylinder_bev(1.25+w6,base_feature_lid_hgt,bev_m,bev_m,[it,it-[1,1,0]*5*it_align]);
            }
            if(operation == operation_difference) cylinder_bev_co_through(1.25,base_feature_lid_hgt,bev_m,bev_m,0,[it]);
        }
    }
}

// module template_feature_base_boss(
//     part,
//     operation,
//     boss_hgt=6,
//     feature_align_to_case=feature_align_to_case_center,
//     position_inset=clr_pcb,
//     position_adjust=[0,0,0],
//     feature_rotate=0,
//     feature_dim,
//     feature_crn_r,
// ) {
//     feature_align_to_case(feature_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
//         template_aligned_feature_base_boss(part,operation,boss_hgt,feature_align_to_case,feature_dim,feature_crn_r);
//     }
// }

// module template_feature_base(
//     part,
//     operation,
//     boss_hgt=6,
//     feature_align_to_case=feature_align_to_case_center,
//     position_inset=clr_pcb,
//     position_adjust=[0,0,0],
//     feature_rotate=0,
//     feature_dim,
//     feature_crn_r,
//     pin_loc=[],
//     screw_trans=[],
//     btm_component_trans=[],
//     btm_component_z=[],
// ) {
//     feature_align_to_case(feature_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
//         template_aligned_feature_base(part,operation,boss_hgt,feature_align_to_case,feature_dim,feature_crn_r,pin_loc,screw_trans,btm_component_trans,btm_component_z);
//     }
// }


module template_feature_base_esp32s3_devkit(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = esp32s3_devkit_pcb_dim;
    pcb_crn_r = esp32s3_devkit_pcb_crn_r;
    pin_loc = esp32s3_devkit_pin_loc;
    screw_trans = [];
    top_component_trans = esp32s3_devkit_top_component_trans;
    top_component_z = esp32s3_devkit_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
        //     for(it=esp32c3_supermini_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

        //     for(it=esp32c3_supermini_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

        //     for(it=esp32c3_supermini_led_loc*ident_xyz(-1,1,0)) {
        //         cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
        //         // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
        //     }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                for(x=esp32s3_devkit_usbc_x) translate([x,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            esp32s3_devkit_placeholder();
        }
    }
}


module template_feature_base_esp32s3_devkitc_1_alt(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = esp32s3_devkitc_1_alt_pcb_dim;
    pcb_crn_r = esp32s3_devkitc_1_alt_pcb_crn_r;
    pin_loc = esp32s3_devkitc_1_alt_pin_loc;
    screw_trans = [];
    top_component_trans = esp32s3_devkitc_1_alt_top_component_trans;
    top_component_z = esp32s3_devkitc_1_alt_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
        //     for(it=esp32c3_supermini_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

        //     for(it=esp32c3_supermini_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

        //     for(it=esp32c3_supermini_led_loc*ident_xyz(-1,1,0)) {
        //         cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
        //         // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
        //     }

        //      translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
        //         translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
        //     }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                for(x=esp32s3_devkitc_1_alt_usbc_x) translate([x,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            esp32s3_devkitc_1_alt_placeholder();
        }
    }
}

module template_feature_base_esp32c3_supermini(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = esp32c3_supermini_pcb_dim;
    pcb_crn_r = esp32c3_supermini_pcb_crn_r;
    pin_loc = esp32c3_supermini_pin_loc;
    screw_trans = [];
    top_component_trans = esp32c3_supermini_top_component_trans;
    top_component_z = esp32c3_supermini_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
            for(it=esp32c3_supermini_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

            for(it=esp32c3_supermini_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

            for(it=esp32c3_supermini_led_loc*ident_xyz(-1,1,0)) {
                cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
                // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
            }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        template_aligned_feature_base_screws(part,operation,boss_hgt,pcb_dim,[feature_base_screw_align_bottom]);

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            esp32c3_supermini_placeholder();
        }
    }
}


// module template_feature_base_esp32c3_supermini_with_screw(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
//     template_feature_base_esp32c3_supermini(part,operation,boss_hgt,feature_align_to_case,position_inset,position_adjust,feature_rotate);

//     pcb_dim = esp32c3_supermini_pcb_dim;

//     feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
//     }
// }

module template_feature_base_esp32c3_superminiplus(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = esp32c3_superminiplus_pcb_dim;
    pcb_crn_r = esp32c3_superminiplus_pcb_crn_r;
    pin_loc = esp32c3_superminiplus_pin_loc;
    screw_trans = [];
    top_component_trans = esp32c3_superminiplus_top_component_trans;
    top_component_z = esp32c3_superminiplus_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
            for(it=esp32c3_superminiplus_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

            for(it=esp32c3_superminiplus_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

            for(it=esp32c3_superminiplus_led_loc*ident_xyz(-1,1,0)) {
                cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
                // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
            }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        template_aligned_feature_base_screws(part,operation,boss_hgt,pcb_dim,[feature_base_screw_align_bottom],[[2,0,0]]);

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            esp32c3_superminiplus_placeholder();
        }
    }
}

module template_feature_base_esp32_devkitc_v4(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = esp32_devkitc_v4_pcb_dim;
    pcb_crn_r = esp32_devkitc_v4_pcb_crn_r;
    pin_loc = esp32_devkitc_v4_pin_loc;
    screw_trans = [];
    top_component_trans = esp32_devkitc_v4_top_component_trans;
    top_component_z = esp32_devkitc_v4_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
            for(it=esp32_devkitc_v4_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

            for(it=esp32_devkitc_v4_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

            for(it=esp32_devkitc_v4_led_loc*ident_xyz(-1,1,0)) {
                cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
                // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
            }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            esp32_devkitc_v4_placeholder();
        }
    }
}

module template_feature_base_nodemcu_v1(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = nodemcu_v1_pcb_dim;
    pcb_crn_r = nodemcu_v1_pcb_crn_r;
    pin_loc = nodemcu_v1_pin_loc;
    screw_trans = nodemcu_v1_screw_trans;
    top_component_trans = nodemcu_v1_top_component_trans;
    top_component_z = nodemcu_v1_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
            // for(it=esp32c3_superminiplus_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

            // for(it=esp32c3_superminiplus_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

            // for(it=esp32c3_superminiplus_led_loc*ident_xyz(-1,1,0)) {
            //     cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
            //     // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
            // }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            nodemcu_v1_placeholder();
        }
    }
}

module template_feature_base_usb_pd_trigger(part,operation,boss_hgt=6,feature_align_to_case=feature_align_to_case_center,position_inset=clr_pcb,position_adjust=[0,0,0],feature_rotate=0) {
    pcb_dim = usb_pd_trigger_pcb_dim;
    pcb_crn_r = usb_pd_trigger_pcb_crn_r;
    pin_loc = usb_pd_trigger_pin_loc;
    screw_trans = usb_pd_trigger_screw_trans;
    top_component_trans = usb_pd_trigger_top_component_trans;
    top_component_z = usb_pd_trigger_top_component_z;

    feature_align_to_case(pcb_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base && operation == operation_difference) {
            usbc_module_intersect(pcb_dim,position_inset) template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        } else {
            template_aligned_feature_inverted_base(part,operation,boss_hgt,feature_align_to_case,position_inset,feature_rotate,pcb_dim,pcb_crn_r,pin_loc,screw_trans,top_component_trans,top_component_z);

        }

        if(part == part_base && operation == operation_difference) {
            // for(it=esp32c3_supermini_reset_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(1.25,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);

            // for(it=esp32c3_supermini_boot_loc*ident_xyz(-1,1,0)) cylinder_bev_co_through(0.5,boss_hgt,bev_m,bev_m+pcb_dim.z,0,vec_to_array(it,4)+xyz_to_trans([1,1,0]*1.25)-outset_to_trans(0.5));

            // for(it=esp32c3_supermini_led_loc*ident_xyz(-1,1,0)) {
            //     cylinder_bev_co_blind_downwards(1,boss_hgt-0.2,bev_m,bev_m+pcb_dim.z,0,[it+[0,0,boss_hgt]]);
            //     // cylinder_bev_co_through(1,boss_hgt,bev_m,bev_m+pcb_dim.z,0,[it]);
            // }

             translate([0,0,boss_hgt]) usbc_module_flipped_port_intersect(pcb_dim,clr_pcb) {
                translate([0,0,-pcb_dim.z]) mirror([0,0,1]) usbc_wall_co(pcb_dim,clr_pcb,w6,0);
            }
        }

        template_aligned_feature_base_screws(part,operation,boss_hgt,pcb_dim,[feature_base_screw_align_bottom]);

        if(part == part_base && operation == operation_placeholder) translate([0,0,boss_hgt-pcb_dim.z]) rotate([0,180,0]) {
            usb_pd_trigger_placeholder();
        }
    }
}


module template_feature_battery_18650(part,operation,boss_hgt=base_hgt,feature_align_to_case=feature_align_to_case_center,position_inset=0,position_adjust=[0,0,0],feature_rotate=0) {
    template_feature_battery(art,operation,boss_hgt,feature_align_to_case,position_inset,position_adjust,feature_rotate,battery_18650_r,battery_18650_hgt);
}

module template_feature_battery_21700(part,operation,boss_hgt=base_hgt,feature_align_to_case=feature_align_to_case_center,position_inset=0,position_adjust=[0,0,0],feature_rotate=0) {
    template_feature_battery(part,operation,boss_hgt,feature_align_to_case,position_inset,position_adjust,feature_rotate,battery_21700_r,battery_21700_hgt);
}

module template_feature_battery(part,operation,boss_hgt=base_hgt,feature_align_to_case=feature_align_to_case_center,position_inset=0,position_adjust=[0,0,0],feature_rotate=0,battery_r=battery_18650_r,battery_hgt=battery_18650_hgt) {
    depth_in_face = 0;

    clr_battery = clr_free;
    clr_battery_axial = clr_battery+1;

    // boss_hgt = base_hgt;
    terminal_boss_hgt = depth_in_face+boss_hgt-max(7,battery_r+clr_battery+6.6);

    battery_center_dep = -depth_in_face+battery_r+clr_battery;

    terminal_dim = [5,13.5,0];
    terminal_clr_dim = terminal_dim+[0,-7.5,0];

    terminal_screw_trans = list_y_to_vec([-1,1]*(battery_hgt/2+terminal_dim.y-2.8));

    feature_dim = ([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]*2+[1,1,0]*(clr_battery+w6))*rotation_matrix(-feature_rotate);

    feature_align_to_case(feature_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) {
        if(part == part_base) {
            if(operation == operation_union) {
                difference() {
                    union() {
                        base_cylinder_bev(clr_battery+w6,boss_hgt,bev_m,bev_m,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]));
                    }
                    cylinder_bev_co_through(0,boss_hgt,0,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));
                }
                
                difference() {
                    union() {
                        base_cylinder_bev(clr_close+w6,boss_hgt,bev_m,bev_m,xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2,0]+[0,terminal_clr_dim.y,0]));
                        base_cylinder_bev(1.25+w6,terminal_boss_hgt,bev_m,bev_m,terminal_screw_trans);
                    }

                    for(it=terminal_screw_trans) translate(it+[0,0,terminal_boss_hgt]) {
                        //clearance for screw and crimp terminal
                        cylinder_bev(4+clr_close,4+4,bev_s,4);
                    }
                    cylinder_bev_co_through(0,boss_hgt,0,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));
                }
            }
            
            if(operation == operation_difference) {
                translate([0,0,boss_hgt]) cylinder_bev_co_blind_downwards(0,battery_center_dep,0,bev_m,clr_battery,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]));

                translate([0,0,boss_hgt-battery_center_dep]) rotate([-90,0,0]) translate([0,0,-battery_hgt/2-clr_battery_axial]) cylinder_bev_rad(battery_r+clr_battery,battery_hgt+2*clr_battery_axial,clr_battery,clr_battery);

                cylinder_bev_co_through(0,boss_hgt,bev_m,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));

                translate([0,0,boss_hgt]) cylinder_bev_co_blind_downwards(0,boss_hgt-terminal_boss_hgt,min(bev_s,clr_close),bev_m,clr_close,xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2+terminal_clr_dim.y,0]));

                translate([0,0,terminal_boss_hgt]) cylinder_bev(clr_close,8,min(bev_s,clr_close),min(bev_s,clr_close),xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2+terminal_dim.y-2.8,0]));

                reflect_y() reflect_x() translate(-[terminal_dim.x/2+clr_close,battery_hgt/2+clr_battery_axial,0]+[-1,-1,0]+[0,0,terminal_boss_hgt]) rotate_extrude(angle=90) polygon([
                    [4,-0.01],
                    [1+bev_s,-0.01],
                    [1,bev_s],
                    [1,boss_hgt-terminal_boss_hgt-bev_m],
                    [1-bev_m,boss_hgt-terminal_boss_hgt+0.01],
                    [4,boss_hgt-terminal_boss_hgt+0.01],
                ]);
            }

            if(operation == operation_placeholder) {
                translate([0,0,boss_hgt-battery_center_dep]) rotate([90,0,0]) battery_placeholder(battery_r,battery_hgt);
            }
        }

        for(it=terminal_screw_trans) {
            // bom_item(part,operation,str("5231 battery spring contact"));
            // let(screw_len=6) bom_item(part,operation,str("M3 x ",screw_len,"mm self-tapping flat-end plastic screw"));

            if(part == part_base) translate(it) {
                if(operation == operation_difference) {
                    if(terminal_boss_hgt >= 8+0.8) {
                        translate([0,0,terminal_boss_hgt])cylinder_bev_co_blind_downwards(1.25,8,0.5,bev_m);
                    } else {
                        cylinder_bev_co_through(1.25,terminal_boss_hgt,bev_m,bev_m);
                    }

                    translate([0,0,terminal_boss_hgt]) {
                        //clearance for screw and crimp terminal
                        cylinder_bev(3+clr_close,4+3,bev_s,3);
                        //clearance for contact spring
                        cylinder_bev(clr_close,4,min(bev_s,clr_close),min(bev_s,clr_close),xyz_to_trans([terminal_dim.x,2.8,0]/2,ident_xyz(0,sign(it.y),0)));
                    }
                }

                // if(operation == operation_placeholder) translate([0,0,terminal_boss_hgt]) material_stainless_steel() screw_m3_torx_placeholder(6);
                if(operation == operation_placeholder) translate([0,0,terminal_boss_hgt]) rotate([0,0,it.y>0?0:180]) material_nickel() springterminal5231_placeholder() material_brass() washer_m3() material_stainless_steel() screw_m3_torx_placeholder(6);
            }
        }

        // if(part == part_tray && operation == operation_difference) translate([0,0,tray_z]) {
        //     cylinder_bev_co_through(clr_free+w6,tray_hgt,bev_m,bev_m,clr_loose,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]));

        //     cylinder_bev_co_through(clr_free+w6,tray_hgt,bev_m,bev_m,clr_loose,xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2,0]+[0,terminal_clr_dim.y,0]));

        //     if(terminal_boss_hgt+4 > tray_z + 1) cylinder_bev_co_through(max(1.25+w6,3),terminal_boss_hgt+4-tray_z,bev_m,0,clr_loose,terminal_screw_trans);
        // }

        // //finger holes
        // if(part == part_base) {
        //     fingerhole_r = 10;
        //     fingerhole_dep = 16;
        //     fingerhole_crn_trans = list_x_to_vec([0,battery_r+5]);

        //     if(operation == operation_union) cylinder_bev(fingerhole_r+w6,boss_hgt,bev_m,bev_m,fingerhole_crn_trans);
        //     if(operation == operation_difference) intersection() {
        //         translate([0,0,boss_hgt]) {
        //             cylinder_bev_co_blind_downwards(fingerhole_r,fingerhole_dep-fingerhole_r,0,bev_m,0,fingerhole_crn_trans);
        //             cylinder_bev_rad_co_blind_downwards(fingerhole_r,fingerhole_dep,fingerhole_r,0,0,fingerhole_crn_trans);

        //             hull() for(ib=[0,bev_m]) intersection() {
        //                 cylinder_bev_rad_co_blind_downwards(fingerhole_r+ib,fingerhole_dep,fingerhole_r,0,0,fingerhole_crn_trans);
        //                 rotate([-90,0,0]) translate([0,0,-battery_hgt/2-clr_battery_axial]) cylinder_bev(battery_r+clr_battery+(bev_m-ib),battery_hgt+2*clr_battery_axial,0,0,list_y_to_vec([0,battery_center_dep]));
        //             }
        //         }
        //         translate(-[0,1,0]*100) cube([2,2,2]*100);
        //     }
        // }
    }
}


module template_feature_battery_multiple(part,operation,boss_hgt=base_hgt,feature_align_to_case=feature_align_to_case_center,position_inset=0,position_adjust=[0,0,0],feature_rotate=0) {
    battery_r = battery_21700_r;
    battery_hgt = battery_21700_hgt;

    depth_in_face = 0;

    clr_battery = clr_free;
    clr_battery_axial = clr_battery+1;

    // boss_hgt = base_hgt;
    terminal_boss_hgt = depth_in_face+boss_hgt-max(7,battery_r+clr_battery+6.6);

    battery_center_dep = -depth_in_face+battery_r+clr_battery;

    terminal_dim = [5,13.5,0];
    terminal_clr_dim = terminal_dim+[0,-7.5,0];

    terminal_screw_trans = list_y_to_vec([-1,1]*(battery_hgt/2+terminal_dim.y-2.8));

    feature_dim = ([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]*2+[1,1,0]*(clr_battery+w6))*rotation_matrix(-feature_rotate);

    cell_n = (part == part_base_lower ? 8 : 0) + (part == part_base ? 6 : 0);
    cell_trans = [for(i=[-(cell_n-1)/2:(cell_n-1)/2]) [i*(battery_r*2+clr_battery),0,0]];

    feature_align_to_case(feature_dim,feature_align_to_case,position_inset,position_adjust,feature_rotate) translate([battery_r+clr_battery/2,0,base_hgt]*(part == part_base ? 1 : 0)) {
        if(part == part_base_lower || part == part_base) {
            if(operation == operation_union) {
                for(itx=cell_trans) translate(itx) difference() {
                    union() {
                        base_cylinder_bev(clr_battery+w6,boss_hgt,bev_m,bev_m,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]));
                    }
                    cylinder_bev_co_through(0,boss_hgt,0,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));
                }
                
                for(itx=cell_trans) translate(itx) difference() {
                    union() {
                        base_cylinder_bev(clr_close+w6,boss_hgt,bev_m,bev_m,xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2,0]+[0,terminal_clr_dim.y,0]));
                        base_cylinder_bev(1.25+w6,terminal_boss_hgt,bev_m,bev_m,terminal_screw_trans);
                    }

                    for(it=terminal_screw_trans) translate(it+[0,0,terminal_boss_hgt]) {
                        //clearance for screw and crimp terminal
                        cylinder_bev(4+clr_close,4+4,bev_s,4);
                    }
                    cylinder_bev_co_through(0,boss_hgt,0,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));
                }
            }
            
            if(operation == operation_difference) for(itx=cell_trans) translate(itx) {
                translate([0,0,boss_hgt]) cylinder_bev_co_blind_downwards(0,battery_center_dep,0,bev_m,clr_battery,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]));

                if(itx != cell_trans[0] && itx != cell_trans[len(cell_trans)-1]) translate([0,0,boss_hgt]) cylinder_bev_co_blind_downwards(0,battery_center_dep+5,min(bev_m,clr_battery),bev_m,clr_battery,xyz_to_trans([battery_r,battery_hgt/2+clr_battery_axial-clr_battery,0]+[battery_r,0,0]));

                translate([0,0,boss_hgt-battery_center_dep]) rotate([-90,0,0]) translate([0,0,-battery_hgt/2-clr_battery_axial]) cylinder_bev_rad(battery_r+clr_battery,battery_hgt+2*clr_battery_axial,clr_battery,clr_battery);

                cylinder_bev_co_through(0,boss_hgt,bev_m,bev_m,clr_battery,xyz_to_trans([0,battery_hgt/2+clr_battery_axial-clr_battery,0]+[(battery_r+clr_battery)*sin(30),0,0]));

                translate([0,0,boss_hgt]) cylinder_bev_co_blind_downwards(0,boss_hgt-terminal_boss_hgt,min(bev_s,clr_close),bev_m,clr_close,xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2+terminal_clr_dim.y,0]));

                translate([0,0,terminal_boss_hgt]) cylinder_bev(clr_close,8,min(bev_s,clr_close),min(bev_s,clr_close),xyz_to_trans([terminal_clr_dim.x/2,battery_hgt/2+terminal_dim.y-2.8,0]));

                reflect_y() reflect_x() translate(-[terminal_dim.x/2+clr_close,battery_hgt/2+clr_battery_axial,0]+[-1,-1,0]+[0,0,terminal_boss_hgt]) rotate_extrude(angle=90) polygon([
                    [4,-0.01],
                    [1+bev_s,-0.01],
                    [1,bev_s],
                    [1,boss_hgt-terminal_boss_hgt-bev_m],
                    [1-bev_m,boss_hgt-terminal_boss_hgt+0.01],
                    [4,boss_hgt-terminal_boss_hgt+0.01],
                ]);
            }

            if(operation == operation_placeholder) {
                translate([0,0,boss_hgt-battery_center_dep]) rotate([90,0,0]) battery_placeholder(battery_r,battery_hgt);
            }
        }

        for(itx=cell_trans) translate(itx) for(it=terminal_screw_trans) {
            // bom_item(part,operation,str("5231 battery spring contact"));
            // let(screw_len=6) bom_item(part,operation,str("M3 x ",screw_len,"mm self-tapping flat-end plastic screw"));

            if(part == part_base_lower || part == part_base) translate(it) {
                if(operation == operation_difference) {
                    if(terminal_boss_hgt >= 8+0.8) {
                        translate([0,0,terminal_boss_hgt])cylinder_bev_co_blind_downwards(1.25,8,0.5,bev_m);
                    } else {
                        cylinder_bev_co_through(1.25,terminal_boss_hgt,bev_m,bev_m);
                    }

                    translate([0,0,terminal_boss_hgt]) {
                        //clearance for screw and crimp terminal
                        cylinder_bev(3+clr_close,4+3,bev_s,3);
                        //clearance for contact spring
                        cylinder_bev(clr_close,4,min(bev_s,clr_close),min(bev_s,clr_close),xyz_to_trans([terminal_dim.x,2.8,0]/2,ident_xyz(0,sign(it.y),0)));
                    }
                }

                // if(operation == operation_placeholder) translate([0,0,terminal_boss_hgt]) material_stainless_steel() screw_m3_torx_placeholder(6);
                if(operation == operation_placeholder) translate([0,0,terminal_boss_hgt]) rotate([0,0,it.y>0?0:180]) material_nickel() springterminal5231_placeholder() material_brass() washer_m3() material_stainless_steel() screw_m3_torx_placeholder(6);
            }
        }
    }
}

module template_feature_base_battery_screws(part,operation) {
    heatset_r1 = (6.3-0.7)/2;
    heatset_r2 = 7.1/2;
    heatset_h = 5.8+1;
    heatset_h2 = 0.9;

    feature_align_to_case([0,0,0],feature_align_to_case_bottom,0,[0,0,0],0) {
        translate([0,0,base_hgt/2]) rotate([-90,0,0]) translate([0,0,-case_wall_thk]) {
            if(part == part_base) {
                if(operation == operation_union_nonintersect) difference() {
                    //external protrusions for the heatset inserts
                    reflect_x() translate([case_dim.x/2,0,0]) {
                        let(round_r0=4,round_r1=heatset_r1+w6,step_h0=10,step_h1=10+round_r1,step_l_in=0) translate([-step_h0,0,0]) {
                            reflect_y() round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,heatset_h+5,bev_m,0);
                            intersection() {
                                translate([0,0,heatset_h+5]) rotate([0,90,0]) round_step_area(step_h0,step_h1,0,step_l_in,round_r0,round_r1,[[0,0,0]]);
                                translate(-[1,1,0]*50+[0,0,bev_m]) cube([2,2,2]*50);
                            }
                        }
                    }
                    cylinder_bev_co_through(2,base_hgt,0.01,0.01,-bev_m,xyz_to_trans(case_dim/2)-outset_to_trans(2));
                }

                reflect_x() translate([case_dim.x/2,0,0]) {
                    //internal protrusions for the heatset inserts
                    if(operation == operation_union) {
                        cylinder_bev(heatset_r2+w6,heatset_h+w6,bev_m,bev_m,[[0,0,0],[1,-tan(45),0],[1,tan(45),0]]*20*ident_xyz(1,1,1));
                        translate([0,0,heatset_h+w6]) cylinder_bev_stud(2+clr_close+w6,5,bev_m,bev_m,[[0,0,0],[1,-tan(45),0],[1,tan(45),0]]*20*ident_xyz(1,1,1));
                    }
            
                    //cutout for the heatset inserts
                    if(operation == operation_difference) {
                        translate([0,0,heatset_h2]) cylinder_oh_bev_co_blind_upwards(heatset_r1,-heatset_h2+heatset_h,bev_s,bev_s,0,[[0,0,0]],0,true);
                        cylinder_oh_bev_co_blind_upwards(heatset_r2,heatset_h2,bev_m,bev_s,0,[[0,0,0]],0,true);

                        translate([0,0,heatset_h]) cylinder_oh_bev_co_blind_upwards(2,5,bev_s,bev_m,clr_close,[[0,0,0]],0,true);
                    }
            
                    //placeholders for the heatset inserts
                    if(operation == operation_placeholder) {
                        material_brass() difference() {
                            union() {
                                cylinder_bev(7.1/2,0.9,bev_s,bev_s);
                                translate([0,0,0.9]) cylinder_bev_stud(6.3/2,-0.9+5.8,bev_s,bev_s);
                            }
                            cylinder_bev_co_through(2,5.8,bev_s,bev_s);
                        }
                    }
                }
            }
        }
    }

    // if(part == part_mcu_tray) {
    //     reflect_x() translate([body_wid/2,0,0]) {
    //         if(operation == operation_difference) {
    //             cylinder_bev(heatset_r2+w6+clr_free,heatset_h+w6+clr_free,bev_m,bev_m,[[0,0,0],[1,-tan(45),0],[1,tan(45),0]]*20*ident_xyz(1,1,1));
    //             translate([0,0,heatset_h+w6]) cylinder_bev(2+clr_close+w6+clr_free,5+clr_free,bev_m,bev_m,[[0,0,0],[1,-tan(45),0],[1,tan(45),0]]*20*ident_xyz(1,1,1));
    //         }
    //     }
    // }
}

module template_feature_base_battery_connector(part,operation) {
    feature_align_to_case([0,0,0],feature_align_to_case_bottom,0,[0,0,0],0) {
        translate([0,0,base_hgt/2]) rotate([-90,0,0]) translate([0,0,-case_wall_thk]) {
            if(part == part_base) {
                if(operation == operation_union) {
                    cylinder_bev(13.5/2+4,4,0,4-case_wall_thk);
                }
                if(operation == operation_difference) {
                    translate([0,0,4]) cylinder_oh_bev_co_blind_downwards(13.5/2,4-(4.2-(4-1.85)),bev_s,bev_m,clr_close,[[0,0,0]],0,true);
                    cylinder_oh_bev_co_through(12.6/2,4.2-2,bev_m,bev_s,clr_close,[[0,0,0]],0,true);
                }
                if(operation == operation_placeholder) {
                    translate([0,0,-(4-1.85)]) rotate([0,180,0]) magnetic_connector_circular_4p_male();
                }

                // for(it=list_x_to_vec([-1,1]*(13.5/2+clr_close+w6+clr_close+3))) {
                //     if(operation == operation_difference) {
                //         cylinder_oh_bev_co_blind_upwards(3,body_bottom_thk-w4,bev_m,bev_s,clr_close,[it]);
                //         cylinder_oh_bev_co_through(1.5,w4,bev_s,bev_m,clr_close,[it+[0,0,body_bottom_thk-w4]]);
                //     }
                //     if(operation == operation_placeholder) {
                //         translate([0,0,body_bottom_thk-w4]) mirror([0,0,1]) screw_m3_torx_placeholder(8);
                //     }
                // }
            }
            if(!is_undef(part_tray) && part == part_tray) translate([0,0,case_wall_thk+tray_clr]) {
                if(operation == operation_union) {
                    cylinder_bev(13.5/2+4+(tray_clr+tray_wall_thk)*sin(22.5),4-case_wall_thk+tray_wall_thk,0,4-case_wall_thk);
                }
                if(operation == operation_difference) {
                    cylinder_bev_co_blind_upwards(13.5/2+4+tray_clr*sin(22.5),4-case_wall_thk,0,4-case_wall_thk);
                }
            }
        }
    }
}