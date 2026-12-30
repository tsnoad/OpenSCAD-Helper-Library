/**
 * 1.69" ST7789 SPI IPS TFT display
 * https://www.lcdwiki.com/1.69inch_IPS_Module
 */

lcd_st7789_1_69_pcb_dim = [31,48,1.2];
lcd_st7789_1_69_pcb_crn_r = 0;
lcd_st7789_1_69_pin_loc = vec_to_array(lcd_st7789_1_69_pcb_dim/2*ident_xyz(0,1,0)-[0,1.27,0],8)+pin_array_row(8,attach_center);
lcd_st7789_1_69_screw_trans = [];

lcd_st7789_1_69_display_hgt = 2.0;
lcd_st7789_1_69_display_crn_r = 3;
lcd_st7789_1_69_display_crn_trans = xyz_to_trans(lcd_st7789_1_69_pcb_dim/2)-outset_xxyy_to_trans(0.4,0.4,5.2,5.2)-outset_to_trans(lcd_st7789_1_69_display_crn_r);

lcd_st7789_1_69_window_crn_r = 3;
lcd_st7789_1_69_window_crn_trans = vec_to_array(lcd_st7789_1_69_pcb_dim/2*ident_xyz(0,1,0)-[0,5.33+1.17+32.63/2,0],4)+xyz_to_trans([27.97,32.63,0]/2)-outset_to_trans(lcd_st7789_1_69_window_crn_r);

lcd_st7789_1_69_btm_component_trans = [
    xyz_to_trans(lcd_st7789_1_69_pcb_dim/2)-outset_xxyy_to_trans(7,7,3,18),
];
lcd_st7789_1_69_btm_component_z = [
    1.6+lcd_st7789_1_69_pcb_dim.z,
];

module lcd_st7789_1_69_placeholder() {
    component_placeholder(lcd_st7789_1_69_pcb_dim,lcd_st7789_1_69_pcb_crn_r,lcd_st7789_1_69_screw_trans,lcd_st7789_1_69_pin_loc,[],[],true);
    color("#333333") cylinder_bev(max(lcd_st7789_1_69_display_crn_r,0.01),lcd_st7789_1_69_display_hgt,0,min(bev_s,lcd_st7789_1_69_display_crn_r),lcd_st7789_1_69_display_crn_trans);
}

/**
 * 2.8" ST7789 SPI IPS TFT display
 * https://
 */

lcd_st7789_2_8_pcb_dim = [54.6,81.2,1.2];
lcd_st7789_2_8_pcb_crn_r = 0;
lcd_st7789_2_8_pin_loc = vec_to_array(lcd_st7789_2_8_pcb_dim/2*ident_xyz(0,-1,0)+[0,1.75,0],9)+pin_array_row(9,attach_center);
lcd_st7789_2_8_screw_trans = xyz_to_trans([40,76.4,0]/2);

lcd_st7789_2_8_display_hgt = 3.4;
lcd_st7789_2_8_display_crn_r = 0;
lcd_st7789_2_8_display_crn_trans = xyz_to_trans(lcd_st7789_2_8_pcb_dim/2)-outset_xxyy_to_trans(1.6,1.6,4.9,5.6)-outset_to_trans(lcd_st7789_2_8_display_crn_r);

lcd_st7789_2_8_window_crn_r = 0;
lcd_st7789_2_8_window_crn_trans = lcd_st7789_2_8_display_crn_trans-outset_xxyy_to_trans(3.3,3.3,2.6,8.8)-outset_to_trans(lcd_st7789_2_8_window_crn_r);

