

battery_16340_r = 16.4/2;
battery_16340_hgt = 32.4;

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

// battery_holder_16340_x1_batt_hgt = 17.9; //height of a battery in the holder
battery_holder_16340_x1_batt_hgt = 18.6; //higher when using m3 ultra low profile screws

battery_holder_16340_x1_profile_points = [
    [battery_holder_16340_x1_dim.y/2,0],
    [battery_holder_16340_x1_dim.y/2,6],
    [14/2,14.4],
    [-14/2,14.4],
    [-battery_holder_16340_x1_dim.y/2,6],
    [-battery_holder_16340_x1_dim.y/2,0],
];

function battery_holder_16340_x1_profile_points_outset(outset=0,flat_roof=true) = concat(
    battery_holder_16340_x1_profile_points + [
        [1,-1],
        [1,1/(battery_holder_16340_x1_dim.y/2-14/2)/(14.4-6)],
        [((battery_holder_16340_x1_dim.y/2-14/2)/(14.4-6)),1],
        [-((battery_holder_16340_x1_dim.y/2-14/2)/(14.4-6)),1],
        [-1,1/(battery_holder_16340_x1_dim.y/2-14/2)/(14.4-6)],
        [-1,-1],
    ]*outset,
    [for(i=[1:$fn/2]) let(a=360*i/$fn) [0,battery_holder_16340_x1_batt_hgt-battery_16340_r]+[cos(a),sin(a)]*(battery_16340_r+outset)],
    (flat_roof ? [for(a=[90-22.5,90+22.5]) [0,battery_holder_16340_x1_batt_hgt-battery_16340_r]+[1/tan(a),1]*(battery_16340_r+outset)] : []),

);

module battery_holder_16340_x1() {
    battery_dim = battery_holder_16340_x1_dim;

    material_plastic_black() difference() {
        rotate([0,0,90]) rotate([90,0,0]) translate([0,0,-battery_dim.x/2]) linear_extrude(height=battery_dim.x) polygon(battery_holder_16340_x1_profile_points);
        translate(-[battery_dim.x-2*3.8,0,0]/2) {
            translate(-[0,50,0]/2+[0,0,6]) cube([battery_dim.x-2*3.8,50,50]);

            translate([0,0,battery_holder_16340_x1_batt_hgt-battery_16340_r]) rotate([0,90,0]) cylinder_bev(battery_16340_r+0.4,battery_dim.x-2*3.8,0,0);
            translate([0,0,battery_holder_16340_x1_batt_hgt-battery_16340_r]) rotate([0,90,0]) cylinder_bev(battery_16340_r+0.4,battery_dim.x-2*3.8,0,0);
        }
        translate(-[50,5,0]/2+[0,0,5.2]) cube([50,5,50]);
        
        cylinder_bev_co_through(0.5,20,0.01,0,0,xyz_to_trans([battery_holder_16340_x1_batt_hgt,8.8,0]/2));
        for(it=battery_holder_16340_x1_screw_trans) {
            cylinder_bev_co_through(1.5,20,0.01,0,clr_close,[it]);
            cylinder_bev(5.8/2,20,0.1,0,[it+[0,0,1]]);
        }
        translate([0,0,1]) cylinder_bev(4.2/2,20,0.1,0,battery_holder_16340_x1_screw_trans);
    }


    material_nickel() for(it=battery_holder_16340_x1_pin_loc) translate(it-[0.4,0,0]/2) rotate([0,90,0]) cylinder_bev(0.2,0.4,0,0,xyz_to_trans([(4.2-0.2)/2,0.5-0.2,0],attach_right));

    material_nickel() reflect_x() translate([battery_dim.x/2-1,-springterminal5231_thk/2,1]) 
        springterminal_straight(4.5) springterminal_corner(0.5,-48)
            springterminal_straight(5.5) springterminal_corner(0.5,48)
                springterminal_straight(1.5) springterminal_corner(0.5,72)
                    springterminal_straight(3) springterminal_corner(0.5,-72)
                        springterminal_straight(1);

    translate([0,0,battery_holder_16340_x1_batt_hgt-battery_16340_r]) rotate([0,90,0]) battery_16340_placeholder();
}

module battery_holder_16340_x1_cover(end_outset=0,rad_outset=0) {
    battery_dim = battery_holder_16340_x1_dim;

    rotate([0,0,90]) rotate([90,0,0]) translate([0,0,-battery_dim.x/2-end_outset]) cylinder_bev_rad(max(end_outset,0.01),battery_dim.x+2*end_outset,
    end_outset,end_outset,
    // let(points_half=concat(
    //     list_partial(battery_holder_16340_x1_profile_points,0,2),
    //     [for(i=[1:$fn/4]) let(a=360*i/$fn) [0,battery_holder_16340_x1_batt_hgt-battery_16340_r]+[cos(a),sin(a)]*battery_16340_r],
    // )) concat(points_half,points_half*[[-1,0],[0,1]])

    battery_holder_16340_x1_profile_points_outset(-end_outset+rad_outset)
    );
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

module springterminal5231_placeholder(downwards=false) {
    if(downwards) {
        translate([0,0,springterminal5231_thk]) mirror([0,0,1]) springterminal5231_placeholder(false) {
            mirror([0,0,1]) translate([0,0,springterminal5231_thk]) children();
        }
    }
    if(!downwards) {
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
}