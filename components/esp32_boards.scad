/*
 * NodeMCU Devkit V2
 */
nodemcu_v1_pcb_dim = [25.9,48,1.6];
nodemcu_v1_pcb_crn_r = 2;
nodemcu_v1_pin_loc = pin_array_dil(30,9*2.54,attach_center)*ident_xyz(1,-1,0);
nodemcu_v1_screw_trans = xyz_to_trans([21,43.5,0]/2);

nodemcu_v1_led_loc = [
    (nodemcu_v1_pcb_dim/2-[8.9,17.9,0])*ident_xyz(1,1,0), //blue led
];
nodemcu_v1_boot_loc = [(nodemcu_v1_pcb_dim/2-[7,3.6,0])*ident_xyz(-1,1,0)];
nodemcu_v1_reset_loc = [(nodemcu_v1_pcb_dim/2-[7,3.6,0])*ident_xyz(1,1,0)];

nodemcu_v1_top_component_trans = let(pcb_dim=nodemcu_v1_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(5-1.5,5-1.5,-0.3,24), //esp8266 antenna/pcb
    pcb_crn_trans-outset_xxyy_to_trans(6.5,6.5,7.8,25.6), //esp8266 module
    pcb_crn_trans-outset_xxyy_to_trans(4-1,4-1,5,6), //misc components
    pcb_crn_trans-outset_xxyy_to_trans(5,5,pcb_dim.y-5.8,0.5), //buttons
    pcb_crn_trans-outset_xxyy_to_trans(9.2-2,9.2-2,43-1,-1.2), //usb port
];
nodemcu_v1_top_component_z = [
    0.8,
    3,
    2.0,
    2,
    3.2,
];

module nodemcu_v1_placeholder() {
    pcb_dim = nodemcu_v1_pcb_dim;
    pcb_crn_r = nodemcu_v1_pcb_crn_r;
    pin_loc = nodemcu_v1_pin_loc;
    screw_trans = nodemcu_v1_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    usbmicro_placeholder(pcb_dim);

    for(it=nodemcu_v1_led_loc) translate(it) led1005_placeholder();
    for(it=concat(nodemcu_v1_boot_loc,nodemcu_v1_reset_loc)) translate(it) rotate([0,0,90]) tactileswitch4x3_placeholder();

    espmodule_pcb_dim = [18,23.5,0.8];

    translate(pcb_dim/2*ident_xyz(0,-1,0)+espmodule_pcb_dim/2*ident_xyz(0,1,0)) rotate([0,0,180]) {
        castellated_module_pcb_placeholder(
            espmodule_pcb_dim,
            castellated_module_pcb_pin_loc(
                espmodule_pcb_dim,
                -[0,6,0]/2,    //pin center
                1.27, //pin spacing
                9, //pins_n_leftright
            ),
            [15.8,15.8,3.2-0.8], //shield dimensions
            -[0,6,0]/2, //shield center
        );

        translate([0,espmodule_pcb_dim.y/2-6-0.5,0]+[0,0,espmodule_pcb_dim.z]) pcb_antenna();
    }
}

/*
 * ESP32-S3 Dev Kit
 */
esp32s3_devkit_pcb_dim = [28.2,56.8,1.6];
esp32s3_devkit_antenna_outset = 6;
esp32s3_devkit_module_dim = esp32s3_devkit_pcb_dim+[0,esp32s3_devkit_antenna_outset,0];
esp32s3_devkit_pcb_crn_r = 0;
esp32s3_devkit_pin_loc = pin_array_dil(2*22,10*2.54,attach_center);
esp32s3_devkit_screw_trans = [];
esp32s3_devkit_usbc_x = [-1,1]*10.8/2;

esp32s3_devkit_neopixel_loc = [esp32s3_devkit_pcb_dim/2*ident_xyz(1,1,0)-[8.5,17.5,0]];
esp32s3_devkit_boot_loc = [esp32s3_devkit_pcb_dim/2*ident_xyz(-1,1,0)-[-8.5,27.3,0]];
esp32s3_devkit_reset_loc = [esp32s3_devkit_pcb_dim/2*ident_xyz(-1,1,0)-[-8.5,32.3,0]];