lcd_st7789_2_8_btm_component_trans = let(pcb_crn_trans=xyz_to_trans(lcd_st7789_2_8_pcb_dim/2)) [
    // xyz_to_trans(lcd_st7789_2_8_pcb_dim/2)-outset_xxyy_to_trans(7,7,3,18),
    pcb_crn_trans-outset_xxyy_to_trans(39,3.8,25.5,44), //misc passive components
    pcb_crn_trans-outset_xxyy_to_trans(4.4,44.1,30.4,44), //misc passive components
    pcb_crn_trans-outset_xxyy_to_trans(11.7,11.7,7.1,66.4), //top frp connector
    pcb_crn_trans-outset_xxyy_to_trans(13.9,13.9,52,2), //bottom frp connectors
    (pcb_crn_trans-outset_xxyy_to_trans(1.6,48.6,14.9,61.5))*ident_xyz(1,1,0), //metal shell mounting tabs
    (pcb_crn_trans-outset_xxyy_to_trans(1.6,48.6,14.9,61.5))*ident_xyz(1,-1,0), //metal shell mounting tabs
    (pcb_crn_trans-outset_xxyy_to_trans(1.6,48.6,14.9,61.5))*ident_xyz(-1,1,0), //metal shell mounting tabs
    (pcb_crn_trans-outset_xxyy_to_trans(1.6,48.6,14.9,61.5))*ident_xyz(-1,-1,0), //metal shell mounting tabs
];
lcd_st7789_2_8_btm_component_z = list_add([
    // 1.6+lcd_st7789_2_8_pcb_dim.z,
    1.8,
    0.4,
    2.2,
    2.2,
    0.7,
    0.7,
    0.7,
    0.7,
],lcd_st7789_2_8_pcb_dim.z);

module lcd_st7789_2_8_placeholder() {
    component_placeholder(lcd_st7789_2_8_pcb_dim,lcd_st7789_2_8_pcb_crn_r,lcd_st7789_2_8_screw_trans,lcd_st7789_2_8_pin_loc,[],[],true);
    color("#333333") cylinder_bev(max(lcd_st7789_2_8_display_crn_r,0.01),lcd_st7789_2_8_display_hgt,0,min(bev_s,lcd_st7789_2_8_display_crn_r),lcd_st7789_2_8_display_crn_trans);
}


/**
 * 2.8" ILI9431 LCD display
 * https://www.lcdwiki.com/2.8inch_SPI_Module_ILI9341_SKU:MSP2807
 */
lcd_ili9431_2_8_pcb_dim = [50,81.6,1.6];
lcd_ili9431_2_8_pcb_crn_r = 0;
lcd_ili9431_2_8_pin_loc = concat(
    vec_to_array(lcd_ili9431_2_8_pcb_dim/2*ident_xyz(0,1,0)-[0,2,0],14)+pin_array_row(14),
    vec_to_array(lcd_ili9431_2_8_pcb_dim/2*ident_xyz(0,-1,0)-[0,-2,0],4)+pin_array_row(4),
);
lcd_ili9431_2_8_screw_trans = xyz_to_trans([44,76,0]/2);

lcd_ili9431_2_8_display_hgt = 4.4;
lcd_ili9431_2_8_display_crn_r = 0;
lcd_ili9431_2_8_display_crn_trans = xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(0,0,6,6.5)-outset_to_trans(lcd_ili9431_2_8_display_crn_r);

lcd_ili9431_2_8_window_crn_r = 0;
lcd_ili9431_2_8_window_crn_trans = lcd_ili9431_2_8_display_crn_trans-outset_xxyy_to_trans(1.6,1.6,1.6,3.6)-outset_to_trans(lcd_ili9431_2_8_window_crn_r);

lcd_ili9431_2_8_btm_component_trans = [
    xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(6.7,12.9,50.4,8.8),
    xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(24.8,0,27.7,42.6),
    xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(30.3,0-20,21.9,27.8), //sdtf card holder
];
lcd_ili9431_2_8_btm_component_z = [
    0.8,
    0.8,
    3.0,
]+[1,1,1]*(lcd_ili9431_2_8_pcb_dim.z+(-4+4.4));

// lcd_ili9431_2_8_window_crn_trans = xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(1.6,1.6,10.3,7.5);
// lcd_ili9431_2_8_body_crn_trans = xyz_to_trans(lcd_ili9431_2_8_pcb_dim/2)-outset_xxyy_to_trans(0,0,5.5,5.9);

