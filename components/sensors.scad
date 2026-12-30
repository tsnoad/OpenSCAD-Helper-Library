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

module ir_module_placeholder() {
    pcb_dim = ir_module_pcb_dim;
    pcb_crn_r = ir_module_pcb_crn_r;
    pin_loc = ir_module_pin_loc;
    screw_trans = ir_module_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * AHT10 temperature/humidity sensor module
 */
aht10_pcb_dim = [10.7,15.2,1.6];
aht10_pcb_crn_r = 0;
aht10_screw_trans = [(aht10_pcb_dim/2-[2.5,4.25,0])*ident_xyz(1,1,0)];
aht10_pin_loc = vec_to_array((aht10_pcb_dim/2-[0,1.5,0])*ident_xyz(0,-1,0),4)+pin_array_row(4);
aht10_top_component_trans = [
    xyz_to_trans(aht10_pcb_dim/2)-outset_xxyy_to_trans(1,0.6,2.6,0.9),
];
aht10_top_component_z = [
    1.6,
];

module aht10_placeholder() {
    pcb_dim = aht10_pcb_dim;
    pcb_crn_r = aht10_pcb_crn_r;
    pin_loc = aht10_pin_loc;
    screw_trans = aht10_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * ENS160+AHT21 environmental sensor
 */
ens160aht2x_pcb_dim = [24,19.2,1.6];
ens160aht2x_pcb_crn_r = 0;
ens160aht2x_pin_loc = vec_to_array((ens160aht2x_pcb_dim/2-[0,1.5,0])*ident_xyz(0,-1,0),8)+pin_array_row(8);
ens160aht2x_screw_trans = [(ens160aht2x_pcb_dim/2-[2.5,2.75,0])*ident_xyz(-1,1,0)];
ens160aht2x_top_component_trans = [
    xyz_to_trans(ens160aht2x_pcb_dim/2)-outset_xxyy_to_trans(0.5,3.2,3.8,3),
];
ens160aht2x_top_component_z = [
    1.3,
];

module ens160aht2x_placeholder() {
    pcb_dim = ens160aht2x_pcb_dim;
    pcb_crn_r = ens160aht2x_pcb_crn_r;
    pin_loc = ens160aht2x_pin_loc;
    screw_trans = ens160aht2x_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

}

/**
 * CJMCU-2317 MCP23017 I2C io expander module
 */

cjmcu_2617_pcb_dim = [23.7,26.4,1.6];
cjmcu_2617_pcb_crn_r = 0;
cjmcu_2617_pin_loc = concat(
    vec_to_array(cjmcu_2617_pcb_dim/2*ident_xyz(-1,0,0)+[1.75,0,0],10)+pin_array_row(10)*rotation_matrix(90),
    vec_to_array(cjmcu_2617_pcb_dim/2*ident_xyz(1,0,0)-[1.75,0,0],10)+pin_array_row(10)*rotation_matrix(90),
    vec_to_array(cjmcu_2617_pcb_dim/2*ident_xyz(1,0,0)-[1.75+2.54,0,0],10)+pin_array_row(10)*rotation_matrix(90),
);
cjmcu_2617_screw_trans = [];
cjmcu_2617_top_component_trans = [
    xyz_to_trans(cjmcu_2617_pcb_dim/2)-outset_xxyy_to_trans(4.2,9.1,8.8,8.8), //ic
    xyz_to_trans(cjmcu_2617_pcb_dim/2)-outset_xxyy_to_trans(4.4,15.2,21.2,2.8), //misc components
    xyz_to_trans(cjmcu_2617_pcb_dim/2)-outset_xxyy_to_trans(4.6,15.9,3.5,19.5), //misc components
];
cjmcu_2617_top_component_z = [
    2,
    0.8,
    0.8,
];

module cjmcu_2617_placeholder() {
    pcb_dim = cjmcu_2617_pcb_dim;
    pcb_crn_r = cjmcu_2617_pcb_crn_r;
    pin_loc = cjmcu_2617_pin_loc;
    screw_trans = cjmcu_2617_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    // material_pcb_black() component_placeholder(cjmcu_2617_pcb_dim,cjmcu_2617_pcb_crn_r,cjmcu_2617_screw_trans,[],[],[],false);

