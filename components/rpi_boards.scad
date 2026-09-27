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

    material_pcb_green() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    //sd card
    material_nickel() let(i=0,component_crn_trans=rpi_4b_btm_component_trans[i],component_z=rpi_4b_btm_component_z[i]) translate([0,0,-pcb_dim.z-component_z]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2));

    //rj45, usb2, usb, usb-c, hdmi jacks, heatsinks
    material_nickel() for(i=[0,1,2,3,4,5,6,7,8]) let(component_crn_trans=rpi_4b_top_component_trans[i],component_z=rpi_4b_top_component_z[i]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2)+outset_xxyy_to_trans(0,(i<=2?-8:0),0,0));

    //ribbon connectors, 3.5mm jack
    material_plastic_black() for(i=[9,10,11]) let(component_crn_trans=rpi_4b_top_component_trans[i],component_z=rpi_4b_top_component_z[i]) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2));
}



/**
 * Raspberry Pi 3b
 */

rpi_3b_pcb_dim = rpi_4b_pcb_dim;
rpi_3b_pcb_crn_r = rpi_4b_pcb_crn_r;
rpi_3b_pin_loc = list_partial(rpi_4b_pin_loc,0,40-1);
rpi_3b_screw_trans = rpi_4b_screw_trans;

rpi_3b_btm_component_trans = [
    rpi_4b_btm_component_trans[0], //sd card
    xyz_to_trans(rpi_3b_pcb_dim/2)-outset_xxyy_to_trans(74.5,5.7,3,38), //plastic locating pin on rj45 jack
];
rpi_3b_btm_component_z = [
    rpi_4b_btm_component_z[0],
    rpi_3b_pcb_dim.z+2.4,
];

module rpi3_wall_co(pcb_dim,wall_dist=clr_pcb,wall_thk=4,wall_inset=4-w6) {
    translate([pcb_dim.x/2+wall_dist,0,0]) rotate([0,0,-90]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) {
            rj45_crn_trans = xyz_to_trans([pcb_dim.y,0,0]/2)+outset_xxyy_to_trans(-38.0,-2.5,13.6,0);
            usb1_crn_trans = xyz_to_trans([pcb_dim.y,0,0]/2)+outset_xxyy_to_trans(-19.3,-21.2,16.3,-(1.9-pcb_dim.z));
            usb2_crn_trans = xyz_to_trans([pcb_dim.y,0,0]/2)+outset_xxyy_to_trans(-1.4,-39.3,16.3,-(1.9-pcb_dim.z));

            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,rj45_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usb1_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usb2_crn_trans);
        }
    }
}

module rpi3_side_wall_co(pcb_dim,wall_dist=clr_pcb,wall_thk=4,wall_inset=4-w6) {
    translate(-[0,pcb_dim.y/2+wall_dist,0]) rotate([0,0,180]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) {
            hdmi_crn_trans = let(crn_tmp=xyz_to_trans([pcb_dim.x,0,0]/2)+outset_xxyy_to_trans(-45.7,-24.3,6.3,-(2.3-pcb_dim.z)),crn_bev=1.2) concat(crn_tmp-outset_xxyy_to_trans(1,1,0,0)*crn_bev,crn_tmp-outset_xxyy_to_trans(0,0,0,1)*crn_bev);
            usbmicro_crn_trans = let(crn_tmp=xyz_to_trans([pcb_dim.x,0,0]/2)+outset_xxyy_to_trans(-70.7,-6.4,3.0,1.2-pcb_dim.z),crn_bev=0.8) concat(crn_tmp-outset_xxyy_to_trans(1,1,0,0)*crn_bev,crn_tmp-outset_xxyy_to_trans(0,0,0,1)*crn_bev);

            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,hdmi_crn_trans);
            cylinder_oh_bev_co_through(0,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,usbmicro_crn_trans);

            translate(-[pcb_dim.x/2-28.5-6/2,6/2,0]) cylinder_oh_bev_co_through(6/2,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component);
        }
    }
}