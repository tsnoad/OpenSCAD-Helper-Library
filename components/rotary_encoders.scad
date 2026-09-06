rotary_encoder_keyestudio_stem_r = 6.8/2;

module rotary_encoder_keyestudio(panel_hgt=10,inset_body=0,placeholder=false) {
    stem_r = rotary_encoder_keyestudio_stem_r;

    stem_hgt = 1.6;
    inset_pocket = panel_hgt-inset_body-stem_hgt;

    knob_r = 15.6/2-clr_close+clr_loose+(25.4/4-6);
    pocket_r = max(knob_r,12.4/2/cos(30)+w4);

    if(!placeholder) {
        if(inset_body>0) {
            cylinder_bev_co_blind_upwards(0,inset_body,bev_m,0,clr_close,xyz_to_trans([13.8,12,0]/2)+vec_to_array([(4-3.1)/2,0,0],4));

            cylinder_bev_co_blind_upwards(0,inset_body+0.2,bev_m,0,clr_close,xyz_to_trans([1,12,0]/2,gravity_right)+vec_to_array([(4-3.1)/2-13.8/2,0,0],4));

            cylinder_bev_co_blind_upwards(0,inset_body+0.2,bev_m,0,clr_close,xyz_to_trans([0,12,0]/2+[1,0,0]*stem_r));
            cylinder_bev_co_blind_upwards(0,inset_body+0.2+0.2,bev_m,0,clr_close,xyz_to_trans([1,1,0]*stem_r));
        }

        cylinder_bev_co_blind_upwards(0,inset_body+1,bev_m,0,clr_close,xyz_to_trans([1,2,0]/2,gravity_right)+vec_to_array([(4-3.1)/2-13.8/2,0,0],4));

        cylinder_bev_co_through(stem_r,panel_hgt-inset_pocket,bev_m,bev_s,clr_close);

        if(inset_pocket>0) {
            translate([0,0,panel_hgt]) cylinder_bev_co_blind_downwards(pocket_r,inset_pocket,bev_s,bev_m,clr_close);
        }
    }

    if(placeholder) translate([0,0,inset_body]) {
        rotary_encoder_keyestudio_placeholder(panel_hgt,inset_body);
    }
}

module rotary_encoder_placeholder(inset_body=0) {
    stem_r = rotary_encoder_keyestudio_stem_r;

    // color("#eeeeee") translate([0,0,-9.5]) cylinder_bev(body_r,2,bev_s,0);
    color("#c0c0c0") translate([0,0,-(6)]) cylinder_bev(bev_s,6,0,bev_s,xyz_to_trans([13.8,12,0]/2)-outset_to_trans(bev_s)+vec_to_array([(4-3.1)/2,0,0],4));

    color("#c0c0c0") cylinder_bev_stud(stem_r,7,bev_s,bev_s);
    color("#c0c0c0") cylinder_bev(6/2,10,0,bev_s);
    color("#c0c0c0") intersection() {
        cylinder_bev(6/2,20,0,bev_m);
        translate(-[1,0,0]*20+[0,-1.5,0]) cube([2,2,2]*20);
    }
}

module rotary_encoder_keyestudio_placeholder(inset_body=0) {
    stem_r = rotary_encoder_keyestudio_stem_r;
    rotary_encoder_placeholder(inset_body);

    color("#333333") translate([0,0,-6-1.6]) cylinder_bev(2,1.6,0,bev_s,xyz_to_trans([30,20,0]/2)-outset_to_trans(2)+vec_to_array(-[-30/2+stem_r+3.1+4,0,0],4));
}

module rotary_encoder_roundpcb_placeholder(inset_body=0) {
    stem_r = rotary_encoder_keyestudio_stem_r;
    rotary_encoder_placeholder(inset_body);

    color("#333333") translate([0,0,-6-1.6]) cylinder_bev(23.6/2,1.6,bev_s,bev_s);
}

module rotary_encoder_seesaw_placeholder(inset_body=0) {
    stem_r = rotary_encoder_keyestudio_stem_r;
    rotate([0,0,45]) rotary_encoder_placeholder(inset_body);

    color("#333333") translate([0,0,-6-1.6]) cylinder_bev(2,1.6,bev_s,bev_s,xyz_to_trans([1,1,0]*25.4/2)-outset_to_trans(2));
}