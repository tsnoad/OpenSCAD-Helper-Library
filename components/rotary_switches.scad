rs16_body_r = 16.4/2;
rs16_stem_r = 8.6/2;

module rs16_rotary_switch(panel_hgt=10,inset_body=0,placeholder=false) {
    body_r = rs16_body_r;
    stem_r = rs16_stem_r;

    stem_hgt = 1.6;
    inset_pocket = panel_hgt-inset_body-stem_hgt;

    knob_r = 15.6/2-clr_close+clr_loose;
    pocket_r = max(knob_r,12.4/2/cos(30)+w4);

    if(!placeholder) {
        if(inset_body>0) {
            cylinder_bev_co_blind_upwards(body_r,inset_body,bev_m,0,clr_close);

            intersection() {
                union() {
                    cylinder_bev_co_blind_upwards(0,inset_body+0.2,bev_m,0,clr_close,xyz_to_trans([1,0,0]*stem_r+[0,body_r,0]));
                    cylinder_bev_co_blind_upwards(0,inset_body+0.2,bev_m,0,clr_close,xyz_to_trans([10,0,0]/2+[0,body_r,0],gravity_right)+vec_to_array([body_r-1,0,0],4));
                }
                cylinder_bev_co_blind_upwards(body_r,inset_body+0.2,bev_m,0,clr_close);
            }
            cylinder_bev_co_blind_upwards(0,inset_body+0.2+0.2,bev_m,0,clr_close,xyz_to_trans([1,1,0]*stem_r));
        }

        intersection() {
            cylinder_bev_co_through(body_r,panel_hgt-inset_pocket,bev_m,bev_s,clr_close);
            cylinder_bev_co_through(0,panel_hgt-inset_pocket,bev_m,bev_s,clr_close,xyz_to_trans([10,2,0]/2,gravity_right)+vec_to_array([body_r-1,0,0],4));
        }

        cylinder_bev_co_through(stem_r,panel_hgt-inset_pocket,bev_m,bev_s,clr_close);

        if(inset_pocket>0) {
            translate([0,0,panel_hgt]) cylinder_bev_co_blind_downwards(pocket_r,inset_pocket,bev_s,bev_m,clr_close);
        }
    }

    if(placeholder) rs16_rotary_switch_placeholder(inset_body);
}

module rs16_rotary_switch_placeholder(inset_body=0) {
    translate([0,0,inset_body]) {
        material_plastic_white() {
            //lower body
            translate([0,0,-9.5]) cylinder_bev(rs16_body_r,2,bev_s,0);
        }
        material_plastic_black() {
            //upper body
            translate([0,0,-(9.5-2)]) cylinder_bev(rs16_body_r,9.5-2,0,bev_s);

            //threaded stem
            cylinder_bev_stud(rs16_stem_r,6.7,bev_s,bev_s);

            //shaft
            cylinder_bev(5.9/2,6.7+2,bev_s,bev_s);
            intersection() {
                duplicate_radial_by_n(18) cube([1,1,0]*5.9*cos(45)/2+[0,0,15]);
                cylinder_bev(5.9/2,15,0,bev_m);
            }
        }

        translate([0,0,-inset_body]) material_nickel() {
            //washer
            cylinder_bev(14/2,0.4,0,bev_s/2);
            //nut
            translate([0,0,0.4]) difference() {
                cylinder_bev(bev_s/2,1.8,bev_s/2,bev_s/2,points_reg_polygon_flat(6)*(12.4/2-bev_s/2));
                cylinder_bev_co_through(rs16_stem_r,1.8,bev_s/2,bev_s/2);
            }
        }

        //terminals
        material_nickel() {
            duplicate_radial_by_n(8) translate([0,0,-9.5]) mirror([0,0,1]) translate([0,rs16_body_r-0.5,0]) cylinder_bev(0.5,5.2,0,bev_s);
            duplicate_radial_by_n(2) translate([0,0,-9.5]) mirror([0,0,1]) translate([0,3,0]) cylinder_bev(0.5,5.2,0,bev_s);
        }
    }
}