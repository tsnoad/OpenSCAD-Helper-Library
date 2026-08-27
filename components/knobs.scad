knob_kn8f_r = 15.5/2;
knob_clr = clr_free+(25.4/4-6); //account for the eccentricity when a 1/4" diameter knob is mounted on a 6mm shaft

module knob_kn8f() {

    knob_r1 = knob_kn8f_r-1;
    knob_r2 = knob_kn8f_r-1.5;
    knob_h1 = 2.4+1;
    knob_h2 = 14.4;

    knob_slope_a = atan2(-knob_r2+knob_r1,knob_h2-knob_h1);
    knob_slope_hyp = sqrt(pow(knob_h2-knob_h1,2)+pow(knob_r2-knob_r1,2));

    echo(knob_slope_a,knob_slope_hyp);

    groove_wid = 1.8;
    groove_dep = 0.4;

    top_groove_wid = 1.6;
    top_groove_dep = 0.4;

    material_plastic_black() difference() {
        union() {
            cylinder_bev(knob_kn8f_r,knob_h1,bev_s,1);

            intersection() {
                difference() {
                    hull() {
                        cylinder(r=knob_r1,h=knob_h1);
                        cylinder(r=knob_r2,h=knob_h2);
                    }
                    duplicate_radial_by_n(10) translate([knob_r2,0,knob_h2]) rotate([0,90-knob_slope_a,0]) translate([0,0,-groove_wid/2]) cylinder_bev(groove_wid,groove_wid,groove_wid,0,list_x_to_vec([0,knob_slope_hyp-groove_wid/2-0.5]));
                }
                cylinder_bev(knob_kn8f_r,knob_h2-0.5,0,knob_kn8f_r-knob_r2+bev_s);
            }

            intersection() {
                hull() {
                    cylinder(r=knob_r1-groove_dep,h=knob_h1);
                    cylinder(r=knob_r2-groove_dep,h=knob_h2);
                }
                cylinder_bev(knob_kn8f_r-groove_dep,knob_h2,0,knob_kn8f_r-knob_r2+bev_s);
            }
        }
        translate([0,0,knob_h2]) {
            cylinder_bev_co_blind_downwards(top_groove_wid/2,top_groove_dep,0,top_groove_dep,0,list_x_to_vec([-1,1]*knob_kn8f_r));
            cylinder_bev_co_blind_downwards(0.5,2,0,top_groove_dep,0,vec_to_array([knob_r2-top_groove_wid/2-top_groove_dep-1,0,0],4)+xyz_to_trans([1,1,0]*top_groove_wid/2)-outset_to_trans(0.5));
        }
    }

    material_plastic_white() cylinder_bev(knob_r2-groove_dep-0.2,knob_h2-top_groove_dep-0.2);
}