esp32s3_devkit_top_component_trans = [
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(5.6,5.6,-esp32s3_devkit_antenna_outset,36.9), //esp32s3 module
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(4.2-1,4.2-1,0,36.2), //esp32s3 module leads
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(4.7-1.5,4.3-1.5,23.2,8.7-1.5), //misc components
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(5.4,17.2,23.1,25), //buttons
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(16.5,5,36.9,15), //led
    xyz_to_trans(esp32s3_devkit_pcb_dim/2)-outset_xxyy_to_trans(4-1,4-1,50,-1.4), //usb ports
];
esp32s3_devkit_top_component_z = [
    3.0,
    1,
    1.6,
    2.2,
    1.6,
    3.2,
];

module esp32s3_devkit_placeholder() {
    pcb_dim = esp32s3_devkit_pcb_dim;
    pcb_crn_r = esp32s3_devkit_pcb_crn_r;
    pin_loc = esp32s3_devkit_pin_loc;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    for(x=esp32s3_devkit_usbc_x) translate([x,0,0]) usbc_placeholder(pcb_dim);

    for(it=esp32s3_devkit_neopixel_loc) translate(it) led5050_placeholder(4);

    for(it=concat(esp32s3_devkit_boot_loc,esp32s3_devkit_reset_loc)) translate(it) tactileswitch4x3_placeholder();

    translate(pcb_dim/2*ident_xyz(0,-1,0)+castellated_module_esp32s3wroom1_pcb_dim/2*ident_xyz(0,1,0)+[0,-esp32s3_devkit_antenna_outset,0]) rotate([0,0,180]) castellated_module_esp32s3wroom1_placeholder();
}


/*
 * ESP32-S3 DevkitC-1 ALTERNATE PATTERN
 * This is a commonly available veriant of the ESP32-S3-DevkitC-1. It is distinct from the official Espressif version in a number of ways including pin layout. A primary distinguising feature is the 2.5mm mounting holes at each corner 
 */
esp32s3_devkitc_1_alt_pcb_dim = [28,59.4,1.6];
esp32s3_devkitc_1_alt_antenna_outset = 5;
esp32s3_devkitc_1_alt_module_dim = [28,59.4,1.6]+[0,esp32s3_devkitc_1_alt_antenna_outset,0];
esp32s3_devkitc_1_alt_pcb_crn_r = 0.5;
esp32s3_devkitc_1_alt_pin_loc = vec_to_array(-[0,5,0]/2,2*21)*0+pin_array_dil(2*21,10*2.54,attach_center);
esp32s3_devkitc_1_alt_screw_trans = [];
esp32s3_devkitc_1_alt_usbc_x = [-1,1]*10.8/2;

esp32s3_devkitc_1_alt_top_component_trans = let(crn_trans=xyz_to_trans(esp32s3_devkitc_1_alt_pcb_dim/2)) [
    crn_trans-outset_xxyy_to_trans(3,3,-esp32s3_devkitc_1_alt_antenna_outset,38), //esp32s3 module
    crn_trans-outset_xxyy_to_trans(3,3,0,0), //misc components
    crn_trans-outset_xxyy_to_trans(7.5,7.5,28.6,27.3), //buttons
    crn_trans-outset_xxyy_to_trans(10.7,10.7,22.8,29.1), //led
    crn_trans-outset_xxyy_to_trans(4,4,51.6,0), //usb ports
];
esp32s3_devkitc_1_alt_top_component_z = [
    3.4,
    2.8,
    10,
    10,
    3.2,
];

module esp32s3_devkitc_1_alt_placeholder() {
    pcb_dim = esp32s3_devkitc_1_alt_pcb_dim;
    pcb_crn_r = esp32s3_devkitc_1_alt_pcb_crn_r;
    pin_loc = esp32s3_devkitc_1_alt_pin_loc;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    for(x=esp32s3_devkitc_1_alt_usbc_x) translate([x,0,0]) usbc_placeholder(pcb_dim);

    // for(it=esp32s3_devkit_neopixel_loc) translate(it) led5050_placeholder(4);

    // for(it=concat(esp32s3_devkit_boot_loc,esp32s3_devkit_reset_loc)) translate(it) tactileswitch4x3_placeholder();

    // translate(pcb_dim/2*ident_xyz(0,-1,0)+castellated_module_esp32s3wroom1_pcb_dim/2*ident_xyz(0,1,0)+[0,-esp32s3_devkit_antenna_outset,0]) rotate([0,0,180]) castellated_module_esp32s3wroom1_placeholder();
}


