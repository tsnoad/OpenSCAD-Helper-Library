/**
 * Custom made modular power/i2c bus board
 */

custom_power_board_pcb_dim = [20,64,1.6];
custom_power_board_pcb_crn_r = 2;
custom_power_board_screw_trans = xyz_to_trans([13,57,0]/2);

// custom_power_board_pin_loc_topleft = (custom_power_board_pcb_dim/2-[0,31.57,0])*ident_xyz(0,-1,0)-[7-1,16-1,0]/2*2.54;;
// custom_power_board_pin_loc_left = (custom_power_board_pcb_dim/2-[0,31.57,0])*ident_xyz(0,-1,0)-[7-1,0,0]/2*2.54;

// custom_power_board_pin_loc_row_a = vec_to_array([(7-5)/2-1/2,(10-3)/2,0]*2.54*0,7*10)+pin_array(7,10,pin_array_attach_left);

// custom_power_board_pin_loc = concat(
//         let(pin_loc_tmp=concat(
//         vec_to_array([(7-4)/2,5+0.5+2,0]*2.54,4*1)+pin_array(4,1),
//         vec_to_array([-(7-2)/2,-5-0.5-2,0]*2.54,2*1)+pin_array(2,1),
//         // custom_power_board_pin_loc_row_a,
//     )) vec_to_array([0,-custom_power_board_pcb_dim.y/2,0]+[0,31.57,0],len(pin_loc_tmp))+pin_loc_tmp,
    
//     vec_to_array(custom_power_board_pin_loc_topleft,4*16)+pin_array(4,16,pin_array_attach_topleft),

// );

custom_power_board_pin_loc_offset = [0,-custom_power_board_pcb_dim.y/2,0]+[0,31.57,0];

custom_power_board_pin_loc_gnd = vec_to_array([-3,0,0]*2.54+custom_power_board_pin_loc_offset,1*10)+pin_array(1,10);
custom_power_board_pin_loc_vcc = vec_to_array([-2,0,0]*2.54+custom_power_board_pin_loc_offset,1*10)+pin_array(1,10);
custom_power_board_pin_loc_scl = vec_to_array([-1,0,0]*2.54+custom_power_board_pin_loc_offset,1*10)+pin_array(1,10);
custom_power_board_pin_loc_sda = vec_to_array([0,0,0]*2.54+custom_power_board_pin_loc_offset,1*10)+pin_array(1,10);

custom_power_board_pin_loc_col5 = vec_to_array([1,0,0]*2.54+custom_power_board_pin_loc_offset,1*10)+pin_array(1,10);
custom_power_board_pin_loc_col6 = vec_to_array([3,1,0]*2.54+custom_power_board_pin_loc_offset,1*12)+pin_array(1,12);

custom_power_board_pin_loc_row1 = vec_to_array([-1.5,7.5,0]*2.54+custom_power_board_pin_loc_offset,4*1)+pin_array(4,1);
custom_power_board_pin_loc_row2 = vec_to_array([2.5,-7.5,0]*2.54+custom_power_board_pin_loc_offset,2*1)+pin_array(2,1);

custom_power_board_pin_loc = concat(
    custom_power_board_pin_loc_gnd,
    custom_power_board_pin_loc_vcc,
    custom_power_board_pin_loc_scl,
    custom_power_board_pin_loc_sda,
    custom_power_board_pin_loc_col5,
    custom_power_board_pin_loc_col6,
    custom_power_board_pin_loc_row1,
    custom_power_board_pin_loc_row2,
);

custom_power_board_pin_loc_ext_spi = vec_to_array([0,-custom_power_board_pcb_dim.y/2,0]+[0,31.57,0]+[(7-5)/2-1/2,(10-3)/2,0]*2.54,4*3)+pin_array(4,3);
custom_power_board_pin_loc_ext_i2c = vec_to_array([0,-custom_power_board_pcb_dim.y/2,0]+[0,31.57,0]+[(7-4)/2,(10-2)/2,0]*2.54,4*2)+pin_array(4,2);

module custom_power_board_placeholder() {
    pcb_dim = custom_power_board_pcb_dim;
    pcb_crn_r = custom_power_board_pcb_crn_r;
    pin_loc = custom_power_board_pin_loc;
    screw_trans = custom_power_board_screw_trans;
    // castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    // for(it=pin_loc) translate(it) pin_header_placeholder();
}