    // for(it=cjmcu_2617_pin_loc) translate(it+[0,0,-cjmcu_2617_pcb_dim.z]) pin_header_placeholder_downwards();

    // material_plastic_black() for(i=[0:len(cjmcu_2617_top_component_trans)-1]) let(component_crn_trans=cjmcu_2617_top_component_trans[i],component_z=cjmcu_2617_top_component_z[i]) echo(i,cjmcu_2617_top_component_trans,component_crn_trans) cylinder_bev(0.2,component_z,0,0,component_crn_trans-outset_to_trans(0.2));
}

/**
 * PCF8575 I2C IO port expander module
 */

pcf8575_pcb_dim = [21.4,32.4,1.6];
pcf8575_pcb_crn_r = 0;
pcf8575_pin_loc = concat(
    vec_to_array((pcf8575_pcb_dim/2-[0,1.75,0])*ident_xyz(0,1,0),5)+pin_array_row(5),
    vec_to_array((pcf8575_pcb_dim/2-[0,1.75,0])*ident_xyz(0,-1,0),2*10)+pin_array_dil(2*10,7*2.54,pin_array_attach_top),
);
pcf8575_screw_trans = [];
pcf8575_top_component_trans = let(pcb_dim=pcf8575_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(5.8,5.8,3.7,5.6), //misc components;
];
pcf8575_top_component_z = [
    2,
];

module pcf8575_placeholder() {
    pcb_dim = pcf8575_pcb_dim;
    pcb_crn_r = pcf8575_pcb_crn_r;
    pin_loc = pcf8575_pin_loc;
    screw_trans = pcf8575_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * MAX6675 Thermocouple breakout with screw terminals
 */
max6675_pcb_dim = [16,32.2,1.2];
max6675_pcb_crn_r = 0;
max6675_pin_loc = concat(
    vec_to_array(max6675_pcb_dim/2*ident_xyz(0,1,0)-[0,2,0],5)+pin_array_row(5),
    vec_to_array(max6675_pcb_dim/2*ident_xyz(0,-1,0)-[0,-2.5,0],2)+list_x_to_vec([-1,1]*3*2.54/2),
);
max6675_screw_trans = [[0,0.7,0]];

max6675_top_component_trans = let(pcb_dim=max6675_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(2,1,21,4.7-1), //ic and misc passive
    pcb_crn_trans-outset_xxyy_to_trans(0,0,0,20), //terminal block
];
max6675_top_component_z = [
    1.6,
    20,
];

module max6675_placeholder() {
    pcb_dim = max6675_pcb_dim;
    pcb_crn_r = max6675_pcb_crn_r;
    pin_loc = max6675_pin_loc;
    screw_trans = max6675_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    //kf7 barrier terminal
    translate(-[0,max6675_pcb_dim.y/2-2.5,0]) let(terminal_dim=[7.62*2,12.1,12.5-5.7]) {
        material_plastic_green() translate(-terminal_dim/2*ident_xyz_xy+[0,3.7,0]) {
            cube(terminal_dim);
            for(ix=[0,1,2]/2*(terminal_dim.x-0.7)) translate([ix,0,0]) rotate([0,90,0]) cylinder_bev(2,0.7,0,0,xyz_to_trans([terminal_dim.z+5.7,terminal_dim.y,0]/2,attach_topleft)-outset_to_trans(2));
        }
        for(it=list_x_to_vec([-1,1]*7.62/2)) translate(it) material_nickel() {
            translate([0,0,-3]) let(pin_r=0.6/2) cylinder_bev(pin_r,3,pin_r/2,0);
            translate([0,3.7,0]+[0,0,terminal_dim.z]) {
                cylinder_bev(1,0.8,0,0,xyz_to_trans([6,7,0]/2)-outset_to_trans(1));
                translate([0,0,0.8]) cylinder_bev(5.5/2,2,0.2,0.5);
            }
        }
    }
}

/**
 * TTP223 touch sensor module
 */
ttp223_pcb_dim = [11,14.7,1.0];
ttp223_pcb_crn_r = 0;
ttp223_pin_loc = vec_to_array((ttp223_pcb_dim/2-[0,1.75,0])*ident_xyz(0,1,0)+[-0.5,0,0],3)+pin_array_row(3);
ttp223_screw_trans = [];
ttp223_center_offset = [0,-ttp223_pcb_dim.y/2+5.6,0];

ttp223_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(ttp223_pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(3.6-1,4.2-1,0.6,9.6), //ic
    pcb_crn_trans-outset_xxyy_to_trans(8.5,0.8,1,4-1), //diodes
    pcb_crn_trans-outset_xxyy_to_trans(2.6,2.6,6.6-1,6.2), //misc passives
    pcb_crn_trans-outset_xxyy_to_trans(0.8,8.8,2,4.6-1), //misc passives
];
ttp223_btm_component_z = let(pcb_dim=ttp223_pcb_dim) [
    pcb_dim.z+1.0,
    pcb_dim.z+0.6,
    pcb_dim.z+0.2,
    pcb_dim.z+0.2,
];

module ttp223_placeholder() {
    material_pcb_red() pcb_placeholder(ttp223_pcb_dim,ttp223_pcb_crn_r,[],ttp223_pin_loc);
    for(it=ttp223_pin_loc) pcb_hole_placeholder(ttp223_pcb_dim,it);

