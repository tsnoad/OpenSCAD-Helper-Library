/**
 * MH-FMD buzzer PCB module
 */

buzzer_mhfmd_pcb_dim = [13,33.3,1.6];
buzzer_mhfmd_pcb_crn_r = 0;
buzzer_mhfmd_pin_loc = concat(
    vec_to_array((buzzer_mhfmd_pcb_dim/2-[0,5,0])*ident_xyz(0,1,0),3)+pin_array_row(3),
    vec_to_array((buzzer_mhfmd_pcb_dim/2-[0,7,0])*ident_xyz(0,-1,0),2)+list_x_to_vec([-1,1]*6/2),
);
buzzer_mhfmd_alt_pin_loc = vec_to_array((buzzer_mhfmd_pcb_dim/2-[0,1.75,0])*ident_xyz(0,1,0)+[0.6,0,0],3)+pin_array_row(3); //pin location for alt version where pins are closer to board edge
buzzer_mhfmd_screw_trans = [[0,15.6-14.6,0]/2];

buzzer_mhfmd_top_component_buzzer_trans = let(pcb_crn_trans=xyz_to_trans(buzzer_mhfmd_pcb_dim/2)) [
    vec_to_array((buzzer_mhfmd_pcb_dim/2-[0,7,0])*ident_xyz(0,-1,0),$fn)+points_reg_polygon_point($fn)*11.8/2, //buzzer
];
buzzer_mhfmd_top_component_buzzer_z = [
    9.8,
];

buzzer_mhfmd_top_component_trans = let(pcb_crn_trans=xyz_to_trans(buzzer_mhfmd_pcb_dim/2)) concat(buzzer_mhfmd_top_component_buzzer_trans,[
    pcb_crn_trans-outset_xxyy_to_trans(1.8,1.8,21.3,8.3), //misc components
]);
buzzer_mhfmd_top_component_z = concat(buzzer_mhfmd_top_component_buzzer_z,[
    1,
]);

module buzzer_mhfmd_placeholder() {
    pcb_dim = buzzer_mhfmd_pcb_dim;
    pcb_crn_r = buzzer_mhfmd_pcb_crn_r;
    pin_loc = buzzer_mhfmd_pin_loc;
    screw_trans = buzzer_mhfmd_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    translate(-[0,buzzer_mhfmd_pcb_dim.y/2-7,0]) {
        for(it=list_x_to_vec([-1,1]*6/2)) translate(it) pin_header_placeholder_upwards();
        material_plastic_black() difference() {
            cylinder_bev(11.8/2,9.8,0.2,0.2);
            translate([0,0,9.8-0.5]) {
                cylinder_bev_co_through(1.25,0.5,0.1,0.2);
                translate([0,0,-2]) cylinder_bev_co_through(3,2);
            }
        }
        material_nickel() translate([0,0,0.5]) cylinder_bev(3+0.5,9.8-0.5-1);
    }
}

/**
 * DS228 pushbutton
 */

button_ds228_hole_r = 25.4*(1/2)/2;
button_ds228_hole_r_flat = 11.3/2;
button_ds228_bezel_r = 15/2;

module button_ds228_placeholder(panel_thk=4) {
    material_plastic_black() {
        difference() {
            cylinder_bev(14.6/2,2,bev_s,1);
            cylinder_bev_co_through(9/2,2,0,bev_s);
        }
        cylinder_bev(9/2,6,0,0.5);
        translate([0,0,-17]) cylinder_bev(11.7/2,17,0.5,0);
    }

    //nut
    material_plastic_black() translate([0,0,-panel_thk]) mirror([0,0,1]) {
        cylinder_bev(16.3/2,1.7,bev_s,bev_s);
        cylinder_bev(0.5,5.2,bev_s,bev_s,points_reg_polygon_flat(6)*(14/2-0.5));
    }

    //terminals
    material_nickel() reflect_x() translate([3.15-0.6/2,-1,-17]) rotate([0,90,0]) cylinder_bev(1,0.6,0,0,list_x_to_vec([0,5.7-1]));
}

/**
 * AB6 pushbutton - round
 */

button_ab6_hole_r = 15.5/2;
button_ab6_hole_r_flat = 14.8/2;
button_ab6_bezel_r = 17.8/2;

module button_ab6_placeholder(panel_thk=4,bezel_hgt=6) {
    material_plastic_black() {
        difference() {
            cylinder_bev(button_ab6_bezel_r,bezel_hgt,0.1,0.1);
            translate([0,0,bezel_hgt]) cylinder_bev_co_blind_downwards(15.2/2+0.2,2,0,0.1);
        }
        translate([0,0,-17]) cylinder_bev(11.7/2,17,0.5,0);
    }
    
    if($children > 0) {
        children();
    } else {
        material_plastic_white() button_ab6_placeholder_actuator();
    }