module lcd_ili9431_2_8_placeholder() {
    pcb_dim = lcd_ili9431_2_8_pcb_dim;
    pcb_crn_r = lcd_ili9431_2_8_pcb_crn_r;
    pin_loc = lcd_ili9431_2_8_pin_loc;
    screw_trans = lcd_ili9431_2_8_screw_trans;

    material_pcb_red() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    material_plastic_black() difference() {
        cylinder_bev(max(lcd_ili9431_2_8_display_crn_r,0.2),lcd_ili9431_2_8_display_hgt,0,0.2,lcd_ili9431_2_8_display_crn_trans-outset_to_trans(0.2));
        cylinder_oh_bev_co_through(lcd_ili9431_2_8_window_crn_r,lcd_ili9431_2_8_display_hgt,0.01,0.2,0.01,lcd_ili9431_2_8_window_crn_trans);
    }

    material_lcd() difference() {
        cylinder_bev(lcd_ili9431_2_8_window_crn_r+0.5,lcd_ili9431_2_8_display_hgt-0.5,0,0,lcd_ili9431_2_8_window_crn_trans);
    }

    material_nickel() {
        translate([0,0,-pcb_dim.z-0.05]) cylinder_bev(0.05,0.05,0.05,0,xyz_to_trans(pcb_dim/2)-outset_xxyy_to_trans(pcb_dim.x-3.2,1.3,21.9,27.9));
        translate([0,0,-pcb_dim.z-0.05]) cylinder_bev(0.05,0.05,0.05,0,xyz_to_trans(pcb_dim/2)-outset_xxyy_to_trans(pcb_dim.x-17.5,14.8,24.4,27.9));


        translate([pcb_dim.x/2-0.5,0,-pcb_dim.z]) rotate([0,-90,0]) {
            sdslot_crn_vertices = xyz_to_trans([3.0,pcb_dim.y,0]/2,attach_left)-outset_to_trans(0.2)-outset_xxyy_to_trans(0,0,24.5,30.5);
            hull() {
                cylinder_bev(0.2,8.9,0,0,sdslot_crn_vertices);
                cylinder_bev(0.2,8.9+2.3,0,0,sdslot_crn_vertices-outset_xxyy_to_trans(0,0,2.3,0));
            }
            cylinder_bev(0.2,16.8,0,0,sdslot_crn_vertices-outset_xxyy_to_trans(0,0,2.3,0));
        }
    }
}



/**
 * 0.96" OLED display
 */

oled_0_96_pcb_dim = [26,26,1.0];
oled_0_96_pcb_crn_r = 0;
oled_0_96_pin_loc = vec_to_array(oled_0_96_pcb_dim/2*ident_xyz(0,-1,0)+[0,1.5,0],4)+pin_array_row(4);
oled_0_96_screw_trans = [];

oled_0_96_display_hgt = 2.0;
oled_0_96_display_crn_r = 0;
oled_0_96_display_crn_trans = xyz_to_trans(oled_0_96_pcb_dim/2)-outset_xxyy_to_trans(0.6,0.6,4.4,4.4)-outset_to_trans(oled_0_96_display_crn_r);

oled_0_96_window_crn_r = 0;
oled_0_96_window_crn_trans = xyz_to_trans(oled_0_96_pcb_dim/2)-outset_xxyy_to_trans(1.2,1.2,5.5,8.5);

oled_0_96_btm_component_trans = [
    xyz_to_trans(oled_0_96_pcb_dim/2)-outset_xxyy_to_trans(0.8,0.8,9.4,13-4), //misc passive components
    xyz_to_trans(oled_0_96_pcb_dim/2)-outset_xxyy_to_trans(6.7,6.7,4.5,13), //misc passive components
    xyz_to_trans(oled_0_96_pcb_dim/2)-outset_xxyy_to_trans(1.4,1.4,16,-0.5), //ribbon cable
];
oled_0_96_btm_component_z = [
    1.2,
    1.2,
    0.6,
]+[1,1,1]*(oled_0_96_pcb_dim.z);

/**
 * ST7567A SPI LCD Display
 * https://www.tztstore.com/goods/show-6385.html
 */

