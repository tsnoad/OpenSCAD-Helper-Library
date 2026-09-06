/**
 * MH-FMD buzzer PCB module
 */

mhfmd_buzzer_pcb_dim = [13,33.3,1.6];
mhfmd_buzzer_pcb_crn_r = 0;
mhfmd_buzzer_pin_loc = concat(
    vec_to_array([0,mhfmd_buzzer_pcb_dim.y/2-5,0],3)+pin_array_row(3),
    vec_to_array(-[0,mhfmd_buzzer_pcb_dim.y/2-7,0],2)+list_x_to_vec([-1,1]*6/2),
);
mhfmd_buzzer_screw_trans = [[0,0,0]];

mhfmd_buzzer_top_component_trans = [];
mhfmd_buzzer_top_component_z = [];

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


module castellated_module_esp32s3wroom1_placeholder() {
    pcb_dim = [18,25.5,0.8];

    castellated_module_pcb_placeholder(
        pcb_dim,
        castellated_module_pcb_pin_loc(
            pcb_dim,
            -[0,6,0]/2,    //pin center
            1.27, //pin spacing
            14, //pins_n_leftright
            12, //pins_n_bottom
        ),
        [15.8,17.6,3.5-0.8], //shield dimensions
        -[0,6,0]/2, //shield center
    );

    translate([0,pcb_dim.y/2-6-0.5,0]+[0,0,pcb_dim.z]) pcb_antenna();
}


module castellated_module_esp32wroom32d_placeholder() {
    pcb_dim = [18,25.5,0.8];
    castellated_module_pcb_placeholder(
        pcb_dim,
        castellated_module_pcb_pin_loc(
            pcb_dim,
            -[0,6.19,0]/2,    //pin center
            1.27, //pin spacing
            14, //pins_n_leftright
            10, //pins_n_bottom
        ),
        [15.8,17.6,3.1-0.8], //shield dimensions
        -[0,6.19,0]/2, //shield center
    );

    translate([0,pcb_dim.y/2-6.19-0.5,0]+[0,0,pcb_dim.z]) pcb_antenna();
}

module castellated_module_espwroom1_placeholder() {
    // castellated_module_pcb_placeholder(
    //     [18,20,0.8], //PCB dimensions
    //     -[0,6,0]/2,    //pin center
    //     1.27, //pin spacing
    //     9, //pins_n_leftright
    //     0, //pins_n_bottom
    //     0, //pins_n_top
    //     [15.64,12.25,2.8-0.8], //shield dimensions
    //     -[0,6,0]/2, //shield center
    // );
}


module castellated_module_e22_placeholder() {
    pcb_dim = [14,20,0.8];

    pin_loc = concat(
        castellated_module_pcb_pin_loc(
            pcb_dim,
            [0,pcb_dim.y/2-2-(8-1)/2*1.27,0],
            1.27,
            8,
        ),
        castellated_module_pcb_pin_loc(
            pcb_dim,
            [0,-pcb_dim.y/2+1+1*1.27,0],
            1.27,
            3,
        ),
    );

    castellated_module_pcb_placeholder(
        pcb_dim,
        pin_loc,
        pcb_dim-[2,2,0]*2+[0,0,2.2], //shield dimensions
    );
}

module castellated_module_e28_placeholder() {
    pcb_dim = [15,24,0.8];
    castellated_module_pcb_placeholder(
        pcb_dim,
        castellated_module_pcb_pin_loc(
            pcb_dim,
            [0,pcb_dim.y/2-2.69-3*1.27,0],    //pin center
            1.27, //pin spacing
            7, //pins_n_leftright
        ),
        pcb_dim-[2*2,2*2+6.2,0]+[0,0,2.05], //shield dimensions
        [0,6.2,0]/2, //shield center
    );
}

module castellated_module_neom6_placeholder() {
    pcb_dim = [16,12.2,0.82];
    pin_spacing = 1.1;

    pin_loc = concat(
        castellated_module_pcb_pin_loc(
            pcb_dim,
            -[pcb_dim.x/2-1-(5-1)/2*pin_spacing,0,0],
            pin_spacing,
            0,
            5,
            5,
        ),
        castellated_module_pcb_pin_loc(
            pcb_dim,
            [pcb_dim.x/2-1-(7-1)/2*pin_spacing,0,0],
            pin_spacing,
            0,
            7,
            7,
        ),
    );

    castellated_module_pcb_placeholder(
        pcb_dim,
        pin_loc,
        pcb_dim-[1,1,0]*2+[0,0,2.4-pcb_dim.z], //shield dimensions
    );
}

function castellated_module_pcb_pin_loc(
    pcb_dim = [18,25.5,0.8],
    pin_center = [0,0,0],
    pin_spacing = 1.27,
    pins_n_leftright = 14,
    pins_n_bottom = 0,
    pins_n_top = 0,
) = let(
    pins_leftright_i = (pins_n_leftright > 0 ? [for(i=[0:pins_n_leftright-1]) -(pins_n_leftright-1)/2+i] : []),
    pins_bottom_i = (pins_n_bottom > 0 ? [for(i=[0:pins_n_bottom-1]) -(pins_n_bottom-1)/2+i] : []),
    pins_top_i = (pins_n_top > 0 ? [for(i=[0:pins_n_top-1]) -(pins_n_top-1)/2+i] : []),
    pin_loc = concat(
        [for(y=[for(i=pins_leftright_i) i*pin_spacing]) for(x=[-1,1]*pcb_dim.x/2) pin_center*ident_xyz(0,1,0)+[x,y,0]],
        [let(y=-pcb_dim.y/2) for(x=[for(i=pins_bottom_i) i*pin_spacing]) pin_center*ident_xyz(1,0,0)+[x,y,0]],
        [let(y=pcb_dim.y/2) for(x=[for(i=pins_top_i) i*pin_spacing]) pin_center*ident_xyz(1,0,0)+[x,y,0]],
    ),
) pin_loc;

