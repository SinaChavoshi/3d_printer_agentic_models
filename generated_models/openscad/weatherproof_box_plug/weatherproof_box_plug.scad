// ===== 1/2" Closure Plug for Weatherproof Outlet Boxes (v2) =====
// Screws into a 1/2" threaded hub of a weatherproof outlet box. Sized like the stock plugs:
// 1" (25.4 mm) head, 1/4" (6.35 mm) thick overall, 1/2" NPT thread (14 TPI, 1:16 taper).
//
// part = "cable_plug": print-in-place plug with a free-spinning centre disc that has a slot for
//   a flat cable (14/3 NM cable, about 5 x 10 mm). Thread the cable through the disc, then screw
//   the plug in: the outer ring turns while the disc and cable stay put. A triangular ridge on
//   the disc runs in a matching groove in the plug and keeps the two parts captive. Both ridge
//   flanks are 30 deg from vertical, so nothing overhangs more than 30 deg.
// part = "plug": solid closure plug with a screwdriver slot.
// part = "washer": optional TPU sealing washer that sits under the head.
//
// Print head-down (as modelled), no supports, PETG or ASA for outdoors, 100 % infill or 6+ walls.
// Seal the thread with PTFE tape or the washer; seal around the cable with silicone if needed.

/* [Part] */
part        = "cable_plug";  // [cable_plug, plug, washer]

/* [Hub size] */
// "1/2": standard 1/2" hub, thread 0.840" (21.3 mm) across, 1" head.
// "3/4": thread 1.050" (26.7 mm) across, about 1" -- use this if the hole in your box measures ~1".
hub         = "1/2";         // [1/2, 3/4]

/* [Overall size] */
head_d      = hub == "3/4" ? 31.75 : 25.4;   // head diameter: 1-1/4" or 1"
total_h     = 6.35;          // overall thickness, 1/4"
head_h      = 2.0;           // head thickness (the rest is thread)
head_chamf  = 0.5;           // chamfer on the head's outer edges
grip_notches = hub == "3/4" ? 20 : 16;     // finger/plier grip notches around the head (0 = none)
grip_r      = 1.0;           // radius of each grip notch

/* [Thread] */
pitch       = 25.4 / 14;     // 14 TPI
major_d     = hub == "3/4" ? 26.67 : 21.34;  // NPT major diameter at the head end (1.050" or 0.840")
taper       = true;          // NPT taper 1:16 on diameter (false = straight)
fit         = 0.25;          // radial clearance for printing: raise if it binds, lower if loose
lead_in     = 0.8;           // 45 deg chamfer at the thread tip

/* [Cable insert (cable_plug only)] */
cable_w     = 10;            // cable width (14/3 NM is about 10 mm)
cable_t     = 5;             // cable thickness (about 5 mm)
cable_clear = 0.6;           // extra slot size around the cable (total, both sides)
disc_r      = hub == "3/4" ? 8 : 6.5;        // radius of the rotating disc
ridge_depth = 0.7;           // how far the triangular ridge sticks out of the disc
ridge_angle = 30;            // flank angle from vertical (<= 30 so nothing sags)
gap         = 0.3;           // print-in-place clearance between disc and plug
bed_chamf   = 0.4;           // chamfer width at the bed so the two parts don't fuse on the first layer
chamf_rise  = bed_chamf / tan(ridge_angle);   // its height: also 30 deg from vertical

/* [Solid plug only] */
slot_w      = 2.0;           // screwdriver slot width
slot_depth  = 1.2;           // screwdriver slot depth

/* [Washer] */
washer_t    = 1.5;           // thickness (print in TPU)

$fn = 120;

// ---- derived ----
thread_len = total_h - head_h;
thread_h   = 0.8 * pitch;                        // NPT-style truncated 60 deg thread height
r_maj0     = major_d / 2 - fit;                  // at the head end
r_maj1     = r_maj0 - (taper ? thread_len / 32 : 0);
ridge_run  = ridge_depth / tan(ridge_angle);     // vertical length of one ridge flank
ridge_z    = total_h / 2;                        // ridge centred on the plug's thickness