lcd_st7567a_pcb_dim = [46.9,34.5,1.2];
lcd_st7567a_pcb_crn_r = 0;
lcd_st7567a_pin_loc = vec_to_array(lcd_st7567a_pcb_dim/2*ident_xyz(0,-1,0)-[0,-1.5,0],10)+pin_array_row(10,attach_center);
lcd_st7567a_screw_trans = [];

lcd_st7567a_display_hgt = 4.2;
lcd_st7567a_display_crn_r = 0;
lcd_st7567a_display_crn_trans = xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(0.7,0.7,3.8,0.7)-outset_to_trans(lcd_st7567a_display_crn_r);

lcd_st7567a_window_crn_r = 0.5;
lcd_st7567a_window_crn_trans = lcd_st7567a_display_crn_trans+outset_to_trans(lcd_st7567a_display_crn_r)-outset_to_trans(lcd_st7567a_window_crn_r)-outset_xxyy_to_trans(3,3,2.5,7.3);

lcd_st7567a_btm_component_trans = [
    xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(11.2,11.2,9.3,15.2), //misc components
    xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(4.4,37.4-2,2.2,28.5), //tab for metal screen housing
    xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(4.4,37.4,30.9,0.2), //tab for metal screen housing
    (xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(4.4,37.4-2,2.2,28.5))*ident_xyz(-1,1,0), //tab for metal screen housing
    (xyz_to_trans(lcd_st7567a_pcb_dim/2)-outset_xxyy_to_trans(4.4,37.4,30.9,0.2))*ident_xyz(-1,1,0), //tab for metal screen housing
];
lcd_st7567a_btm_component_z = [
    1.0+lcd_st7567a_pcb_dim.z,
    2.4+lcd_st7567a_pcb_dim.z,
    2.4+lcd_st7567a_pcb_dim.z,
    2.4+lcd_st7567a_pcb_dim.z,
    2.4+lcd_st7567a_pcb_dim.z,
];

module lcd_st7567a_placeholder() {
    pcb_dim = lcd_st7567a_pcb_dim;
    pcb_crn_r = lcd_st7567a_pcb_crn_r;
    pin_loc = lcd_st7567a_pin_loc;
    screw_trans = lcd_st7567a_screw_trans;

    material_pcb_blue() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    material_plastic_black() difference() {
        cylinder_bev(max(lcd_st7567a_display_crn_r,0.2),lcd_st7567a_display_hgt,0,0.2,lcd_st7567a_display_crn_trans-outset_to_trans(0.2));
        cylinder_oh_bev_co_through(lcd_st7567a_window_crn_r,lcd_st7567a_display_hgt,0.01,0.2,0,lcd_st7567a_window_crn_trans);
    }

    material_lcd() difference() {
        cylinder_bev(lcd_st7567a_window_crn_r+0.5,lcd_st7567a_display_hgt-0.5,0,0,lcd_st7567a_window_crn_trans);
    }
}

/**
 * ST77916 QSPI 1.5" Round LCD display
 *
 */
lcd_st77916_1_53_pcb_dim = [41.4,49.4,1.2];
lcd_st77916_1_53_pcb_rect_dim = lcd_st77916_1_53_pcb_dim*ident_xyz(0,1,1)+[28.6,0,0];

lcd_st77916_1_53_pcb1_crn_vertices = vec_to_array([0,lcd_st77916_1_53_pcb_dim.y/2-lcd_st77916_1_53_pcb_dim.x/2,0],$fn)+points_reg_polygon_point($fn)*lcd_st77916_1_53_pcb_dim.x/2;
lcd_st77916_1_53_pcb2_crn_vertices = xyz_to_trans(lcd_st77916_1_53_pcb_rect_dim/2)-outset_xxyy_to_trans(0,0,0,lcd_st77916_1_53_pcb_dim.x/2);