    mirror([0,0,1]) {
        material_plastic_black() {
            intersection() {
                cylinder_bev(button_ab6_hole_r,10.5,0,button_ab6_hole_r-button_ab6_hole_r_flat);
                cylinder_bev(button_ab6_hole_r_flat,10.5,0,0,list_x_to_vec([-1,1]*10));
            }
            cylinder_bev(button_ab6_hole_r_flat,21.8,0,0.1);
        }

        //square washer, nut
        translate([0,0,panel_thk]) {
            material_nickel() difference() {
                cylinder_bev(1,1,0,0,xyz_to_trans([1,1,0]*18.2/2)-outset_to_trans(1));
            }
            translate([0,0,1]) material_plastic_black() intersection() {
                cylinder_bev(18.3/2,9);
                union() {
                    translate(-[50,50,0]/2) cube([50,50,7]);
                    duplicate_radial_by_n(4) translate(-[7.6,0,0]/2) cube([7.6,50,9]);
                }
            }
        }

        //terminals
        material_nickel() translate([0,0,21.8]) reflect_y() {
            for(it=list_x_to_vec([-1,0,1]*5)) translate(it+[0,5.4/2+0.4/2,0]) rotate([90,0,0]) cylinder_bev(1.5,0.4,0,0,list_y_to_vec([0,8-1.6]));
            translate([0,11.4/2+0.4/2,0]) rotate([90,0,0]) cylinder_bev(1.5,0.4,0,0,list_y_to_vec([0,8-1.6]));
        }
    }
}

module button_ab6_placeholder_actuator() {
    cylinder_bev(15.2/2,9.6,0,0.2);
}

module button_ab6_placeholder_actuator_turning(bezel_hgt=8.6) rotate([0,0,135]) {
    crn_xyz = [14.7/2-5/2,0,0];
    material_plastic_black() {
        cylinder_bev(15.2/2,bezel_hgt,0,0.2);
        difference() {
            cylinder_bev(5/2,15,0,0.2,list_x_to_vec([-1,1]*crn_xyz.x));
            translate([0,0,15]+crn_xyz) cylinder_bev_co_blind_downwards(1,2,0,0.01);
        }
    }
    material_plastic_white() cylinder_bev(1+0.5,15-0.4,0,0,[crn_xyz]);
}

module button_ab6_placeholder_actuator_estop(bezel_hgt=9.6) {
    material_plastic_red() {
        cylinder_bev(15.5/2,13+1,0,0);
        translate([0,0,13]) intersection() {
            cylinder_bev(23.4/2,3+1,0,1+0.2);
            rotate_extrude() intersection() {
                let(rad=segment_wid_to_radius(23.4/2,1)) translate([0,-rad+3+1]) circle(r=rad,$fn=$fn*4);
                square([23.4/2,3+1]);
            }
        }
    }
}

/**
 * SS12F15 slide switch
 */

switch_ss12f15_flange_dim = [19.6,5.6,0.4];
switch_ss12f15_body_dim = [10.6,5.6,5.6];

module switch_ss12f15_placeholder(actuator_len=5) {
    flange_dim = [19.6,5.6,0.4];
    body_dim = [10.6,5.6,5.6];
    // body2_dim = [4.4,5.6,5.6];

    screw_trans = list_x_to_vec([-1,1]*15/2);

    translate([3.2/2,0,0]) material_plastic_black() intersection() {
        translate(-[1,1,0]/2*3) cube([1,1,0]*3+[0,0,actuator_len]);
        for(i=[-2:2]) translate([0,0,actuator_len]+[i/2.5*1.5,0,0]-[0,1,0]*10) rotate([0,135,0]) cube([2,2,2]*10);
    }

    mirror([0,0,1]) {
        material_plastic_black() difference() {
            union() {
                cylinder_bev(0.5,switch_ss12f15_flange_dim.z,0,0,xyz_to_trans(switch_ss12f15_flange_dim/2)-outset_to_trans(0.5));
                cylinder_bev(0.2,switch_ss12f15_body_dim.z,0,0,xyz_to_trans(switch_ss12f15_body_dim/2)-outset_to_trans(0.2));

            }
            for(it=screw_trans) cylinder_bev_co_through(2.2/2,0.4,0.01,0.01,0,[it]);
            cylinder_bev_co_blind_upwards(0.2,1,0.01,0,0,xyz_to_trans([3+3.2,3,0]/2));
        }

        material_nickel() rotate([90,0,0]) for(it=list_x_to_vec([-1,0,1]*3)) translate(it+[0,0,-0.46/2]) cylinder_bev(0.8,0.46,0,0,list_y_to_vec([2,7.8-0.8]));
    }

}


// module feature_side_button_ds228(part,operation,position=[0,0,0]) {
//     if(part == part_body) translate(position) rotate([0,90,0]) {
//         lip_hgt = 3;

//         if(operation == operation_union_nointersect) {
//             // cylinder_bev_stud(14.5/2+clr_close+w4,lip_hgt,lip_hgt,0);
//             translate([0,0,-1]) round_step_area(1,1+lip_hgt,14.5/2+clr_close+bev_m+w2,4,1,2,[[0,0,0]]);
//         }
//         if(operation == operation_union) {
//             translate([0,0,-4]) cylinder_bev(12.4/2+clr_close+2+(4-bev_m),4,4-bev_m,0);
//         }
//         if(operation == operation_difference) {
//             translate([0,0,-4]) intersection() {
//                 cylinder_oh_bev_co_through(12.4/2,w6,bev_s,bev_s,clr_close,[[0,0,0]],180,true);
//                 cylinder_oh_bev_co_through(11.6/2,w6,bev_s,bev_s,clr_close,list_x_to_vec([-1,1]*5),180,true);
//             }

//             translate([0,0,lip_hgt]) cylinder_oh_bev_co_blind_downwards(14.5/2,lip_hgt+(4-w6),bev_s,bev_m,clr_close,[[0,0,0]],180,true);
//         }
//         if(operation == operation_placeholder) translate(-[0,0,4-w6]) {
//             material_plastic_black() {
//                 difference() {
//                     cylinder_bev(14.6/2,2,bev_s,1);
//                     cylinder_bev_co_through(9/2,2,0,bev_s);
//                 }
//                 cylinder_bev(9/2,6,0,0.5);
//                 translate([0,0,-17]) cylinder_bev(11.7/2,17,0.5,0);
//             }

