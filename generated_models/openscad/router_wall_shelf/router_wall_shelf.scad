// ===== Wall Shelf for a Cylindrical Mesh Router (TP-Link HB810 / Deco BE85) =====
// A small wall shelf that holds a round, tower-shaped router (128 mm across, 236 mm tall) up
// on the wall for better WiFi coverage. The router stands in a shallow cup: a low lip all the
// way round stops it sliding or being knocked off, and the wall plate behind it stops it
// tipping backwards.
//
// The router stands a little away from the wall so the plugs in its back have room. The
// cables drop through a slot in the shelf between the router and the wall, and a notch in
// the back of the lip lets a low power plug out too. The big hole in the floor saves
// plastic and lets air in under the router.
//
// Printing: print as modelled, shelf flat on the bed and the wall plate standing up. Every
// face is vertical or flat, so no supports are needed. PETG or PLA, 4 walls, 25-30 % infill.
// Mounting: four countersunk holes for #8 / 4 mm wood screws. Use wall anchors in drywall,
// or screw into a stud. Fit the screws before putting the router in.

/* [Router] */
unit_d      = 128;     // router diameter (HB810: 128 mm)
clearance   = 1.5;     // gap all round between router and lip

/* [Shelf] */
floor_t     = 5;       // shelf floor thickness
lip_h       = 15;      // lip height above the floor
lip_t       = 3;       // lip wall thickness
floor_hole_d = 80;     // big centre hole in the floor (0 = solid floor)
wall_gap    = 40;      // space between the wall plate and the back of the router, for plugs

/* [Cables] */
slot_w      = 50;      // cable slot through the floor, behind the router: width
slot_l      = 28;      // ... and front-to-back length
notch_w     = 40;      // notch in the back of the lip (0 = closed lip)

/* [Wall plate] */
plate_w     = 110;     // width
plate_h     = 90;      // height, measured from the bottom of the shelf
plate_t     = 5;       // thickness
corner_r    = 8;       // rounding of the plate's top corners
gusset_t    = 5;       // thickness of the two braces between the plate and the shelf
gusset_h    = 60;      // height of the braces on the plate

/* [Screws] */
screw_d     = 4.5;     // screw shank hole
screw_head_d = 9;      // countersink diameter at the face
screw_inset = 12;      // distance of the holes from the plate's side edges
screw_low_z = 28;      // height of the lower pair of holes
screw_high_z = 76;     // height of the upper pair of holes

$fn = 160;

// ---- derived ----
r_in   = unit_d / 2 + clearance;           // inside of the lip
r_out  = r_in + lip_t;                     // outside of the lip
cy     = plate_t + wall_gap + r_in;        // router centre, measured out from the wall
slot_y0 = plate_t + 4;                     // cable slot starts just in front of the plate
brace_x = slot_w / 2 + 2;                  // inner face of each brace

module footprint() {   // outline of the shelf floor
    hull() {
        translate([0, cy]) circle(r = r_out);
        translate([-plate_w / 2, 0]) square([plate_w, 1]);
    }
}

module floor_plate() {
    linear_extrude(floor_t) difference() {
        footprint();
        if (floor_hole_d > 0) translate([0, cy]) circle(d = floor_hole_d);
        // cable slot, rounded ends
        translate([0, slot_y0 + slot_l / 2])
            hull() for (s = [-1, 1]) translate([s * (slot_w / 2 - 6), 0])
                resize([12, slot_l]) circle(d = 12);
    }
}

module lip() {
    difference() {
        translate([0, cy, 0]) cylinder(r = r_out, h = floor_t + lip_h);
        translate([0, cy, -1]) cylinder(r = r_in, h = floor_t + lip_h + 2);
        if (notch_w > 0)   // open the back of the lip for a low plug
            translate([-notch_w / 2, 0, floor_t]) cube([notch_w, cy, lip_h + 1]);
    }
}

module wall_plate() {
    difference() {
        rotate([90, 0, 0]) translate([0, 0, -plate_t]) linear_extrude(plate_t)
            hull() {
                translate([-plate_w / 2, 0]) square([plate_w, 1]);
                for (s = [-1, 1]) translate([s * (plate_w / 2 - corner_r), plate_h - corner_r]) circle(r = corner_r);
            }
        for (s = [-1, 1], z = [screw_low_z, screw_high_z])
            translate([s * (plate_w / 2 - screw_inset), 0, z]) screw_hole();
    }
}

module screw_hole() {   // countersunk from the front (router side), straight through
    rotate([-90, 0, 0]) {
        translate([0, 0, -1]) cylinder(d = screw_d, h = plate_t + 2, $fn = 32);
        translate([0, 0, plate_t - (screw_head_d - screw_d) / 2])
            cylinder(d1 = screw_d, d2 = screw_head_d, h = (screw_head_d - screw_d) / 2 + 0.01, $fn = 32);
        translate([0, 0, plate_t]) cylinder(d = screw_head_d, h = 1, $fn = 32);
    }
}

module braces() {   // two triangular braces either side of the cable slot
    reach = plate_t + wall_gap;   // stops at the back of the router
    for (s = [-1, 1])
        translate([s * (brace_x + gusset_t / 2) - gusset_t / 2, 0, 0])
            rotate([90, 0, 90]) linear_extrude(gusset_t)
                polygon([[plate_t - 0.01, floor_t - 0.01], [reach, floor_t - 0.01], [plate_t - 0.01, gusset_h]]);
}

floor_plate();
lip();
wall_plate();
braces();

assert(slot_y0 + slot_l <= cy - r_out + 1, "Cable slot runs into the lip: shorten slot_l or widen wall_gap");
assert(floor_hole_d == 0 || floor_hole_d <= 2 * r_in - 30, "Floor hole leaves less than a 15 mm ledge for the router");
assert(plate_w / 2 - screw_inset - screw_head_d / 2 > brace_x + gusset_t, "Screw holes overlap the braces: widen plate_w");
assert(screw_high_z + screw_head_d / 2 + 2 < plate_h, "Upper screw holes are too close to the top of the plate");
assert(screw_low_z - screw_head_d / 2 > floor_t + 2, "Lower screw holes are too close to the shelf");
