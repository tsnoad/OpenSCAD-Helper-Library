/*
 * NodeMCU Devkit V2
 */
nodemcu_v1_pcb_dim = [25.9,48,1.6];
nodemcu_v1_pcb_crn_r = 2;
nodemcu_v1_pin_loc = pin_array_dil(30,9*2.54,attach_center);
nodemcu_v1_screw_trans = xyz_to_trans([21,43.5,0]/2);


/*
 * ESP32-S3 Dev Kit
 */
esp32s3_devkit_pcb_dim = [28,59.4,1.6]+[0,5,0];
esp32s3_devkit_pcb_crn_r = 0.5;
esp32s3_devkit_pin_loc = vec_to_array(-[0,5,0]/2,2*21)+pin_array_dil(2*21,10*2.54,attach_center);
esp32s3_devkit_screw_trans = [];


/*
 * ESP32-C3 Supermini MCU
 */
esp32c3_supermini_pcb_dim = [17.8,22.7,1.0];
esp32c3_supermini_crn_r = 0;
esp32c3_supermini_screw_loc = [];
esp32c3_supermini_pin_loc = concat(
    [for(ixm=[-1,1])for(ip=[0:8-1])-[ixm*(7-1),8-1,0]/2*2.54+[0,(3.3-1.6)/2,0]+[0,ip,0]*2.54],
);

// esp32c3_supermini_button_loc = [];
//[for(ix=[-1,1])for(ip=[0:7])[ix*(7/2-0.5)*2.54,(3.3-1.6)/2+(-(8/2-0.5)+ip)*2.54,0]],
    
esp32c3_supermini_top_component_trans = [
    xyz_to_trans(esp32c3_supermini_pcb_dim/2)-outset_xxyy_to_trans(2.4,2.4,3.1,0),
    xyz_to_trans(esp32c3_supermini_pcb_dim/2)-outset_xxyy_to_trans(5.8,5.8,0.4,0),
];
esp32c3_supermini_top_component_z = [
    2,
    1,
];