//             material_plastic_black() translate([0,0,-w6]) mirror([0,0,1]) {
//                 cylinder_bev(16.3/2,1.7,bev_s,bev_s);
//                 cylinder_bev(0.5,5.2,bev_s,bev_s,points_reg_polygon_flat(6)*(14/2-0.5));
//             }

//             material_nickel() reflect_x() translate([3.15,-1,-17-5.7]) cylinder_bev(0.3,5.7,0.1,0,list_y_to_vec([-1,1]*(2/2-0.3)));
//         }
//     }
// }


/**
 * FC-040 Silicone rubber foot/plug placeholder
 */

fc040_foot_hole_r = 3.8/2;
fc040_foot_boss_h = 2;

module fc040_foot_placeholder() {
    ball_r = 14.69;

    material_rubber_black() rotate_extrude() intersection() {
        polygon([
            [0,-1.7+6.6],
            [2/2,-1.7+6.6],
            [4.2/2,fc040_foot_boss_h+0.9],
            [4.2/2,fc040_foot_boss_h],
            [fc040_foot_hole_r,fc040_foot_boss_h],
            [fc040_foot_hole_r,0],
            [7.6/2-0.1,0],
            [7.6/2,-0.1],
            [7.6/2,-1.7+(ball_r-sqrt(pow(ball_r,2)-pow(7.6/2,2))+0.1)],
            [7.6/2-(ball_r-sqrt(pow(ball_r,2)-pow(7.6/2,2))+0.1),-1.7],
            [0,-1.7],
        ]);
        translate([0,-1.7+ball_r]) circle(r=ball_r,$fn=$fn*2);
    }
}

/**
 * 5050 LED
 */
led5050_dim = [5,5,1.5];
module led5050_placeholder(pins=6) {
    material_plastic_white() difference() {
        cylinder_bev(0.1,led5050_dim.z,0,0,xyz_to_trans(led5050_dim/2)-outset_to_trans(0.1));
        translate([0,0,led5050_dim.z]) cylinder_bev_co_blind_downwards(4/2,1,0,0.1);
    }
    material_led_emitter() cylinder_bev(4/2+0.1,led5050_dim.z-0.2);

    pin_loc = list_partial([for(y=[-1,1,0]*3.2/2) for(x=[-1,1]*led5050_dim.x/2) [x,y,0]],0,pins-1);
    for(it=pin_loc) material_nickel() {
        cylinder_bev(0.8/2,0.8,0,0,[it]);
        cylinder_bev(1/2,0.05,0,0.05,vec_to_array(it,2)+list_x_to_vec(sign(it.x)*[-0.5,0.25]));
    }
}

/**
 * 3535 LED
 */
led3535_dim = [3.45,3.55,0.95];
module led3535_placeholder(pins=6) {
    material_plastic_white() difference() {
        cylinder_bev(0.1,led3535_dim.z,0,0,xyz_to_trans(led3535_dim/2)-outset_to_trans(0.1));
        translate([0,0,led3535_dim.z]) cylinder_bev_co_blind_downwards(2.85/2,1,0,0.1);
    }
    material_led_emitter() cylinder_bev(2.85/2+0.1,led3535_dim.z-0.2);

    pin_loc = list_partial([for(y=[-1,1,0]*1.75/2) for(x=[-1,1]*led3535_dim.x/2) [x,y,0]],0,pins-1);
    for(it=pin_loc) material_nickel() {
        cylinder_bev(0.8/2,0.4,0,0,[it]);
        cylinder_bev(1/2,0.05,0,0.05,vec_to_array(it,2)+list_x_to_vec(sign(it.x)*[-0.5,0.25]));
    }
}

/**
 * SMD 1608M (0603Inch) LED
 */
led1608_dim = [1.6,0.8,0.8];
module led1608_placeholder() led_smd_variant_placeholder(led1608_dim,0.3);

/**
 * SMD 1005M (0402Inch) LED
 */
led1005_dim = [1.0,0.5,0.45];
module led1005_placeholder() led_smd_variant_placeholder(led1005_dim,0.18);

module led_smd_variant_placeholder(led_dim=led1608_dim,contact_hgt=0.3) {
    material_gold() difference() {
        translate(-led_dim/2*ident_xyz(1,1,0)) cube(led_dim*ident_xyz(1,1,0)+[0,0,contact_hgt]);
        if(led_dim.x >= 1.6) for(it=list_x_to_vec([-1,1]*led_dim.x/2)) cylinder_bev_co_through(0.125,1,0,0,0,[it+[0,0,-0.1]]);
    }
    material_plastic_white() cylinder_bev(0.05,contact_hgt+0.05,0,0,xyz_to_trans(led_dim/2-[0.125*led_dim.x,0,0]),$fn=4);
    material_led_emitter() translate([0,0,contact_hgt+0.05]) cylinder_bev(0.05,-(contact_hgt+0.05)+led_dim.z,0,0,xyz_to_trans(led_dim/2-[0.125*led_dim.x,0,0]),$fn=4);
}

/**
 * Addressable led strip - WS2812 based, 10mm wide, 60 leds per meter
 */

