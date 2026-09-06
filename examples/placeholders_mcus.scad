include <../common_params_and_modules.scad>;
include <../component_shared_modules.scad>;

$fn = 36;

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
include <../components/misc_components.scad>;
include <../components/rf_connectors.scad>;


!union() {
    translate([0,0,0]*30) castellated_module_esp32s3wroom1_placeholder();
    translate([1,0,0]*30) castellated_module_esp32wroom32d_placeholder();

    translate([0,1,0]*30) castellated_module_neom6_placeholder();
    translate([1,1,0]*30) castellated_module_e22_placeholder();
    translate([2,1,0]*30) castellated_module_e28_placeholder();
}

translate([0,0,0]*40) {
    nodemcu_v1_placeholder();
    for(it=nodemcu_v1_pin_loc) translate(it+[0,0,-nodemcu_v1_pcb_dim.z]) pin_header_placeholder_downwards();
}

!translate([1,0,0]*40) {
    esp32s3_devkit_placeholder();
    for(it=esp32s3_devkit_pin_loc) translate(it+[0,0,-esp32s3_devkit_pcb_dim.z]) pin_header_placeholder_downwards();
}

translate([2,0,0]*40) {
    esp32c3_supermini_placeholder();
    for(it=esp32c3_supermini_pin_loc) translate(it+[0,0,-esp32c3_supermini_pcb_dim.z]) pin_header_placeholder_downwards();
}

translate([3,0,0]*40) {
    esp32c3_superminiplus_placeholder();
    for(it=esp32c3_superminiplus_pin_loc) translate(it+[0,0,-esp32c3_superminiplus_pcb_dim.z]) pin_header_placeholder_downwards();
}

translate([4,0,0]*40) {
    esp32s3_supermini_placeholder();
    for(it=esp32s3_supermini_pin_loc) translate(it+[0,0,-esp32s3_supermini_pcb_dim.z]) pin_header_placeholder_downwards();
}