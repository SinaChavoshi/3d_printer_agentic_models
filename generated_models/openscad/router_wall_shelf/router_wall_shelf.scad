// ===== Wall Shelf for a Cylindrical Mesh Router (TP-Link HB810 / Deco BE85) =====
// A compact wall shelf that holds a round, tower-shaped router (128 mm across, 236 mm tall)
// up on the wall for better WiFi coverage. The router stands right against the wall, so the
// shelf sticks out no further than the router itself.
//
// The router stands in a C-shaped cup that wraps 236 degrees round its base: the opening at
// the front is narrower than the router, so it can't slide off forwards, and a 15 mm lip at
// the sides stops it sliding sideways. At the back, the lip rises into a curved wall that
// wraps the back of the router and slopes down towards the rim on each side: it braces the
// shelf against the wall plate along its whole width.
// Turn the router so its ports face left or right: the cables pass over the low side lip and
// hang straight down beside the shelf.
//
// Printing: the model is laid out for printing with the wall side flat on the bed, no
// supports. No surface overhangs more than 30 degrees from vertical: the lip stops where its
// inside would start to overhang (that is why the front is open), the opening in the floor
// is a teardrop with 30 degree sides, and the screw holes point straight up. PETG (or PLA), 4+ walls, 25-30 % infill.
// Mounting: four countersunk holes for #8 / 4 mm wood screws, reached through bores in the
// curved wall. Use
// wall anchors in drywall, or screw into a stud. Fit the screws before putting the router in.

/* [Router] */
unit_d      = 128;     // router diameter (HB810: 128 mm)
clearance   = 1.5;     // gap all round between router and lip

/* [Shelf] */
floor_t     = 5;       // shelf floor thickness
lip_h       = 15;      // lip height above the floor at the sides
lip_t       = 3.5;     // lip and curved back wall thickness
back_full   = true;    // run the curved back wall all the way up the wall plate
back_h_min  = 60;      // ... otherwise its height at the wall plate
lip_wrap    = 28;      // how far the lip runs past the router's sides towards the front, in degrees
                       // (30 max: beyond that its inside would overhang more than 30 deg when printed)

/* [Floor opening] */
hole_r      = 28;      // radius of the round end of the opening in the floor (0 = solid floor)
hole_shift  = -6;      // moves the opening towards the wall (-) or the front (+)

/* [Printing] */
orient      = "print"; // [print, in_use] print: wall side down on the bed; in_use: as it hangs

/* [Wall plate] */
plate_w     = 110;     // width
plate_h     = 110;     // height, measured from the bottom of the shelf
plate_t     = 5;       // thickness
corner_r    = 8;       // rounding of the plate's top corners

/* [Screws] */
screw_d     = 4.5;     // screw shank hole
screw_head_d = 9;      // countersink diameter at the plate face; a slightly wider bore runs
                       // through the curved wall in front of it, for the screw and screwdriver
screw_x     = 38;      // distance of each hole from the centre line
screw_low_z = 74;      // height of the lower pair of holes
screw_high_z = 98;     // height of the upper pair of holes

$fn = 160;

max_overhang = 30;     // steepest overhang allowed, degrees from vertical

// ---- derived ----
r_in   = unit_d / 2 + clearance;           // inside of the lip
r_out  = r_in + lip_t;                     // outside of the lip
cy     = plate_t + r_out - lip_t;          // router centre: back of the lip merges into the plate
lip_top = floor_t + lip_h;
foot_half = min(plate_w / 2,               // half-width where the shelf meets the wall
    r_out * cos(max_overhang) - (cy - r_out * sin(max_overhang)) * tan(max_overhang));
back_h  = back_full ? plate_h - corner_r : back_h_min;   // stays below the plate's rounded corners
lip_end = cy + r_in * sin(lip_wrap);       // where the lip stops, measured out from the wall
hole_c  = cy + hole_shift;                 // centre of the round end of the floor opening
hole_tip = hole_c + hole_r / sin(max_overhang);   // its pointed end, towards the front

