// TJArm V0.1: parametric concept skeleton, millimeters
// Reference: MeArm linkage principle, independently dimensioned.
// NOT production CAD. No complete servo mounting or collision checks.
part = "preview"; // preview, base, upper, forearm, rocker, tie, fit_coupon
L1=70; L2=65; r=24; H=65; t=3; hole=3.2;
alpha=70; beta=-20;
$fn=64;
O=[0,H]; A=O+L1*[cos(alpha),sin(alpha)];
B=O+r*[cos(beta),sin(beta)]; C=A+B-O;
E=A+L2*[cos(beta),sin(beta)];
assert(L2>r);
assert(alpha-beta>=35 && alpha-beta<=140, "Avoid linkage singularity");
module capsule(p,q,w){hull(){translate(p)circle(d=w);translate(q)circle(d=w);}}
module bar(l,w=12,ends=[0,70]){
 difference(){capsule([0,0],[l,0],w);
 for(x=ends)translate([x,0])circle(d=hole);}
}
module base2d(){
 difference(){hull(){for(x=[-54,54],y=[-44,44])translate([x,y])circle(r=6);}
 for(x=[-50,50],y=[-40,40])translate([x,y])circle(d=3.5);}
}
module fit_coupon(){
 difference(){square([45,30],center=true);square([23.6,12.8],center=true);
 for(x=[-17,17])translate([x,0])circle(d=2.2);}
}
module sidebar(p,q,w,z,c){
 color(c)translate([0,0,z])linear_extrude(t)difference(){
 capsule(p,q,w); for(v=[p,q])translate(v)circle(d=hole);}
}
module preview(){
 // Side view in XY, Z separates linkage planes; conceptual only.
 color("gray")translate([-60,-3,-22])cube([120,3,44]);
 color("slategray")translate([-10,0,-18])cube([20,H,36]);
 sidebar(O,A,14,-12,"royalblue");
 sidebar(O,A,14,10,"royalblue");
 sidebar(O,B,12,17,"orange");
 sidebar(B,C,10,17,"seagreen");
 color("tomato")translate([0,0,10])linear_extrude(t)difference(){
 capsule(A,E,14);for(v=[A,C,E])translate(v)circle(d=hole);}
 color("dimgray")translate([E[0],E[1],8])rotate([0,0,beta])cube([26,14,15],center=true);
 for(p=[O,A,B,C])color("silver")translate([p[0],p[1],-14])cylinder(h=36,d=3);
}
if(part=="preview")preview();
else if(part=="base")linear_extrude(t)base2d();
else if(part=="upper")linear_extrude(t)bar(L1,14,[0,L1]);
else if(part=="forearm")linear_extrude(t)bar(L2,14,[0,r,L2]);
else if(part=="rocker")linear_extrude(t)bar(r,12,[0,r]);
else if(part=="tie")linear_extrude(t)bar(L1,10,[0,L1]);
else if(part=="fit_coupon")linear_extrude(t)fit_coupon();
