// ===== Wall Shelf for a Cylindrical Mesh Router (TP-Link HB810 / Deco BE85) =====
// A wall shelf that holds a round, tower-shaped router (128 mm across, 236 mm tall) up on
// the wall for better WiFi coverage.
//
// The router stands in a deep cup whose wall wraps all the way round, apart from a 1 inch
// gap at the front so the logo shows. The cup stands about an inch out from the wall: behind
// it is a channel, open at the bottom, so the plugs in the router's back come straight out
// and the cables drop straight down behind the shelf. Two side walls run from the wall plate
// to the cup and carry it; the floor is a light spoked disc with a ring in the middle.
//
// Printing: the STL is laid out to print tilted 45 degrees, resting on the bottom edge of the
// wall plate (a small flat is cut there so it sits on the bed). Every layer then runs
// straight from the wall plate into the shelf, which makes the joint between them strong.
// Every face is at most 45 degrees from vertical, so it prints without supports. Use a brim
// (the part only touches the bed along that edge), PETG or PLA, 4 walls, 25-30 % infill.
// Mounting: four countersunk holes for #8 / 4 mm wood screws inside the cable channel. Use
// wall anchors in drywall, or screw into a stud. Fit the screws before putting the router in.

/* [Router] */
unit_d      = 128;     // router diameter (HB810: 128 mm)
clearance   = 2.5;     // gap all round between router and cup wall (5 mm on the diameter: easy in, little wiggle)

/* [Cup] */
wall_t      = 3.5;     // cup wall thickness
floor_t     = 4;       // cup floor thickness
back_h      = 80;      // height of the cup wall (above the floor) at the back
front_h     = 45;      // ... and at the front; the top slopes evenly in between
front_gap   = 25.4;    // gap in the wall at the front, so the router's front shows (1 inch)
dip_w       = 30;      // how far each side the wall curves down into the gap

/* [Floor pattern] */
hub_r       = 22;      // outer radius of the ring in the middle
hub_hole_r  = 12;      // hole in the middle of the ring
rim_w       = 14;      // solid floor round the edge, where the router's rim rests
spokes      = 6;       // spokes between the ring and the rim (0 = solid floor)
spoke_w     = 10;      // spoke width

/* [Cable channel] */
wall_gap    = 28;      // space between the wall and the back of the router (about 1 inch + plug room)
channel_w   = 52;      // width of the channel behind the router, between the side walls
side_t      = 5;       // side wall thickness

/* [Wall plate] */
plate_t     = 5;       // thickness
corner_r    = 6;       // rounding of the plate's top corners

/* [Screws] */
screw_d     = 4.5;     // screw shank hole
screw_head_d = 9;      // countersink diameter
screw_x     = 14;      // distance of each hole from the centre line
screw_low_z = 18;      // height of the lower pair above the bottom of the shelf
screw_high_from_top = 14;   // distance of the upper pair below the top of the plate

/* [Printing] */
orient      = "print"; // [print, in_use] print: tilted 45 degrees on the plate's bottom edge
bed_flat    = 9;       // size of the flat cut on that edge so it sits on the bed

$fn = 160;

// ---- derived ----
r_in    = unit_d / 2 + clearance;          // inside of the cup wall
r_out   = r_in + wall_t;                   // outside of the cup wall
cy      = plate_t + wall_gap + r_in;       // router centre, measured out from the wall
plate_w = channel_w + 2 * side_t;
plate_h = floor_t + back_h;
y_front = cy + r_out;

// Height of the top of the walls (above the bottom of the shelf) at distance y from the wall.
function top_z(y) = floor_t + back_h - (back_h - front_h) * max(0, y - plate_t) / (y_front - plate_t);

module floor_disc() {
    linear_extrude(floor_t) difference() {
        translate([0, cy]) circle(r = r_out);
        if (spokes > 0) translate([0, cy]) difference() {
            circle(r = r_in - rim_w);                      // open the middle...
            circle(r = hub_r);                             // ...but keep the ring
            for (i = [0 : spokes - 1]) rotate(90 + 360 * i / spokes)   // and the spokes
                translate([0, -spoke_w / 2]) square([r_in, spoke_w]);
        }
        translate([0, cy]) circle(r = hub_hole_r);
    }
}

// Sloping top, shared by the cup wall and the side walls.
module under_top() {
    rotate([90, 0, 90]) translate([0, 0, -200]) linear_extrude(400)
        polygon([[-1, -1], [-1, top_z(0)], [y_front + 1, top_z(y_front + 1)], [y_front + 1, -1]]);
}