/*
 * ESP32-S3 Mini Nano
 * labelled esp32-s3_MINI_nano
 */
esp32s3_mini_nano_pcb_dim = [22.4,32.4,1.2];
esp32s3_mini_nano_pcb_crn_r = 0;
esp32s3_mini_nano_pin_loc = vec_to_array((esp32s3_mini_nano_pcb_dim/2-[0,1.5,0])*ident_xyz(0,1,0),4*11)+concat(
        pin_array_dil(2*11,8*2.54,pin_array_attach_bottom),
        pin_array_dil(2*11,6*2.54,pin_array_attach_bottom),
    );
esp32s3_mini_nano_screw_trans = [];

esp32s3_mini_nano_led_loc = [
    (esp32s3_mini_nano_pcb_dim/2-[5.4,6.9,0])*ident_xyz(-1,1,0), //red led
];
esp32s3_mini_nano_neopixel_loc = [(esp32s3_mini_nano_pcb_dim/2-[9.7,19.25,0])*ident_xyz(-1,-1,0)];
esp32s3_mini_nano_boot_loc = [(esp32s3_mini_nano_pcb_dim/2-[9,9.4,0])*ident_xyz(-1,1,0)];
esp32s3_mini_nano_reset_loc = [(esp32s3_mini_nano_pcb_dim/2-[8.3,9.4,0])*ident_xyz(1,1,0)];

esp32s3_mini_nano_top_component_trans = let(crn_trans=xyz_to_trans(esp32s3_mini_nano_pcb_dim/2)) [
    // crn_trans-outset_xxyy_to_trans(3,3,-esp32s3_devkitc_1_alt_antenna_outset,38), //esp32s3 module
    // crn_trans-outset_xxyy_to_trans(3,3,0,0), //misc components
    // crn_trans-outset_xxyy_to_trans(7.5,7.5,28.6,27.3), //buttons
    // crn_trans-outset_xxyy_to_trans(10.7,10.7,22.8,29.1), //led
    // crn_trans-outset_xxyy_to_trans(4,4,51.6,0), //usb ports
];
esp32s3_mini_nano_top_component_z = [
    // 3.4,
    // 2.8,
    // 10,
    // 10,
    // 3.2,
];

module esp32s3_mini_nano_placeholder() {
    pcb_dim = esp32s3_mini_nano_pcb_dim;
    pcb_crn_r = esp32s3_mini_nano_pcb_crn_r;
    pin_loc = esp32s3_mini_nano_pin_loc;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    usbc_placeholder(pcb_dim);

    for(it=concat(esp32s3_mini_nano_boot_loc,esp32s3_mini_nano_reset_loc)) translate(it) tactileswitch4x3_placeholder();
    for(it=esp32s3_mini_nano_neopixel_loc) translate(it) rotate([0,0,90]) led3535_placeholder(4);
    for(it=esp32s3_mini_nano_led_loc) translate(it) rotate([0,0,90]) led1005_placeholder();

    translate((pcb_dim/2-[9.7,12.2,0])*ident_xyz(1,-1,0)) qfn_package_placeholder(56,7);
    translate((pcb_dim/2-[5.2,1.9,0])*ident_xyz(-1,-1,0)) rotate([0,0,0]) ipex_placeholder();
}


/*
 * ESP32-C3 Supermini MCU
 */
esp32c3_supermini_pcb_dim = [17.8,22.7,1.0];
esp32c3_supermini_pcb_crn_r = 0;
esp32c3_supermini_crn_r = esp32c3_supermini_pcb_crn_r; //backwards compatability
esp32c3_supermini_screw_loc = [];
esp32c3_supermini_pin_loc = concat(
    [for(ixm=[-1,1])for(ip=[0:8-1])-[ixm*(7-1),8-1,0]/2*2.54+[0,(3.3-1.6)/2,0]+[0,ip,0]*2.54],
);

