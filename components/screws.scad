include <../common_params_and_modules.scad>;

screw_thread_iso68       = 1;
screw_thread_jisb1125    = 2;
screw_thread_selftapping = screw_thread_jisb1125;

screw_head_cap         = 1;
screw_head_pan         = 2;
screw_head_countersunk = 3;
screw_head_ulp         = 4;

screw_drive_torx     = 1;
screw_drive_hex      = 2;
screw_drive_cross    = 3;
screw_drive_phillips = screw_drive_cross;

// !thread_iso68_positive(5,3/8*25.4,25.4/32);

// !screw_m3_torx_placeholder(8);

// screw_internal_feature_cross(2,3);

// $fn = 36;

// !union() {
//     translate([0,0,0]*10) screw_head_cap_iso4762(3,screw_drive_hex);
//     translate([1,0,0]*10) screw_head_pan_iso14583(3,screw_drive_hex);
//     translate([0,1,0]*10) screw_head_countersunk_iso10642(3,screw_drive_hex);
//     translate([1,1,0]*10) screw_head_ultralowprofile(3,screw_drive_hex);
// }

module screw_m3_cap_torx_placeholder(len=10) {
    d_maj = 3;
    p = 0.5;
    // thread_iso68_positive(len,d_maj,p);

    screw_head_cap_iso4762(size_metric=d_maj);

    mirror([0,0,1]) let(d_maj=3,p=0.5,d_min=thread_iso68_d_min(d_maj,p)) {
        cylinder_bev_stud(d_min/2,len,0.1+(d_maj-d_min)/2,0.1,$fn=16*2);
        intersection() {
            thread_iso68_positive(len,d_maj,p);
            cylinder_bev(d_maj/2,len,0,0.1+(d_maj-d_min)/2,$fn=16*2);
        }
    }
}

module screw_placeholder(len=10,d_maj=3,p=0.5,screw_thread=screw_thread_iso68,screw_head=screw_head_cap,screw_drive=screw_drive_torx) difference() {
    union() {
        if(screw_thread == screw_thread_iso68) thread_iso68_positive(len,d_maj,p);

        if(screw_head == screw_head_cap) screw_head_cap_iso4762(size_metric=d_maj);
        if(screw_head == screw_head_pan) screw_head_pan_iso14583(size_metric=d_maj);
        if(screw_head == screw_head_countersunk) screw_head_countersunk_iso10642(size_metric=d_maj);
        if(screw_head == screw_head_ulp) screw_head_ultralowprofile(size_metric=d_maj);
    }

    if(screw_drive == screw_drive_torx) screw_head_torx_cutout();
    if(screw_drive == screw_drive_hex) screw_head_torx_cutout();
    if(screw_drive == screw_drive_cross) screw_internal_feature_cross();
}


// function thread_iso68_h(d_maj=3,p=0.5) = let(H=p*cos(30)) H;
// function thread_iso68_d_p(d_maj=3,p=0.5,H=thread_iso68_h(d_maj,p)) = let(d_p=d_maj-2*3/8*H) d_p;
function thread_iso68_d_min(d_maj=3,p=0.5) = let(
    H=p*cos(30),
    d_p=d_maj-2*3/8*H,
    d_min=d_p-2*2/8*H,
) d_min;

function thread_iso68_profile(x,d_maj=3,p=0.5) = let(
    H=p*cos(30),
    d_p=d_maj-2*3/8*H,
    d_min=d_p-2*2/8*H,
    y_nom=d_p/2+asin(sin(360*x/p))/180*H,
    y_true=max(min(y_nom,d_maj/2),d_min/2),
) y_true;

module thread_iso68_cross_section(d_maj=3,p=0.5) polygon(let(
    resolution=1/16/2,
    thread_perimiter_vertices = [for(x=[0:resolution:1-resolution]) let(a=x*360) [sin(a),cos(a)]*thread_iso68_profile(x,d_maj,p)],
) thread_perimiter_vertices);