led_strip_ws2812_dim = [1000/60,10,0.6];
led_strip_ws2812_crn_r = 0;
led_strip_ws2812_top_component_trans = [
    xyz_to_trans([1,1,0]*5/2), //5050 led
    xyz_to_trans([5,7,0]/2), //led leads
    xyz_to_trans([1,1,0]*5/2)+outset_xxyy_to_trans(0,2.4,-1.2,-1.2), //diode? resistor?
];
led_strip_ws2812_top_component_z = [
    1.4,
    0.6,
    0.8,
];

module led_strip_ws2812_placeholder() {
    neopixel_dim = [1000/60,10,0];

    material_gold() translate(-neopixel_dim/2) cube(neopixel_dim+[0,0,0.4-0.1]);

    material_plastic_white() translate([0,0,0.4-0.1]) difference() {
        translate(-neopixel_dim/2) cube(neopixel_dim+[0,0,0.1]);
        reflect_x() for(it2=vec_to_array([neopixel_dim.x/2,0,0],3)+list_y_to_vec([-1,0,1]*5/2)) cylinder_bev_co_through(0.6,0.1,0.01,0.01,0,vec_to_array(it2,2)+list_x_to_vec([-1,1]*1.2));
    }
    
    translate([0,0,0.4]) rotate([0,0,90]) led5050_placeholder(4);
}

/**
 * 20mm Star LED module (1W/3W)
 */

module led_star_20_placeholder() {
    //star pcb
    translate([0,0,-1.2]) material_pcb_black() difference() {
        cylinder_bev(1,1.2,0,0,points_reg_polygon_flat(6)*(20/2-1));
        duplicate_radial_by_n(6) cylinder_bev_co_through(1.65,1.2,0.01,0.01,0,vec_to_array([0,19/2,0,0],3)+[[0,0,0],[sin(30),1,0],[-sin(30),1,0]]*10);
    }

    //solder pads
    material_nickel() {
        cylinder_bev(5.7/2,0.05,0,0.05);
        duplicate_radial_by_n(2) cylinder_bev(0.05,0.05,0,0.05,vec_to_array([10,5.4,0]/2,4)+xyz_to_trans([3.5,2.7,0]/2,attach_bottomright));

        for(ia=[1,2,4,5]*60) rotate([0,0,ia]) cylinder_bev(0.05,0.05,0,0.05,vec_to_array([14.4,0]/2,4)+xyz_to_trans([2.4,3.9,0]/2));
    }

    //led body
    material_plastic_black() translate([0,0,0.07]) intersection() {
        cylinder_bev(8.05/2,2.5);
        translate(-[7.26,8.05,0]/2) cube([7.26,8.05,2.5]);
    }

    //lens
    material_led_emitter() translate([0,0,2.57]) sphere(r=5.5/2);

    //leads
    material_nickel() for(ia=[0,1]*180) rotate([0,0,ia]) {
        translate([7.26/2+1,0,1.5]) rotate([0,90,0]) {
            mirror([0,0,1]) {
                if(ia == 0) wire_extrude_straight(vectors_3d_to_2d(xyz_to_trans([0.3,3.6,0]/2)),7.26/2+1);
                if(ia != 0) wire_extrude_straight(vectors_3d_to_2d(vec_to_array([0,1.2,0],4)+xyz_to_trans([0.3,1.2,0]/2)),0.5) wire_extrude_straight(vectors_3d_to_2d(xyz_to_trans([0.3,3.6,0]/2)),7.26/2+0.5);
            }

            translate([0,1.2,0]) wire_extrude_corner(vectors_3d_to_2d(xyz_to_trans([0.3,1.2,0]/2)),0.4,90) wire_extrude_straight(vectors_3d_to_2d(xyz_to_trans([0.3,1.2,0]/2)),(1.5-0.3/2-2*0.4)) wire_extrude_corner(vectors_3d_to_2d(xyz_to_trans([0.3,1.2,0]/2)),0.4,-90) wire_extrude_straight(vectors_3d_to_2d(xyz_to_trans([0.3,1.2,0]/2)),(11.9/2-(7.26/2+1)-0.3-2*0.4)) {
                wire_extrude_straight(vectors_3d_to_2d(xyz_to_trans([0.3,1.5,0]/2)),(14.5/2-11.9/2));
            }
        }
    }
}

/**
 * QFN Package placeholder
 */

module qfn_package_placeholder(pins=32,body_size=5) {
    pin_spacing = 0.5;

    qfn_dim = [1,1,0]*body_size+[0,0,0.85];

    material_plastic_black() cylinder_bev(0.1,qfn_dim.z,0,0,xyz_to_trans(qfn_dim/2)-outset_to_trans(0.1));

    material_nickel() duplicate_radial_by_n(4) for(it=vec_to_array([qfn_dim.x/2,0,0],pins/4)+list_y_to_vec([for(i=[-0.5:1/((pins/4)-1):0.5]) i*((pins/4)-1)*pin_spacing])) {
        cylinder_bev(0.05,0.2,0,0,vec_to_array(it,2)+list_y_to_vec([-1,1]*(0.25/2-0.05)));

        cylinder_bev(0.2,0.05,0,0.05,vec_to_array(it,2)+list_x_to_vec([-0.2,0]));
    }
}

/**
 * 4x3mm tactile switch
 */

tactileswitch4x3_dim = [3.9,2.9,1.5];
module tactileswitch4x3_placeholder() {
    material_plastic_black() cylinder_bev(0.2,tactileswitch4x3_dim.z-0.2,0,0,xyz_to_trans(tactileswitch4x3_dim/2)-outset_to_trans(0.2));
    material_stainless_steel() difference() {
        translate([0,0,tactileswitch4x3_dim.z-0.2]) cylinder_bev(0.2,0.2,0,0,xyz_to_trans(tactileswitch4x3_dim/2)-outset_to_trans(0.2));
        cylinder_bev_co_through(1.8/2,tactileswitch4x3_dim.z,0,0.05,0.1);
    }
    material_plastic_black() cylinder_bev(1.8/2,2,0,0.1);