module castellated_module_pcb_placeholder(
    pcb_dim = [18,25.5,0.8],
    pin_loc = [],
    shield_dim = [15.8,17.6,3.5-0.8],
    shield_center = [0,0,0],
) {
    material_pcb_black() difference() {
        cylinder_bev(0.1,pcb_dim.z,0,0,xyz_to_trans(pcb_dim/2)-outset_to_trans(0.1));
        for(it=pin_loc) cylinder_bev_co_through(0.6/2+0.05,pcb_dim.z,0.01,0.01,0,[it]);
    }

    material_gold() translate([0,0,-0.05]) intersection() {
        difference() {
            for(it=pin_loc) cylinder_bev(0.1,pcb_dim.z+2*0.05,0.05,0.05,vec_to_array(it,4)+xyz_to_trans([1,1,0]*0.9/2)-outset_to_trans(0.1));
            for(it=pin_loc) cylinder_bev_co_through(0.6/2,pcb_dim.z+2*0.05,0.05,0.05,0,[it]);
        }
        cylinder_bev(0.1+0.05,pcb_dim.z+2*0.05,0.05,0.05,xyz_to_trans(pcb_dim/2)-outset_to_trans(0.1));
    }

    shield_crn_trans = vec_to_array(shield_center,4)+xyz_to_trans(shield_dim/2);

    material_stainless_steel() translate([0,0,pcb_dim.z]) cylinder_bev_stud(0.1,-pcb_dim.z+shield_dim.z,0.1,0.1,shield_crn_trans-outset_to_trans(0.1));

    // material_stainless_steel() translate([0,0,pcb_dim.z]) difference() {
    //     union() {
    //         cylinder_bev_stud(0.1,shield_hgt,0.1,0.1,shield_crn_trans-outset_to_trans(0.1)-outset_xxyy_to_trans(0,15.8-10.75,0,0));
    //         cylinder_bev_stud(0.1,shield_hgt,0.1,0.1,shield_crn_trans-outset_to_trans(0.1)-outset_xxyy_to_trans(0,0,0,17.6-13.1));
    //     }
    //     translate(-[0,6,0]/2-[15.8,17.6,0]/2+[10.75,13.1,0]) cylinder_bev_co_through(0.2,shield_hgt,0.1,0.1,0);
    // }

    // translate(-[0,6,0]/2+[15.8,17.6,0]/2-[3,2.46,0]+[0,0,pcb_dim.z]) rotate([0,0,90]) ipex_placeholder();

    // translate([0,pcb_dim.y/2-6-0.5,0]+[0,0,pcb_dim.z]) pcb_antenna();
}

module pcb_antenna_elem_horiz(x,len,wid=0.5) {
    translate([0,4.9,0]+[x,0]) cylinder_bev(0.1,0.1,0,0.1,xyz_to_trans([len,wid,0]/2,attach_topright)-outset_to_trans(0.1));
}

module pcb_antenna_elem_horiz_lower(x,len,wid=0.5) {
    translate([0,4.9-2.64,0]+[x,0,0]) cylinder_bev(0.1,0.1,0,0.1,xyz_to_trans([len,wid,0]/2,attach_topright)-outset_to_trans(0.1)+outset_xxyy_to_trans(0.5,0.5,0,0));
}

module pcb_antenna_elem_vertical(x,len,wid=0.5) {
    translate([0,4.9,0]+[x,0,0]) cylinder_bev(0.1,0.1,0,0.1,xyz_to_trans([wid,len,0]/2,attach_bottomright)-outset_to_trans(0.1)+outset_xxyy_to_trans(0,0,0,0.5));
}

module pcb_antenna() {
    mirror([1,0,0]) translate(-[5+2+2.7+2+2.7,0,0]/2) material_gold() {
        //from: https://www.ti.com/lit/an/swra117d/swra117d.pdf?ts=1692861722785

        pcb_antenna_elem_vertical(0,4.9+0.5+1,0.9);
        pcb_antenna_elem_vertical(0.9+1.4,4.9+0.5+1);
        pcb_antenna_elem_horiz(0,5);

        pcb_antenna_elem_vertical(5-0.5,2.64);
        pcb_antenna_elem_horiz_lower(5,2);
        pcb_antenna_elem_vertical(5+2,2.64);
        pcb_antenna_elem_horiz(5+2,2.7);

        pcb_antenna_elem_vertical(5+2+2.7-0.5,2.64);
        pcb_antenna_elem_horiz_lower(5+2+2.7,2);
        pcb_antenna_elem_vertical(5+2+2.7+2,2.64);
        pcb_antenna_elem_horiz(5+2+2.7+2,2.7);

        pcb_antenna_elem_vertical(5+2+2.7+2+2.7-0.5,3.94);
    }
}