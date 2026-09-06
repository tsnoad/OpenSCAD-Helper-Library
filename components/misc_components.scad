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
