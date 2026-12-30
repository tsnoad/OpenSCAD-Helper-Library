/**
 * LX LISC V2 lithium ion BMS (2S/3S)
 */

lxliscv2_pcb_dim = [18,31,1.2];
lxliscv2_pcb_crn_r = 0;

lxliscv2_pin_loc = concat(
    vec_to_array(lxliscv2_pcb_dim/2*ident_xyz(0,-1,0)+[0,1.5,0],7)+pin_array_row(7),
    [for(ix=[-1,1]) [3*2.54,lxliscv2_pcb_dim.y/2-1.5,0]*ident_xyz(ix,1,0)],
);

lxliscv2_top_component_trans = [
    xyz_to_trans(lxliscv2_pcb_dim/2)-outset_xxyy_to_trans(0.4,0.6,3,9.6), //misc components
    xyz_to_trans(lxliscv2_pcb_dim/2)-outset_xxyy_to_trans(8.5,1.4,13.2,11), //inductor
    xyz_to_trans(lxliscv2_pcb_dim/2)-outset_xxyy_to_trans(3.1,12.7,20.3,8.4), //led
    xyz_to_trans(lxliscv2_pcb_dim/2)-outset_xxyy_to_trans(4.5,4.5,24-4,0), //usb ports
];
lxliscv2_top_component_z = [
    1.4,
    3,
    50,
    3.2,
];

module lxliscv2_placeholder() {
    pcb_dim = lxliscv2_pcb_dim;
    pcb_crn_r = lxliscv2_pcb_crn_r;
    pin_loc = [for(i=[0,2,3,4,6,7,8]) lxliscv2_pin_loc[i]];

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    for(it=[
        (pcb_dim/2-[4,9.6,0])*ident_xyz(-1,1,0),
        (pcb_dim/2-[5.2,9.6,0])*ident_xyz(-1,1,0),
    ]) translate(it) rotate([0,0,90]) led1608_placeholder();
}

/**
 * LX LBC3 Mini Lithium Ion BMS with 5V output boost (1S)
 */
lxlbc3_pcb_dim = [12.2,15.8,1.0];
lxlbc3_pcb_crn_r = 0.5;
lxlbc3_pin_loc = let(pcb_dim=lxlbc3_pcb_dim) concat(
    vec_to_array(pcb_dim/2*ident_xyz(0,-1,0)+[0,1,0],4)+pin_array_row(4),
    vec_to_array(pcb_dim/2*ident_xyz(0,-1,0)+[0,9,0],5)+pin_array_row(5),
);
lxlbc3_top_component_trans = let(pcb_dim=lxlbc3_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(0.5,0.5,2,6), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(7.3,0.5,3.3,8), //inductor
    pcb_crn_trans-outset_xxyy_to_trans(0.5,9.4,3.6,8.8), //led
    pcb_crn_trans-outset_xxyy_to_trans(1.3,1.3,9.4,0), //usb ports
];
lxlbc3_top_component_z = [
    1.4,
    3.4,
    20,
    3.2,
];

module lxlbc3_placeholder() {
    pcb_dim = lxlbc3_pcb_dim;
    pcb_crn_r = lxlbc3_pcb_crn_r;
    pin_loc = [for(i=[0,3,4,8]) lxlbc3_pin_loc[i]];

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    for(it=[
        (pcb_dim/2-[2,10,0])*ident_xyz(-1,1,0),
        (pcb_dim/2-[2,11.2,0])*ident_xyz(-1,1,0),
    ]) translate(it) led1608_placeholder();
}

/**
 * IP2369 Lithium Ion fast charger module with USB-PD (2S-6S)
 */
bms_ip2369_pcb_dim = [28.2,37.7,1.6];
bms_ip2369_pcb_crn_r = 0.5;
bms_ip2369_pin_loc = let(pcb_dim=bms_ip2369_pcb_dim) concat(
    vec_to_array((pcb_dim/2-[0,1.5,0])*ident_xyz(0,-1,0),2)+list_x_to_vec([-1,1]*16.4/2)
);
bms_ip2369_screw_trans = [];

bms_ip2369_usbc_x = [2.1];

module bms_ip2369_placeholder() {
    pcb_dim = bms_ip2369_pcb_dim;
    pcb_crn_r = bms_ip2369_pcb_crn_r;
    pin_loc = bms_ip2369_pin_loc;
    screw_trans = bms_ip2369_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    for(x=bms_ip2369_usbc_x) translate([x,0,0]) usbc_placeholder(pcb_dim);
}

/**
 * USB PD Trigger module
 */
usb_pd_trigger_pcb_dim = [20.3,30.1,1.6];
usb_pd_trigger_pcb_crn_r = 0;
usb_pd_trigger_pin_loc = let(pcb_dim=usb_pd_trigger_pcb_dim) concat(
    vec_to_array(pcb_dim/2*ident_xyz(0,-1,0)+[0,1.75,0],4)+pin_array_dil(4,7*2.54,attach_top),
    vec_to_array(pcb_dim/2*ident_xyz(0,-1,0)+[0,2.25,0],2)+list_x_to_vec([-1,1]*2.54)
);
usb_pd_trigger_screw_trans = [];
usb_pd_trigger_top_component_trans = let(pcb_dim=usb_pd_trigger_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(1,pcb_dim.x/2,7,3.5), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(pcb_dim.x/2,1,13,0.6), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(13.6,1,12.3,8.6), //dip switch

    //alternate type
    pcb_crn_trans-outset_xxyy_to_trans(4.4,pcb_dim.x/2,7.8,10.5-2), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(0.5,pcb_dim.x/2,21.8,2.1), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(0.7,pcb_dim.x/2,5.8,22.2), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(pcb_dim.x/2,0.9,12,0.9), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(8.8,2.1,5.9,18.3), //dip switch
    
    pcb_crn_trans-outset_xxyy_to_trans(5,5,23,-1), //usb c connector
];
usb_pd_trigger_top_component_z = [
    1.6,
    1.6,
    2.2,

    1.6,
    1.6,
    1.6,
    1.6,
    2.4,

    3.2,
];

