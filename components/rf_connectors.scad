sma_connector_hole_r = 25.4*(1/4)/2;

module sma_connector(panel_hgt=10,inset_body=0,placeholder=false) {
    stem_r = 25.4/4/2;

    stem_hgt = 1.6;
    inset_pocket = panel_hgt-inset_body-stem_hgt;
    pocket_r = 8/2/cos(30)+w4;

    if(!placeholder) {
        if(inset_body>0) {
            cylinder_bev_co_blind_upwards(0,inset_body,bev_m,0,clr_close,points_reg_polygon_flat(6)*8/2);
            cylinder_bev_co_blind_upwards(0,inset_body+0.2,bev_m,0,clr_close,points_reg_polygon_point(3)/cos(30)*8/2*rotation_matrix(0));
        }

        if(inset_pocket>0) {
        translate([0,0,panel_hgt]) cylinder_bev_co_blind_downwards(pocket_r,inset_pocket,bev_s,bev_m,clr_close);
        }

        cylinder_bev_co_through(stem_r,panel_hgt-inset_pocket,bev_m,bev_s,clr_close);
    }

    if(placeholder) translate([0,0,inset_body]) sma_connector_placeholder(stem_hgt);
}

module sma_connector_placeholder(stem_hgt=1.6) {
    material_brass() {
        translate([0,0,-2]) {
            cylinder_bev(bev_s/2,2,bev_s/2,bev_s/2,points_reg_polygon_flat(6)*(8/2-bev_s/2));
        }
        translate([0,0,stem_hgt]) {
            cylinder_bev(9.5/2,1,0,bev_s/2);
            cylinder_bev(8.7/2,1+1,0,bev_s/2);
            translate([0,0,1+1]) difference() {
                cylinder_bev(bev_s/2,1.8,bev_s/2,bev_s/2,points_reg_polygon_flat(6)*(8/2-bev_s/2));
                cylinder_bev_co_through(25.4/4/2,1.8,bev_s/2,bev_s/2);
            }
        }
        difference() {
            union() {
                cylinder_bev(5.37/2,11,0,bev_s/2);
                cylinder_bev_stud(25.4/4/2,11-0.38,bev_s,25.4/4/2-5.37/2);
            }
            cylinder_bev_co_through(4.59/2,11,0,bev_s/2);
        }
    }

    material_plastic_white() difference() {
        cylinder_bev(4.59/2,11-1.88);
        cylinder_bev_co_through(1.28/2,11-1.88,0,bev_s);
    }
}

module sma_connector_barrel_placeholder(barrel_len=11,thread_start_z=0,d_shaped=false) {
    material_brass() difference() {
        intersection() {
            union() {
                cylinder_bev(5.37/2,barrel_len,0,bev_s/2);
                if(thread_start_z == 0) cylinder_bev_stud(25.4/4/2,barrel_len-0.38,bev_s,25.4/4/2-5.37/2);
                if(thread_start_z > 0) translate([0,0,thread_start_z]) cylinder_bev(25.4/4/2,-thread_start_z+barrel_len-0.38,25.4/4/2-5.37/2,25.4/4/2-5.37/2);
            }
            if(d_shaped) {
                if(thread_start_z == 0) cylinder_bev_stud(1,barrel_len,bev_s,0,xyz_to_trans([1,1,0]*25.4/4/2)-outset_to_trans(1)-outset_xxyy_to_trans(0,0.5,0,0));
                if(thread_start_z > 0) cylinder_bev(1,barrel_len,0,0,xyz_to_trans([1,1,0]*25.4/4/2)-outset_to_trans(1)-outset_xxyy_to_trans(0,0.5,0,0));
            }
        }
        cylinder_bev_co_through(4.59/2,barrel_len,0,bev_s/2);
    }

    //antenna as child element
    if($children > 0) translate([0,0,barrel_len]) children();
}

sma_connector_bulkhead_cable_rg113 = 1;
sma_connector_bulkhead_cable_rg178 = 2;

module sma_connector_bulkhead_placeholder(barrel_len=11,nut_position=w6,sma_connector_bulkhead_cable=sma_connector_bulkhead_cable_rg113) {
    flange_thk = 2;

    //flange hex
    material_brass() translate([0,0,-flange_thk]) {
        nut_hgt = flange_thk;
        nut_crn_r = 0.2;
        nut_flat_r = 8/2;
        nut_point_r = nut_flat_r/cos(30);

        intersection() {
            cylinder_bev(nut_crn_r,nut_hgt,0,0,points_reg_polygon_flat(6)*(nut_flat_r-nut_crn_r));
            rotate_extrude() polygon([
                [0,0],
                [nut_flat_r-0.2,0],
                [nut_point_r,(nut_point_r-(nut_flat_r-0.2))*tan(30)],
                [nut_point_r,nut_hgt-(nut_point_r-(nut_flat_r-0.2))*tan(30)],
                [nut_flat_r-0.2,nut_hgt],
                [0,nut_hgt],
            ]);
        }
    }

    //barrel
    sma_connector_barrel_placeholder(barrel_len,0,true) children();