esp32c3_supermini_led_loc = [
    (esp32c3_supermini_pcb_dim/2-[3,5.5,0])*ident_xyz(-1,1,0), //red power led
    (esp32c3_supermini_pcb_dim/2-[4.5,11.5,0])*ident_xyz(1,1,0), //blue status led GPIO1
];
esp32c3_supermini_boot_loc = [esp32c3_supermini_pcb_dim/2*ident_xyz(0,1,0)-[5.4/2,8.9,0]];
esp32c3_supermini_reset_loc = [esp32c3_supermini_pcb_dim/2*ident_xyz(0,1,0)-[-5.4/2,8.9,0]];

esp32c3_supermini_top_component_trans = let(crn_trans=xyz_to_trans(esp32c3_supermini_pcb_dim/2)) [
    crn_trans-outset_xxyy_to_trans(2.2,2.2,3.6,0.6), //misc components
    crn_trans-outset_xxyy_to_trans(5.3,5.3,0.4,19.6), //antenna?
    crn_trans-outset_xxyy_to_trans(3.5-1,3.5-1,12.4,7.2), //buttons
    crn_trans-outset_xxyy_to_trans(3.7-1,3.7-1,15.5-2,0), //usb port
];
esp32c3_supermini_top_component_z = [
    1.0,
    1.0,
    2.8,
    3.2,
];

module esp32c3_supermini_placeholder() {
    pcb_dim = esp32c3_supermini_pcb_dim;
    pcb_crn_r = esp32c3_supermini_pcb_crn_r;
    pin_loc = esp32c3_supermini_pin_loc;
    castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],concat(pin_loc,castellated_pin_loc));
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_castellated_placeholder(pcb_dim,it,ident_xyz(sign(it.x)));

    for(it=concat(esp32c3_supermini_boot_loc,esp32c3_supermini_reset_loc)) translate(it) tactileswitch4x3_placeholder();
    for(it=esp32c3_supermini_led_loc) translate(it) rotate([0,0,90]) led1005_placeholder();

    translate(pcb_dim/2*ident_xyz(1,-1,0)+[-8.4,8.4,0]) rotate([0,0,45]) qfn_package_placeholder(32);
}

/*
 * ESP32-C3 Supermini Plus MCU
 */
esp32c3_superminiplus_pcb_dim = [17.8,22.7,1.0];
esp32c3_superminiplus_pcb_crn_r = 0;
esp32c3_superminiplus_crn_r = esp32c3_superminiplus_pcb_crn_r; //backwards compatability
esp32c3_superminiplus_screw_loc = [];
esp32c3_superminiplus_pin_loc = concat(
    [for(ixm=[-1,1])for(ip=[0:8-1])-[ixm*(7-1),8-1,0]/2*2.54+[0,(3.3-1.6)/2,0]+[0,ip,0]*2.54],
);

esp32c3_superminiplus_led_loc = concat(
    esp32c3_supermini_led_loc,
);
esp32c3_superminiplus_boot_loc = [esp32c3_superminiplus_pcb_dim/2*ident_xyz(0,1,0)-[-6.4/2,8.4,0]];
esp32c3_superminiplus_reset_loc = [esp32c3_superminiplus_pcb_dim/2*ident_xyz(0,1,0)-[6.4/2,8.4,0]];
    
esp32c3_superminiplus_top_component_trans = let(crn_trans=xyz_to_trans(esp32c3_superminiplus_pcb_dim/2)) [
    crn_trans-outset_xxyy_to_trans(2.2,2.2,3.6,0.6), //misc components
    crn_trans-outset_xxyy_to_trans(3.7-1,7.4-1,0.4,19.6), //antenna (C3)
    crn_trans-outset_xxyy_to_trans(11.7,0.8,-4-clr_pcb,18.5), //ipex connector and cable
    crn_trans-outset_xxyy_to_trans(3.5-1,3.5-1,12.4,7.2), //buttons
    crn_trans-outset_xxyy_to_trans(3.7-1,3.7-1,15.5-2,0), //usb port
];
esp32c3_superminiplus_top_component_z = [
    1.0,
    1.0,
    2.4,
    2.8,
    3.2,
];

module esp32c3_superminiplus_placeholder() {
    pcb_dim = esp32c3_superminiplus_pcb_dim;
    pcb_crn_r = esp32c3_superminiplus_pcb_crn_r;
    pin_loc = esp32c3_superminiplus_pin_loc;
    castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_red() pcb_placeholder(pcb_dim,pcb_crn_r,[],concat(pin_loc,castellated_pin_loc));
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_castellated_placeholder(pcb_dim,it,ident_xyz(sign(it.x)));

