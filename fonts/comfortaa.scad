use <comfortaa/fonts/TTF/Comfortaa-Bold.ttf>

// translate([0,0,0]) font_comfortaa_bold("I",2000,"center");

module font_comfortaa_bold(text_string="Text",stroke_width=w2,param_halign="left",param_valign="center") {
    param_font = "Comfortaa-Bold";
    font_scale = 1/1.444;
    
    scale(stroke_width*font_scale) {
        text(str(text_string),font=param_font,halign=param_halign,valign=param_valign);
    }
}