lcd_st77916_1_53_pin_loc = let(pcb_dim=lcd_st77916_1_53_pcb_dim) vec_to_array((pcb_dim/2-[0,1.75,0])*ident_xyz(0,-1,0),11)+pin_array_row(11);
lcd_st77916_1_53_btm_component_trans = let(pcb_dim=lcd_st77916_1_53_pcb_dim,pcb_crn_trans=xyz_to_trans(pcb_dim/2)) [
    pcb_crn_trans-outset_xxyy_to_trans(10,12,34,6.6), //misc components;
    pcb_crn_trans-outset_xxyy_to_trans(10,6.8,34,9.6), //misc components;
    pcb_crn_trans-outset_xxyy_to_trans(31.6,3,23,15.3), //side ribbon connector;
    pcb_crn_trans-outset_xxyy_to_trans(13.2,13.2,5,15.3), //top ribbon connector and ribbon cable;
];
lcd_st77916_1_53_btm_component_z = [
    1,
    1,
    2,
    2,
];

module lcd_st77916_1_53_pcb_co(pcb_co_depth=lcd_st77916_1_53_pcb_dim.z) {
    cylinder_bev_co_blind_downwards(0,pcb_co_depth,0,bev_m,clr_pcb,lcd_st77916_1_53_pcb1_crn_vertices);
    translate([0,-lcd_st77916_1_53_pcb_dim.x/2/2,0]) component_pcb_co(lcd_st77916_1_53_pcb_rect_dim*ident_xyz(1,1,0)-[0,lcd_st77916_1_53_pcb_dim.x/2,0]+[0,0,pcb_co_depth],0);
}

module lcd_st77916_1_53_placeholder() {
    pcb_dim = lcd_st77916_1_53_pcb_dim;
    pcb_crn_r = 0;
    pin_loc = lcd_st77916_1_53_pin_loc;
    btm_component_trans = lcd_st77916_1_53_btm_component_trans;

    echo(lcd_st77916_1_53_pcb_rect_dim,pin_loc);

    material_pcb_blue() intersection() {
        pcb_placeholder(lcd_st77916_1_53_pcb_dim,pcb_crn_r,[],pin_loc);
        translate([0,0,-lcd_st77916_1_53_pcb_dim.z]) {
            cylinder_bev(0.01,lcd_st77916_1_53_pcb_dim.z,0,0,lcd_st77916_1_53_pcb1_crn_vertices);
            cylinder_bev(0.01,lcd_st77916_1_53_pcb_dim.z,0,0,lcd_st77916_1_53_pcb2_crn_vertices);
        }
    }
    material_lcd() cylinder_bev(0.01,2.5,0,0,lcd_st77916_1_53_pcb1_crn_vertices);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);
}


/**
 * MAX7219 7-segment 8-digit 0.36" display
 */

max7219_display_pcb_dim = [82.6,15,1.6];
max7219_display_pcb_crn_r = 0;
max7219_display_pin_loc = concat(
    vec_to_array(max7219_display_pcb_dim/2*ident_xyz(1,0,0)-[7.5,0,0],5)+pin_array_row(5)*rotation_matrix(90),
    vec_to_array(max7219_display_pcb_dim/2*ident_xyz(-1,0,0)-[-7.8,0,0],5)+pin_array_row(5)*rotation_matrix(90),
);
max7219_display_screw_trans = xyz_to_trans([76.3,8.6,0]/2);

max7219_display_hgt = 11;
max7219_display_crn_r = 0;
max7219_display_crn_trans = xyz_to_trans(max7219_display_pcb_dim/2)-outset_xxyy_to_trans(12.3,9.2,0.5,0.5)-outset_to_trans(max7219_display_crn_r);

max7219_btm_component_trans = [
    xyz_to_trans(max7219_display_pcb_dim/2)-outset_xxyy_to_trans(20.6,17,1.7,1.7), //IC and led pins
    xyz_to_trans(max7219_display_pcb_dim/2)-outset_xxyy_to_trans(13.6,max7219_display_pcb_dim.x/2,6,3.3), //misc diode
];
max7219_btm_component_z = [
    max7219_display_pcb_dim.z+2.4,
    max7219_display_pcb_dim.z+1.4,
];