module thread_iso68_positive(len=5,d_maj=3,p=0.5) {
    linear_extrude(height=len,twist=len*360,convexity=10,$fn=16*2) thread_iso68_cross_section(d_maj,p);
}

jisb1125_data = [
    //size, p,      d1,     d2,     c,      y
    [3,     1.2,    3.15,   2.18,   0.1,    3.5,],
    [3.5,   1.4,    3.6,    2.51,   0.1,    4.2,],
];

function jisb1125_search(size) = let(i=search([size],jisb1125_data,1,0)) assert(len(i) > 0 && i[0] != undef) jisb1125_data[i[0]];

// function thread_jisb1125_

// module thread_jisb1125_profile(x,) {}

// thread_positive(len=5,d_maj=3,p=0.5);


// module screw_cross_section(diam=1.5,pitch=0.5) {
//     pitch = 0.5;
//     // H = pitch
//     thread_points = [let(i_inc=1/$fn) for(i=[0:i_inc:1-i_inc]) let(ia=i*360,r=1.5+pitch*thread_axial_cs(i)) echo(thread_axial_cs(i),i) [sin(ia),cos(ia)]*r];

//     polygon(thread_points);
//     // echo(thread_points);
// }

// module screw_

// iso4762_data = [
//  // [d,     p_a,   d_k,     k,      s,      t       ]
//     [3,     0.5,   5.5,     3,      2.5,    1.3,    ],
//     [4,     0.7,   7,       4,      3,      2,      ],
// ];

module screw_head_cap_iso4762(size_metric=3,screw_drive=screw_drive_torx) {
    d_k = 5.5; //head diameter
    k = 3; //head height
    s = 2.5; //socket diameter
    t = 1.3; //socket depth
    v = 0.3; //top bevel

    // difference() {
        cylinder_bev(d_k/2,k,0.2,v);
        // translate([0,0,k]) {
        //     screw_head_socket_cutout(s,t);
        //     cylinder_bev_co_blind_downwards(s/2,t,0,s/2*(1/cos(30)-1)+0.1);
        // }
    // }
}

module screw_head_pan_iso14583(size_metric=3,screw_drive=screw_drive_torx) {
    rotate_extrude() let(rad=5.4/2,hgt=2.4,bev_btm=0.3,bev_top=0,top_seg_wid=0.5) {
        intersection() {
            let(top_seg_rad=segment_wid_to_radius(rad-2.82/2-bev_top,top_seg_wid)) translate([2.82/2,-top_seg_rad+hgt]) circle(r=top_seg_rad,$fn=$fn*2);
            polygon([[0,0],[rad-bev_btm,0],[rad,bev_btm],[rad,hgt-(bev_top+top_seg_wid)],[rad-(bev_top+top_seg_wid),hgt],[0,hgt]]);
        }
        square([2.82/2,hgt]);
    }
}

module screw_head_countersunk_iso10642(size_metric=3,screw_drive=screw_drive_torx) {
    d_k = 5.54; //head diameter
    k = 1.86; //head height

    s = 2; //socket diameter
    t = 1.1; //socket depth

    v = 0.15; //top bevel

    // difference() {
        mirror([0,0,1]) cylinder_bev(d_k/2,k-3/2+d_k/2,v,d_k/2);
    //     screw_head_socket_cutout(s,t);
    //     cylinder_bev_co_blind_downwards(s/2,t,0,s/2*(1/cos(30)-1)+0.1);
    // }
}

ultralowprofile_data = [
  // d,     d_k,     k,      s,      t
    [3,     6,       1.3,    1.5,    2,],
    [4,     8,       1.5,    2,      2.5,],
    [5,     9,       1.5,    3,      3,],
    [6,     10,      1.5,    3,      4,],
    [8,     13,      1.5,    4,      5,],
];

function ultralowprofile_data_search(size) = let(i=search([size],ultralowprofile_data,1,0)) assert(len(i) > 0 && i[0] != undef) ultralowprofile_data[i[0]];

