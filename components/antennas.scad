module antenna_goose(tilt_angle=0,rotate_angle=0) material_plastic_black() {
    rotate([0,0,rotate_angle]) translate([0,0,-6.6]) {
        cylinder_bev(14.3/2,15,bev_m);
        translate([0,0,8.8]) cylinder_bev(16/2,15-8.8,16/2-14.3/2,16/2-13.9/2);
        cylinder_bev(13.9/2,41,bev_m,bev_m);
        cylinder_bev(12/2,54,bev_m,bev_m);
        
        translate([0,0,54]) {
            if(tilt_angle > 0) {
                goose_c = (-54+103.4)*360/tilt_angle;
                goose_r = goose_c/pi/2;

                translate([-goose_r,0,0]) {
                    rotate([90,0,0]) rotate_extrude(angle=tilt_angle,$fn=$fn*4) translate([goose_r,0]) circle(r=10/2,$fn=$fn/4);

                    rotate([0,-tilt_angle,0]) translate([goose_r,0,0]) {
                        cylinder_bev(12/2,185.6,bev_m);
                        translate([0,0,185.6-172.3]) cylinder_bev(16/2,172.3,16/2-12/2,bev_m);
                    }
                }
            }
        
            if(tilt_angle == 0) {
                cylinder_bev(10/2,-54+103.4);
                translate([0,0,-54+103.4]) {
                    cylinder_bev(12/2,185.6,bev_m);
                    translate([0,0,185.6-172.3]) cylinder_bev(16/2,172.3,16/2-12/2,bev_m);
                }
            }
        }
    }
}

module antenna_duck() translate([0,0,-5.3]) material_plastic_black() {
    hull() {
        cylinder_bev(12/2,10.7,bev_m);
        cylinder_bev(10/2,10.7+3,bev_m);
    }

    hull() {
        cylinder_bev_rad(9.6/2,80,0,2);
        cylinder_bev(10/2,10.7+3,bev_m);
    }
}

module antenna_whip(tilt_angle=rands(0,10,1)[0]/10,rotate_angle=rands(0,360,1)[0]) rotate([0,0,rotate_angle]) translate([0,0,-5.6]) {
    material_stainless_steel_black_oxide() {
        cylinder_bev(10.9/2,9,0.2,0.1);
        translate([0,0,9]) cylinder_bev(10.9/2,-9+44.5,0.1,0.1);
        translate([0,0,44.5]) intersection() {
            rotate_extrude() intersection() {
                let(ogive_r=segment_wid_to_radius(-44.5+64,10.9/2-6/2)) translate([10.9/2-ogive_r,0]) circle(r=ogive_r,$fn=$fn*4);
                square([10.9/2,-44.5+64]);
            }
            cylinder_bev(10.9/2,-44.5+64,0.1,0.2+(10.9/2-6/2));
        }
    }

    translate([0,0,64]) material_plastic_black() {
        goose_l = -64+193;
        goose_c = goose_l*360/tilt_angle;
        goose_r = goose_c/pi/2;
        
        if(tilt_angle > 0) {
            translate([-goose_r,0,0]) {
                rotate([90,0,0]) rotate_extrude(angle=tilt_angle,$fn=$fn*4) translate([goose_r,0]) circle(r=3.8/2,$fn=$fn/4);

                rotate([0,-tilt_angle,0]) translate([goose_r,0,0]) cylinder_bev_rad(5.6/2,12,5.6/2-3.8/2,5.6/2);
            }
        }
    
        if(tilt_angle == 0) {
            cylinder_bev(3.8/2,goose_l);
            translate([0,0,goose_l]) cylinder_bev_rad(5.6/2,12,5.6/2-3.8/2,5.6/2);
        }
    }


    // translate([0,0,1+1+1.8]) {
    //     cylinder_bev(11/2,64,bev_m,11/2-4/2);
        
    //     cylinder_bev(4/2,205,0,bev_m);
        
    //     translate([0,0,205-12]) cylinder_bev(5.6/2,12,bev_m,bev_m);
    // }
}

module antenna_gps() material_plastic_black() {
    translate([0,0,-5]) {
        cylinder_bev(23/2,56,bev_m,bev_m);
    }
}

module antenna_wifi() antenna_stick_20cm();

module antenna_stick_20cm(tilt_angle=0,rotate_angle=0) translate([0,0,-4.7]) {
    material_stainless_steel_black_oxide() {
        cylinder_bev(11.5/2,8.6,0.4,0.2);
        translate([0,0,1.2]) intersection() {
            d = 12.6; //outer diameter
            d1 = d-0.5; //root diameter

            cylinder_bev(d/2,6.6,d-d1,d-d1);

            circum = d*pi;
            dep = (d-d1)/2*tan(57.5);
            n = floor(circum/dep/2);
            points = [for(i=[0:n-1]) for(j=[0,1]) let(a=360/(2*n)*(2*i+j),r=(d-j*(d-d1))/2) r*[sin(a),cos(a)]];

            linear_extrude(height=6.6,convexity=10) polygon(points);
        }
    }