    material_brass() translate([0,0,nut_position]) {
        //star washer
        cylinder_bev(9.5/2,0.8);
        //spring washer
        cylinder_bev(8.7/2,1.8);

        //nut
        translate([0,0,1.8]) nut_generic_placeholder(1/4*25.4,1/32*25.4,8,2,"brass");
    }

    //cable
    translate([0,0,-flange_thk]) mirror([0,0,1]) {
        cable_r = (sma_connector_bulkhead_cable == sma_connector_bulkhead_cable_rg113 ? 1.13/2 : 0) + (sma_connector_bulkhead_cable == sma_connector_bulkhead_cable_rg178 ? 1.8/2 : 0);

        //heatshrink boot
        material_plastic_black() rotate_extrude() {
            square([4.3/2,4.4]);
            translate([0,4.4+1.5]) mirror([0,1,0]) round_step(cable_r+0.3,4.3/2,1.5,0.5,0.5);
            square([cable_r+0.3,16]);
        }

        if(sma_connector_bulkhead_cable == sma_connector_bulkhead_cable_rg113) material_plastic_black() cylinder_bev(cable_r,16+1);
        if(sma_connector_bulkhead_cable == sma_connector_bulkhead_cable_rg178) material_plastic_white() cylinder_bev(cable_r,16+1);
    }

    //insulator
    material_plastic_white() difference() {
        cylinder_bev(4.59/2,barrel_len-1.88);
        cylinder_bev_co_through(1.28/2,barrel_len-1.88,0,bev_s);
    }
}

n_connector_screw_trans = xyz_to_trans([1,1,0]*18/2);

module n_connector_placeholder() {
    material_stainless_steel() difference() {
        union() {
            cylinder_bev(2,2,bev_s,bev_s,xyz_to_trans([1,1,0]*25.4/2)-outset_to_trans(2));
            translate([0,0,2]) cylinder_bev_stud(15.8/2,8.7,bev_s,bev_s);
            translate([0,0,2+8.7]) cylinder_bev_stud(13.4/2,17-8.7,bev_s,bev_s);
            translate([0,0,2+8.7+1]) cylinder_bev(15.7/2,17-8.7-1-1,(15.7/2-13.4/2),(15.7/2-13.4/2));

            mirror([0,0,1]) cylinder_bev_stud(15/2,3,bev_m,1);
        }
        for(it=n_connector_screw_trans) cylinder_bev_co_through(1.5,2,bev_s,bev_s,clr_close,[it]);
        translate([0,0,2+17]) cylinder_bev_co_blind_downwards(8.2/2,9,bev_s,bev_s);

        translate([0,0,2+17-9]) cylinder_bev_co_blind_downwards(5/2,2,0,bev_s);
        translate([0,0,-3]) cylinder_bev_co_blind_upwards(9/2,2,bev_s,0);
    }
    material_plastic_white() difference() {
        union() {
            cylinder_bev(5/2,2+17-9,0,bev_s);
            translate([0,0,-3]) cylinder_bev(9/2,3,bev_s,0);
        }
        translate([0,0,-3]) cylinder_bev_co_through(3/2,3+(2+17-9),bev_s,bev_s);
    }

    material_brass() translate([0,0,-9.3]) difference() {
        cylinder_bev(3/2,9.3+(2+17-4),bev_s,bev_s);
        cylinder_bev_co_through(3/2-0.75,9.3+(2+17-4),bev_s,bev_s);
    }
}

module ipex_placeholder() {
    material_plastic_white() cylinder_bev(0.2,0.35,0,0,xyz_to_trans([1,1,0]*2.6/2)-outset_to_trans(0.2));

    //pins
    material_gold() {
        cylinder_bev(0.1,0.2,0,0,xyz_to_trans([3,1.8,0]/2));
        cylinder_bev(0.1,0.2,0,0,xyz_to_trans([0.6,3.1/2,0]/2,attach_top));
        difference() {
            cylinder_bev(0.1,0.35+0.1,0,0,xyz_to_trans([0.6,3.1/2,0]/2,attach_bottom));
            cylinder_bev_co_through(2/2-0.2,1.25);
        }
    }


    //solder pads
    material_nickel() {
        reflect_x() cylinder_bev(0.05,0.05,0,0.05,vec_to_array([1.475,0,0],4)+xyz_to_trans([1.05,2.2,0]/2)-outset_to_trans(0.05));

        cylinder_bev(0.05,0.05,0,0.05,vec_to_array([0,1.525,0],4)+xyz_to_trans([1,1.05,0]/2)-outset_to_trans(0.05));
    }

    material_gold() {
        difference() {
            union() {
                cylinder_bev(2/2-0.05,1.25,0,0.1);
                cylinder_bev(2/2,0.6-0.05,0,0.1);
                translate([0,0,0.6]) cylinder_bev(2/2,1.25-0.6,0.1,0.1);
            }
            cylinder_bev_co_through(2/2-0.2,1.25,0,0.025);
        }
        cylinder_bev(0.5/2,1.25,0,0.05);
    }
}