module screw_head_ultralowprofile(size_metric=3,screw_drive=screw_drive_torx) {
    size_data = ultralowprofile_data_search(size_metric);
    d_k = size_data[1];
    k = size_data[2];
    s = size_data[3];
    t = size_data[4];

    difference() {
        cylinder_bev(d_k/2,k,0.2,0.2);
        translate([0,0,k]) screw_drive_feature(size_metric,screw_drive);
    }
}

module screw_drive_feature(size_metric=3,screw_drive=screw_drive_torx) {
    // if(screw_drive == screw_drive_torx) screw_head_torx_cutout();
    // if(screw_drive == screw_drive_hex) screw_head_torx_cutout();
    // if(screw_drive == screw_drive_cross) screw_internal_feature_cross();
}

module screw_head_socket_cutout(s=2.5,t=1.3) {
    intersection() {
        cylinder_bev_co_blind_downwards(0.1,t+(s/2/cos(30))*tan(30),0,0.1,0,points_reg_polygon_flat(6)*(s/2-0.1));
        rotate_extrude() polygon([
            [0,0.01],
            [s/2/cos(30),0.01],
            [s/2/cos(30),-t],
            [0,-t-(s/2/cos(30))*tan(30)],
        ]);
    }
}


module screw_head_torx_cutout(t=4) {
    a = 2.8;
    b = 0.72*a;
    r_e = 0.1*a; //lobe radii
    r_i = 0.175*a; //antilobe radii

    lobe_vertices = points_reg_polygon_point(6)*(a/2-r_e);
    antilobe_vertices = points_reg_polygon_point(6)*(b/2+r_i)*rotation_matrix(180/6);

    intersection() {
        union() {
            for(it=lobe_vertices) translate(it) cylinder_bev(r_e,1.6);
            linear_extrude(height=1.6,convexity=10) duplicate_radial_by_n(6) polygon([[0,0],[cos(180/6),-sin(180/6)]*(a/2-r_e),[b/2+r_i,0],[cos(180/6),sin(180/6)]*(a/2-r_e)]);

        }
        intersection_for(it=antilobe_vertices) translate(it) rotate_extrude() translate([r_i,0]) square([4,1.6]);
    }


    // // cylinder_bev_co_blind_downwards(2.82/2,0.5+0.1,0.5,0.1,0);

    // // cylinder_bev_co_blind_downwards(2.82/2-0.25,1.6,0,0.1,0);

    // // for(it=points_reg_polygon_point(6)*(2.82/2-0.25)) cylinder_bev_co_blind_downwards(0.25,1.6,0,0.1,0,concat([it],list_y_to_vec([-1,1]*(2.82/2-0.25)*tan(30))*rotation_matrix(atan2(it[0],it[1])+90+180)));

    // lobe_vertices = points_reg_polygon_point(6)*(2.82/2-0.25);
    // antilobe_vertices = points_reg_polygon_point(6)*(2.03/2+0.57)*rotation_matrix(180/6);


    // // #for(it=points_reg_polygon_point(6)*(2.82/2-0.25)) cylinder_bev_co_blind_downwards(0.25,1.6,0,0.1,0,concat([it],list_y_to_vec([-1,1]*(2.82/2-0.25)*tan(30))*rotation_matrix(atan2(it[0],it[1])+90+180)));

    // #for(it=points_reg_polygon_point(6)*(2.82/2-0.25)) translate(it) cylinder_bev(0.25,1.6);

    // intersection() {


    //     // cylinder_bev(5.4/2,t);
    //     // for(it=antilobe_vertices) cylinder_bev(0.57,t,0,0,concat([it],(vec_to_array([2.03/2+0.57,0,0]+[2,0,0],2)+list_y_to_vec([-1,1]*2*tan(30)))*rotation_matrix(atan2(it[0],it[1])+90+180)));
    //     #for(it=antilobe_vertices) translate(it) rotate(-atan2(it[0],it[1])-30+180+90) rotate_extrude(angle=2*30) translate([0.57,0]) square([1,1.6]);
    // }

