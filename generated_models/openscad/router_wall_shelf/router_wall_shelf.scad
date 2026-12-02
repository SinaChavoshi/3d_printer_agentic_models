// ===== Wall Shelf for a Cylindrical Mesh Router (TP-Link HB810 / Deco BE85) =====
// A compact wall shelf that holds a round, tower-shaped router (128 mm across, 236 mm tall)
// up on the wall for better WiFi coverage. The router stands right against the wall, so the
// shelf sticks out no further than the router itself.
//
// The router stands in a cup with a curved wall round the back and sides. The wall runs all
// the way up the wall plate, and its top edge slopes in one straight line down to the floor,
// blending into it 45 degrees past the router's sides. It braces the shelf against the wall
// plate over its whole width and height, stops the router tipping, and wraps far enough round
// that the opening at the front is narrower than the router, so it can't slide off.
// A cable slot on each side, right at the wall, runs under the curved wall and through the
// floor: run the cables from the router's ports into it and they drop straight down the wall.
//
// Printing: the model is laid out for printing with the wall side flat on the bed, no
// supports. No surface overhangs more than 30 degrees from vertical:
//   * the inside of the curved wall leans outwards where it wraps round to the front, by
//     just enough to stay within 30 degrees, which is what lets it blend into the floor;
//   * the top edge of the wall slopes upwards;
//   * the floor opening and the cable slots are pointed, with 30 degree sides;
//   * the screw holes point straight up.
// PETG (or PLA), 4+ walls, 25-30 % infill.
// Mounting: four countersunk holes for #8 / 4 mm wood screws, reached through bores in the
// curved wall. Use wall anchors in drywall, or screw into a stud. Fit the screws before
// putting the router in.

/* [Router] */
unit_d      = 128;     // router diameter (HB810: 128 mm)
clearance   = 1.5;     // gap all round between router and wall

/* [Shelf] */
floor_t     = 5;       // shelf floor thickness
wall_t      = 3.5;     // curved wall thickness
back_full   = true;    // run the curved wall all the way up the wall plate
back_h_min  = 60;      // ... otherwise its height at the wall plate
meet_angle  = 45;      // where the wall's top edge meets the floor, degrees past the router's sides

/* [Cable slots] */
cable_side  = "both";  // [both, left, right, none]
slot_w      = 30;      // width of each slot along the wall
slot_h      = 18;      // height of the tunnel under the curved wall, above the floor
slot_x      = 30;      // distance of each slot's centre from the centre line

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
r_in    = unit_d / 2 + clearance;          // inside of the curved wall
r_out   = r_in + wall_t;                   // outside of the curved wall
cy      = plate_t + r_in;                  // router centre: the back of the wall merges into the plate
foot_half = min(plate_w / 2,               // half-width where the shelf meets the wall
    r_out * cos(max_overhang) - (cy - r_out * sin(max_overhang)) * tan(max_overhang));
back_h  = back_full ? plate_h - corner_r : back_h_min;   // stays below the plate's rounded corners
y_meet  = cy + r_in * sin(meet_angle);     // where the wall's top edge reaches the floor
hole_c  = cy + hole_shift;                 // centre of the round end of the floor opening
hole_tip = hole_c + hole_r / sin(max_overhang);   // its pointed end, towards the front

// Height of the wall's top edge at a distance y from the wall (one straight slope).
function wall_top(y) = back_h - (back_h - floor_t) * (y - plate_t) / (y_meet - plate_t);

// Outline of the shelf floor: the wall circle, joined to the wall plate by two straight sides
// that lean max_overhang from vertical when printed. This is the least material that fills
// the corners behind the router, where the outside of the circle would otherwise overhang.
module footprint() {
    hull() {
        translate([0, cy]) circle(r = r_out);
        translate([-foot_half, 0]) square([2 * foot_half, 1]);
    }
}

// Pointed shape with two sides leaning max_overhang from the +y direction (the print's
// vertical): used for the floor opening and the cable slots, so neither needs support.
module pointed(base_w, y0) {
    polygon([[-base_w / 2, y0], [base_w / 2, y0], [0, y0 + base_w / 2 / tan(max_overhang)]]);
}

