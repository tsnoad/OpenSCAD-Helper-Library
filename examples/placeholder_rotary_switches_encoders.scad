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
include <../components/rotary_switches.scad>;
include <../components/rotary_encoders.scad>;
include <../components/knobs.scad>;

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
    // viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32 S3",1,"center","bottom");
    // viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Wroom 1",1,"center","top");

    rs16_rotary_switch_placeholder(-2);
}


viewport_translate([1,0.67,0]*60,-200+50) {
    // viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("ESP32",1,"center","bottom");
    // viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Wroom 32D",1,"center","top");

    rotary_encoder_keyestudio_placeholder(-2);
}

viewport_translate([-1,-0.67,0]*60,-200+50) {
    // viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Neo 6M C3",1,"center","bottom");
    // viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("GNSS",1,"center","top");

    rotary_encoder_roundpcb_placeholder(-2);
}
viewport_translate([0,-0.67,0]*60,-200+50) {
    // viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("E22",1,"center","bottom");
    // viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("Lora",1,"center","top");

    rotary_encoder_seesaw_placeholder(-2);
}
viewport_translate([1,-0.67,0]*60,-200+50) {
    // viewport_translate([0,30+2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("E28",1,"center","bottom");
    // viewport_translate([0,30-2,0],200) translate($vpt) rotate($vpr) color("black") linear_extrude(height=1) font_helvetica("2.4Ghz Lora",1,"center","top");

    knob_kn8f();
}
