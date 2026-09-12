/**
 * Raspberry Pi Zero 2/2W
 */

rpi_zero_pcb_dim = [65,30,1.4];
rpi_zero_pcb_crn_r = 2.5;
rpi_zero_pin_loc = vec_to_array([0,30/2-3.5,0],40)+concat(
    vec_to_array([0,1,0]*2.54/2,20)+pin_array_row(20),
    vec_to_array([0,-1,0]*2.54/2,20)+pin_array_row(20),
);
rpi_zero_screw_trans = xyz_to_trans([58,23,0]/2);

rpi_zero_btm_component_trans = [
    xyz_to_trans(rpi_zero_pcb_dim/2)-outset_xxyy_to_trans(49.8,7.1,-1.4,rpi_zero_pcb_dim.y-2),
    xyz_to_trans(rpi_zero_pcb_dim/2)-outset_xxyy_to_trans(37.4,19.5,-1.4,rpi_zero_pcb_dim.y-2),
];
rpi_zero_btm_component_z = [
    0.4,
    0.4,
];

/**
 * Raspberry Pi 4
 */

rpi_4b_pcb_dim = [85,56.2,1.4];
rpi_4b_pcb_crn_r = 2.5;
rpi_4b_pin_loc = concat(
    vec_to_array(rpi_4b_pcb_dim/2*ident_xyz(-1,1,0)+[3.5+58/2,-3.5,0],40)+concat(
        vec_to_array([0,1,0]*2.54/2,20)+pin_array_row(20),
        vec_to_array([0,-1,0]*2.54/2,20)+pin_array_row(20),
    ),
    vec_to_array(rpi_4b_pcb_dim/2*ident_xyz(-1,1,0)+[3.5+58,-3.5-6.14,0],2*2)+pin_array(2,2),
);
rpi_4b_screw_trans = vec_to_array(rpi_4b_pcb_dim/2*ident_xyz(-1,0,0)+[3.5+58/2,0,0],4)+xyz_to_trans([58,49,0]/2);

rpi_4b_btm_component_trans = [
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(-2.4,71.6,21.8,21.8), //sd card
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(75.4,5.7,49.2,2.8), //plastic locating pin on rj45 jack
];
rpi_4b_btm_component_z = [
    rpi_4b_pcb_dim.z+1.4,
    rpi_4b_pcb_dim.z+2.4,
];

rpi_4b_top_component_trans = [
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(66.8,-3.1-8,37.7,2.5), //rj45
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(71.1,-3.3-8,27-14.7/2,rpi_4b_pcb_dim.y-27-14.7/2), //usb2
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(71.1,-3.3-8,9-14.7/2,rpi_4b_pcb_dim.y-9-14.7/2), //usb

    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(6.7,rpi_4b_pcb_dim.x-6.7-9,-1.2,rpi_4b_pcb_dim.y--1.2-7.4), //usb-c
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(22.4,rpi_4b_pcb_dim.x-22.4-7,-1.5,rpi_4b_pcb_dim.y--1.5-8.2), //hmdi
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(35.8,rpi_4b_pcb_dim.x-35.8-7,-1.5,rpi_4b_pcb_dim.y--1.5-8.2), //hmdi

    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(21.6,rpi_4b_pcb_dim.x-21.6-29.4,24.7,15.5), //heatsink
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(52.6,rpi_4b_pcb_dim.x-52.6-8.7,rpi_4b_pcb_dim.y-12.7-8.7,12.7), //heatsink
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(54.8,rpi_4b_pcb_dim.x-54.8-8.7,20.1,rpi_4b_pcb_dim.y-20.1-8.7), //heatsink

    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(2.9,rpi_4b_pcb_dim.x-2.9-2.4,18,18), //ribbon connector
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(45.1,rpi_4b_pcb_dim.x-45.1-2.4,0.6,33.6), //ribbon connector
    xyz_to_trans(rpi_4b_pcb_dim/2)-outset_xxyy_to_trans(50.5,27.4,-2.5,43.7), //3.5mm audio connector
];
rpi_4b_top_component_z = [
    13.6,
    16.4,
    16.4,
    3.2,
    3.6,
    3.6,

    6.2,
    6.2,
    6.2,

    5.2,
    5.2,
    6,
];

module rpi_4b_placeholder() {
    pcb_dim = rpi_4b_pcb_dim;
    pcb_crn_r = rpi_4b_pcb_crn_r;
    screw_trans = rpi_4b_screw_trans;
    pin_loc = rpi_4b_pin_loc;

    material_pcb_green() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    for(it=pin_loc) translate(it) pin_header_placeholder_upwards();

    //sd card
    material_nickel() let(i=0,component_crn_trans=rpi_4b_btm_component_trans[i],component_z=rpi_4b_btm_component_z[i]) translate([0,0,-pcb_dim.z-component_z]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2));

    //rj45, usb2, usb, usb-c, hdmi jacks, heatsinks
    material_nickel() for(i=[0,1,2,3,4,5,6,7,8]) let(component_crn_trans=rpi_4b_top_component_trans[i],component_z=rpi_4b_top_component_z[i]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2)+outset_xxyy_to_trans(0,(i<=2?-8:0),0,0));

    //ribbon connectors, 3.5mm jack
    material_plastic_black() for(i=[9,10,11]) let(component_crn_trans=rpi_4b_top_component_trans[i],component_z=rpi_4b_top_component_z[i]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2));
}


module rpi3_wall_co(pcb_dim,wall_dist=clr_pcb,wall_thk=4,wall_inset=4-w6) {
    translate([pcb_dim.x/2+wall_dist,0,0]) rotate([0,0,-90]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) {
            rj45_crn_trans = vec_to_array([pcb_dim.y/2-2.3-15.9/2,0,0],4)+xyz_to_trans([15.9,13.5,0]/2,attach_bottom);
            usb1_crn_trans = vec_to_array([pcb_dim.y/2-2.3-15.9-4.2-13.1/2,0,0],4)+xyz_to_trans([13.1,17.1,0]/2,attach_bottom);

            usb2_crn_trans = vec_to_array([pcb_dim.y/2-2.3-15.9-4.2-13.1-4.9-13.1/2,0,0],4)+xyz_to_trans([13.1,17.1,0]/2,attach_bottom);

            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,rj45_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usb1_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usb2_crn_trans);
        }
    }

    translate(-[0,pcb_dim.y/2+wall_dist,0]) rotate([0,0,180]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) {
            audio_crn_trans = vec_to_array(-[pcb_dim.x/2-28.5-6/2,0,0],4)+xyz_to_trans([6,20,0]/2,attach_bottom);
            hdmi_crn_trans = vec_to_array(-[pcb_dim.x/2-28.5-6-11-15/2,0,0],4)+xyz_to_trans([15,20,0]/2,attach_bottom);
            usbmicro_crn_trans = vec_to_array(-[pcb_dim.x/2-28.5-6-11-15-10.2-7.5/2,0,0],4)+xyz_to_trans([7.5,20,0]/2,attach_bottom);

            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,audio_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,hdmi_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usbmicro_crn_trans);
        }
    }
}