    rotate([0,0,rotate_angle]) {
        material_plastic_black() {
            translate([0,0,8.6]) cylinder_bev(13/2,23-8.6,0.2,0.2);
            translate([-8/2,0,30.2]) rotate([0,90,0]) cylinder_bev(8/2,8,0.1,0.1,list_x_to_vec([0,10]));
        }

        translate([0,0,30.2]) rotate([tilt_angle,0,0]) material_plastic_black() intersection() {
            difference() {
                translate([0,0,-(30.2-23)]) rotate_extrude() {
                    polygon([
                        [0,0],
                        [13/2-0.2,0],
                        [13/2,0.2],
                        [13/2,95],
                        [6.2/2,130],
                        [6.2/2,171.5-6.2/2],
                        [0,171.5-6.2/2],
                    ]);
                    intersection() {
                        translate([0,171.5-6.2/2]) circle(r=6.2/2);
                        square([6.2/2,171.5]);
                    }
                }
                translate([-8/2,0,0]) rotate([0,90,0]) cylinder_bev(8/2,8,0.1,0.1,xyz_to_trans([1,1,0]*10,attach_bottomright));
            }

            translate([-50/2,0,0]) rotate([0,90,0]) cylinder_bev((30.2-23),50,0,0,xyz_to_trans([1,1,0]*200,attach_topleft));
        }
    }
}

module antenna_stick_10cm(tilt_angle=0,rotate_angle=0) translate([0,0,-5]) {
    material_stainless_steel_black_oxide() {
        cylinder_bev(9.4/2,8.8,0.4,0.2);
        translate([0,0,1.5]) intersection() {
            d = 10; //outer diameter
            d1 = 9.4; //root diameter

            cylinder_bev(5,5.5,d-d1,d-d1);

            circum = d*pi;
            dep = (d-d1)/2*tan(57.5);
            n = floor(circum/dep/2);
            points = [for(i=[0:n-1]) for(j=[0,1]) let(a=360/(2*n)*(2*i+j),r=(d-j*(d-d1))/2) r*[sin(a),cos(a)]];

            linear_extrude(height=5.5,convexity=10) polygon(points);
        }
    }

    rotate([0,0,rotate_angle]) {
        material_plastic_black() {
            translate([0,0,8.8]) cylinder_bev(9.2/2,20.4-8.8,0.2,0.2);
            translate([-5.4/2,0,25.8]) rotate([0,90,0]) cylinder_bev(5.4/2,5.4,0.1,0.1,list_x_to_vec([0,10]));
        }

        translate([0,0,25.8]) rotate([tilt_angle,0,0]) material_plastic_black() intersection() {
            difference() {
                translate([0,0,-(25.8-20.4)]) rotate_extrude() {
                    polygon([
                        [0,0],
                        [9.6/2-0.2,0],
                        [9.6/2,0.2],
                        [9.6/2,21.5],
                        [7.8/2,40],
                        [7.8/2,87.5-7.8/2],
                        [0,87.5-7.8/2],
                    ]);
                    intersection() {
                        translate([0,87.5-7.8/2]) circle(r=7.8/2);
                        square([7.8/2,87.5]);
                    }
                }
                translate([-5.4/2,0,0]) rotate([0,90,0]) cylinder_bev(5.4/2,5.4,0.1,0.1,xyz_to_trans([1,1,0]*10,attach_bottomright));
            }

            translate([-50/2,0,0]) rotate([0,90,0]) cylinder_bev((25.8-20.4),50,0,0,xyz_to_trans([1,1,0]*200,attach_topleft));
        }
    }
}

module antenna_stick_5cm() translate([0,0,-5.2]) {
    material_brass() {
        cylinder_bev(7.6/2,8.4,0.2,0.2);
        intersection() {
            cylinder_bev(0.1,8.4,0,0,points_reg_polygon_flat(6)*(8/2-0.1));
            cylinder_bev(7.6/2+2,8.4,2.6+2,0.2+2);
        }
    }
    material_plastic_black() translate([0,0,8.4]) rotate_extrude() hull() intersection() {
        union() {
            square([7.9/2-0.1,0.1]);
            translate([0,0.1]) square([7.9/2,0.1]);

            translate([0,-8.4+50-7.8/2]) circle(r=7.8/2);
            translate([7.8/2-1.5,-8.4+47.8]) circle(r=1.5);
        }

        square([7.9/2,200]);
    }
}