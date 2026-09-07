

battery_16340_r = 16/2;
battery_16340_hgt = 34;

battery_18650_r = 18.3/2;
battery_18650_hgt = 65;

battery_21700_r = 21.44/2;
battery_21700_hgt = 70.6;


module battery_16340_placeholder() battery_placeholder(battery_16340_r,battery_16340_hgt);
module battery_18650_placeholder() battery_placeholder(battery_18650_r,battery_18650_hgt);
module battery_21700_placeholder() battery_placeholder(battery_21700_r,battery_21700_hgt);

module battery_placeholder(battery_r,battery_hgt) translate([0,0,-battery_hgt/2]) {
    if(parent_module() == "battery_16340_placeholder") {
        material_plastic_red() battery_placeholder_heatshrink(battery_r,battery_hgt);
    } else if(parent_module() == "battery_18650_placeholder") {
        material_plastic_blue() battery_placeholder_heatshrink(battery_r,battery_hgt);
    } else if(parent_module() == "battery_21700_placeholder") {
        material_plastic_blue() battery_placeholder_heatshrink(battery_r,battery_hgt);
    } else {
        material_plastic_blue() battery_placeholder_heatshrink(battery_r,battery_hgt);
    }

    material_nickel() translate([0,0,0.5]) {
        cylinder_bev(battery_r-1,battery_hgt-2*0.5,0,3);
        cylinder_bev(battery_r-1,battery_hgt-2*0.5-0.5);
    }
}

module battery_placeholder_heatshrink(battery_r,battery_hgt) difference() {
    cylinder_bev_rad(battery_r,battery_hgt,1,1);
    cylinder_bev_co_through(battery_r-2,battery_hgt,0.2,0.2);
}

battery_holder_16340_x1_dim = [43.5,18.3,0];
battery_holder_16340_x1_pin_loc = list_x_to_vec([-1,1]*37/2);
battery_holder_16340_x1_screw_trans = list_x_to_vec([-1,1]*24.2/2);

module battery_holder_16340_x1() {
    battery_dim = battery_holder_16340_x1_dim;

    material_plastic_black() difference() {
        union() {
            translate(-battery_dim/2) {
                cube(battery_dim+[0,0,6.4]);
            }
            for(ixm=[0,1]) mirror([ixm,0,0]) translate(-battery_dim/2) hull() {
                cube(battery_dim*ident_xyz(0,1,0)+[4,0,6.4]);
                translate(-[0,-battery_dim[1]+14,0]/2) cube(battery_dim*ident_xyz(0,1,0)+[4,-battery_dim[1]+14,14.3]);
            }
        }
        for(it=battery_holder_16340_x1_screw_trans) cylinder_bev_co_through(1.5,6.5,0.2,0.2,0,[it]);
    }

    material_nickel() for(it=battery_holder_16340_x1_pin_loc)translate(it+[0,0,-4.2]) cylinder_bev(0.2,4.2,0.1,0,list_y_to_vec([-1,1]*(1/2-0.2)));

    translate([-34/2,0,14.2-12.9+16/2]) rotate([0,90,0]) battery_16340_placeholder();
}

battery_holder_18650_x1_dim = [78.4,20.7,21.4];
battery_holder_18650_x1_screw_trans = list_x_to_vec([-1,1]*55.2/2);

module battery_holder_18650_x1(placeholder=false) {
    battery_dim = battery_holder_18650_x1_dim;

    color("#333333") {
        translate(-battery_dim/2*ident_xyz(1,1,0)) {
            cube(battery_dim*ident_xyz(1,1,0)+[0,0,10.8]);
        }
        reflect_x() translate(-battery_dim/2*ident_xyz(1,1,0)) {
            cube(battery_dim*ident_xyz(0,1,1)+[2,0,0]);
        }
    }
    color("#377db1") translate([-65/2,0,20.4-18/2]) rotate([0,90,0]) cylinder_bev_rad(18/2,65,1,1);
}

module battery_holder_18650_x3(placeholder=false) {
    for(ix=[-1,0,1]*19.3) translate([ix,0,0]) rotate([0,0,90])battery_holder_18650_x1();
}

/**
 * 5231 Spring terminal
 */

springterminal5231_thk = 0.4;
springterminal5231_widh = 5/2;
module springterminal5231_crosssection() {
    // polygon([[1,1],[-1,1],[-1,-1],[1,-1]]*[[springterminal5231_widh,0],[0,springterminal5231_thk/2]]);
    polygon([[1,1],[-1,1],[-1,-1],[1,-1]]*[[springterminal5231_thk/2,0],[0,springterminal5231_widh]]);
}

module springterminal_straight(straight_len=10) {
    linear_extrude(height=straight_len) springterminal5231_crosssection();
    translate([0,0,straight_len]) children();
}

module springterminal_corner(corner_r=0.5,corner_a=90) {
    translate([sign(corner_a),0,0]*corner_r) {
        rotate([0,0,180]) rotate([90,0,0]) rotate_extrude(angle=corner_a) translate([sign(corner_a),0]*corner_r) springterminal5231_crosssection();
        rotate([0,corner_a,0]) translate([-sign(corner_a),0,0]*corner_r) children();
    }
}

module springterminal5231_placeholder() {
    material_nickel() difference() {
        rotate([0,0,90]) rotate([0,-90,0]) translate([springterminal5231_thk/2,0,-2.8]) {
            springterminal_straight(7.5-0.5) springterminal_corner(0.5,90)
                springterminal_straight(-0.5+13.5-1) springterminal_corner(1,-90-45)
                    springterminal_straight(-1+9-3) springterminal_corner(3,-90) springterminal_straight(1);
        }
        cylinder_bev_co_through(1.5,springterminal5231_thk,0.01,0.01);
    }
    translate([0,0,springterminal5231_thk]) children();
}