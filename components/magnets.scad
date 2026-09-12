/**
 * 8mm x 3mm neodymium magnet
 */
magnet_80r30_r = 8/2;
magnet_80r30_h = 3;

//magnet pocket with ribs to help hold magnets with an interference fit
module magnet_80r30_pocket_co_downwards(pocket_dep=magnet_80r30_h) {
    rib_r = 4;
    interference_fit_r = magnet_80r30_r-0.1;
    
    let(rad=rib_r,hgt=pocket_dep,bev_btm=bev_s,bev_top=bev_m) intersection() {
        cylinder_bev_co_blind_downwards(magnet_80r30_r,pocket_dep,bev_s,bev_m,clr_close);

        intersection_for(i=[0:3-1]) rotate([0,0,360/3*i]) translate([interference_fit_r+rad,0,-hgt]) rotate_extrude() polygon([
            [50,-0.01],
            [rad+bev_btm,-0.01],
            [rad,bev_btm],
            [rad,hgt-bev_top],
            [rad-bev_top,hgt+0.01],
            [50,hgt+0.01],
        ]);
    }
}
module magnet_80r30_pocket_co_upwards(pocket_dep=magnet_80r30_h) {
    mirror([0,0,1]) magnet_80r30_pocket_co_downwards(pocket_dep);
}

module magnet_80r30_placeholder() {
    material_nickel() cylinder_bev_rad(magnet_80r30_r,magnet_80r30_h,0.5,0.5);
}