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