    material_plastic_white() translate([0,ttp223_pcb_dim.x/2-ttp223_pcb_dim.y/2,0]) {
        difference() {
            cylinder_bev(ttp223_pcb_dim.x/2-0.2,0.1);
            cylinder_bev_co_through(ttp223_pcb_dim.x/2-0.2-0.2,0.1,0.01,0.01);
        }
        linear_extrude(height=0.1) font_comfortaa_bold("TOUCH",ttp223_pcb_dim.x/55,"center","center");
    }
}

/**
 * TTP223 touch sensor module (vertical alignment)
 */
ttp223_vertical_pcb_dim = [11,1.0,14.7];
ttp223_vertical_pcb_crn_r = 0;
ttp223_vertical_pin_loc = [];
ttp223_vertical_screw_trans = [];

ttp223_vertical_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(ttp223_vertical_pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(1,1.2,-0.9,ttp223_vertical_pcb_dim.y/2), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(2.4,1.6,-10,ttp223_vertical_pcb_dim.y/2), //contacts
];
ttp223_vertical_btm_component_z = let(pcb_dim=ttp223_vertical_pcb_dim) [
    pcb_dim.z-1,
    3.4,
];

/**
 * INA226 Voltage/current sensor module
 */

ina226_pcb_dim = [18.9,20.8,1.4];
ina226_pcb_crn_r = 0;
ina226_pin_loc = concat(
    vec_to_array((ina226_pcb_dim/2-[1.75,0,0])*ident_xyz(-1,0,0),8)+pin_array_row(8)*rotation_matrix(90),
    vec_to_array((ina226_pcb_dim/2-[3,0,0])*ident_xyz(1,0,0),2)+list_y_to_vec([-1,1]*2.54),
);
ina226_screw_trans = vec_to_array((ina226_pcb_dim/2-[3,0,0])*ident_xyz(1,0,0),2)+list_y_to_vec([-1,1]*(ina226_pcb_dim.y/2-3));

module ina226_placeholder() {
    pcb_dim = ina226_pcb_dim;
    pcb_crn_r = ina226_pcb_crn_r;
    pin_loc = ina226_pin_loc;
    screw_trans = ina226_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * INA3221 Voltage/current sensor module
 */
ina3221_pcb_dim = [32,38.5,1.6];
ina3221_pcb_crn_r = 0;
ina3221_pin_loc = concat(
    vec_to_array((ina3221_pcb_dim/2-[1.75,17.09,0])*ident_xyz(-1,-1,0),8)+pin_array_column(8),
);
ina3221_screw_trans = [
    (ina3221_pcb_dim/2-[1.5,1,0]-[1,1,0]*3.4/2)*ident_xyz(-1,-1,0),
    (ina3221_pcb_dim/2-[8.6,1,0]-[1,1,0]*3.4/2)*ident_xyz(1,-1,0),
    (ina3221_pcb_dim/2-[8.6,1,0]-[1,1,0]*3.4/2)*ident_xyz(1,1,0),

    // ina3221_pcb_dim/2*ident_xyz(1,1,0)-[1.5,1,0]-[1,1,0]*3.4/2,
    // ina3221_pcb_dim/2*ident_xyz(1,1,0)-[19.8,1,0]-[1,1,0]*3.4/2,
    // ina3221_pcb_dim/2*ident_xyz(1,-1,0)-[19.8,-1.5,0]-[1,-1,0]*3.4/2,
];


/**
 * LD2410C presence sensor module
 */
ld2410c_pcb_dim = [22.2,15.9,1.6];
ld2410c_pcb_crn_r = 1.5;
ld2410c_pin_loc = vec_to_array(ld2410c_pcb_dim/2*ident_xyz(0,1,0)-[0,1.5,0],5)+pin_array_row(5);
ld2410c_screw_trans = [];

// ttp223_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(ttp223_pcb_dim/2)) [
//     pcb_crn_trans-outset_xxyy_to_trans(3.6-1,4.2-1,0.6,9.6), //ic
//     pcb_crn_trans-outset_xxyy_to_trans(8.5,0.8,1,4-1), //diodes
//     pcb_crn_trans-outset_xxyy_to_trans(2.6,2.6,6.6-1,6.2), //misc passives
//     pcb_crn_trans-outset_xxyy_to_trans(0.8,8.8,2,4.6-1), //misc passives
// ];
// ttp223_btm_component_z = let(pcb_dim=ttp223_pcb_dim) [
//     pcb_dim.z+1.0,
//     pcb_dim.z+0.6,
//     pcb_dim.z+0.2,
//     pcb_dim.z+0.2,
// ];

module ld2410c_placeholder() {
    pcb_dim = ld2410c_pcb_dim;
    pcb_crn_r = ld2410c_pcb_crn_r;
    pin_loc = ld2410c_pin_loc;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * LD2410C presence sensor module (vertical alignment)
 */
ld2410c_vertical_pcb_dim = [22.2,1.6,15.9];
ld2410c_vertical_pcb_crn_r = 0;
ld2410c_vertical_pin_loc = [];
ld2410c_vertical_screw_trans = [];

ld2410c_vertical_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(ld2410c_vertical_pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(0.8,1.3,ld2410c_vertical_pcb_dim.y/2,-0.8), //top components
    pcb_crn_trans-outset_xxyy_to_trans(0.9,2.4,-1.7,ld2410c_vertical_pcb_dim.y/2), //bottom components
    pcb_crn_trans-outset_xxyy_to_trans(4.4,4.4,-10,ld2410c_vertical_pcb_dim.y/2), //contacts
];
ld2410c_vertical_btm_component_z = let(pcb_dim=ld2410c_vertical_pcb_dim) [
    pcb_dim.z-0.2,
    pcb_dim.z-0.6,
    2.8,
];

/**
 * GY-BNO055 IMU Module
 */

gy_bno055_pcb_dim = [12.2,20.6,1.6];
gy_bno055_pcb_crn_r = 0;
gy_bno055_screw_trans = [];
gy_bno055_pin_loc = vec_to_array((gy_bno055_pcb_dim/2-[1.75,0,0])*ident_xyz(1,0,0),8)+pin_array_column(8,attach_center);


gy_bno055_top_component_trans = let(crn_trans=xyz_to_trans(gy_bno055_pcb_dim/2)) [
    crn_trans-outset_xxyy_to_trans(0.9,2,0,2.8), //misc components
    // crn_trans-outset_xxyy_to_trans(7.5,7.5,28.6,27.3), //buttons
    // crn_trans-outset_xxyy_to_trans(10.7,10.7,22.8,29.1), //led
    // crn_trans-outset_xxyy_to_trans(4,4,51.6,0), //usb ports
];
gy_bno055_top_component_z = [
    1.4,
    // 2.8,
    // 10,
    // 10,
    // 3.2,
];

module gy_bno055_placeholder() {
    pcb_dim = gy_bno055_pcb_dim;
    pcb_crn_r = gy_bno055_pcb_crn_r;
    pin_loc = gy_bno055_pin_loc;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}