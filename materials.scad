/**
 * Colors for common materials
 */


/**
 * Selective rendering based on material
 * 
 * This can be used to only render a specific material
 * The intent is to be able to render multiple STL files, which could then be imported into blender and assigned material properties, and so create more photo-realistic rendered images
 *
 * eg: define this at the start of your SCAD file to only show the stainless steel parts
 * show_only_material == "stainless_steel";
 */

module show_material(material_color) {
    if(is_undef(show_only_material)) {
        if(!is_undef(list_materials) && list_materials) echo(str("[MATERIAL] ",parent_module()));

        color(material_color) children();
    } else {
        if(str("material_",show_only_material) == parent_module()) color(material_color) children();
    }
}


module material_brass() show_material("#E1C16E") children();
module material_nickel() show_material("#EFF4F7") children();
module material_stainless_steel() show_material("#CBD1D8") children();
module material_stainless_steel_black_oxide() show_material("#333333") children();
module material_aluminium() show_material("#A9ACB6") children();
module material_gold() show_material("#f5f0bf") children();

module material_plastic_black() show_material("#333333") children();
module material_plastic_white() show_material("#ffffff") children();
module material_plastic_grey()  show_material("#ffffff") children();
module material_plastic_red()   show_material("#e2422a") children();
module material_plastic_blue()  show_material("#377db1") children();
module material_plastic_green() show_material("#50b337") children();

module material_rubber_black() show_material("#333333") children();

module material_pcb_black()  show_material("#333333") children();
module material_pcb_white()  show_material("#ffffff") children();
module material_pcb_green()  show_material("#357922") children();
module material_pcb_blue()   show_material("#2149D1") children();
module material_pcb_purple() show_material("#B653B7") children();
module material_pcb_red()   show_material("#AB2A1B") children();

module material_lcd() show_material("#6d7f8b") children();

module material_led_emitter() show_material("#eaea4e") children();

module material_3dprint(3dprint_color) show_material(3dprint_color) children();


module material_by_name(material_name="stainless_steel") {
    if(material_name == "brass")           material_brass() children();
    if(material_name == "nickel")          material_nickel() children();
    if(material_name == "stainless_steel") material_stainless_steel() children();
    if(material_name == "stainless_steel_black_oxide") material_stainless_steel_black_oxide() children();
    if(material_name == "aluminium")       material_aluminium() children();
    if(material_name == "gold")            material_gold() children();

    if(material_name == "plastic_black")   material_plastic_black() children();
    if(material_name == "plastic_white")   material_plastic_white() children();
    if(material_name == "plastic_grey")    material_plastic_grey() children();
    if(material_name == "plastic_red")     material_plastic_red() children();
    if(material_name == "plastic_blue")    material_plastic_blue() children();
    if(material_name == "plastic_green")   material_plastic_green() children();

    if(material_name == "pcb_black")   material_pcb_black() children();
    if(material_name == "pcb_white")   material_pcb_white() children();
    if(material_name == "pcb_green")   material_pcb_green() children();
    if(material_name == "pcb_blue")    material_pcb_blue() children();
    if(material_name == "pcb_purple")  material_pcb_purple() children();
    if(material_name == "pcb_red")     material_pcb_red() children();
}