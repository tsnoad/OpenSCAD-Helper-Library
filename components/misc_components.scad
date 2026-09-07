/**
 * MH-FMD buzzer PCB module
 */

mhfmd_buzzer_pcb_dim = [13,33.3,1.6];
mhfmd_buzzer_pcb_crn_r = 0;
mhfmd_buzzer_pin_loc = concat(
    vec_to_array([0,mhfmd_buzzer_pcb_dim.y/2-5,0],3)+pin_array_row(3),
    vec_to_array(-[0,mhfmd_buzzer_pcb_dim.y/2-7,0],2)+list_x_to_vec([-1,1]*6/2),
);
mhfmd_buzzer_screw_trans = [[0,0,0]];

mhfmd_buzzer_top_component_trans = [];
mhfmd_buzzer_top_component_z = [];

/**
 * FC-040 Silicone rubber foot/plug placeholder
 */

fc040_foot_hole_r = 3.8/2;
fc040_foot_boss_h = 2;

module fc040_foot_placeholder() {
    ball_r = 14.69;

    material_rubber_black() rotate_extrude() intersection() {
        polygon([
            [0,-1.7+6.6],
            [2/2,-1.7+6.6],
            [4.2/2,fc040_foot_boss_h+0.9],
            [4.2/2,fc040_foot_boss_h],
            [fc040_foot_hole_r,fc040_foot_boss_h],
            [fc040_foot_hole_r,0],
            [7.6/2-0.1,0],
            [7.6/2,-0.1],
            [7.6/2,-1.7+(ball_r-sqrt(pow(ball_r,2)-pow(7.6/2,2))+0.1)],
            [7.6/2-(ball_r-sqrt(pow(ball_r,2)-pow(7.6/2,2))+0.1),-1.7],
            [0,-1.7],
        ]);
        translate([0,-1.7+ball_r]) circle(r=ball_r,$fn=$fn*2);
    }
}

/**
 * 5050 LED
 */
led5050_dim = [5,5,1.5];
module led5050_placeholder(pins=6) {
    material_plastic_white() difference() {
        cylinder_bev(0.1,led5050_dim.z,0,0,xyz_to_trans(led5050_dim/2)-outset_to_trans(0.1));
        translate([0,0,led5050_dim.z]) cylinder_bev_co_blind_downwards(4/2,1,0,0.1);
    }
    material_led_emitter() cylinder_bev(4/2+0.1,led5050_dim.z-0.2);

    pin_loc = list_partial([for(y=[-1,1,0]*3.2/2) for(x=[-1,1]*led5050_dim.x/2) [x,y,0]],0,pins-1);
    for(it=pin_loc) material_nickel() {
        cylinder_bev(0.8/2,0.8,0,0,[it]);
        cylinder_bev(1/2,0.05,0,0.05,vec_to_array(it,2)+list_x_to_vec(sign(it.x)*[-0.5,0.25]));
    }
}

/**
 * SMD 1608 (0603) LED
 */

led1608_dim = [1.6,0.8,0.8];
module led1608_placeholder() {
    // material_gold() difference() {
    //     translate(-led1608_dim/2*ident_xyz(1,1,0)) cube(led1608_dim*ident_xyz(1,1,0)+[0,0,0.3]);
    //     for(it=list_x_to_vec([-1,1]*led1608_dim.x/2)) cylinder_bev_co_through(0.125,1,0,0,0,[it+[0,0,-0.1]]);
    // }
    // material_plastic_white() cylinder_bev(0.05,0.4,0,0,xyz_to_trans(led1608_dim/2-[0.2,0,0]),$fn=4);
    // material_led_emitter() translate([0,0,0.4]) cylinder_bev(0.05,led1608_dim.z-0.4,0,0,xyz_to_trans(led1608_dim/2-[0.2,0,0]),$fn=4);

    led_smd_variant_placeholder(led1608_dim,0.3);
}

led1005_dim = [1.0,0.5,0.45];
module led1005_placeholder() {
    led_smd_variant_placeholder(led1005_dim,0.18);
}

module led_smd_variant_placeholder(led_dim=led1608_dim,contact_hgt=0.3) {
    material_gold() difference() {
        translate(-led_dim/2*ident_xyz(1,1,0)) cube(led_dim*ident_xyz(1,1,0)+[0,0,contact_hgt]);
        if(led_dim.x >= 1.6) for(it=list_x_to_vec([-1,1]*led_dim.x/2)) cylinder_bev_co_through(0.125,1,0,0,0,[it+[0,0,-0.1]]);
    }
    material_plastic_white() cylinder_bev(0.05,contact_hgt+0.05,0,0,xyz_to_trans(led_dim/2-[0.125*led_dim.x,0,0]),$fn=4);
    material_led_emitter() translate([0,0,contact_hgt+0.05]) cylinder_bev(0.05,-(contact_hgt+0.05)+led_dim.z,0,0,xyz_to_trans(led_dim/2-[0.125*led_dim.x,0,0]),$fn=4);

}

/**
 * QFN Package placeholder
 */

module qfn_package_placeholder(pins=32,body_size=5) {
    pin_spacing = 0.5;

    qfn_dim = [1,1,0]*body_size+[0,0,0.85];

    material_plastic_black() cylinder_bev(0.1,qfn_dim.z,0,0,xyz_to_trans(qfn_dim/2)-outset_to_trans(0.1));

    material_nickel() duplicate_radial_by_n(4) for(it=vec_to_array([qfn_dim.x/2,0,0],pins/4)+list_y_to_vec([for(i=[-0.5:1/((pins/4)-1):0.5]) i*((pins/4)-1)*pin_spacing])) {
        cylinder_bev(0.05,0.2,0,0,vec_to_array(it,2)+list_y_to_vec([-1,1]*(0.25/2-0.05)));

        cylinder_bev(0.2,0.05,0,0.05,vec_to_array(it,2)+list_x_to_vec([-0.2,0]));
    }
}

/**
 * 4x3mm tactile switch
 */

tactileswitch4x3_dim = [3.9,2.9,1.5];
module tactileswitch4x3_placeholder() {
    material_plastic_black() cylinder_bev(0.2,tactileswitch4x3_dim.z-0.2,0,0,xyz_to_trans(tactileswitch4x3_dim/2)-outset_to_trans(0.2));
    material_stainless_steel() difference() {
        translate([0,0,tactileswitch4x3_dim.z-0.2]) cylinder_bev(0.2,0.2,0,0,xyz_to_trans(tactileswitch4x3_dim/2)-outset_to_trans(0.2));
        cylinder_bev_co_through(1.8/2,tactileswitch4x3_dim.z,0,0.05,0.1);
    }
    material_plastic_black() cylinder_bev(1.8/2,2,0,0.1);

    pin_loc = list_x_to_vec([-1,1]*tactileswitch4x3_dim.x/2);
    for(it=pin_loc) material_nickel() {
        cylinder_bev(0.5/2,0.4,0,0,vec_to_array(it,2)+list_y_to_vec([-1,1]*(1.3/2-0.5/2)));
    }

    //solder pads
    material_nickel() {
        reflect_x() cylinder_bev(0.05,0.05,0,0.05,vec_to_array([2,0,0],4)+xyz_to_trans([1,2,0]/2)-outset_to_trans(0.05));
    }
}