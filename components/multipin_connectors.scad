module metric_circular_m8_female(num_pins=4) {
    pin_trans = concat(
        [[0,0,0]],
        points_reg_polygon_point(6)*(0.4+(5.65/2-0.4)/2),
        // points_reg_polygon_point(7)*(5.65/2-2.5*0.4),
    );

    color("#CBD1D8") difference() {
        union() {
            cylinder_bev(9.5/2,1.9+6.5,0,bev_s);
            // intersection() {
            cylinder_bev(bev_s,1.9,bev_s,bev_s,points_reg_polygon_flat(6)*(10/2-bev_s));
        }
        translate([0,0,1.9+6.5]) cylinder_bev_co_blind_downwards(4-1.0/2/tan(30),5,0,bev_m);
    }
    color("#333333") difference() {
        cylinder_bev_stud(5.65/2,1.9+7,0,bev_s);
        for(it=pin_trans) translate(it+[0,0,1.9+7]) cylinder_bev_co_blind_downwards(0.4,5,0,bev_s);
    }

    color("#E1C16E") for(it=pin_trans) for(it2=list_x_to_vec([-1,1]*(0.4+0.4-0.1))) translate(it+it2) cylinder_bev(0.4,1.9+7-0.4,0,bev_s);
}

module metric_circular_m12_female(num_pins=4) {
    color("#CBD1D8") {
        cylinder_bev(13.4/2,11.9,0,bev_s);
        cylinder_bev(bev_s,3,bev_s,bev_s,points_reg_polygon_flat(6)*(18/2-bev_s));
    }
}


/**
 * PJ-392A 3.5mm audio connector
 */
connector_pj392a_thread_d_maj = 5/16*25.4;
connector_pj392a_hole_r = connector_pj392a_thread_d_maj/2;
module connector_pj392a_placeholder(panel_thk=w6) {
    thread_d_maj = 5/16*25.4;
    thread_p = 24/25.4;

    material_plastic_black() difference() {
        union() {
            cylinder_bev(10.2/2,3.2,0.2,0.5);

            mirror([0,0,1]) intersection() {
                cylinder_bev_stud(thread_d_maj/2,5,0.2,thread_d_maj/2-7/2);
                cylinder_bev_stud(7/2,5,0.2,0,list_x_to_vec([-1,1]*10));
            }

            // mirror([0,0,1]) {
            //     intersection() {
            //         cylinder_bev(thread_d_maj/2,5,0,thread_d_maj/2-7/2);
            //         thread_iso68_positive(5,thread_d_maj,thread_p);
            //         cylinder_bev_stud(7/2,5,0.2,0,list_x_to_vec([-1,1]*10));
            //     }
            // }

            mirror([0,0,1]) cylinder_bev_stud(7/2,12.6,0,0.2);
        }
        translate([0,0,3.2]) cylinder_bev_co_blind_downwards(6.2/2,10,0,0.2);
    }

    material_brass() translate([0,0,3.2-10]) difference() {
        cylinder_bev(6.2/2,10,0,0.2);
        cylinder_bev_co_through(3.5/2,10,0,0.2);
    }

    rotate([0,180,0]) {
        translate([0,0,panel_thk]) rotate([0,0,360*panel_thk/thread_p]) nut_generic_placeholder(thread_d_maj,thread_p,9.6,2,"stainless_steel");
    }

    //contacts
    material_nickel() {
        for(ia=[0,90,180,270]) rotate([0,0,ia]) translate([2.2-0.2/2,0,0]) rotate([0,90,0]) cylinder_bev(1,0.2,0,0,list_x_to_vec([12.6,12.6+(ia==0?5:3)-1]));
    }
}