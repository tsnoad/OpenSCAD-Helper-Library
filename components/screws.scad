// include <../common_params_and_modules.scad>;

// $fn=36;

// !linear_extrude(height=2,twist=360*2/0.5) screw_cross_section();
// !screw_cross_section();

// function thread_profile_metric_iso68()

thread_profile_metric_iso68 = 1;
// thread_profile_metric_iso68 = 1;

function thread_profile(x) = let(
    H=tan(60),
    y_min=-5/8*H,
    y_max=0,
    // y_nom=asin(sin(360*x))/180*H-3/8*H,
    y_nom=asin(sin(360*x))/180*H-4/8*H,
    y_true=max(min(y_nom,y_max),y_min),
    // y_true=y_nom,
) y_true;

// thread_profile(3,0.5);

// thread(3,0.6,6);
// cylinder_bev(2.18/2,6);
// thread(2.9,1.1,6);

module thread_profile(d=3,p=0.5) let(
    thread_points = [let(x_inc=1/$fn) for(x=[0:x_inc:1]) [x*p,d/2+p/2*thread_profile(x)]],
) {
    polygon(concat([[0,0]],thread_points,[[p,0]]));
}

function thread_cross_section(d=3,p=0.5) = let(
    thread_perimiter = [let(x_inc=1/$fn) for(x=[0:x_inc:1-x_inc]) let(a=x*360) [sin(a),cos(a)]*(d/2+p/2*thread_profile(x))],
) thread_perimiter;

module thread_cross_section(d=3,p=0.5) {
    polygon(thread_cross_section(d,p));
}

module thread(d=3,p=0.5,l=4) {
    linear_extrude(height=l,twist=360*l/p) thread_cross_section(d,p);
}


// module screw_cross_section(diam=1.5,pitch=0.5) {
//     pitch = 0.5;
//     // H = pitch
//     thread_points = [let(i_inc=1/$fn) for(i=[0:i_inc:1-i_inc]) let(ia=i*360,r=1.5+pitch*thread_axial_cs(i)) echo(thread_axial_cs(i),i) [sin(ia),cos(ia)]*r];

//     polygon(thread_points);
//     // echo(thread_points);
// }

// module screw_

iso4762_data = [
 // [d,     p_a,   d_k,     k,      s,      t       ]
    [3,     0.5,   5.5,     3,      2.5,    1.3,    ],
    [4,     0.7,   7,       4,      3,      2,      ],
];

module screw_head_cap_iso4762(size_metric=3) {
    d_k = 5.5; //head diameter
    k = 3; //head height
    s = 2.5; //socket diameter
    t = 1.3; //socket depth
    v = 0.3; //top bevel

    difference() {
        cylinder_bev(d_k/2,k,0.2,v);
        translate([0,0,k]) {
            intersection() {
                cylinder_bev_co_blind_downwards(0.1,t+(s/2/cos(30))*tan(30),0,0.1,0,points_reg_polygon_flat(6)*(s/2-0.1));
                rotate_extrude() polygon([
                    [0,0.01],
                    [s/2/cos(30),0.01],
                    [s/2/cos(30),-t],
                    [0,-t-(s/2/cos(30))*tan(30)],
                ]);
            }
            cylinder_bev_co_blind_downwards(s/2,t,0,s/2*(1/cos(30)-1)+0.1);
        }
    }
}

module screw_m3_torx_placeholder(len=8,head_h=2.4) rotate([0,0,rands(0,360,1)[0]]) {
    // torx_a = 2.8/2; //radius of outside lobes
    // torx_re = torx_a * 0.1; //radius of lobes
    // torx_b = torx_a * 0.72; //2.05/2; //radius of inside web
    // torx_ri = torx_a * 0.175; //radius of web
    // torx_f = 0.51;

    difference() {
        cylinder_bev(5.4/2,head_h,bev_s,bev_m);
        cylinder_bev_co_blind_downwards(2.82/2-0.25,1.6,bev_s,bev_s,0,[[0,0,head_h]]);
        for(it=points_reg_polygon_point(6)*(2.82/2-0.25)) cylinder_bev_co_blind_downwards(0.25,1.6,bev_s,bev_s,0,vec_to_array([0,0,head_h],3)+concat([it],list_y_to_vec([-1,1]*(2.82/2-0.25)*tan(30))*rotation_matrix(atan2(it[0],it[1])+90+180)));
    }
    intersection() {
        cylinder_bev(5.4/2,head_h,bev_s,bev_m);
        for(it=points_reg_polygon_point(6)*(2.03/2+0.57)*rotation_matrix(360/6/2)) cylinder_bev_stud(0.57,1.6,bev_s,bev_s,vec_to_array([0,0,head_h-1.6],3)+concat([it],(vec_to_array([2.03/2+0.57,0,0]+[2,0,0],2)+list_y_to_vec([-1,1]*2*tan(30)))*rotation_matrix(atan2(it[0],it[1])+90+180)));
    }

    mirror([0,0,1]) cylinder_bev_stud(1.5,len,bev_s,0.5);
}

/**
 * ISO 4032 Nut
 */

// module nut_iso4032(thread_d,) 
module nut_m3(nut_hgt=2.2) {
    rotate([0,0,rands(0,360,1)[0]]) difference() {
        nut_crn_r = 0.2;
        nut_flat_r = 5.5/2;
        nut_point_r = 5.5/2/cos(30);

        intersection() {
            cylinder_bev(nut_crn_r,nut_hgt,0,0,points_reg_polygon_flat(6)*(nut_flat_r-nut_crn_r));
            rotate_extrude() polygon([
                [0,0],
                [nut_flat_r-0.2,0],
                [nut_point_r,(nut_point_r-(nut_flat_r-0.2))*tan(30)],
                [nut_point_r,nut_hgt-(nut_point_r-(nut_flat_r-0.2))*tan(30)],
                [nut_flat_r-0.2,nut_hgt],
                [0,nut_hgt],
            ]);
        }
        cylinder_bev_co_through(1.5,nut_hgt,0.2,0.2);
    }
    translate([0,0,nut_hgt]) children();
}

/**
 * ISO 7089 Washer
 */

module washer_m3(washer_hgt=0.5) {
    outer_r = 7/2;
    inner_r = 3.2/2;

    rotate([0,0,rands(0,360,1)[0]]) translate([inner_r-3/2,0,0]) difference() {
        cylinder_bev(outer_r,washer_hgt,0.1,0.1);
        cylinder_bev_co_through(inner_r,washer_hgt,0.1,0.1);
    }

    translate([0,0,washer_hgt]) children();
}