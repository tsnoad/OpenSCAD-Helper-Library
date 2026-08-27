module antenna_goose() material_plastic_black() {
    translate([0,0,1+1+1.8]) {
        cylinder_bev(14.3/2,15,bev_m);
        translate([0,0,8.8]) cylinder_bev(16/2,15-8.8,16/2-14.3/2,16/2-13.9/2);
        cylinder_bev(13.9/2,41,bev_m,bev_m);
        cylinder_bev(12/2,54,bev_m,bev_m);
        
        cylinder_bev(10/2,103.4);
        
        translate([0,0,103.4]) {
            cylinder_bev(12/2,185.6,bev_m);
            translate([0,0,185.6-172.3]) cylinder_bev(16/2,172.3,16/2-12/2,bev_m);
        }
    }
}

module antenna_duck() material_plastic_black() {
    translate([0,0,1+1+1.8]) {
        hull() {
            cylinder_bev(12/2,10.7,bev_m);
            cylinder_bev(10/2,10.7+3,bev_m);
        }

        hull() {
            cylinder_bev_rad(9.6/2,80,0,2);
            cylinder_bev(10/2,10.7+3,bev_m);
        }
    }
}

module antenna_whip() material_plastic_black() {
    translate([0,0,1+1+1.8]) {
        cylinder_bev(11/2,64,bev_m,11/2-4/2);
        
        cylinder_bev(4/2,205,0,bev_m);
        
        translate([0,0,205-12]) cylinder_bev(5.6/2,12,bev_m,bev_m);
    }
}

module antenna_wifi() material_plastic_black() {
    translate([0,0,1+1+1.8]) {
        hull() {
            cylinder_bev(13/2,116,bev_m,bev_m);
            cylinder_bev(6/2,116+30,bev_m,0);
        }
        cylinder_bev_rad(6/2,196.5,0,6/2);
    }
}

module antenna_gps() material_plastic_black() {
    translate([0,0,1+1+1.8]) {
        cylinder_bev(23/2,56,bev_m,bev_m);
    }
}