    //     // #for(it=antilobe_vertices) cylinder_bev(0.57,t,0,0,concat([it],(vec_to_array([2.03/2+0.57,0,0]+[2,0,0],2)+list_y_to_vec([-1,1]*2*tan(30)))*rotation_matrix(atan2(it[0],it[1])+90+180)));
}


// !screw_head_torx_cutout();
// !screw_head_phillips_cutout(0);


// !screw_internal_feature_cross(0);


// ISO4757 - Cross recesses for screws
iso4757_data = [
    //Size, b,      e,      g,      ⍺       𝛃
    [0,     0.61,   0.31,   0.81,   92,     7,],
    [1,     0.97,   0.46,   1.27,   138,    7,],
    [2,     1.47,   0.815,  2.29,   140,    5.75,],
];

function iso4757_search(size) = let(i=search([size],iso4757_data,1,0)) assert(len(i) > 0 && i[0] != undef) iso4757_data[i[0]];

module screw_head_phillips_cutout(size=0,t=1.3) screw_internal_feature_cross(size,t);

module screw_internal_feature_cross(size=0,t=1.3,bev_top=0.4) {
    iso4757_data = iso4757_search(size);
    b = iso4757_data[1];
    e = iso4757_data[2];
    g = iso4757_data[3];
    alpha = iso4757_data[4];
    beta = iso4757_data[5];

    translate([0,0,-t]) intersection() {
        let(n=4,angle=360/n) intersection_for(i=[0:n-1]) rotate([0,0,i*angle]) translate([0,b/2,0]) rotate([-beta,0,0]) translate([0,0,-5]) linear_extrude(height=10,convexity=10) {
            if(size == 0) polygon(concat(
                [for(ia=[-92/2:92/2/($fn/4):92/2]) 0.31*[sin(ia),1-cos(ia)]],
                [
                    0.31*[sin(92/2),1-cos(92/2)]+5*[1,tan(90-92/2)],
                    0.31*[sin(92/2),1-cos(92/2)]+5*[1,-1],
                    0.31*[-sin(92/2),1-cos(92/2)]+5*[-1,-1],
                    0.31*[-sin(92/2),1-cos(92/2)]+5*[-1,tan(90-92/2)],
                ]
            ));
            if(size > 0) polygon([
                [0,0],
                e/2*[1,tan(90-alpha/2)],
                e/2*[1,tan(90-alpha/2)]+5*[1,tan(90-92/2)],
                e/2*[1,tan(90-alpha/2)]+5*[1,-1],
                e/2*[-1,tan(90-alpha/2)]+5*[-1,-1],
                e/2*[-1,tan(90-alpha/2)]+5*[-1,tan(90-92/2)],
                e/2*[-1,tan(90-alpha/2)],
            ]);
        }
        rotate_extrude() polygon([
            g/2*[0,-tan(28)],
            g/2*[1,0],
            g/2*[1,0]+5*[1,tan(90-26.5)],
            g/2*[0,0]+5*[0,tan(90-26.5)],
        ]);
    }

    top_recess_points = vec_to_array([b/2,0,0]+[(t-bev_top)*tan(beta),0,0],3)+[
        [0,0,0],
        [tan(90-alpha/2),1,0]*e/2,
        [tan(90-alpha/2),1,0]*e/2+[tan(90-92/2),1,0]*5,
    ];
    top_recess_r = g/2+(t-bev_top)*tan(26.5);

    intersection() {
        duplicate_radial_by_n(4) {
            cylinder_bev_co_blind_downwards(0,bev_top,0,bev_top,0,let(points=[top_recess_points[0],top_recess_points[1]]) concat(points,points*ident_xyz(1,-1,0)*rotation_matrix(-90)));
            cylinder_bev_co_blind_downwards(0,bev_top,0,bev_top,0,let(points=[top_recess_points[1],top_recess_points[2]]) concat(points,points*ident_xyz(1,-1,0)*rotation_matrix(-90)));
        }
        cylinder_bev_co_blind_downwards(top_recess_r,bev_top,0,bev_top,0);
    }
}


