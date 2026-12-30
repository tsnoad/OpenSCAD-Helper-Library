cc1101_pcb_dim = [15,28.2,1.6];
cc1101_pcb_crn_r = 0;
cc1101_screw_trans = vec_to_array(cc1101_pcb_dim/2*ident_xyz(0,-1,0)+[0,20,0],2)+list_x_to_vec([-1,1]*9.5/2);
cc1101_pin_loc = vec_to_array([0,-cc1101_pcb_dim.y/2,0]+[0,1.75+2.54/2,0],2*4)+pin_array(4,2);

cc1101_top_component_trans = [
    xyz_to_trans(cc1101_pcb_dim/2)-outset_xxyy_to_trans(3.5,3.5,cc1101_pcb_dim.y-4,0),
    xyz_to_trans(cc1101_pcb_dim/2)-outset_xxyy_to_trans(3.5,3.5,23.1,0),
    xyz_to_trans(cc1101_pcb_dim/2)-outset_xxyy_to_trans(3.5,3.5,23.1-15,0),
    xyz_to_trans(cc1101_pcb_dim/2)-outset_xxyy_to_trans(1.1,0.8,6,11.9),
];
cc1101_top_component_z = [
    3.6,
    1,
    0.4,
    1,
];

cc1101_btm_component_trans = [
    xyz_to_trans(cc1101_pcb_dim/2)-outset_xxyy_to_trans(3.5,3.5,cc1101_pcb_dim.y-5,-1.6-2),
];
cc1101_btm_component_z = [
    cc1101_pcb_dim.z+1.2,
];

cc1101_sma_z_offset = 3.9-6.5/2;

module cc1101_placeholder() {
    pcb_dim = cc1101_pcb_dim;
    pcb_crn_r = cc1101_pcb_crn_r;
    pin_loc = cc1101_pin_loc;
    screw_trans = cc1101_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    translate((pcb_dim/2-[6.6,18,0])*ident_xyz(-1,1,0)) qfn_package_placeholder(20,4);

    translate([0,pcb_dim.y/2,cc1101_sma_z_offset]) rotate([-90,0,0]) {
        material_brass() translate(-[6.5,6.5,0]/2) cube([6.5,6.5,1.5]);

        translate([0,0,1.5]) sma_connector_barrel_placeholder(-1.5+9.5,-1.5+2.7) children();
    }
}


nrf24l01_pcb_dim = [15.3,40.8,1.2];
nrf24l01_pcb_crn_r = 0;
nrf24l01_screw_trans = [];
nrf24l01_pin_loc = vec_to_array([0,-nrf24l01_pcb_dim.y/2,0]+[0,2+2.54/2,0],2*4)+pin_array(4,2);

nrf24l01_top_component_trans = [
    xyz_to_trans(nrf24l01_pcb_dim/2)-outset_xxyy_to_trans(3.5,3.5,33.5-2,0),
    xyz_to_trans(nrf24l01_pcb_dim/2)-outset_xxyy_to_trans(0.4,1.7,6.2,14.3),
    xyz_to_trans(nrf24l01_pcb_dim/2)-outset_xxyy_to_trans(4.4,7.7,15,0),
];
nrf24l01_top_component_z = [
    9.5,
    1,
    1,
];

nrf24l01_sma_z_offset = 4+5.3/2;


module nrf24l01_placeholder() {
    pcb_dim = nrf24l01_pcb_dim;
    pcb_crn_r = nrf24l01_pcb_crn_r;
    pin_loc = nrf24l01_pin_loc;
    screw_trans = nrf24l01_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    translate([0,pcb_dim.y/2-6/2-1.2,0]) {
        material_brass() intersection() {
            translate(-[6,6,0]/2) cube([6,6,9.5]);
            rotate_extrude() polygon([
                [0,9.5],
                [6/2,9.5],
                [6/2+5,9.5-5*tan(22.5)],
                [6/2+5,9.5-6+5*tan(22.5)],
                [6/2,9.5-6],
                [6/2,9.5-7],
                [6/2+5,9.5-7-5*tan(22.5)],
                [6/2+5,0],
                [0,0],
            ]);
        }


        translate([0,6/2,nrf24l01_sma_z_offset]) rotate([-90,0,0]) {
            sma_connector_barrel_placeholder(8.5,3.3) children();
        }
    }
}

