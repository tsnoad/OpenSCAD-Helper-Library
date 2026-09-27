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