    pin_loc = list_x_to_vec([-1,1]*tactileswitch4x3_dim.x/2);
    for(it=pin_loc) material_nickel() {
        cylinder_bev(0.5/2,0.4,0,0,vec_to_array(it,2)+list_y_to_vec([-1,1]*(1.3/2-0.5/2)));
    }

    //solder pads
    material_nickel() {
        reflect_x() cylinder_bev(0.05,0.05,0,0.05,vec_to_array([2,0,0],4)+xyz_to_trans([1,2,0]/2)-outset_to_trans(0.05));
    }
}

/**
 * 5-direction button module with 10x10x9mm 5dir switch
 */
button_5dir_pcb_dim = [25.2,20,1.6];
button_5dir_pcb_crn_r = 0;
button_5dir_center_offset = [-2.6/2,0,0];
button_5dir_pin_loc = vec_to_array((button_5dir_pcb_dim/2-[1.75,0,0])*ident_xyz(1,0,0),6)+pin_array_column(6);
button_5dir_screw_trans = xyz_to_trans(button_5dir_pcb_dim/2)-outset_xxyy_to_trans(3,5.8,3,3);
button_5dir_btm_component_trans = [];
button_5dir_btm_component_z = [];
button_5dir_top_component_trans = let(pcb_crn_trans=xyz_to_trans(button_5dir_pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(6.1,8.8,4.6,4.6), //switch body
    pcb_crn_trans-outset_xxyy_to_trans(3.9,6.5,5.8,5.8), //switch leads
];
button_5dir_top_component_z = let(pcb_dim=button_5dir_pcb_dim) [
    2.4,
    0.8,
];

module button_5dir_placeholder() {
    pcb_dim = button_5dir_pcb_dim;
    pcb_crn_r = button_5dir_pcb_crn_r;
    pin_loc = button_5dir_pin_loc;
    screw_trans = button_5dir_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    translate(button_5dir_center_offset) {
        material_plastic_black() cylinder_bev(0.2,2.35-0.2,0,0,xyz_to_trans([10,10,0]/2)-outset_to_trans(0.2));
        material_stainless_steel() difference() {
            union() {
                translate([0,0,2.35-0.2]) cylinder_bev(0.2,0.2,0,0,xyz_to_trans([10,10,0]/2)-outset_to_trans(0.2));
                translate([0,0,2.35-0.2]) cylinder_bev_stud(5.4/2,0.5,0.5,0);
            }
            translate([0,0,2.35-0.2]) cylinder_bev_co_through(5.4/2-0.5,0.2+0.5,0,0.01,0.1);
        }
        material_plastic_black() {
            cylinder_bev(3.75/2,5,0,0);
            cylinder_bev(0.4,6.75,0,0,xyz_to_trans([2.54,2.54,0]/2)-outset_to_trans(0.4),$fn=4);
            cylinder_bev(0.1,7.2,0,0,xyz_to_trans([1.8,1.8,0]/2)-outset_to_trans(0.1),$fn=4);
            translate([0,0,7.2]) cylinder_bev(0.4,9.2-7.2,0,0.4,xyz_to_trans([2.54,2.54,0]/2)-outset_to_trans(0.4),$fn=4);
        }

        translate([0,0,9.2]) children();
    }

    // pin_loc = list_x_to_vec([-1,1]*tactileswitch4x3_dim.x/2);
    // for(it=pin_loc) material_nickel() {
    //     cylinder_bev(0.5/2,0.4,0,0,vec_to_array(it,2)+list_y_to_vec([-1,1]*(1.3/2-0.5/2)));
    // }

    // //solder pads
    // material_nickel() {
    //     reflect_x() cylinder_bev(0.05,0.05,0,0.05,vec_to_array([2,0,0],4)+xyz_to_trans([1,2,0]/2)-outset_to_trans(0.05));
    // }
}

module button_5dir_cap_8mm_placeholder() {
    translate([0,0,-(3-1)]) difference() {
        cylinder_bev_rad(8/2,3,0,0.5);
        cylinder_bev_co_blind_upwards(5.6/2,3-1,0.01,0);
    }

    translate([0,0,-3]) {
        reflect_y() translate([-2/2,2.4/2,0]) cube([2,1,3]);
        reflect_x() {
            translate([2.45/2,-2.4/2,0]) cube([(4.5-2.45)/2,2.4,3]);
            hull() {
                translate([2.45/2,-2.4/2,0]) cube([(4.5-2.45)/2,2.4,1+0.2]);
                translate([2.15/2,-2.4/2,1]) cube([(4.5-2.15)/2,2.4,0.1]);
            }
        }
    }
}



/**
 * 4 button module
 */
button_x4_pcb_dim = [55.2,16.2,1.4];
button_x4_pcb_crn_r = 1;
button_x4_pin_loc = vec_to_array(button_x4_pcb_dim/2*ident_xyz(-1,1,0)+[15,-1.25,0],6)+pin_array_row(6);
button_x4_screw_trans = xyz_to_trans([49,10,0]/2);

button_x4_button_hgt = 9.8;
button_x4_button_r = 10/2;
button_x4_button_trans = list_x_to_vec([-1,-1/3,1/3,1]*(37.5/2));

button_x4_top_component_trans = [
    xyz_to_trans(button_x4_pcb_dim/2)-outset_xxyy_to_trans(4.8,4.8,5.4,5.4), //smd leads
    xyz_to_trans(button_x4_pcb_dim/2)-outset_xxyy_to_trans(2.2,8.8,6.6,6.6), //resistors
    xyz_to_trans(button_x4_pcb_dim/2)-outset_xxyy_to_trans(25.7,25.7,button_x4_pcb_dim.y/2,2.2), //led
];
button_x4_top_component_z = [
    1.0,
    0.4,
    0.6,
];

module button_x4_placeholder() {
    pcb_dim = button_x4_pcb_dim;
    pcb_crn_r = button_x4_pcb_crn_r;
    pin_loc = button_x4_pin_loc;
    screw_trans = button_x4_screw_trans;

    material_pcb_purple() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    for(it=button_x4_button_trans) {
        translate(it+[0,0,button_x4_button_hgt-5.4]) material_plastic_red() rotate_extrude() {
            mirror([1,0,0]) rotate([0,0,90]) round_step(5.4-0.4,5.4,10/2-0.5,24,0.5,$fn=$fn*2);
            square([10/2,5.4-0.5]);
        }
    }
}


/**
 * Belt clip for Baofeng UV-5R
 */
beltclip_uv5r_screw_trans = vec_to_array([0,0,0],2)+list_x_to_vec([-1,1]*25.4/2);

module beltclip_uv5r_placeholder() rotate([0,0,180]) {
    material_stainless_steel_black_oxide() difference() {
        cylinder_bev(2,0.8,0,0,xyz_to_trans([32,10,0]/2)-outset_to_trans(2));
        for(it=beltclip_uv5r_screw_trans) cylinder_bev_co_through(2.4/2,0.8,0.01,0.01,0,[it]);
    }

    material_nickel() translate([-20/2,3.8,4.6]) rotate([0,90,0]) cylinder_bev(2/2,20,0.1,0.1);

    translate([0,3.8,4.6]) rotate([0,0,0]) material_plastic_black() difference() {
        union() {
            translate([0,0,1]) {
                cylinder_bev(2,3.5,0.2,1,xyz_to_trans([20.5,53.2-1,0]/2,attach_top)-outset_to_trans(2));
                translate([0,53.2,0]) let(ogive_crn_r=2,ogive_chord_len_half=20.5/2-ogive_crn_r,ogive_wid=1,ogive_rad=segment_wid_to_radius(ogive_chord_len_half,ogive_wid),ogive_a=asin(ogive_chord_len_half/ogive_rad)) {
                    translate([0,-ogive_rad-ogive_crn_r,0]) cylinder_arc_intersect(ogive_rad+ogive_crn_r,0,3.5,2*ogive_a) cylinder_bev(ogive_rad+ogive_crn_r,3.5,0.2,1);
                }
            }
            rotate([-15,0,0]) translate([0,0,1]) mirror([0,1,0]) {
                cylinder_bev(2,3.5,0.2,1,xyz_to_trans([20.5,16-1,0]/2,attach_top)-outset_to_trans(2));
                translate([0,16,0]) let(ogive_crn_r=2,ogive_chord_len_half=20.5/2-ogive_crn_r,ogive_wid=1,ogive_rad=segment_wid_to_radius(ogive_chord_len_half,ogive_wid),ogive_a=asin(ogive_chord_len_half/ogive_rad)) intersection() {
                    translate([0,-ogive_rad-ogive_crn_r,0]) cylinder_arc_intersect(ogive_rad+ogive_crn_r,0,3.5,2*ogive_a) cylinder_bev(ogive_rad+ogive_crn_r,3.5,0.2,1);
                    translate(-[1,0,0]*50+[0,-16,0]) cube([2,2,2]*50);
                }
            }

            translate([-20.5/2,0,0]) rotate([0,90,0]) {
                cylinder_bev(3.4,20.5,0.2,0.2);

                intersection() {
                    translate([0,0,(20.5-14.4)/2]) cylinder_bev(3.4+2,14.4,0.2,0.2);
                    translate(-[2,1,0]*50-[3,0,0]) cube([2,2,2]*50);
                }
            }

            for(iy=[-1,1]) rotate([(iy<0?-15:0),0,0]) mirror([0,(iy<0?0:1),0]) {
                let(round_r0=1,round_r1=3.4,step_h0=3.5/2,step_h1=step_h0+1+round_r1,step_l_in=5) translate([-20.5/2,0,3.5/2+1]) rotate([0,90,0]) intersection() {
                    round_step_center_h1_child(step_h0,step_h1,step_l_in,round_r0,round_r1) round_step_3d(step_h0,step_h1,step_l_in,round_r0,round_r1,20.5,0.2,0.2);
                    translate(-[0,2,0]*50) cube([2,2,2]*50);
                }
            }
        }
        translate([-20.5/2,0,0]) rotate([0,90,0]) {
            cylinder_bev_co_through(2/2,20.5,0.2,0.2);
        }
        reflect_x() translate([-20.5/2,0,0]) rotate([0,90,0]) {
            cylinder_bev_co_blind_upwards(2/2,(20.5-14.4)/2,0.2,0.2,0,[[0,0,0],[-1,tan(15),0],[-1,-tan(15),0]]*10);
        }
    }
}



/**
 * TDA1308 Amplifier module
 */

tda1308_pcb_dim = [20.1,20.2,1.6];
tda1308_pcb_crn_r = 0;
tda1308_pin_loc = let(pcb_dim=tda1308_pcb_dim) concat(
    vec_to_array((pcb_dim/2-[4,2.75,0])*ident_xyz(-1,1,0),2)+pin_array_row(2,pin_array_attach_left), //power
    vec_to_array((pcb_dim/2-[2,6.3,0])*ident_xyz(-1,-1,0),3)+pin_array_column(3,pin_array_attach_center), //audio out
    vec_to_array((pcb_dim/2-[2.4,6.3,0])*ident_xyz(1,-1,0),3)+pin_array_column(3,pin_array_attach_center), //audio out
);
tda1308_screw_trans = [(tda1308_pcb_dim/2-[2.8,2.8,0])*ident_xyz(1,1,0)];

tda1308_top_component_trans = let(pcb_crn_trans=xyz_to_trans(tda1308_pcb_dim/2)) [];
tda1308_top_component_z = let(pcb_dim=tda1308_pcb_dim) [];
tda1308_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(tda1308_pcb_dim/2)) [];
tda1308_btm_component_z = let(pcb_dim=tda1308_pcb_dim) [];