lr30_pcb_dim = [15.7,31.6,1.6];
lr30_pcb_crn_r = 0;
lr30_screw_trans = [];
lr30_pin_loc = vec_to_array([0,-lr30_pcb_dim.y/2,0]+[0,1.75+2.54/2,0],2*6)+pin_array(6,2);
lr30_sma_connector_x = (7.3-1.8)/2;
lr30_top_component_trans = [
    xyz_to_trans(lr30_pcb_dim/2)-outset_xxyy_to_trans(7.3-0.5,1.8-0.5,lr30_pcb_dim.y-6,0), //sma connector
    xyz_to_trans(lr30_pcb_dim/2)-outset_xxyy_to_trans(7.3,1.8,27-2,0), //sma connector lugs
    xyz_to_trans(lr30_pcb_dim/2)-outset_xxyy_to_trans(0,0,5.9,5.6), //lora module
];
lr30_top_component_z = [
    3.6,
    1.4,
    2.4,
];


module lr30_placeholder() {
    component_placeholder(lr30_pcb_dim,lr30_pcb_crn_r,lr30_screw_trans,[],[],[],false);
    for(it=lr30_pin_loc) translate(it+[0,0,-lr30_pcb_dim.z]) pin_header_placeholder_downwards();
}

/**
 * PN532 RFID module
 */

pn532_pcb_dim = [40.5,43,1.6];
pn532_pcb_crn_r = 2;
pn532_screw_trans = list_x_to_vec([-1,1]*pn532_pcb_dim.x/2-[-1,1]*7.6)+list_y_to_vec([-1,1]*pn532_pcb_dim.y/2-[-1,1]*7.6);
pn532_pin_loc = concat(
    vec_to_array(pn532_pcb_dim/2*ident_xyz(0,1,0)+[0,-6.75,0],4)+pin_array_row(4),
    vec_to_array(pn532_pcb_dim/2*ident_xyz(1,0,0)+[-6.75,-(15.4-10.1)/2,0],8)+pin_array_row(8)*rotation_matrix(90),
);

pn532_top_component_trans = [
    xyz_to_trans(pn532_pcb_dim/2)-outset_xxyy_to_trans(13,11.2,3.8,12.9), //misc components
    xyz_to_trans(pn532_pcb_dim/2)-outset_xxyy_to_trans(8.6,26.1,26.8,6.9), //dip switch
];
pn532_top_component_z = [
    1.2,
    2.6,
];

module pn532_placeholder() {
    pcb_dim = pn532_pcb_dim;
    pcb_crn_r = pn532_pcb_crn_r;
    pin_loc = pn532_pin_loc;
    screw_trans = pn532_screw_trans;

    material_pcb_red() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}


gy_gps6m_v2_pcb_dim = [35.8,26.5,1.2];
gy_gps6m_v2_pcb_crn_r = 0;
gy_gps6m_v2_screw_trans = vec_to_array([0,0.9,0],4)+xyz_to_trans([30.4,20.6,0]/2);
gy_gps6m_v2_pin_loc = vec_to_array(gy_gps6m_v2_pcb_dim/2*ident_xyz(1,0,0)-[1.75,0,0],4)+pin_array_row(4,attach_center)*rotation_matrix(90);

module gy_gps6m_v2_placeholder() {
    pcb_dim = gy_gps6m_v2_pcb_dim;
    pcb_crn_r = gy_gps6m_v2_pcb_crn_r;
    pin_loc = gy_gps6m_v2_pin_loc;
    screw_trans = gy_gps6m_v2_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    translate((pcb_dim/2-[8.6,1.5,0])*ident_xyz(-1,1,0)) led1608_placeholder();
    translate((pcb_dim/2-[3.2,7.8,0])*ident_xyz(-1,-1,0)) rotate([0,0,-90]) ipex_placeholder();

    neom6n_pcb_dim = [12.2,16,0.8];

    translate((pcb_dim/2-[16.1,12.6,0])*ident_xyz(-1,-1,0)) rotate([0,0,180]) {
        castellated_module_pcb_placeholder(
            neom6n_pcb_dim,
            castellated_module_pcb_pin_loc(
                neom6n_pcb_dim,
                -[0,0,0]/2,    //pin center
                1.1, //pin spacing
                14, //pins_n_leftright
            ),
            neom6n_pcb_dim*ident_xyz(1,1,0)-[1,1,0]*1+[0,0,2.4], //shield dimensions
        );
    }
}

gy_gps_v3_pcb_dim = [35.8,25.8,1.2];
gy_gps_v3_pcb_crn_r = 0;
gy_gps_v3_screw_trans = xyz_to_trans([30.6,20.6,0]/2);
gy_gps_v3_pin_loc = vec_to_array(gy_gps_v3_pcb_dim/2*ident_xyz(1,0,0)-[1.75,0,0],4)+pin_array_row(4,attach_center)*rotation_matrix(90);
gy_gps_v3_top_component_trans = [];
gy_gps_v3_top_component_z = [];

/**
 * ATGM336H GNSS Module
 */