    for(it=concat(esp32c3_superminiplus_boot_loc,esp32c3_superminiplus_reset_loc)) translate(it) tactileswitch4x3_placeholder();

    translate(pcb_dim/2*ident_xyz(1,-1,0)+[-9,9,0]) rotate([0,0,45]) qfn_package_placeholder(32);
}



/*
 * ESP32-S3 Supermini MCU
 */
esp32s3_supermini_pcb_dim = [17.8,23.5,1.0];
esp32s3_supermini_pcb_crn_r = 0;
esp32s3_supermini_crn_r = esp32s3_supermini_pcb_crn_r; //backwards compatability
esp32s3_supermini_screw_loc = [];
esp32s3_supermini_pin_loc = concat(
    vec_to_array(-[0,5,0]/2,2*9)*0+pin_array_dil(2*9,6*2.54,attach_center),
);

esp32s3_supermini_led_loc = [
    (esp32s3_supermini_pcb_dim/2-[2.9,1.6,0])*ident_xyz(-1,1,0), //red power led
    (esp32s3_supermini_pcb_dim/2-[2.9,1.6,0])*ident_xyz(1,1,0), //blue status led GPIO1
];
esp32s3_supermini_boot_loc = [(esp32s3_supermini_pcb_dim/2-[4.7,8.5,0])*ident_xyz(1,1,0)];
esp32s3_supermini_reset_loc = [(esp32s3_supermini_pcb_dim/2-[4.7,8.5,0])*ident_xyz(-1,1,0)];
    
esp32s3_supermini_top_component_trans = [
    xyz_to_trans(esp32s3_supermini_pcb_dim/2)-outset_xxyy_to_trans(2.2,2.2,3.2,0.6), //misc components
    xyz_to_trans(esp32s3_supermini_pcb_dim/2)-outset_xxyy_to_trans(3.2,7.7,0.4,20.8), //antenna?
    xyz_to_trans(esp32s3_supermini_pcb_dim/2)-outset_xxyy_to_trans(2.4,2.4,13.7,7.1), //buttons
    xyz_to_trans(esp32s3_supermini_pcb_dim/2)-outset_xxyy_to_trans(13.6,2.4,4.6,16.7), //neopixel
    vec_to_array(esp32s3_supermini_pcb_dim/2*ident_xyz(1,1,0)-[2.9,1.6,0],4)+xyz_to_trans([1,1,0]*0.5), //pwr led
    vec_to_array(esp32s3_supermini_pcb_dim/2*ident_xyz(-1,1,0)-[-2.9,1.6,0],4)+xyz_to_trans([1,1,0]*0.5), //bat led
    xyz_to_trans(esp32s3_supermini_pcb_dim/2)-outset_xxyy_to_trans(3.7-1,3.7-1,16.8-2,0), //usb port
];
esp32s3_supermini_top_component_z = [
    1.0,
    1.0,
    10,
    10,
    10,
    10,
    3.2,
];

module esp32s3_supermini_placeholder() {
    pcb_dim = esp32s3_supermini_pcb_dim;
    pcb_crn_r = esp32s3_supermini_pcb_crn_r;
    pin_loc = esp32s3_supermini_pin_loc;
    castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],concat(pin_loc,castellated_pin_loc));
    usbc_placeholder(pcb_dim);

    for(it=pin_loc) pcb_hole_castellated_placeholder(pcb_dim,it,ident_xyz(sign(it.x)));

    for(it=concat(esp32s3_supermini_boot_loc,esp32s3_supermini_reset_loc)) translate(it) tactileswitch4x3_placeholder();
    for(it=esp32s3_supermini_led_loc) translate(it) rotate([0,0,90]) led1005_placeholder();

    translate((pcb_dim/2-[0,8.3,0])*ident_xyz(0,-1,0)) rotate([0,0,45]) qfn_package_placeholder(56,7);
}


/*
 * ESP32 DevKitC V4 (Wroom32)
 */
esp32_devkitc_v4_pcb_dim = [27.9,48.5,1.6];
esp32_devkitc_v4_pcb_crn_r = 0;
esp32_devkitc_v4_antenna_outset = 5.8;
esp32_devkitc_v4_screw_loc = [];
esp32_devkitc_v4_pin_loc = pin_array_dil(2*19,10*2.54);

