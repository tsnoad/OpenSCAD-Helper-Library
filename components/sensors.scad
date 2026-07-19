/**
 * Generic IR transmitter/reciever module
 */
ir_module_pcb_dim = [21.2,23.7,1.6];
ir_module_pcb_crn_r = 1;
ir_module_pin_loc = concat(
    vec_to_array(ir_module_pcb_dim/2*ident_xyz(0,-1,0)+[0,3,0],3)+pin_array_row(3), //pin header
    vec_to_array(ir_module_pcb_dim/2*ident_xyz(0,1,0)+[0,-8.3,0],2)+pin_array_row(2), //led
    vec_to_array(ir_module_pcb_dim/2*ident_xyz(0,1,0)+[0,-3.6,0],3)+pin_array_row(3), //phototransistor
);
ir_module_screw_trans = vec_to_array(ir_module_pcb_dim/2*ident_xyz(0,-1,0)+[0,3.2,0],2)+list_x_to_vec([-1,1]*14.8/2);

ir_module_top_component_trans = [
    xyz_to_trans(ir_module_pcb_dim/2)-outset_xxyy_to_trans(5,5.3,7.4,8.7), //misc components
    xyz_to_trans(ir_module_pcb_dim/2)-outset_xxyy_to_trans(6.9,6.9,14.9,-5), //led/phototransistor
];
ir_module_top_component_z = [
    1,
    5.2,
];