// Outline of the shelf floor: the lip circle, joined to the wall by two straight sides that
// lean max_overhang from vertical when printed. This is the least material that fills the
// corners behind the router, where the outside of the circle would otherwise overhang.
module footprint() {
    hull() {
        translate([0, cy]) circle(r = r_out);
        translate([-foot_half, 0]) square([2 * foot_half, 1]);
    }
}

// The opening in the floor is a teardrop pointing to the front: printed on its back, its two
// straight sides lean max_overhang from vertical, so it needs no support.
module floor_plate() {
    linear_extrude(floor_t) difference() {
        footprint();
        if (hole_r > 0) hull() {
            translate([0, hole_c]) circle(r = hole_r);
            polygon([[-0.01, hole_tip - 0.03], [0.01, hole_tip - 0.03], [0, hole_tip]]);
        }
    }
}

// Height limit for the lip and back wall: back_h at the wall plate, sloping straight down to
// lip height where the lip ends, past the router's sides. Printed on its back, this sloping
// top faces upwards, so it needs no support at any height.
module height_limit() {
    rotate([90, 0, 90]) translate([0, 0, -plate_w])
        linear_extrude(2 * plate_w)
            polygon([[-1, -1], [-1, back_h], [plate_t, back_h], [lip_end, lip_top], [cy + r_out + 1, lip_top], [cy + r_out + 1, -1]]);
}

module lip_and_back() {
    intersection() {
        linear_extrude(back_h) difference() {
            footprint();                          // outside: the shelf outline, filling the
            translate([0, cy]) circle(r = r_in);  // corners between the router and the plate
        }
        height_limit();
        // stop the lip lip_wrap degrees past the sides: further round, the inside of the lip
        // faces the bed at more than max_overhang from vertical
        translate([-plate_w, -1, -1]) cube([2 * plate_w, lip_end + 1, back_h + 2]);
    }
}

module wall_plate() {
    rotate([90, 0, 0]) translate([0, 0, -plate_t]) linear_extrude(plate_t)
        hull() {
            translate([-plate_w / 2, 0]) square([plate_w, 1]);
            for (s = [-1, 1]) translate([s * (plate_w / 2 - corner_r), plate_h - corner_r]) circle(r = corner_r);
        }
}

module screw_hole() {   // countersunk from the front (router side), straight through
    rotate([-90, 0, 0]) {
        translate([0, 0, -1]) cylinder(d = screw_d, h = plate_t + 2, $fn = 32);
        translate([0, 0, plate_t - (screw_head_d - screw_d) / 2])
            cylinder(d1 = screw_d, d2 = screw_head_d, h = (screw_head_d - screw_d) / 2 + 0.01, $fn = 32);
        translate([0, 0, plate_t]) cylinder(d = screw_head_d + 1, h = cy, $fn = 32);   // bore through the back wall
    }
}

module shelf() {
    difference() {
        union() { floor_plate(); lip_and_back(); wall_plate(); }
        for (s = [-1, 1], z = [screw_low_z, screw_high_z])
            translate([s * screw_x, 0, z]) screw_hole();
    }
}

// print: rotate so the wall side (y = 0) lies on the bed and the shelf points up
if (orient == "print") rotate([90, 0, 0]) shelf();
else shelf();

assert(lip_wrap <= max_overhang, "lip_wrap over 30 deg: the inside of the lip would overhang when printed");
assert(2 * r_in * cos(lip_wrap) < unit_d - 5, "The front opening is too wide to hold the router: raise lip_wrap");
assert(hole_r == 0 || unit_d / 2 - (hole_tip - cy) >= 10, "Floor opening leaves less than 10 mm of floor under the front of the router");
assert(hole_r == 0 || unit_d / 2 - (hole_r - hole_shift) >= 25, "Floor opening leaves less than 25 mm of floor under the back and sides of the router");
assert(screw_low_z - screw_head_d / 2 > lip_top + 3, "Lower screw holes are too close to the shelf");
assert(screw_high_z + screw_head_d / 2 + 3 < plate_h, "Upper screw holes are too close to the top of the plate");
assert(screw_x + screw_head_d / 2 + 3 < plate_w / 2, "Screw holes are too close to the plate's side edges");
assert(foot_half >= 30, "The shelf meets the wall over less than 60 mm");
assert(back_h >= lip_top, "back_h_min must be at least the lip height");
