include <../common_params_and_modules.scad>;
include <../component_shared_modules.scad>;

$fn = 36;

$vpt = [0,0,0];
$vpr = [60,0,45+180];

include <../parametric_viewport.scad>;

include <../materials.scad>;
// show_only_material = "stainless_steel";
// show_only_material = "nickel";
// show_only_material = "brass";
// show_only_material = "plastic_black";
// show_only_material = "plastic_white";
// show_only_material = "3dprint";
// list_materials = true;

include <../components/esp32_boards.scad>;
include <../components/sensors.scad>;
include <../components/power_modules.scad>;
include <../components/motors.scad>;
include <../components/castellated_modules.scad>;
include <../components/misc_components.scad>;
include <../components/rf_connectors.scad>;

include <../font_helvetica.scad>;


viewport_translate([0,0,0],-200) translate($vpt) rotate($vpr) color("white") linear_extrude(height=1) {
    hull() for(it=xyz_to_trans([1,1,0]*200/2)-outset_to_trans(5)) translate(it) circle(r=5);
}

viewport_translate([0,0,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) difference() {
    hull() for(it=xyz_to_trans([1,1,0]*300/2)-outset_to_trans(5)) translate(it) circle(r=5);
    hull() for(it=xyz_to_trans([1,1,0]*200/2)-outset_to_trans(5)) translate(it) circle(r=5);
}

viewport_translate([-1,1,0]*100+[1,-1,0]*10,200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("2",3,"left","top");

// viewport_translate([-1,1,0]*100+[30,0,0],-200+10) translate($vpt) rotate($vpr) {
//     crn_trans = xyz_to_trans([80,36,0]/2,gravity_bottomright)-outset_to_trans(5);
//     color("black") cylinder_bev(2+1,1,0,0,crn_trans);
//     color("white") cylinder_bev(2,1+1,0,0,crn_trans);
// }


viewport_translate([0,0.67,0]*60,-200+50) {
    viewport_translate([0,30,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32 S3 Devkit",1,"center","center");

    esp32s3_devkit_placeholder();
    for(it=esp32s3_devkit_pin_loc) translate(it+[0,0,-esp32s3_devkit_pcb_dim.z]) pin_header_placeholder_downwards();
}


viewport_translate([1,0.67,0]*60,-200+50) {
    viewport_translate([0,30,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("NodeMCU v1",1,"center","center");

    nodemcu_v1_placeholder();
    for(it=nodemcu_v1_pin_loc) translate(it+[0,0,-nodemcu_v1_pcb_dim.z]) pin_header_placeholder_downwards();
}

viewport_translate([-1,-0.67,0]*60,-200+50) {
    viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32 C3",1,"center","bottom");
    viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Supermini",1,"center","top");

    esp32c3_supermini_placeholder();
    for(it=esp32c3_supermini_pin_loc) translate(it+[0,0,-esp32c3_supermini_pcb_dim.z]) pin_header_placeholder_downwards();
}
viewport_translate([0,-0.67,0]*60,-200+50) {
    viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32 S3",1,"center","bottom");
    viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Supermini",1,"center","top");

    esp32s3_supermini_placeholder();
    for(it=esp32s3_supermini_pin_loc) translate(it+[0,0,-esp32s3_supermini_pcb_dim.z]) pin_header_placeholder_downwards();
}
viewport_translate([1,-0.67,0]*60,-200+50) {
    viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32 C3",1,"center","bottom");
    viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Supermini Plus",1,"center","top");

    esp32c3_superminiplus_placeholder();
    for(it=esp32c3_superminiplus_pin_loc) translate(it+[0,0,-esp32c3_superminiplus_pcb_dim.z]) pin_header_placeholder_downwards();
}


// !union() {
//     translate([0,0,0]*30) castellated_module_esp32s3wroom1_placeholder();
//     translate([1,0,0]*30) castellated_module_esp32wroom32d_placeholder();

//     translate([0,1,0]*30) castellated_module_neom6_placeholder();
//     translate([1,1,0]*30) castellated_module_e22_placeholder();
//     translate([2,1,0]*30) castellated_module_e28_placeholder();
// }

// translate([0,0,0]*40) {
//     nodemcu_v1_placeholder();
//     for(it=nodemcu_v1_pin_loc) translate(it+[0,0,-nodemcu_v1_pcb_dim.z]) pin_header_placeholder_downwards();
// }

// !translate([1,0,0]*40) {
//     esp32s3_devkit_placeholder();
//     for(it=esp32s3_devkit_pin_loc) translate(it+[0,0,-esp32s3_devkit_pcb_dim.z]) pin_header_placeholder_downwards();
// }

// translate([2,0,0]*40) {
// }

// translate([3,0,0]*40) {
// }

// translate([4,0,0]*40) {
// }