atgm336h_pcb_dim = [15.9,13.4,1.6];
atgm336h_pcb_crn_r = 0;
atgm336h_pin_loc = vec_to_array((atgm336h_pcb_dim/2-[1.5,0,0])*ident_xyz(-1,0,0),5)+pin_array_column(5);
atgm336h_screw_trans = [];
atgm336h_top_component_trans = let(pcb_dim=atgm336h_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(4.1-1,0.8,1.2,1.2), //gnss submodule
];
atgm336h_top_component_z = [
    2.2,
];

module atgm336h_placeholder() {
    pcb_dim = atgm336h_pcb_dim;
    pcb_crn_r = atgm336h_pcb_crn_r;
    pin_loc = atgm336h_pin_loc;
    screw_trans = atgm336h_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * Seeed Studio Xaio Halow Module
 */

wio_wm6108_pcb_dim = [42.2,25,1.6];
wio_wm6108_pcb_crn_r = 2;
// wio_wm6108_screw_trans = xyz_to_trans(wio_wm6108_pcb_dim/2-[1,1,0]*2)-outset_xxyy_to_trans(1,0,0,0)*(23-2); //2.5mm screws aren't useful to us
wio_wm6108_screw_trans = [];
wio_wm6108_pin_loc = concat(
    [for(iy=[-3,3]) for(ix=[0:7-1]) + [-wio_wm6108_pcb_dim[0]/2+2.9210,0,0] + [ix,iy,0]*2.54],
    [for(iy=[-1,1]) for(ix=[0:7-1]) + [-wio_wm6108_pcb_dim[0]/2+2.9210,0,0] + [ix,0,0]*2.54 + [0,iy,0]*22.3576/2],
);
wio_wm6108_top_component_trans = [
    xyz_to_trans(wio_wm6108_pcb_dim/2)-outset_xxyy_to_trans(21.2,0.8,2.9,2.9), //passive components
    xyz_to_trans(wio_wm6108_pcb_dim/2)-outset_xxyy_to_trans(24,5,5.6,5.6), //module
    xyz_to_trans(wio_wm6108_pcb_dim/2)-outset_xxyy_to_trans(32-5,0,9.4-5,11.6-5), //ipex
];
wio_wm6108_top_component_z = [
    1,
    2,
    10,
];


/**
 * G-Nice RF SA818S Walkie-Talkie module
 */

sa818_pcb_dim = [35.9,19,1.0];
sa818_pcb_crn_r = 0;
sa818_screw_trans = [];
sa818_pin_loc = [];

sa818_top_component_trans = [
    xyz_to_trans(sa818_pcb_dim/2)-outset_xxyy_to_trans(0.6,0.6,0.5,0.5), //rf shield
];
sa818_top_component_z = [
    2.0,
];


/**
 * QCC3008 bluetooth audio module
 */

qcc3008_pcb_dim = [30,36,1.4];
qcc3008_pcb_crn_r = 0.5;

qcc3008_pin_loc = concat(
    vec_to_array(qcc3008_pcb_dim/2*ident_xyz(0,1,0)+[0,-1,0],12)+pin_array_row(12),
    vec_to_array(qcc3008_pcb_dim/2*ident_xyz(0,1,0)+[0,-1-2.54,0],12)+pin_array_row(12),
);

qcc3008_screw_trans = vec_to_array([0,-36/2+(1.5+1),0],2)+list_x_to_vec([-1,1]*25/2);

module qcc3008_placeholder() {
    pcb_dim = qcc3008_pcb_dim;
    pcb_crn_r = qcc3008_pcb_crn_r;
    pin_loc = qcc3008_pin_loc;
    screw_trans = qcc3008_screw_trans;

    material_pcb_green() difference() {
        pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
        translate(-[16,0,10]/2-[0,20-7+pcb_dim.y/2,0]) cube([16,20,10]);
    }

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    for(it=[
        (pcb_dim/2-[4.3,19.2,0])*ident_xyz(1,1,0),
        (pcb_dim/2-[4.3,20.4,0])*ident_xyz(1,1,0),
    ]) translate(it) led1608_placeholder();

    let(submodule_pcb_dim=[13,28.5,0.8]) translate([0,-pcb_dim.y/2+submodule_pcb_dim.y/2]) rotate([0,0,180]) {
        castellated_module_pcb_placeholder(
            submodule_pcb_dim,
            castellated_module_pcb_pin_loc(
                submodule_pcb_dim,
                -[0,6,0]/2,    //pin center
                1.27, //pin spacing
                16, //pins_n_leftright
                8, //pins_n_bottom

            ),
            [0,0,0], //shield dimensions
            [0,0,0], //shield center
            "pcb_blue",
        );
        translate((submodule_pcb_dim/2-[0,16.6,0])*ident_xyz(0,1,2)) rotate([0,0,45]) qfn_package_placeholder(56,8);
    }
}