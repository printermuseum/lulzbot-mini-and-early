//Aleph Objects X-end idler

include <inc/nuts_and_bolts.scad>;

//Added curves
module roundCorner(){
	translate([0,0,20]) difference(){
		translate([4,4,0]) cube([8,8,50], center=true);
		cylinder(r=8, h=50.1, center=true, $fn=80);
	}
}

//Idler wall
module idlerWall(){
	difference(){
		translate([34.1-(5.4/2)-1,-3.0,(32.5/2)-1]) cube([7.4,39.5,39.5], center=true);
		translate([32-1,-3.1+4,4.5+16]) rotate([0,90,0]) cylinder(r=4.5, h=10, center=true, $fn=50);

		//Fancy curves
		translate([0,0,0]) difference(){
			translate([34.1-(5.4/2)-3.1-2,-22.8,4.5+11.3]) cube([8.5,40.5,20]);
			translate([32-2,-3.1,4.5+11.3]) rotate([0,90,0]) cylinder(r=20, h=10, center=true, $fn=80);
		}
	}
}

module xendidle(){
	//X end block
	difference(){
		union(){
			translate([0,-3,0]) cube([68.2,39.5,9], center=true);	//Main block
			translate([0,13.5,0]) cylinder(r=15, h=9, center=true, $fn=80);
			idlerWall();
		}

		//Smooth rod grooves
		for (x= [24.935+0.08,-24.935+(-0.08)]){
			translate([x,0,-4.8]) union(){
				translate([-2.4,0,0]) rotate([0,35,0])  cube([4,50,7.4], center=true);
				translate([2.4,0,0]) rotate([0,-35,0]) cube([4,50,7.4], center=true);
				translate([0,0,1.18]) cube([3.79,50,6], center=true);
			}
		}
	
		//clamp screw holes
		for (i = [ 	[16,8,0],
		[16,-16.5,0],
		[-16,8,0],
		[-16,-16.5,0]])
		{translate(i) cylinder(r=2, h=15, $fn=15, center=true);}

		for (i = [ 	[16,8,2.1],
		[16,-16.5,2.1],
		[-16,8,2.1],
		[-16,-16.5,2.1]])
		{translate(i) rotate([0,180,0]) boltHole(4, length=5);}

		//Threaded rod hole
		//translate([0,13.5,0]) cylinder(r=5.5, h=15, $fn=80, center=true);
		translate([0,14.5,0]) cylinder(r=5.5, h=15, $fn=70, center=true);
		translate([0,11.5,0]) cylinder(r=5.5, h=15, $fn=70, center=true);
		translate([0,13,0]) cube([11,3,15], center=true);


		//Cut around nut
		//for (x=[22.84, -22.84]) translate([x,22.5,0]) cube([28,10,10], center=true);
		//translate([9.43,22.465,0]) rotate([0,0,-60]) cube([8,6,10], center=true);	
		//translate([-9.43,22.465,0]) rotate([0,0,60]) cube([8,6,10], center=true);

		//Smooth rod space
		translate([0,-20,0]) cube([15,8,10], center=true);
		translate([0,-16,0]) cylinder(r=7.5, h=10, center=true, $fn=25);

		//curves
		rotate([180,180,0]) union(){
			#translate([34.2-8,(49.5/2)-1.9-8,0]) roundCorner();
			#translate([-34.2+8,(49.5/2)-1.9-8,0]) rotate([0,0,90]) roundCorner();
			#translate([-34.2+8,-(49.5/2)+16-0.1,0]) rotate([0,0,-180]) roundCorner();
			#translate([34.2-8,-(49.5/2)+16-0.1,0]) rotate([0,0,-90]) roundCorner();
		}
		
		translate([7.5+4,-(39.5/2)+1,0]) difference(){
			translate([-2,-2,0]) cube([4,4,16.5], center=true);
			cylinder(r=4, h=16.8, center=true, $fn=20);
		}
		translate([-7.5-4,-(39.5/2)+1,0]) difference(){
			translate([2,-2,0]) cube([4,4,16.5], center=true);
			cylinder(r=4, h=16.8, center=true, $fn=20);
		}
	}
	//Bushing mount wall
	difference(){
		union(){
			translate([0,-4.5,20+4.5]) cube([47,7.4,40.5], center=true);
				difference(){
					translate([0,-30.57,24.25]) cylinder(r=37.9, h=41, center=true, $fn=100);
					translate([0,-4.5-25-6.5,20+4.5-1]) cube([80,70.4,43], center=true);
				}
			translate([24.75,-3.6,(32.5/2)-1+2.25]) cube([4,5.5,35], center=true);

			difference(){
				translate([20.25,4.5,(32.5/2)-1+2.25]) cube([13,18,35], center=true);
				translate([17.25,13.5,(32.5/2)-1+2.25]) cylinder(r=9.5, h=35.1, center=true, $fn=80);

				//Fancy curves
				translate([-12,0,0]) difference(){
					translate([34.1-(5.4/2)-3.1-2,-22.8,4.5+11.3]) cube([18,40.5,20]);
					translate([32-2,-3.1,4.5+11.3]) rotate([0,90,0]) cylinder(r=20, h=18.1, center=true, $fn=80);
				}
			}
			
		}

		translate([0,11.5,20]) cylinder(r=5.5, h=80, $fn=70, center=true);

		//Cut for pillow block
		translate([0,-10.15,20+4.5]) cube([47.1,7.4,40.5], center=true);

		for(i=[ 	[17.5,-6,39.25],
		[-17.5,-6,39.25],
		[17.5,-6,10.5],
		[-17.5,-6,10.5]
		]){
			translate(i) rotate([90,0,0]) cylinder(r=1.8, h=14, center=true, $fn=15);}

		for(i=[ 	[17.5,5.5,39.25],
		[-17.5,5.5,39.25],
		[17.5,5.5,10.5],
		[-17.5,5.5,10.5]
		]){
			translate(i) scale([1,4,1]) rotate([90,0,0])  nutHole(3);}

		/*for(i=[ 	[17.5,6.1,39.25],
		[-17.5,6.1,39.25],
		[17.5,6.1,10.5],
		[-17.5,6.1,10.5]
		]){
			translate(i) rotate([90,0,0]) cylinder(r=7.5/2, h=14, center=true, $fn=15);}*/

		//translate([23,0,4+16.5]) rotate([90,0,0]) cylinder(r=14/2, h=20, center=true, $fn=25);

		difference(){
			translate([22.25,3,4+16.5+0.4]) cube([9,22,13.3], center=true);                                                                                                                 
			translate([16.25,0,14.1]) rotate([0,45,0]) cube([5,15.1,5], center=true);                                                                                                                 
		}		

	//Idler wall
	//module idlerWall(){
		difference(){
			translate([34.1-(5.4/2)-1,-3.0,(32.5/2)-1]) cube([7.4,39.5,39.5], center=true);
			translate([32-1,-3.1+4,4.5+16]) rotate([0,90,0]) cylinder(r=4.5, h=10, center=true, $fn=20);

			//Fancy curves
			translate([0,0,0]) difference(){
				translate([34.1-(5.4/2)-3.1-2,-22.8,4.5+11.3]) cube([8.5,40.5,20]);
				translate([32-2,-3.1,4.5+11.3]) rotate([0,90,0]) cylinder(r=20, h=10, center=true, $fn=30);
			}
		}
	}

}

xendidle();