module tda1308_placeholder() {
    pcb_dim = tda1308_pcb_dim;
    pcb_crn_r = tda1308_pcb_crn_r;
    pin_loc = tda1308_pin_loc;
    screw_trans = tda1308_screw_trans;

    material_pcb_red() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}


/**
 * WeAct I2S earphone module - PCM5100 DAC + headphone amp + 3.5mm TRR jack
 */

weact_earphone_module_pcb_dim = [18.4,25.6,1.6];
weact_earphone_module_pcb_crn_r = 0;
weact_earphone_module_pin_loc = let(pcb_dim=weact_earphone_module_pcb_dim) vec_to_array((pcb_dim/2-[0,1.75,0])*ident_xyz(0,-1,0),7)+pin_array_row(7);
weact_earphone_module_screw_trans = [(weact_earphone_module_pcb_dim/2-[3.5,3.5,0])*ident_xyz(1,1,0)];

weact_earphone_module_top_component_trans = let(pcb_crn_trans=xyz_to_trans(weact_earphone_module_pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(1.1,8.5,13.9-2,-2.5), //TRR jack
    pcb_crn_trans-outset_xxyy_to_trans(0.8,0.8,3.9-1,8.5), //misc components
];
weact_earphone_module_top_component_z = let(pcb_dim=weact_earphone_module_pcb_dim) [
    5.2,
    1.2,
];
weact_earphone_module_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(weact_earphone_module_pcb_dim/2)) [];
weact_earphone_module_btm_component_z = let(pcb_dim=weact_earphone_module_pcb_dim) [];