// ---------------- thread ----------------
function profile(u) = let(t = 1 - abs(2 * u - 1)) min(1, max(0, (t - 0.05) / 0.9));
module thread_section(r_min, depth) {
    n = 180;
    polygon([for (i = [0:n-1]) let(a = 360 * i / n, r = r_min + depth * profile(i / n))
        [r * cos(a), r * sin(a)]]);
}
module shank() {   // right-hand thread, starts at z = 0, tip at z = thread_len
    intersection() {
        linear_extrude(height = thread_len, twist = -360 * thread_len / pitch,
                       slices = ceil(thread_len / pitch * 72), scale = r_maj1 / r_maj0, convexity = 6)
            thread_section(r_maj0 - thread_h, thread_h);
        cylinder(h = thread_len, r1 = r_maj1 - lead_in + thread_len, r2 = r_maj1 - lead_in);
    }
}

// ---------------- head ----------------
module head() {
    difference() {
        hull() {   // bottom (bed) chamfer is 30 deg from vertical; top chamfer 45 deg (faces up)
            translate([0, 0, head_chamf / tan(ridge_angle)]) cylinder(d = head_d, h = head_h - head_chamf / tan(ridge_angle) - head_chamf);
            cylinder(d = head_d - 2 * head_chamf, h = head_h);
        }
        if (grip_notches > 0)
            for (i = [0 : grip_notches - 1]) rotate(360 * i / grip_notches)
                translate([head_d / 2, 0, -1]) cylinder(r = grip_r, h = head_h + 2, $fn = 24);
    }
}

module plug_body() {   // head on the bed (z = 0), thread pointing up
    head();
    translate([0, 0, head_h - 0.01]) shank();
}

// ---------------- rotating disc ----------------
// Half-profile of the disc in the (r, z) plane: a cylinder with a triangular ridge in the
// middle and a small chamfer at the bed.
module disc_profile() {
    polygon([
        [0, 0], [disc_r - bed_chamf, 0], [disc_r, chamf_rise],
        [disc_r, ridge_z - ridge_run],
        [disc_r + ridge_depth, ridge_z],              // ridge tip
        [disc_r, ridge_z + ridge_run],
        [disc_r, total_h], [0, total_h]
    ]);
}
// Cavity in the plug: the disc profile grown by the clearance, extended past both faces,
// plus a matching chamfer on the plug side at the bed.
module cavity_profile() {
    intersection() {
        union() {
            offset(delta = gap) disc_profile();
            translate([0, -1]) square([disc_r + gap, total_h + 2]);
            polygon([[0, -0.01], [disc_r + gap + bed_chamf, -0.01], [disc_r + gap, chamf_rise], [0, chamf_rise]]);
        }
        translate([0, -2]) square([head_d, total_h + 4]);   // keep it on the +r side of the axis
    }
}
module cable_slot() {   // rounded (stadium) slot for a flat cable, straight through
    w = cable_w + cable_clear; t = cable_t + cable_clear;
    translate([0, 0, -1]) linear_extrude(total_h + 2)
        hull() for (s = [-1, 1]) translate([s * (w - t) / 2, 0]) circle(d = t, $fn = 48);
}

module cable_plug() {
    difference() { plug_body(); rotate_extrude() cavity_profile(); }
    difference() { rotate_extrude() disc_profile(); cable_slot(); }
}

module solid_plug() {
    difference() {
        plug_body();
        // screwdriver slot in the head face (on the bed while printing, so it bridges nothing)
        translate([-head_d, -slot_w / 2, -1]) cube([2 * head_d, slot_w, slot_depth + 1]);
    }
}

module washer() {
    difference() {
        cylinder(d = head_d, h = washer_t);
        translate([0, 0, -1]) cylinder(d = major_d + 0.6, h = washer_t + 2);
    }
}

if (part == "cable_plug") cable_plug();
if (part == "plug") solid_plug();
if (part == "washer") washer();

assert(disc_r - (cable_w + cable_clear) / 2 >= 1.0, "Cable slot leaves less than 1 mm of disc wall");
assert(r_maj1 - thread_h - (disc_r + ridge_depth + gap) >= 1.0, "Groove leaves less than 1 mm of plug wall");
