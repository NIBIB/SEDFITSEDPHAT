cpname = "dome3";

cpradius = 11.0;
pathlength = 12;
fillingholeradius = 0.5;
selfsealheight = 0.2;
selfsealdist = 0.3;
fillingholeoffcenter = 0.0;
ventingholeradius = 0.2;
ventingholeoffset = -0.55;

centeraxisx = 11.0-65.0;
    centeraxisy = 11.0;
    rmin = 57.25; rmax = 72.75;//71.85;
    angle = 2.6;
    centerangle = 1;

alignmentgroovewidth = 1.75;
alignmentgroovedepth = 0.8;

domefillingdist = 1.75;



module smallsector3(ro = 72,ri=70,angleft = 0,angright =10,h=1) {
    linear_extrude(h) 
    difference(){
        //polygon([[0,-1*ro],[ro,-1*ro],[ro,ro],[0,ro]],[[0,1,2,3]]);
    polygon([[0,0],[2*ro*cos(angleft),2*ro*sin(angleft)],[2*ro*cos(angright),2*ro*sin(angright)]],[[0,1,2]]);
        circle(r=ri,$fn=500);
        difference(){
            circle(r=2*ro,$fn=500);
            circle(r=ro,$fn=500);
        }
    }
}


difference (){

translate([11,11,0]) 
    union(){
        cylinder (h=pathlength,r1=cpradius,r2=cpradius,$fn=500);
translate([-11,-11,pathlength-selfsealheight]) linear_extrude(height = 2*selfsealheight)
polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy - selfsealdist - rmin*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy - selfsealdist - rmax*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle),centeraxisy + selfsealdist- rmax*sin(centerangle )], [centeraxisx - selfsealdist + rmin*cos(centerangle),centeraxisy + selfsealdist- rmin*sin(centerangle )]], [[0,3,2,1]]);
translate([-11,-11,pathlength-selfsealheight]) linear_extrude(height = 2*selfsealheight)
polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle),centeraxisy - selfsealdist+ rmin*sin(centerangle )], [centeraxisx + selfsealdist+ rmax*cos(centerangle),centeraxisy - selfsealdist + rmax*sin(centerangle )], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy + selfsealdist + rmax*sin(centerangle+angle)], [centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy + selfsealdist + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);
        

translate([-11,-11,-1*selfsealheight]) linear_extrude(height = 2*selfsealheight)
polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy - selfsealdist - rmin*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy - selfsealdist - rmax*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle),centeraxisy + selfsealdist- rmax*sin(centerangle )], [centeraxisx - selfsealdist + rmin*cos(centerangle),centeraxisy + selfsealdist- rmin*sin(centerangle )]], [[0,3,2,1]]);
translate([-11,-11,-1*selfsealheight]) linear_extrude(height = 2*selfsealheight)
polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle),centeraxisy - selfsealdist+ rmin*sin(centerangle )], [centeraxisx + selfsealdist+ rmax*cos(centerangle),centeraxisy - selfsealdist + rmax*sin(centerangle )], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy + selfsealdist + rmax*sin(centerangle+angle)], [centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy + selfsealdist + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);

    }
translate([0,0,-1]) linear_extrude(height = 13.5)
polygon ([[centeraxisx + rmin*cos(centerangle+angle),centeraxisy - rmin*sin(centerangle+angle)], [centeraxisx + rmax*cos(centerangle+angle),centeraxisy - rmax*sin(centerangle+angle)], [centeraxisx + rmax*cos(centerangle),centeraxisy - rmax*sin(centerangle )], [centeraxisx + rmin*cos(centerangle),centeraxisy - rmin*sin(centerangle )]], [[0,3,2,1]]);
translate([centeraxisx,centeraxisy,-1]) smallsector3(rmax,rmax-1,centerangle,centerangle+angle,pathlength+2);

