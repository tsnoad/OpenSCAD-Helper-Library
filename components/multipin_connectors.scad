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
