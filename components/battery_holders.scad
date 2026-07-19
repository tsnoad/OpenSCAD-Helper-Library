



battery_holder_16340_x1_dim = [43.5,18.3,0];

module battery_holder_16340_x1(placeholder=false) {
    battery_dim = battery_holder_16340_x1_dim;

    color("#333333") {
        translate(-battery_dim/2) {
            cube(battery_dim+[0,0,6.4]);
        }
        for(ixm=[0,1]) mirror([ixm,0,0]) translate(-battery_dim/2) hull() {
            cube(battery_dim*ident_xyz(0,1,0)+[4,0,6.4]);
            translate(-[0,-battery_dim[1]+14,0]/2) cube(battery_dim*ident_xyz(0,1,0)+[4,-battery_dim[1]+14,14.3]);
        }
    }
    color("#377db1") translate([-34/2,0,14.2-12.9+16/2]) rotate([0,90,0]) cylinder_bev_rad(16/2,34,1,1);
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