cpradius = 11.0;
pathlength = 3;
fillingholeradius = 0.55;
selfsealheight = 0.225;
selfsealdist = 0.25;
fillingholeoffcenter = 0.0;
ventingholeradius = 0.2;
ventingholeoffset = -0.55;

alignmentgroovewidth = 1.75;
alignmentgroovedepth = 0.8;

centeraxisx = 11.0-65.0;
    centeraxisy = 11.0;
    rmin = 57.75; rmax = 71.85;
    angle = 2.6;
    centerangle = 1;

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

translate([0,0,-1]) linear_extrude(height = 13.5)
polygon ([[centeraxisx + rmin*cos(centerangle),centeraxisy + rmin*sin(centerangle )], [centeraxisx + rmax*cos(centerangle),centeraxisy + rmax*sin(centerangle )], [centeraxisx + rmax*cos(centerangle+angle),centeraxisy + rmax*sin(centerangle+angle)], [centeraxisx + rmin*cos(centerangle+angle),centeraxisy + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);

// alignment groove
translate([0,0,-1]) linear_extrude(height = 13.5)
//polygon ([[21.05,11.75], [21.05,10.25], [23,11.75], [23,10.25]], [[0,2,3,1]]);
polygon ([[2*cpradius - alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius - alignmentgroovedepth,cpradius-alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius-alignmentgroovewidth/2]], [[0,2,3,1]]);



//filling holes
translate([-3+5,centeraxisy-3.0,pathlength/2-fillingholeoffcenter]) 
rotate([0,0,0]) rotate([0,90,20])
cylinder(h=5,r = fillingholeradius,center= true,$fn=100);

translate([-3+5,centeraxisy+3.0,pathlength/2-fillingholeoffcenter]) 
rotate([0,0,0]) rotate([0,90,-20])
cylinder(h=5,r = fillingholeradius,center= true,$fn=100);

////venting holes
translate([-3+5,centeraxisy-3.35-fillingholeradius,pathlength/2+ventingholeoffset+fillingholeradius]) 
//rotate([0,-45,0]) 
rotate([0,90,15])
cylinder(h=8,r = ventingholeradius,center= true,$fn=100);

translate([-3+5,centeraxisy+3.35+fillingholeradius,pathlength/2+ventingholeoffset+fillingholeradius]) 
//rotate([0,-45,0]) 
rotate([0,90,-15])
cylinder(h=8,r = ventingholeradius,center= true,$fn=100);


//surrounding the filling holes
depth = 0.2;
translate([centeraxisy-(cpradius+0*depth)*cos(atan(4/cpradius)),centeraxisy - (cpradius+0*depth)*sin(atan(4/cpradius)),pathlength/2]) 
rotate([0,90,atan(4/cpradius)])
cylinder(h=depth,r=2,$fn=100);

translate([centeraxisy-(cpradius+0*depth)*cos(atan(4/cpradius)),centeraxisy + (cpradius+0*depth)*sin(atan(4/cpradius)),pathlength/2]) 
//translate([0,(cpradius-0)*(1+sin(atan(4/cpradius))),pathlength/2]) 
rotate([0,90,-1*atan(4/cpradius)])
cylinder(h=depth,r=2,$fn=100);



}