module screw_head_button_torx(size_metric=3,head_h=2.4) {
    // torx_a = 2.8/2; //radius of outside lobes
    // torx_re = torx_a * 0.1; //radius of lobes
    // torx_b = torx_a * 0.72; //2.05/2; //radius of inside web
    // torx_ri = torx_a * 0.175; //radius of web
    // torx_f = 0.51;

    difference() {
        // cylinder_bev(5.4/2,head_h,bev_s,bev_m);
        rotate_extrude() let(rad=5.4/2,hgt=head_h,bev_btm=0.3,bev_top=0,top_seg_wid=0.5) {
            intersection() {
                let(top_seg_rad=segment_wid_to_radius(rad-2.82/2-bev_top,top_seg_wid)) translate([2.82/2,-top_seg_rad+hgt]) circle(r=top_seg_rad,$fn=$fn*2);
                polygon([[0,0],[rad-bev_btm,0],[rad,bev_btm],[rad,hgt-(bev_top+top_seg_wid)],[rad-(bev_top+top_seg_wid),hgt],[0,hgt]]);
            }
            square([2.82/2,hgt]);
        }

        translate([0,0,head_h]) screw_head_phillips_cutout(1.3);
        // cylinder_bev_co_blind_downwards(2/2,0.5+bev_s,0.5,bev_s,0,[[0,0,head_h]]);

        // cylinder_bev_co_blind_downwards(2.82/2,0.5+bev_s,0.5,bev_s,0,[[0,0,head_h]]);

        // cylinder_bev_co_blind_downwards(2.82/2-0.25,1.6,bev_s,bev_s,0,[[0,0,head_h]]);
        // for(it=points_reg_polygon_point(6)*(2.82/2-0.25)) cylinder_bev_co_blind_downwards(0.25,1.6,bev_s,bev_s,0,vec_to_array([0,0,head_h],3)+concat([it],list_y_to_vec([-1,1]*(2.82/2-0.25)*tan(30))*rotation_matrix(atan2(it[0],it[1])+90+180)));
    }
    // intersection() {
    //     cylinder_bev(5.4/2,head_h,bev_s,bev_m);
    //     for(it=points_reg_polygon_point(6)*(2.03/2+0.57)*rotation_matrix(360/6/2)) cylinder_bev_stud(0.57,1.6,bev_s,bev_s,vec_to_array([0,0,head_h-1.6],3)+concat([it],(vec_to_array([2.03/2+0.57,0,0]+[2,0,0],2)+list_y_to_vec([-1,1]*2*tan(30)))*rotation_matrix(atan2(it[0],it[1])+90+180)));
    // }
}


module screw_m3_torx_placeholder(len=8,head_h=2.4) rotate([0,0,rands(0,360,1)[0]]) {
    // screw_head_button_torx(3);
    // screw_head_countersunk_iso10642();
    // screw_head_phillips_cutout(1);
    difference() {
        screw_head_pan_iso14583();
        translate([0,0,2.4]) screw_internal_feature_cross(2,1.1,0.2);
    }

    mirror([0,0,1]) cylinder_bev_stud(1.5,len,bev_s,0.5);
    // mirror([0,0,1]) let(d_maj=3,p=0.5,d_min=thread_iso68_d_min(d_maj,p)) {
    //     cylinder_bev_stud(d_min/2,len,0.1+(d_maj-d_min)/2,0.1,$fn=16*2);
    //     // intersection() {
    //     //     thread_iso68_positive(len,d_maj,p);
    //     //     cylinder_bev(d_maj/2,len,0,0.1+(d_maj-d_min)/2,$fn=16*2);
    //     // }
    // }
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
        // let(d_maj=3,p=0.5,d_min=thread_iso68_d_min(d_maj,p)) {
        //     thread_iso68_positive(nut_hgt,d_maj,p);
        //     cylinder_bev_co_through(d_min/2,nut_hgt,0.2+(d_maj-d_min)/2,0.2+(d_maj-d_min)/2,$fn=16*2);
        // }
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