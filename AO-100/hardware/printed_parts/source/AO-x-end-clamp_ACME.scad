//Aleph Objects X-end clamp

include <inc/nuts_and_bolts.scad>;

xendclamp();


module xendclamp(){
//Added curves
module roundCorner(){
	difference(){
		translate([4,4,0]) cube([8,8,16.5], center=true);
		cylinder(r=8, h=16.8, center=true, $fn=80);
	}
}

//X end block
rotate([180,0,0]) difference(){
union(){
translate([0,-3,1.5]) cube([68.2,39.5,12], center=true);	//Main block
translate([0,13.5,1.5]) cylinder(r=15, h=12, center=true, $fn=80);
	}
	//Smooth rod grooves
	for (x= [24.935,-24.935]){
		translate([x,0,-4.8]) union(){
			translate([-2.4,0,0]) rotate([0,35,0])  cube([4,50,7.4], center=true);
			translate([2.4,0,0]) rotate([0,-35,0]) cube([4,50,7.4], center=true);
			translate([0,0,1.18]) cube([3.79,50,6], center=true);
		}
	}
	
	//Smooth rod grooves
	//Back-up
	/*for (x= [24.935,-24.935]){
		%translate([x,0,-4.2]) union(){
			translate([-2.4,0,0]) rotate([0,35,0])  cube([4,50,7.4], center=true);
			translate([2.4,0,0]) rotate([0,-35,0]) cube([4,50,7.4], center=true);
			translate([0,0,1.18]) cube([3.79,50,6], center=true);
		}
	}*/

	//clamp screw holes
	for (i = [ 	[16,8,4.3],
		[16,-16.5,4.3],
		[-16,8,4.3],
		[-16,-16.5,4.3]])
	{translate(i) cylinder(r1=2, r2=3.3, h=2, $fn=25, center=true);}

	for (i = [ 	[16,8,3],
		[16,-16.5,3],
		[-16,8,3],
		[-16,-16.5,3]])
	{translate(i) cylinder(r=2, h=15, $fn=25, center=true);		}
	
	//M3 spaces
	for (i = [ 	[16,8,5.12],
		[16,-16.5,5.12],
		[-16,8,5.12],
		[-16,-16.5,5.12]])
	{translate(i) nutHole(3);}

	//curves
	rotate([180,0,0]) union(){
	#translate([34.1-8,(49.5/2)-1.9-8,0]) roundCorner();
	#translate([-34.1+8-0.2,(49.5/2)-1.9-8,0]) rotate([0,0,90]) roundCorner();
	#translate([-34.1+8-0.2,-(49.5/2)+16-0.1,0]) rotate([0,0,-180]) roundCorner();
	#translate([34.1-8,-(49.5/2)+16-0.1,0]) rotate([0,0,-90]) roundCorner();
	}
	translate([7.5+4,-(39.5/2)+1,0]) difference(){
	translate([-2,-2,0]) cube([4,4,16.5], center=true);
	cylinder(r=4, h=16.8, center=true, $fn=20);
	}
	translate([-7.5-4,-(39.5/2)+1,0]) difference(){
	translate([2,-2,0]) cube([4,4,16.5], center=true);
	cylinder(r=4, h=16.8, center=true, $fn=20);
	}


	//Threaded rod hole
	//translate([0,13.5,0]) cylinder(r=5.5, h=15, $fn=70, center=true);
	translate([0,14.5,0]) cylinder(r=5.5, h=15, $fn=70, center=true);
	translate([0,11.5,0]) cylinder(r=5.5, h=15, $fn=70, center=true);
	translate([0,13,0]) cube([11,3,15], center=true);	
	/*translate([0,14.5,-5]) rotate([0,0,90]) nutHole(8);
	translate([0,11.5,-5]) rotate([0,0,90]) nutHole(8);
	
	*/	

	//ACME nut space
	translate([0,14.5,0.2]) rotate([0,0,0]) union(){
	cube([18.9,10.91,10.3], center=true);
	rotate([0,0,60]) cube([18.9,10.91,10.3], center=true);
	rotate([0,0,-60]) cube([18.9,10.91,10.3], center=true);
	}
	translate([0,11.5,0.2])  rotate([0,0,0]) union(){
	cube([18.9,10.91,10.3], center=true);
	rotate([0,0,60]) cube([18.9,10.91,10.3], center=true);
	rotate([0,0,-60]) cube([18.9,10.91,10.3], center=true);
	}

	//Smooth rod space
	translate([0,-20,1.5]) cube([15,8,12.1], center=true);
	translate([0,-16,1.5]) cylinder(r=7.5, h=12.1, center=true, $fn=30);

	translate([-49+6,-6.6,6]) rotate([180,0,0]){
	translate([-10,9.46/2,(10.6/2)-2.85]) rotate([0,90,0]) cylinder(r=2.5/2, h=25, $fn=25);
	translate([-10,-9.46/2,(10.6/2)-2.85]) rotate([0,90,0]) cylinder(r=2.5/2, h=25, $fn=25);
	}	

}
//translate([0,0,2.1]) rotate([0,180,0]) boltHole(3, length=5);
}

%translate([-37.35,6.6,-6]){
cube([6.5,20,10.6], center=true);
translate([-4,9.46/2,(10.6/2)-2.85]) rotate([0,90,0]) cylinder(r=2.5/2, h=8, $fn=25);
translate([-4,-9.46/2,(10.6/2)-2.85]) rotate([0,90,0]) cylinder(r=2.5/2, h=8, $fn=25);
}

//#translate([24.945,0,4.495]) rotate([90,0,0]) cylinder(r=4, h=55, center=true, $fn=20);
//#translate([-24.945,0,4.495]) rotate([90,0,0]) cylinder(r=4, h=55, center=true, $fn=20);