esp32_devkitc_v4_led_loc = [
    (esp32_devkitc_v4_pcb_dim/2-[6.4,13.4,0])*ident_xyz(1,1,0), //blue led
];
esp32_devkitc_v4_boot_loc = [(esp32_devkitc_v4_pcb_dim/2-[6.2,4,0])*ident_xyz(-1,1,0)];
esp32_devkitc_v4_reset_loc = [(esp32_devkitc_v4_pcb_dim/2-[6.2,4,0])*ident_xyz(1,1,0)];

esp32_devkitc_v4_top_component_trans = [
    xyz_to_trans(esp32_devkitc_v4_pcb_dim/2)-outset_xxyy_to_trans(4.6,4.6,-esp32_devkitc_v4_antenna_outset,28.5), //esp32 module
    xyz_to_trans(esp32_devkitc_v4_pcb_dim/2)-outset_xxyy_to_trans(4.4-2,4.4-2,0,0), //misc components
    xyz_to_trans(esp32_devkitc_v4_pcb_dim/2)-outset_xxyy_to_trans(4.5,4.5,39.3,0.9), //buttons
    xyz_to_trans(esp32_devkitc_v4_pcb_dim/2)-outset_xxyy_to_trans(8,8,42,0), //usb ports
];
esp32_devkitc_v4_top_component_z = [
    3.4,
    1.6,
    2,
    3.2,
];

module esp32_devkitc_v4_placeholder() {
    pcb_dim = esp32_devkitc_v4_pcb_dim;
    pcb_crn_r = esp32_devkitc_v4_pcb_crn_r;
    pin_loc = esp32_devkitc_v4_pin_loc;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,[],pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
    usbmicro_placeholder(pcb_dim);

    for(it=esp32_devkitc_v4_led_loc) translate(it) rotate([0,0,90]) led1608_placeholder();
    for(it=concat(esp32_devkitc_v4_boot_loc,esp32_devkitc_v4_reset_loc)) translate(it) rotate([0,0,90]) tactileswitch4x3_placeholder();

    translate(pcb_dim/2*ident_xyz(0,-1,0)+castellated_module_esp32wroom32d_pcb_dim/2*ident_xyz(0,1,0)+[0,-esp32_devkitc_v4_antenna_outset,0]) rotate([0,0,180]) castellated_module_esp32wroom32d_placeholder();
}


/**
 * Adafruit QtPy Pico
 */

qtpy_pico_pcb_dim = [0.7*25.4,0.815*25.4,1.6]; //why inches, adafruit?
qtpy_pico_crn_r = 2;
qtpy_pico_pin_loc = pin_array_dil(2*7,6*2.54);

qtpy_pico_boot_loc = [(qtpy_pico_pcb_dim/2-[6.1,9.8,0])*ident_xyz(-1,1,0)];
qtpy_pico_reset_loc = [(qtpy_pico_pcb_dim/2-[6.1,9.8+3.8,0])*ident_xyz(-1,1,0)];


module qtpy_pico_placeholder() {
    pcb_dim = qtpy_pico_pcb_dim;
    pcb_crn_r = qtpy_pico_crn_r;
    pin_loc = qtpy_pico_pin_loc;
    castellated_pin_loc = [for(i=[0:len(pin_loc)-1]) let(it=pin_loc[i]) it*ident_xyz(0,1,0)+[sign(it.x),0,0]*pcb_dim.x/2];

    material_pcb_purple() pcb_placeholder(pcb_dim,pcb_crn_r,[],concat(pin_loc,castellated_pin_loc));
    for(it=pin_loc) pcb_hole_castellated_placeholder(pcb_dim,it,ident_xyz(sign(it.x)));

    usbc_placeholder(pcb_dim);

    for(it=concat(qtpy_pico_boot_loc,qtpy_pico_reset_loc)) translate(it) tactileswitch4x3_placeholder();
    // for(it=esp32s3_supermini_led_loc) translate(it) rotate([0,0,90]) led1005_placeholder();

    translate((pcb_dim/2-[6.2,7,0])*ident_xyz(1,-1,0)+[0,0,-pcb_dim.z]) rotate([0,180,0]) qfn_package_placeholder(56,7);

}