module cup_wall() {
    intersection() {
        difference() {
            translate([0, cy, 0]) cylinder(r = r_out, h = plate_h + 1);
            translate([0, cy, -1]) cylinder(r = r_in, h = plate_h + 3);
            // open the back of the cup into the cable channel, so the plugs come straight out
            translate([-channel_w / 2, 0, floor_t]) cube([channel_w, cy, plate_h]);
            front_dip();
        }
        under_top();
    }
}

// The 1 inch gap at the front, with the wall curving smoothly down into it from each side:
// the dip is front_h deep across the gap and eases back to the full wall height over
// dip_w on each side (a cosine curve). It follows the slope of the wall's top, so it blends
// in exactly where it ends.
function dip(x) = let(e = abs(x) - front_gap / 2)
    e <= 0 ? 1 : e >= dip_w ? 0 : (1 + cos(180 * e / dip_w)) / 2;
module front_dip() {
    k  = (back_h - front_h) / (y_front - plate_t);      // the top falls k mm per mm forwards
    z0 = floor_t + back_h + k * plate_t;                 // the top's height, extended back to y = 0
    xs = front_gap / 2 + dip_w;
    intersection() {
        multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, -k, 1, 0], [0, 0, 0, 1]])   // follow the slope
            translate([0, y_front + 1, 0]) rotate([90, 0, 0]) linear_extrude(r_out + 1)
                polygon(concat([[-xs - 1, z0 + 50]],
                    [for (i = [0 : 120]) let(x = -xs + 2 * xs * i / 120) [x, z0 - (front_h + 3) * dip(x)]],
                    [[xs + 1, z0 + 50]]));
        translate([-xs - 1, cy, floor_t]) cube([2 * xs + 2, r_out + 2, plate_h + 200]);   // never into the floor
    }
}

module side_walls() {   // from the wall plate to the cup, either side of the channel
    intersection() {
        for (s = [-1, 1])
            translate([s * (channel_w / 2 + side_t / 2) - side_t / 2, 0, 0])
                cube([side_t, cy, plate_h]);
        union() { under_top(); }
        // stop at the inside of the cup
        difference() {
            translate([-plate_w, 0, -1]) cube([2 * plate_w, cy, plate_h + 2]);
            translate([0, cy, -2]) cylinder(r = r_in, h = plate_h + 4);
        }
    }
}

module wall_plate() {
    difference() {
        rotate([90, 0, 0]) translate([0, 0, -plate_t]) linear_extrude(plate_t)
            hull() {
                translate([-plate_w / 2, 0]) square([plate_w, 1]);
                for (s = [-1, 1]) translate([s * (plate_w / 2 - corner_r), plate_h - corner_r]) circle(r = corner_r);
            }
        for (s = [-1, 1], z = [screw_low_z, plate_h - screw_high_from_top])
            translate([s * screw_x, 0, z]) rotate([-90, 0, 0]) {
                translate([0, 0, -1]) cylinder(d = screw_d, h = plate_t + 2, $fn = 32);
                translate([0, 0, plate_t - (screw_head_d - screw_d) / 2])
                    cylinder(d1 = screw_d, d2 = screw_head_d, h = (screw_head_d - screw_d) / 2 + 0.01, $fn = 32);
            }
    }
}

module shelf() {
    difference() {
        union() { floor_disc(); cup_wall(); side_walls(); wall_plate(); }
        // flat on the back-bottom edge, for the bed when printed at 45 degrees
        if (orient == "print")   // everything where y + z < bed_flat
            rotate([90, 0, 90]) translate([0, 0, -plate_w]) linear_extrude(2 * plate_w)
                polygon([[-20, -20], [bed_flat + 20, -20], [-20, bed_flat + 20]]);
    }
}

// print: tip it 45 degrees so the bottom edge of the wall plate rests on the bed
if (orient == "print") translate([0, 0, -bed_flat / sqrt(2)]) rotate([45, 0, 0]) shelf();
else shelf();

echo(str("Sticks out ", y_front, " mm from the wall; plate ", plate_w, " x ", plate_h, " mm"));
assert(r_in - rim_w > hub_r + 8, "Floor pattern: no room between the ring and the rim");
assert(channel_w < 2 * r_in - 20, "Cable channel is wider than the cup");
assert(screw_x + screw_head_d / 2 + 2 < channel_w / 2, "Screw holes must sit inside the channel");
assert(front_gap < unit_d - 30, "The front gap is too wide to hold the router");