module max7219_display_placeholder() {
    pcb_dim = max7219_display_pcb_dim;
    pcb_crn_r = max7219_display_pcb_crn_r;
    pin_loc = max7219_display_pin_loc;
    screw_trans = max7219_display_screw_trans;

    segment_polygons = [
        [[2.45411,11.04539], [2.19521,10.81439], [2.69648,10.28729], [5.4436,10.28729], [6.0663,10.83145], [5.86062,11.04539]],
        [[9.93789,11.04539], [9.679,10.81439], [10.18026,10.28729], [12.92738,10.28729], [13.55008,10.83145], [13.34441,11.04539]],
        [[17.43873,11.04539], [17.17931,10.81439], [17.68109,10.28729], [20.42821,10.28729], [21.05091,10.83145], [20.84524,11.04539]],
        [[24.91114,11.04539], [24.65173,10.81439], [25.1535,10.28729], [27.90062,10.28729], [28.52332,10.83145], [28.31765,11.04539]],
        [[1.9358,10.59994], [1.67638,10.386], [1.38338,7.13142], [1.60869,6.90042], [2.21485,7.44457], [2.45411,10.0594]],
        [[6.29212,10.59994], [5.66942,10.04235], [5.42706,7.42752], [5.91127,6.90042], [6.20479,7.14847], [6.49779,10.386]],
        [[9.41958,10.59994], [9.16016,10.386], [8.86716,7.13142], [9.09247,6.90042], [9.69863,7.44457], [9.93789,10.0594]],
        [[13.7759,10.59994], [13.1532,10.04235], [12.91084,7.42752], [13.39556,6.90042], [13.68857,7.14847], [13.98158,10.386]],
        [[16.92041,10.59994], [16.661,10.386], [16.36799,7.13142], [16.5933,6.90042], [17.19947,7.44457], [17.43873,10.0594]],
        [[21.27622,10.59994], [20.65352,10.04235], [20.41116,7.42752], [20.89588,6.90042], [21.18889,7.14847], [21.48189,10.386]],
        [[24.39283,10.59994], [24.13341,10.386], [23.84041,7.13142], [24.06571,6.90042], [24.67188,7.44457], [24.91114,10.0594]],
        [[28.74915,10.59994], [28.12645,10.04235], [27.88409,7.42752], [28.36829,6.90042], [28.66182,7.14847], [28.95482,10.386]],
        [[2.28255,7.04977], [1.83451,6.67253], [2.17816,6.29477], [5.22139,6.29477], [5.66942,6.68906], [5.30562,7.04977]],
        [[9.76633,7.04977], [9.31829,6.67253], [9.66194,6.29477], [12.70517,6.29477], [13.1532,6.68906], [12.7894,7.04977]],
        [[17.26665,7.04977], [16.81861,6.67253], [17.16278,6.29477], [20.20549,6.29477], [20.65352,6.68906], [20.29023,7.04977]],
        [[24.73958,7.04977], [24.29154,6.67253], [24.63519,6.29477], [27.67841,6.29477], [28.12645,6.68906], [27.76265,7.04977]],
        [[1.59215,6.44102], [1.29604,6.19607], [1.00304,2.9725], [1.21181,2.75856], [1.83451,3.31666], [2.07378,5.93149]],
        [[5.89473,6.44102], [5.27203,5.90048], [5.04672,3.28566], [5.56503,2.7415], [5.8074,2.9725], [6.12004,6.21002]],
        [[9.07593,6.44102], [8.77983,6.19607], [8.48682,2.9725], [8.69559,2.75856], [9.31829,3.31666], [9.55756,5.93149]],
        [[13.37851,6.44102], [12.75581,5.90048], [12.5305,3.28566], [13.04882,2.7415], [13.29118,2.9725], [13.60382,6.21002]],
        [[16.57677,6.44102], [16.28066,6.19607], [15.98765,2.9725], [16.19591,2.75856], [16.81861,3.31666], [17.05839,5.93149]],
        [[20.87935,6.44102], [20.25664,5.90048], [20.03082,3.28566], [20.54965,2.7415], [20.79201,2.9725], [21.10465,6.21002]],
        [[24.04918,6.44102], [23.75307,6.19607], [23.46007,2.9725], [23.66884,2.75856], [24.29154,3.31666], [24.5308,5.93149]],
        [[28.35176,6.44102], [27.72906,5.90048], [27.50375,3.28566], [28.02206,2.7415], [28.26442,2.9725], [28.57707,6.21002]],
        [[6.63835,3.15285], [6.29212,3.02055], [6.15363,2.67691], [6.29212,2.34721], [6.63835,2.2175], [6.99906,2.34721], [7.13703,2.67691], [6.99906,3.02055]],
        [[14.12214,3.15285], [13.7759,3.02055], [13.63741,2.67691], [13.7759,2.34721], [14.12214,2.2175], [14.48284,2.34721], [14.62081,2.67691], [14.48284,3.02055]],
        [[21.62297,3.15285], [21.27622,3.02055], [21.13824,2.67691], [21.27622,2.34721], [21.62297,2.2175], [21.98367,2.34721], [22.12165,2.67691], [21.98367,3.02055]],
        [[28.99978,3.15285], [28.65303,3.02055], [28.51506,2.67691], [28.65303,2.34721], [28.99978,2.2175], [29.36048,2.34721], [29.49846,2.67691], [29.36048,3.02055]],
        [[2.05672,3.07125], [1.43712,2.51366], [1.64279,2.2992], [5.04672,2.2992], [5.30562,2.52761], [4.80436,3.07125]],
        [[9.5405,3.07125], [8.9209,2.51366], [9.12657,2.2992], [12.5305,2.2992], [12.7894,2.52761], [12.28814,3.07125]],
        [[17.04134,3.07125], [16.42174,2.51366], [16.62741,2.2992], [20.03082,2.2992], [20.29023,2.52761], [19.78846,3.07125]],
        [[24.51375,3.07125], [23.89415,2.51366], [24.09982,2.2992], [27.50375,2.2992], [27.76265,2.52761], [27.26139,3.07125]],
        [[0.01964,0.04508], [0.01964,8e-05], [0.06464,8e-05], [0.06464,0.04508]],
        [[7.50342,0.04508], [7.50342,8e-05], [7.54842,8e-05], [7.54842,0.04508]],
        [[15.00425,0.04508], [15.00425,8e-05], [15.04925,8e-05], [15.04925,0.04508]],
    ];

