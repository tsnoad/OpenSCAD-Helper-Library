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
max7219_display_crn_trans = xyz_to_trans(max7219_display_pcb_dim/2)-outset_xxyy_to_trans(13,9,1,1)-outset_to_trans(max7219_display_crn_r);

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

    material_pcb_green() pcb_placeholder(pcb_dim,pcb_crn_r,screw_trans,pin_loc);

    material_plastic_white() cylinder_bev(max(max7219_display_crn_r,0.01),max7219_display_hgt-0.2,0,0,max7219_display_crn_trans);
    material_plastic_black() translate([0,0,max7219_display_hgt-0.2]) cylinder_bev(max(max7219_display_crn_r,0.01),0.2,0,0,max7219_display_crn_trans);

    for(it=pin_loc) pcb_hole_placeholder(pcb_dim,it);

    //     cylinder_oh_bev_co_through(lcd_st7567a_window_crn_r,lcd_st7567a_display_hgt,0.01,0.2,0,lcd_st7567a_window_crn_trans);

    // material_lcd() difference() {
    //     cylinder_bev(lcd_st7567a_window_crn_r+0.5,lcd_st7567a_display_hgt-0.5,0,0,lcd_st7567a_window_crn_trans);
    // }
}