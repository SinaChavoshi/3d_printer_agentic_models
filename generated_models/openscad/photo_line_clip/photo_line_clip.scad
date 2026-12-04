// ===== Photo Line Clip =====
// A small one-piece clip for hanging photos on a wire, string or twine line.
//
//   * Hook (top): a ring with a small cut in its side. The cut is a little narrower than the
//     line, so you push the clip onto a line that is already up and it clicks into place.
//     The cut slopes downwards, so the weight of the photo keeps the line seated in the ring.
//   * Jaws (bottom): two short jaws joined at the top by a slim curved bridge. Push the top
//     edge of a photo up between them. Instead of teeth, the jaws have smooth round bumps,
//     staggered from one jaw to the other, that each reach a little past the middle:
//     the photo bends into a gentle S between them and is held without being scratched or
//     torn. The bumps keep a small gap from the other jaw, so nothing fuses when printed.
//
// Printing: the whole clip is one flat shape, so it prints lying flat with no supports and no
// overhangs. PLA or PETG; 100 % infill (or 3+ walls) so the jaws are all solid plastic.

/* [Line] */
line_d      = 2;       // diameter of the wire or string
snap        = 0.75;    // width of the cut as a fraction of line_d (smaller = firmer click)
cut_angle   = -35;     // direction of the cut: 0 = straight out sideways, negative = sloping down

/* [Photo] */
grip        = 0.25;    // how far each bump reaches past the middle (more = firmer grip)
jaw_gap     = 2.0;     // space between the jaws' inner faces; the bumps reach across it.
                       // Photo prints, card and Polaroids (up to ~1.5 mm) all fit

/* [Clip] */
width       = 7;       // clip width (its thickness on the print bed)
wall        = 1.6;     // thickness of the hook ring
jaw_t       = 1.0;     // thickness of each jaw (thinner = easier to push a photo in)
bridge_t    = 1.6;     // thickness of the curved bridge joining the jaws at the top
jaw_len     = 12;      // length of the jaws below the bridge
bumps       = 4;       // round bumps in all, alternating right, left, right...
bump_step   = 2.5;     // height between one bump and the next (on the other jaw)

$fn = 64;

// ---- derived ----
gap     = jaw_gap;
hook_ri = line_d / 2 + 0.25;               // inside radius of the hook (a little play)
hook_ro = hook_ri + wall;
slot_top = -hook_ro - (gap / 2 + bridge_t) + 0.6;   // the bridge just overlaps the bottom of the hook
mouth_y = slot_top - jaw_len;              // bottom of the jaws
bump_r  = gap / 2 + grip;                  // bump radius: centred on the jaw face, reaching grip past the middle
bump_y0 = mouth_y + 1.6;                   // lowest bump

module bar(p, q, t) hull() { translate(p) circle(d = t); translate(q) circle(d = t); }

// The U: a slim curved bridge at the top and two jaws down to the mouth, tapering slightly
// from bridge_t to jaw_t.
module u_shape() difference() {
    hull() {
        translate([0, slot_top]) circle(r = gap / 2 + bridge_t);
        translate([-(gap / 2 + jaw_t), mouth_y]) square([gap + 2 * jaw_t, 0.01]);
    }
    translate([0, slot_top]) circle(d = gap);
    translate([-gap / 2, mouth_y - 1]) square([gap, slot_top - mouth_y + 1]);
}

// One jaw (s = 1 right, -1 left) below the bridge, with a rounded end and its bumps.
module jaw(s) {
    intersection() { u_shape(); translate([s > 0 ? 0 : -20, mouth_y - 1]) square([20, slot_top - mouth_y + 1]); }
    translate([s * (gap / 2 + jaw_t / 2), mouth_y]) circle(d = jaw_t);   // rounded end
    for (i = [0 : bumps - 1]) if ((i % 2 == 0) == (s > 0))
        intersection() {   // trimmed so it doesn't poke out of the jaw's outer side
            translate([s * gap / 2, bump_y0 + i * bump_step]) circle(r = bump_r);
            translate([-(gap / 2 + jaw_t), mouth_y - 5]) square([gap + 2 * jaw_t, 40]);
        }
}

module body2d() {
    u_shape();
    jaw(1);
    jaw(-1);
}

module hook2d() {   // ring with a cut, centred on (0, 0); the cut's edges are rounded
    entry = line_d * snap;
    offset(r = 0.4) offset(delta = -0.4) difference() {
        circle(r = hook_ro);
        circle(r = hook_ri);
        rotate(cut_angle) translate([0, -entry / 2]) square([hook_ro + 4, entry]);   // the cut
    }
}

module clip2d() {
    hook2d();
    difference() {
        body2d();
        circle(r = hook_ri);   // keep the inside of the hook clear
    }
}

linear_extrude(width) clip2d();

echo(str("Clip is ", 2 * (gap / 2 + bridge_t), " x ", hook_ro - mouth_y + jaw_t / 2, " x ", width, " mm"));
// Bumps on the two jaws must not touch, and must keep clear of the other jaw (they would fuse
// when printed).
bump_clear = sqrt(gap * gap + bump_step * bump_step) - 2 * bump_r;   // between neighbouring bumps
tip_clear  = gap - bump_r;                 // from a bump's tip to the other jaw's face
echo(str("Clearance between neighbouring bumps: ", bump_clear, " mm; bump tips to the other jaw: ", tip_clear, " mm (keep both at least 0.6)"));
assert(bump_clear >= 0.6, "Bumps too close: they would fuse. Raise bump_step or lower grip");
assert(tip_clear >= 0.6, "Bump tips too close to the other jaw: they would fuse. Raise jaw_gap or lower grip");
assert(line_d * snap < 2 * hook_ri, "The cut must be narrower than the line");
assert(bump_y0 + (bumps - 1) * bump_step + bump_r < slot_top - 0.5, "Jaws too short for the bumps: raise jaw_len or lower bumps");
