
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

module thread_uts_positive(len_mm=5,d_maj_inches=3,threads_per_inch=0.5) {
    d_maj = d_maj_inches / 25.4; //major diameter in mm
    p = threads_per_inch / 25.4; //pitch in mm
    
    thread_iso68_positive(len_mm,d_maj,p);
}

jisb1125_data = [
    //size, p,      d1,     d2,     c,      y
    [3,     1.2,    3.15,   2.18,   0.1,    3.5,],
    [3.5,   1.4,    3.6,    2.51,   0.1,    4.2,],
];

function jisb1125_search(size) = let(i=search([size],jisb1125_data,1,0)) assert(len(i) > 0 && i[0] != undef) jisb1125_data[i[0]];