module weact_earphone_module_wall_co(pcb_dim,wall_dist=clr_pcb,wall_thk=4,wall_inset=4-w6) {
    // usbc_crn_trans = xy1xy2_to_trans(list_x_to_vec([-1,1]*9/2)+list_y_to_vec([0,-3.2]));

    wall_co_crn_r = 5/2;
    wall_co_crn_vertices = [[-weact_earphone_module_pcb_dim.x/2+2.8+wall_co_crn_r,-wall_co_crn_r,0]];

    //usb c cutout
    translate([0,pcb_dim.y/2+wall_dist,0]) rotate([-90,0,0]) {
        translate([0,0,-wall_dist]) cylinder_oh_bev_co_through(wall_co_crn_r,wall_thk-wall_inset,0,0,clr_component,wall_co_crn_vertices);
        
        intersection() {
            translate([0,0,-wall_dist]) cylinder_oh_bev_co_through(wall_co_crn_r,wall_thk-wall_inset+wall_dist,wall_dist+bev_m,bev_m,clr_component,wall_co_crn_vertices);
            translate(-[1,2,1]*50/2+[0,pcb_dim.z,0]) cube([50,50,50]);
        }
        
        // if(wall_inset>0) translate([0,0,wall_thk]) {
        //     if(wall_inset<=2*bev_m) cylinder_bev_co_blind_downwards(2,wall_inset,wall_inset,0,clr_loose,usbc_crn_trans+outset_to_trans(12/2-3.2/2-2));
            
        //     if(wall_inset>2*bev_m) cylinder_oh_bev_co_blind_downwards(2,wall_inset,bev_m,bev_m,clr_loose,usbc_crn_trans+outset_to_trans(12/2-3.2/2-2),0,true);
        // }
    }
}


module weact_earphone_module_placeholder() {
    pcb_dim = weact_earphone_module_pcb_dim;
    pcb_crn_r = weact_earphone_module_pcb_crn_r;
    pin_loc = weact_earphone_module_pin_loc;
    screw_trans = weact_earphone_module_screw_trans;

    material_pcb_black() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}


/**
 * TVP5150 analog video decoder
 */

tvp5150_pcb_dim = [29,37.8,1.6];
tvp5150_pcb_crn_r = 0;
tvp5150_pin_loc = let(pcb_dim=tvp5150_pcb_dim) vec_to_array((pcb_dim/2-[0,3+2.54/2,0])*ident_xyz(0,-1,0)+[-(3.8-2.8)/2,0,0],2*10)+pin_array_dil(2*10,1*2.54)*rotation_matrix(90);
tvp5150_screw_trans = [];
tvp5150_top_component_trans = let(pcb_dim=tvp5150_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(0.3,0.3,8,4.3), //misc components;
    pcb_crn_trans-outset_xxyy_to_trans(1.8,22.7,12.3,14.5), //crystal;
    pcb_crn_trans-outset_xxyy_to_trans(9,9,29.2,-6.4), //component video jack;
];
tvp5150_top_component_z = [
    1,
    3.2,
    12,
];
tvp5150_btm_component_trans = let(pcb_dim=tvp5150_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(3.6,24,14.4,16.6), //crystal leads;
];
tvp5150_btm_component_z = [
    tvp5150_pcb_dim.z+0.8,
];

