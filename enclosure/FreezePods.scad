// FreezePods V12 | V10 base unchanged; right guide correction and longer flat tips
part="assembly"; // base, lid, pusher, assembly
$fn=96;
board_w=50; board_h=40; board_r=3; pcb=1.5;
fit=0.25; // clearance PER SIDE
button_points=[[-20.75,-0.35],[18.55,-0.35]]; // V11 left unchanged; right +0.8 mm from photo
button_height=4.228; // STEP cap top relative to LED-side PCB face
button_gap=0; // tips rest on buttons without preload
travel=0.43; // +0.25 mm reach; nominal stop, verify actual switch travel
D=90; wall=3; floor=3; board_z=24; base_h=board_z+pcb+0.6;
roof_under=board_z+pcb+button_height+button_gap+1.9;
roof=3; roof_top=roof_under+roof;
skirt=7; skirt_clear=0.10; lid_r=D/2+skirt_clear+2.4; // radial clearance; adjust for printer
seat_inner=D/2-wall+0.25;
ring_od=80; ring_id=31; ring_t=4.5;
leg_d=6.2; guide_d=6.6; // 0.2 mm radial clearance
leg_shorten=0; // optional additional shortening
button_cup_d=3.6; // STEP cap diameter 3.2 mm
button_cup_depth=0; // flat contact; preserves effective reach
// LED face up, USB toward +Y: battery socket is at negative X, positive Y.
// Original four corner locations. Narrow only the connector-side support.
supports=[[-25,17],[-25,-17],[25,-17],[25,17]];
pocket_w=51.8; pocket_h=41.8; pocket_r=1.5; // independent of nominal board and button geometry
connector_post_inner_x=-24.8; // full-height inner edge; adjust after measuring socket
usb_notch=false; // enable if cable access is wanted
rest_z=roof_top+travel;
tip_z=board_z+pcb+button_height+button_gap;
leg_len=rest_z-tip_z+button_cup_depth-leg_shorten;
actual_rest_z=rest_z-leg_shorten;
module rounded(w,h,r,z){ linear_extrude(z) offset(r=r) square([w-2*r,h-2*r],center=true); }
module at_buttons(){for(pt=button_points) translate([pt[0],pt[1],0]) children();}
module base(){
 difference(){
 union(){
 difference(){cylinder(d=D,h=base_h);translate([0,0,floor])cylinder(d=D-2*wall,h=base_h);}
 // Straight, floor-supported posts. Extend outer Y edges to form a real L lip.
 // V7 post footprints, with pocket locating faces 0.2 mm closer per side.
 for(pt=supports) {
   x0=pt[0]<0?-29:20.5;
   y0=pt[1]<0?-23:12.5;
   w=pt[0]==-25 && pt[1]==17?connector_post_inner_x+29:8.5;
   translate([x0,y0,0])cube([w,10.5,base_h]);
 }

 }
 // board pocket and rounded corner geometry
 translate([0,0,board_z]) rounded(pocket_w,pocket_h,pocket_r,8);
 if(usb_notch)translate([-8,35,board_z-6])cube([16,15,12]);
 }
}
module lid_world(){
 difference(){union(){
 translate([0,0,roof_under])cylinder(r=lid_r,h=roof);
 // Plain friction-fit skirt; internal shoulder seats on the base rim.
 translate([0,0,base_h-skirt])difference(){
 cylinder(r=lid_r,h=roof_under-base_h+skirt+0.05);
 translate([0,0,-0.01])cylinder(r=D/2+skirt_clear,h=skirt+0.01);
 translate([0,0,skirt-0.01])cylinder(r=seat_inner,h=roof_under-base_h+0.08);
 }
 // Board retainers align with corner supports; light clearance above PCB.
 for(pt=[[-24,16],[-24,-16],[24,-16],[24,16]])translate([pt[0]<0?-24:24,pt[1],board_z+pcb+0.2])cylinder(d=3,h=roof_under-board_z-pcb-0.15);
 }
 // Only necessary openings: LED display and two smooth pusher guides.
 translate([0,-1.5,roof_under-0.1])rounded(22,23,2,roof+0.2);
 at_buttons()translate([0,0,roof_under-0.1])union(){cylinder(d=guide_d,h=roof+0.2);translate([0,0,roof-0.2])cylinder(d1=guide_d,d2=guide_d+0.4,h=0.3);}
 if(usb_notch)translate([-8,35,base_h-skirt-0.1])cube([16,20,roof_under-base_h+skirt-0.1]);
 }
}
module pusher(){ // print top face on bed; smooth legs point up
 union(){
 difference(){cylinder(d=ring_od,h=ring_t);translate([0,0,-0.1])cylinder(d=ring_id,h=ring_t+0.2);}
 at_buttons()translate([0,0,ring_t-0.05])union(){
 cylinder(d=leg_d,h=leg_len+0.05-0.15);
 translate([0,0,leg_len+0.05-0.15])cylinder(d1=leg_d,d2=leg_d-0.30,h=0.15);
 }
 }
}
module assembly(){color("#b6c6d4")base(); color("#d8e1e7",0.8)lid_world();color("#ed7843")translate([0,0,actual_rest_z+ring_t])rotate([180,0,0])mirror([0,1,0])pusher(); color("#225c91")translate([0,0,board_z])rounded(board_w,board_h,board_r,pcb); color("#f1dca8")translate([-21.95,11.172,board_z-4.5])cube([7.9,7.4,4.5]); color("#333333")at_buttons()translate([0,0,board_z+pcb])cylinder(d=3.2,h=button_height);}
module coupon(){difference(){translate([-25,-5,0])cube([50,10,3]);at_buttons()translate([0,0,-0.1])cylinder(d=guide_d,h=3.2);}}
if(part=="coupon")coupon();else if(part=="base")base();else if(part=="lid")translate([0,0,roof_top])rotate([180,0,0])lid_world();else if(part=="pusher")pusher();else assembly();