// The space the router stands in. Round the back and sides its wall is vertical; towards the
// front, where the inside of a vertical wall would overhang the bed by more than max_overhang,
// it leans outwards by just enough (beta) to stay within the limit. Each direction is a
// straight line from the floor upwards, so two rings of points describe it exactly.
function lean(a) = let(s = sin(max_overhang - 1.5), f = sin(a)) f > s ? acos(s / f) : 0;
module router_space() {
    n = 4 * $fn; top = back_h + 2; b = floor_t - 0.5;   // fine steps, and every outline corner is one of them
    ring = function(z, k) [for (i = [0 : n - 1]) let(a = 360 * i / n, r = r_in + k * tan(lean(a)))
        [r * cos(a), cy + r * sin(a), z]];
    pts = concat(ring(b, 0), ring(floor_t, 0), ring(top, top - floor_t));
    faces = concat(
        [[for (i = [0 : n - 1]) i]],                         // bottom
        [[for (i = [n - 1 : -1 : 0]) 2 * n + i]],            // top
        [for (l = [0, 1], i = [0 : n - 1]) let(j = (i + 1) % n)
            [l * n + i, (l + 1) * n + i, (l + 1) * n + j, l * n + j]]);
    polyhedron(pts, faces, convexity = 4);
}

module walls() {   // curved wall and corners, plus the floor
    linear_extrude(floor_t) footprint();
    difference() {
        intersection() {
            linear_extrude(back_h) footprint();
            rotate([90, 0, 90]) translate([0, 0, -plate_w]) linear_extrude(2 * plate_w)
                polygon([[-1, -1], [-1, back_h], [plate_t, back_h], [y_meet, floor_t],
                         [cy + r_out + 1, floor_t], [cy + r_out + 1, -1]]);
        }
        router_space();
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
        translate([0, 0, plate_t]) cylinder(d = screw_head_d + 1, h = cy, $fn = 32);   // bore through the curved wall
    }
}

function cable_sides() = cable_side == "both" ? [-1, 1] : cable_side == "left" ? [-1] : cable_side == "right" ? [1] : [];

module shelf() {
    difference() {
        union() { walls(); wall_plate(); }
        if (hole_r > 0)   // floor opening: a teardrop pointing to the front
            translate([0, 0, -1]) linear_extrude(floor_t + 1.01) hull() {
                translate([0, hole_c]) circle(r = hole_r);
                pointed(0.02, hole_tip - 0.03);
            }
        for (s = cable_sides())   // cable slot: through the floor and under the curved wall, at the wall
            translate([s * slot_x, 0, -1]) linear_extrude(floor_t + slot_h + 1) pointed(slot_w, plate_t);
        for (s = [-1, 1], z = [screw_low_z, screw_high_z])
            translate([s * screw_x, 0, z]) screw_hole();
    }
}

// print: rotate so the wall side (y = 0) lies on the bed and the shelf points up
if (orient == "print") rotate([90, 0, 0]) shelf();
else shelf();

// The opening at the front must be narrower than the router: measure it where the wall is
// still at least 8 mm tall.
grip_y = y_meet - 8 * (y_meet - plate_t) / (back_h - floor_t);
grip_w = 2 * sqrt(r_in * r_in - pow(grip_y - cy, 2));
echo(str("Wall height beside the router: ", wall_top(cy) - floor_t, " mm; front opening ", grip_w, " mm wide"));
assert(grip_w < unit_d - 5, "The front opening is too wide to hold the router: raise meet_angle or back_h");
assert(hole_r == 0 || unit_d / 2 - (hole_tip - cy) >= 10, "Floor opening leaves less than 10 mm of floor under the front of the router");
assert(hole_r == 0 || unit_d / 2 - (hole_r - hole_shift) >= 25, "Floor opening leaves less than 25 mm of floor under the back and sides of the router");
assert(slot_x - slot_w / 2 > 5 && slot_x + slot_w / 2 < plate_w / 2, "Cable slots must sit between the centre and the plate's edges");
assert(screw_low_z - screw_head_d / 2 > floor_t + slot_h + 3, "Lower screw holes are too close to the shelf");
assert(screw_high_z + screw_head_d / 2 + 3 < plate_h, "Upper screw holes are too close to the top of the plate");
assert(screw_x + screw_head_d / 2 + 3 < plate_w / 2, "Screw holes are too close to the plate's side edges");
assert(foot_half >= 30, "The shelf meets the wall over less than 60 mm");
assert(back_h > floor_t + slot_h + 5, "back_h_min is too low");