module tvp5150_placeholder() {
    pcb_dim = tvp5150_pcb_dim;
    pcb_crn_r = tvp5150_pcb_crn_r;
    pin_loc = tvp5150_pin_loc;
    screw_trans = tvp5150_screw_trans;


    material_pcb_red() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}

/**
 * LD3080SA LED Controller module
 */

ld3080sa_pcb_dim = [15.3,20.1,1.0];
ld3080sa_pcb_crn_r = 0;
ld3080sa_pin_loc = let(pcb_dim=ld3080sa_pcb_dim) vec_to_array((pcb_dim/2-[0,1.75,0])*ident_xyz(0,-1,0),5)+pin_array_row(5);
ld3080sa_screw_trans = [];
ld3080sa_top_component_trans = let(pcb_dim=ld3080sa_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(6,2,4.3-1,9.7), //misc components;
    pcb_crn_trans-outset_xxyy_to_trans(1.2,9.9,11.9-1,1.0), //diode;
    pcb_crn_trans-outset_xxyy_to_trans(0.6,9.9,4.2-1,8.8), //caps;
    pcb_crn_trans-outset_xxyy_to_trans(5.8,1.2,11.8-1,0.8), //inductor;
];
ld3080sa_top_component_z = [
    1.4,
    2.0,
    1.6,
    5.0,
];

module ld3080sa_placeholder() {
    pcb_dim = ld3080sa_pcb_dim;
    pcb_crn_r = ld3080sa_pcb_crn_r;
    pin_loc = ld3080sa_pin_loc;
    screw_trans = ld3080sa_screw_trans;


    material_pcb_white() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);
    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}


/**
 * Paperclip
 */

module paperclip_placeholder() {
    wire_r = 1/2;
    wire_cs_points = vectors_3d_to_2d(points_reg_polygon_point($fn)*wire_r);

    paperclip_r1 = 7.5/2;
    paperclip_r2 = paperclip_r1-wire_r;
    paperclip_r3 = paperclip_r2-wire_r;

    paperclip_l0 = 30*0.4-paperclip_r1-paperclip_r2;
    paperclip_l1 = 30-paperclip_r1-paperclip_r2;
    paperclip_l2 = 30*0.8-paperclip_r2-paperclip_r3;

    material_nickel() wire_extrude_straight(wire_cs_points,paperclip_l0+paperclip_l1/2)
        // wire_extrude_corner(wire_cs_points,paperclip_r1,180) 
        // wire_extrude_straight(wire_cs_points,paperclip_r1*2*pi/2) 
        let(bend_len=paperclip_r1*2*pi/2,bend_a=-5,bend_r=bend_len*180/pi/abs(bend_a)) wire_extrude_corner(wire_cs_points,bend_r,bend_a) 
            wire_extrude_straight(wire_cs_points,paperclip_l1) 
                wire_extrude_corner(wire_cs_points,paperclip_r2,180) wire_extrude_straight(wire_cs_points,paperclip_l2) 
                    wire_extrude_corner(wire_cs_points,paperclip_r3,180) wire_extrude_straight(wire_cs_points,paperclip_l1/2-(paperclip_l1-paperclip_l2)+paperclip_l0);
}


/**
 * USB C Plug and cable
 */

module usbc_plug_placeholder(cable_len=50,cable_material_name="plastic_black",cable_intersection_color=false) mirror([0,0,1]) {
    material_nickel() difference() {
        cylinder_bev(1.2,6.65,0,0.2,list_x_to_vec([-1,1]*(8.25/2-1.2)));
        translate([0,0,6.65]) cylinder_bev_co_blind_downwards(1.2-0.4,6.65-1,0,0.05,0,list_x_to_vec([-1,1]*(8.25/2-1.2)));
    }
    material_plastic_black() difference() {
        cylinder_bev(1.2-0.2,6.65-0.1,0,0.1,list_x_to_vec([-1,1]*(8.25/2-1.2)));
        translate([0,0,6.65-0.1]) cylinder_bev_co_blind_downwards(0.3,6.65-2,0,0.05,0,xyz_to_trans([6.83,1.3,0]/2)-outset_to_trans(0.3));
    }

    material_gold() reflect_y() for(ix=[-5.5:5.5]) translate([ix,0,0]*0.5+[0,1.3/2,0]-[0.2,0.2,0]/2) cube([0.2,0.2,6.65-1.74]);

    mirror([0,0,1]) {
        material_by_name(cable_material_name) cylinder_bev(3,16,0.25,0.25,list_x_to_vec([-1,1]*(12/2-3)));
        material_by_name(cable_material_name) intersection() {
            cylinder_bev(3,16+6,0,0,list_x_to_vec([-1,1]*(12/2-3)));
            translate([0,0,16-0.25]) cylinder_bev_stud(3,0.25+6,0.25+0.25,0.25);
        }
        intersection() {
            material_by_name(cable_material_name) cylinder_bev(3.5/2,cable_len+(cable_intersection_color?1:0));
            if(cable_intersection_color) color(cable_intersection_color) translate(-[1,1,0]*10) cube([2,2,0]*10+[0,0,cable_len]);
        }
    }
}