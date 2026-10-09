tlora_t3s3_v1_2_pcb_dim = [64.7,27,1.2];
tlora_t3s3_v1_2_pcb_crn_r = 1;
tlora_t3s3_v1_2_pcb_crn_rad = tlora_t3s3_v1_2_pcb_crn_r; //backwards compatibility

tlora_t3s3_v1_2_pin_loc = vec_to_array([-tlora_t3s3_v1_2_pcb_dim.x/2+36-11*2.54/2,0,0],2*13)+pin_array_dil(2*13,9*2.54)*rotation_matrix(90);

tlora_t3s3_v1_2_btm_component_trans = [
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(0,26,3.9,6.9), //bluetooth antenna, mcu
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(39,5.7,-2,10), //buttons
    
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(40,1,5.5,14.1), //battery connector
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(59,-0.8,13.5,0.6)+outset_xxyy_to_trans(10,20,0,20)*0, //gpio connectors

    // vec_to_array(tlora_t3s3_v1_2_pcb_dim/2*ident_xyz(-1,-1,0)+[36,2,0],4)+xyz_to_trans([2,1,0]*2.54/2), //pin header

    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(39,11.6,10,0), //antenna connectors
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(47,11.6,19.3,-7.5)+outset_xxyy_to_trans(1.5,1.5,0,0), //SMA connector
    //xy1xy2_to_trans(list_x_to_vec([1,1]*tlora_t3s3_v1_2_pcb_dim[0]/2+[0,20])+list_y_to_vec([1,1]*(-tlora_t3s3_v1_2_pcb_dim[1]/2+6.9)+[-1,1]*11/2)),
    // let(crn_trans=xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(7.5,7.5,5,5)) concat(
        // crn_trans-outset_xxyy_to_trans(1,1,0,0)*7.5,
        // crn_trans-outset_xxyy_to_trans(0,0,0,1)*7.5,
    // ),
];
tlora_t3s3_v1_2_btm_component_z = [
    3.6,
    3.6,
    3.6,
    3.6,
    // 8,
    2,
    9.6,
    //btm_hgt-4,
    // btm_hgt,
];

tlora_t3s3_v1_2_top_component_trans = [
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(9.2,20,4,4), //lcd outer
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(14.9,25.4,6.7,4.3)+outset_to_trans(0.5), //lcd
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(22.3,33.2,2.1,4.3)+outset_to_trans(0.5), //lcd ribbon cable
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(22.3-5,33.2-5,2.1,4.3)+outset_to_trans(0.5), //lcd ribbon cable
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(43,0,0,0), //usb,sd,misc pins
    xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(tlora_t3s3_v1_2_pcb_dim[0],-1.2,3,15.2), //usb

    // vec_to_array(tlora_t3s3_v1_2_pcb_dim/2*ident_xyz(1,1,0)-[15,16.5,0],4)+xyz_to_trans([1,1,0]*2), // user button access
    // xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(39,5.7,-4,tlora_t3s3_v1_2_pcb_dim[1]), //side button access

    // xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(42.7-2,tlora_t3s3_v1_2_pcb_dim.x-42.7-2,-4,tlora_t3s3_v1_2_pcb_dim[1]), //side button access

    // vec_to_array(tlora_t3s3_v1_2_pcb_dim/2*ident_xyz(-1,-1,0)+[36,2,0],4)+xyz_to_trans([2,1,0]*2.54/2)+outset_xxyy_to_trans(0,10,0,10), //pin header
];
tlora_t3s3_v1_2_top_component_z = [
    3,
    4.6,
    4.6,
    2,
    3,
    3,
    // top_hgt,
    // top_hgt,
    // tlora_t3s3_v1_2_pcb_dim[2]+2,
];

tlora_t3s3_v1_2_screen_port_trans = xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(14.9,25.4,6.7,4.3)-outset_xxyy_to_trans(1,1,4,1);

module tlora_t3s3_v1_2(btm_hgt,top_hgt) {
    if(false) {
        component_pcb_co(tlora_t3s3_v1_2_pcb_dim,tlora_t3s3_v1_2_pcb_crn_rad);

        component_btm_component_co(tlora_t3s3_v1_2_btm_component_trans,tlora_t3s3_v1_2_btm_component_z,btm_hgt);

        component_btm_component_co([vec_to_array(tlora_t3s3_v1_2_pcb_dim/2*ident_xyz(-1,-1,0)+[36,2,0],4)+xyz_to_trans([2,1,0]*2.54/2)],[btm_hgt],btm_hgt);

        // #component_top_component_co(tlora_t3s3_v1_2_top_component_trans,tlora_t3s3_v1_2_top_component_z,top_hgt);
    }
    if(true) {
        sink_dep = max(tlora_t3s3_v1_2_top_component_z);

        component_pcb_co(tlora_t3s3_v1_2_pcb_dim+[0,0,sink_dep],tlora_t3s3_v1_2_pcb_crn_rad);

        component_co_downwards(btm_hgt,btm_hgt,xyz_to_trans(tlora_t3s3_v1_2_pcb_dim/2)-outset_xxyy_to_trans(tlora_t3s3_v1_2_pcb_dim.x-27.5,0,0)-outset_to_trans(6));

        component_btm_component_co(tlora_t3s3_v1_2_btm_component_trans,[for(i=[0:len(tlora_t3s3_v1_2_btm_component_trans)-1]) tlora_t3s3_v1_2_btm_component_z[i]+sink_dep],btm_hgt);

        component_btm_component_co(tlora_t3s3_v1_2_top_component_trans,[for(i=[0:len(tlora_t3s3_v1_2_top_component_trans)-1]) sink_dep],btm_hgt);

        // #component_btm_component_co([vec_to_array(tlora_t3s3_v1_2_pcb_dim/2*ident_xyz(-1,-1,0)+[36,2,0],4)+xyz_to_trans([2,1,0]*2.54/2)],[btm_hgt],btm_hgt);

        for(it=tlora_t3s3_v1_2_pin_loc) component_co_downwards(btm_hgt,btm_hgt,pin_dupont_header_co_crn_trans(it));

    }
}