module heatset_insert_m3_50_50_placeholder() {
    heatset_insert_placeholder(3,5,5);
}

module heatset_insert_placeholder(d_thread=3,d_out=5,l=5) {
    d = d_out; //outer diameter
    d1 = 4.12/5*d; //root diameter
    d2 = 4.17/5*d; //pilot diameter
    
    l2 = 0.7/5.5*l; //knurled ring
    l3 = 0.7/5.5*l; //gab between knurled rings
    l4 = 1.7/5.5*l; //knurled ring
    l5 = 0.7/5.5*l;
    l6 = 1.7/5.5*l;

    circum = d*pi;
    dep = (d-d1)/2*tan(57.5);
    n = floor(circum/dep/2);
    echo(circum,n);

    points = [for(i=[0:n-1]) for(j=[0,1]) let(a=360/(2*n)*(2*i+j),r=(d-j*(d-d1))/2) r*[sin(a),cos(a)]];

    material_brass() mirror([0,0,1]) difference() {
        union() {
            cylinder_bev(d1/2,l);
            linear_extrude(height=l6,twist=l6/1*360/n,convexity=10) polygon(points);
            translate([0,0,l6+l5]) intersection() {
                linear_extrude(height=l4,twist=-l4/1*360/n,convexity=10) polygon(points);
                cylinder_bev(d/2,l4,0,d/2-d1/2);
            }
            translate([0,0,l-l2]) cylinder_bev(d2/2,l2);
        }

        let(d_maj=3,p=0.5,d_min=thread_iso68_d_min(d_maj,p)) {
            thread_iso68_positive(l,d_maj,p);
            cylinder_bev_co_through(d_min/2,l,0.2+(d_maj-d_min)/2,(d_maj-d_min)/2,$fn=16*2);
        }
    }
}