
/**
 * Arduino pro micro with USB-C
 */

arduino_pro_micro_pcb_dim = [18,36,1.6];
arduino_pro_micro_pcb_crn_r = 0;
arduino_pro_micro_pin_loc = vec_to_array(-[0,arduino_pro_micro_pcb_dim.y/2,0]+[0,1.75,0],24)+pin_array_dil(24,6*2.54,attach_top);
arduino_pro_micro_screw_trans = [];

arduino_pro_micro_led_loc = [
    (arduino_pro_micro_pcb_dim/2-[5.1,6.7,0])*ident_xyz(-1,-1,0), //red led
    (arduino_pro_micro_pcb_dim/2-[5.1,6.7,0])*ident_xyz(1,-1,0), //red led
    (arduino_pro_micro_pcb_dim/2-[5.1,11.2,0])*ident_xyz(-1,1,0), //green led
];

module arduino_pro_micro_placeholder() {
    pcb_dim = arduino_pro_micro_pcb_dim;
    pcb_crn_r = arduino_pro_micro_pcb_crn_r;
    pin_loc = arduino_pro_micro_pin_loc;

    material_pcb_purple() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    // for(it=concat(esp32c3_supermini_boot_loc,esp32c3_supermini_reset_loc)) translate(it) tactileswitch4x3_placeholder();
    for(it=arduino_pro_micro_led_loc) translate(it) rotate([0,0,90]) led1005_placeholder();

    translate((pcb_dim/2-[0,14,0])*ident_xyz(0,-1,0)) rotate([0,0,45]) qfn_package_placeholder(44,6);
}