module usb_pd_trigger_placeholder() {
    pcb_dim = usb_pd_trigger_pcb_dim;
    pcb_crn_r = usb_pd_trigger_pcb_crn_r;
    pin_loc = usb_pd_trigger_pin_loc;
    screw_trans = usb_pd_trigger_screw_trans;

    material_pcb_purple() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    usbc_placeholder(pcb_dim);
}

/**
 * LX-QT1C USB PD 15W output module
 */
lxqt1c_pcb_dim = [20,30,1.6];
lxqt1c_pcb_crn_r = 0;
lxqt1c_pin_loc = let(pcb_dim=lxqt1c_pcb_dim) [];
lxqt1c_screw_trans = let(pcb_dim=lxqt1c_pcb_dim) vec_to_array((pcb_dim/2-[0,3.6,0])*ident_xyz(0,1,0),2)+list_x_to_vec([-1,1]*(pcb_dim.x/2-1.9));
lxqt1c_top_component_trans = let(pcb_dim=lxqt1c_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(0.5,0.5,1,5.8), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(9.5,0.2,9.5-1,9.5), //inductor
    pcb_crn_trans-outset_xxyy_to_trans(12.6,0.5,0.4,22), //capacitor
    pcb_crn_trans-outset_xxyy_to_trans(0.5,11,12.2,11), //capacitor
    pcb_crn_trans-outset_xxyy_to_trans(2.2,15,28.8,0.2), //led
    pcb_crn_trans-outset_xxyy_to_trans(5,5,22.7,0), //usb ports
];
lxqt1c_top_component_z = [
    1.8,
    4,
    5.8,
    5.8,
    0.4,
    3.2,
];

module lxqt1c_placeholder() {
    pcb_dim = lxqt1c_pcb_dim;
    pcb_crn_r = lxqt1c_pcb_crn_r;
    pin_loc = lxqt1c_pin_loc;
    screw_trans = lxqt1c_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    // for(it=[
    //     (pcb_dim/2-[2,10,0])*ident_xyz(-1,1,0),
    //     (pcb_dim/2-[2,11.2,0])*ident_xyz(-1,1,0),
    // ]) translate(it) led1608_placeholder();
}

/**
 * N-Channel MOSFET module (custom made pcb)
 */

mosfet_nchan_pcb_dim = [15,28,1.6];
mosfet_nchan_pcb_crn_r = 2;
mosfet_nchan_pin_loc = concat(
    [for(ix=[-2:-1]) for(iy=[2]) [ix,iy,0]*2.54],
    [for(ix=[1:2]) for(iy=[2:4]) [ix,iy,0]*2.54],
    [for(ix=[1:2]) for(iy=[-2]) [ix,iy,0]*2.54],
);
mosfet_nchan_screw_trans = list_x_to_vec(-[-1,1]*(mosfet_nchan_pcb_dim.x/2-3))+list_y_to_vec([-1,1]*(mosfet_nchan_pcb_dim.y/2-3));

module mosfet_nchan_placeholder() {
    pcb_dim = mosfet_nchan_pcb_dim;
    pcb_crn_r = mosfet_nchan_pcb_crn_r;
    pin_loc = mosfet_nchan_pin_loc;
    screw_trans = mosfet_nchan_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * Mini 560 Pro DC/DC converter
 */
mini530pro_pcb_dim = [32.7,17.7,1.6];
mini530pro_pcb_crn_r = 0;
mini530pro_pin_loc = concat(
    xyz_to_trans(mini530pro_pcb_dim/2-[2.2,1.9,0]),
    xyz_to_trans(mini530pro_pcb_dim/2-[2.2,1.9,0]-[0,1,0]*2.54),
    // [for(ix=[-2:-1]) for(iy=[2]) [ix,iy,0]*2.54],
    // [for(ix=[1:2]) for(iy=[2:4]) [ix,iy,0]*2.54],
    // [for(ix=[1:2]) for(iy=[-2]) [ix,iy,0]*2.54],
);
mini530pro_screw_trans = [];
mini530pro_top_component_trans = let(pcb_dim=mini530pro_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(7.3,6,3.3,0.9), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(16.8,5.7,0.6,5), //inductor
    pcb_crn_trans-outset_xxyy_to_trans(0.5,0.5,6.1,6.1), //diodes
    pcb_crn_trans-outset_xxyy_to_trans(5.9,19.2,2.3,11.6), //diode
];
mini530pro_top_component_z = [
    1.6,
    4,
    1.8,
    2.4,
];

module mini530pro_placeholder() {
    pcb_dim = mini530pro_pcb_dim;
    pcb_crn_r = mini530pro_pcb_crn_r;
    pin_loc = mini530pro_pin_loc;
    castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,[],concat(pin_loc,castellated_pin_loc));
    for(it=pin_loc) pcb_hole_castellated_placeholder(pcb_dim,it,ident_xyz(sign(it.x)));
}