    material_pcb_green() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    translate([12.3-9.2,0,0]/2) let(led3461as_dim=[30,14,7.2],led3461as_pin_loc=pin_array_dil(10,10.16)*rotation_matrix(90)) for(it=list_x_to_vec([-1,1]*(60.6/4))) translate(it) {
        translate([0,0,max7219_display_hgt]-led3461as_dim/2*ident_xyz(1,1,0)) {
            material_plastic_white() translate([0,0,-led3461as_dim.z]) cube(led3461as_dim+[0,0,-0.2]);
            material_plastic_black() translate([0,0,-0.2]) difference() {
                cube(led3461as_dim*ident_xyz_xy+[0,0,0.2]);
                translate([0,0,-1]) for(segment_vertices=segment_polygons) linear_extrude(height=10) polygon(segment_vertices);
            }
            material_led_emitter() translate([0,0,-0.2]+[1,1,0]*0.1) {
                cube(led3461as_dim*ident_xyz_xy-[2,2,0]*0.1+[0,0,0.1]);
            }
        }
        for(it2=led3461as_pin_loc) translate(it2) pin_header_placeholder_upwards();
        for(it2=led3461as_pin_loc) pcb_hole_placeholder(pcb_dim,it2);
    }

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    //     cylinder_oh_bev_co_through(lcd_st7567a_window_crn_r,lcd_st7567a_display_hgt,0.01,0.2,0,lcd_st7567a_window_crn_trans);

    // material_lcd() difference() {
    //     cylinder_bev(lcd_st7567a_window_crn_r+0.5,lcd_st7567a_display_hgt-0.5,0,0,lcd_st7567a_window_crn_trans);
    // }
}