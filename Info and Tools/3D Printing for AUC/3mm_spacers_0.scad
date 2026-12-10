cpradius = 11.1;
pathlength = (12-3.0)/2;
fillingholeradius = 0.5;
selfsealheight = 0.1;
selfsealdist = 0.3;
fillingholeoffcenter = 0.0;
ventingholeradius = 0.2;
ventingholeoffset = -0.55;
alignmentgroovewidth = 1.75;
alignmentgroovedepth = 0.8;

centeraxisx = 11.0-65.0;
    centeraxisy = 11.0;
    rmin = 56; rmax = 73;//rmin = 57.75; rmax = 71.85;
    angle = 3;//angle = 2.6;
    centerangle = 0.8;

difference (){

translate([11,11,0]) 
    union(){
        cylinder (h=pathlength,r1=cpradius,r2=cpradius,$fn=500);
//translate([-11,-11,pathlength-selfsealheight]) linear_extrude(height = 2*selfsealheight)
//polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy - selfsealdist - rmin*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy - selfsealdist - rmax*sin(centerangle+angle)], [centeraxisx + selfsealdist + rmax*cos(centerangle),centeraxisy + selfsealdist- rmax*sin(centerangle )], [centeraxisx - selfsealdist + rmin*cos(centerangle),centeraxisy + selfsealdist- rmin*sin(centerangle )]], [[0,3,2,1]]);
//translate([-11,-11,pathlength-selfsealheight]) linear_extrude(height = 2*selfsealheight)
//polygon ([[centeraxisx - selfsealdist+ rmin*cos(centerangle),centeraxisy - selfsealdist+ rmin*sin(centerangle )], [centeraxisx + selfsealdist+ rmax*cos(centerangle),centeraxisy - selfsealdist + rmax*sin(centerangle )], [centeraxisx + selfsealdist + rmax*cos(centerangle+angle),centeraxisy + selfsealdist + rmax*sin(centerangle+angle)], [centeraxisx - selfsealdist+ rmin*cos(centerangle+angle),centeraxisy + selfsealdist + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);
        
    }
translate([0,0,-1]) linear_extrude(height = 13.5)
polygon ([[centeraxisx + rmin*cos(centerangle+angle),centeraxisy - rmin*sin(centerangle+angle)], [centeraxisx + rmax*cos(centerangle+angle),centeraxisy - rmax*sin(centerangle+angle)], [centeraxisx + rmax*cos(centerangle),centeraxisy - rmax*sin(centerangle )], [centeraxisx + rmin*cos(centerangle),centeraxisy - rmin*sin(centerangle )]], [[0,3,2,1]]);

translate([0,0,-1]) linear_extrude(height = 13.5)
polygon ([[centeraxisx + rmin*cos(centerangle),centeraxisy + rmin*sin(centerangle )], [centeraxisx + rmax*cos(centerangle),centeraxisy + rmax*sin(centerangle )], [centeraxisx + rmax*cos(centerangle+angle),centeraxisy + rmax*sin(centerangle+angle)], [centeraxisx + rmin*cos(centerangle+angle),centeraxisy + rmin*sin(centerangle+angle)]], [[0,3,2,1]]);


// alignment groove
translate([0,0,-1]) linear_extrude(height = 13.5)
//polygon ([[21.05,11.75], [21.05,10.25], [23,11.75], [23,10.25]], [[0,2,3,1]]);
polygon ([[2*cpradius - alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius - alignmentgroovedepth,cpradius-alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius+alignmentgroovewidth/2], [2*cpradius + alignmentgroovedepth,cpradius-alignmentgroovewidth/2]], [[0,2,3,1]]);




}



