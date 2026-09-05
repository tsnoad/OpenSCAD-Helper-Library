// include <../common_params_and_modules.scad>;
// include <../component_shared_modules.scad>;

// include <../materials.scad>;

// $fn = 36;

nema17_stepper_screw_trans = xyz_to_trans([1,1,0]*31/2);

// nema17_stepper_placeholder();

module nema17_stepper_placeholder(stepper_len=34) {
    material_stainless_steel() translate([0,0,-stepper_len]) {
        let(hgt=9.5) intersection() {
            cylinder_bev(54/2,hgt,0.5,0.5,$fn=$fn*4);
            cylinder_bev(2,hgt,0.5,0.1,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(2));
        }
        cylinder_bev(1,3,0.5,0.2,xyz_to_trans([14,42/2+4,0]/2,attach_top)-outset_to_trans(1));
    }
    material_stainless_steel_black_oxide() translate([0,0,-stepper_len+9.5]) {
        let(hgt=-7.5+stepper_len-9.5) intersection() {
            cylinder_bev(50.5/2,hgt,0.1,0.1,$fn=$fn*4);
            cylinder_bev(2,hgt,0.1,0.1,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(2));
        }
    }
    material_stainless_steel() difference() {
        union() {
            translate([0,0,-7.5]) let(hgt=7.5) intersection() {
                cylinder_bev(54/2,hgt,0.5,0.5,$fn=$fn*4);
                cylinder_bev(2,hgt,0.1,0.5,xyz_to_trans([1,1,0]*42/2)-outset_to_trans(2));
            }
            cylinder_bev_stud(22/2,2,0.2,0.4);
        }
        for(it=nema17_stepper_screw_trans) cylinder_bev_co_blind_downwards(1.5,6,0,0.5,0,[it]);
        translate([0,0,2]) cylinder_bev_co_blind_downwards(8.8/2,2+1,0.2,0.2);
        translate([0,0,-1]) cylinder_bev_co_blind_downwards(5/2,1,0,0.2);
    }

    shaft_r = 5/2;
    shaft_len = 20;

    material_stainless_steel() translate([0,0,-1-1]) intersection() {
        cylinder_bev(shaft_r,1+1+shaft_len,0,0.2);
        union() {
            cylinder_bev(shaft_r,1+1+shaft_len-15,0,0.1);
            translate([0,0,1+1+shaft_len-15-0.1]) cylinder_bev_stud(1,0.1+15,0.1+0.1,0.2,xyz_to_trans([1,1,0]*shaft_r)-outset_to_trans(1)+outset_xxyy_to_trans(10,10,-(shaft_r*2-4.5),0));
        }
    }
}


// nema14_stepper_screw_trans = xyz_to_trans([1,1,0]*26/2);

/**
 * BD6736 motor driver module
 */
bd6736_motor_driver_pcb_dim = [19.3,13.6,1.4];
bd6736_motor_driver_pcb_crn_r = 0;
bd6736_motor_driver_pin_loc = concat(
    vec_to_array(bd6736_motor_driver_pcb_dim/2*ident_xyz(1,0,0)-[2,0,0],4)+pin_array_row(4,gravity_center)*rotation_matrix(90),
    vec_to_array(bd6736_motor_driver_pcb_dim/2*ident_xyz(-1,0,0)+[2,0,0],3)+pin_array_row(3,gravity_center)*rotation_matrix(90),
);
bd6736_motor_driver_screw_trans = [];
bd6736_motor_driver_top_component_trans = let(pcb_dim=bd6736_motor_driver_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(3,4.8-1,2,1), //misc components
];
bd6736_motor_driver_top_component_z = [
    1.2,
];