translate([0,0,-1]) linear_extrude(height = 13.5)
polygon ([[centeraxisx + rmin*cos(centerangle),centeraxisy + rmin*sin(centerangle )], [centeraxisx + rmax*cos(centerangle),centeraxisy + rmax*sin(centerangle )], [centeraxisx + rmax*cos(centerangle+angle),centeraxisy + rmax*sin(centerangle+angle)], [centeraxisx + rmin*cos(centerangle+angle),centeraxisy + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);
translate([centeraxisx,centeraxisy,-1]) smallsector3(rmax,rmax-1,-1*centerangle,-1*(centerangle+angle),pathlength+2);
    

//domes
domeheight = cpradius - (65-rmin)-domefillingdist;
echo(domeheight = domeheight);
domeradius = (4*domeheight*domeheight + pathlength*pathlength)/(8*domeheight);
echo(domeradius = domeradius);

translate([rmin*(1-cos(centerangle+0.5*angle)),rmin*sin(centerangle+0.5*angle),0])
translate([domeradius-domeheight+(11-(65-rmin))+0.01,11,0.5*pathlength]) difference(){
    rotate([90,0,0]) cylinder(rmin*sin(angle),domeradius,domeradius,true,$fn=300);
    translate([domeheight,0,0]) cube(2*domeradius,true);
}
translate([rmin*(1-cos(-1*centerangle-0.5*angle)),rmin*sin(-1*centerangle-0.5*angle),0])
translate([domeradius-domeheight+(11-(65-rmin))+0.01,11,0.5*pathlength]) difference(){
    rotate([90,0,0]) cylinder(rmin*sin(angle),domeradius,domeradius,true,$fn=300);
    translate([domeheight,0,0]) cube(2*domeradius,true);
}


// alignment groove
translate([0,0,-1]) linear_extrude(height = 13.5)
//polygon ([[21.05,11.75], [21.05,10.25], [23,11.75], [23,10.25]], [[0,2,3,1]]);
polygon ([[2*cpradius - alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius - alignmentgroovedepth,cpradius-alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius-alignmentgroovewidth/2]], [[0,2,3,1]]);

//filling holes
translate([-3+5,centeraxisy-3.25,pathlength/2-fillingholeoffcenter]) 
rotate([0,0,0]) rotate([0,90,30])
cylinder(h=5,r = fillingholeradius,center= true,$fn=100);

translate([-3+5,centeraxisy+3.25,pathlength/2-fillingholeoffcenter]) 
rotate([0,0,0]) rotate([0,90,-30])
cylinder(h=5,r = fillingholeradius,center= true,$fn=100);

////venting holes
translate([-3+5,centeraxisy-2-fillingholeradius,pathlength/2+ventingholeoffset+fillingholeradius-1]) 
//rotate([0,-45,0]) 
rotate([0,90+20,35])
cylinder(h=5,r = ventingholeradius,center= true,$fn=100);

translate([-3+5,centeraxisy+2+fillingholeradius,pathlength/2+ventingholeoffset+fillingholeradius-1]) 
//rotate([0,-45,0]) 
rotate([0,90+20,-35])
cylinder(h=5,r = ventingholeradius,center= true,$fn=100);

holeangle = atan(4/cpradius);
echo(holeangle=holeangle);
//surrounding the filling holes
depth = 0.2;
translate([centeraxisy-(cpradius+0*depth)*cos(atan(4/cpradius)),centeraxisy - (cpradius+0*depth)*sin(atan(4/cpradius)),pathlength/2]) 
rotate([0,90,atan(4/cpradius)])
cylinder(h=depth,r=2,$fn=100);

translate([centeraxisy-(cpradius+0*depth)*cos(atan(4/cpradius)),centeraxisy + (cpradius+0*depth)*sin(atan(4/cpradius)),pathlength/2]) 
//translate([0,(cpradius-0)*(1+sin(atan(4/cpradius))),pathlength/2]) 
rotate([0,90,-1*atan(4/cpradius)])
cylinder(h=depth,r=2,$fn=100);

//name
translate([cpradius+0.2-5,cpradius-0.2-8,pathlength-0.2]) {linear_extrude(height = 1) text(cpname, font = "arial", size = 1.25);} 


}




