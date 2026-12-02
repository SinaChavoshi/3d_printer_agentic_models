# Router Wall Shelf (TP-Link HB810)

![Render](render.png)

## Description
A compact, support-free wall shelf for a round, tower-style mesh router. It is sized for the TP-Link HB810 (128 mm across, 236 mm tall; the same body as the Deco BE85). Mount it halfway up a wall for better WiFi coverage than on the floor or behind furniture.

![In use, with the router shown in blue](in_use.png)

- **Flush to the wall:** the router stands right against the wall plate, so the shelf sticks out only 140 mm, no further than the router itself.
- **Holds the router:** the router stands in a cup with a curved wall around the back and sides, with 1.5 mm of clearance. The wall runs all the way up the wall plate (102 mm), and its top edge slopes in one straight line down to the floor. It blends into the floor 45° past the router's sides, with no abrupt end.
- **Secure:** the wall is 40 mm tall beside the router and braces the shelf against the wall plate over its whole width and height. It wraps far enough round that the front opening (108 mm, measured where the wall is still 8 mm tall) is narrower than the router, so it can't slide off. It also stops the router tipping.
- **Cables:** each side has a cable slot right at the wall. It runs under the curved wall (18 mm tall) and through the floor. Run the cables from the router's ports into either slot and they drop straight down the wall.
- **Light:** a teardrop-shaped opening in the floor saves plastic. The router still rests on at least 14 mm of floor at the front and 30 mm at the back and sides. The corners behind the router are trimmed to the least material that still prints without support.

![Cable slot at the wall, under the curved wall](cable_slot.png)

### Printing
The STL is laid out for printing: wall side flat on the bed, shelf pointing up. It prints in one go with no supports. No surface overhangs more than 30° from vertical:
- Where the curved wall wraps round to the front, its inside leans outwards by just enough to stay within 30°. That's what lets it blend into the floor.
- The top edge of the wall slopes upwards.
- The floor opening and the cable slots are pointed, with 30° sides.
- The screw holes point straight up.

Size on the bed: 138 × 110 mm footprint, 140 mm tall. PETG (or PLA), 4+ walls, 25–30 % infill.

![Print orientation: wall plate on the bed](on_bed.png)

### Mounting
Four countersunk holes take #8 or 4 mm wood screws. You reach them through 10 mm bores in the curved wall, so any screwdriver with a shaft longer than 20 mm will reach. In drywall use wall anchors, or screw into a stud. Fit the screws before putting the router in.

## Download

- [⬇️ `router_wall_shelf.stl`](router_wall_shelf.stl) (241 KB): the shelf, laid out for printing (wall side down)

Binary STL rendered from the `.scad` with OpenSCAD 2025 (Manifold backend); watertight. On GitHub, click a file for an interactive 3D preview, then use **Download raw file**. To change dimensions, use the playground link below.

## Try it out
To view or change the model in your browser, open it in the OpenSCAD Playground or in [OpenSCAD Agent Studio](https://sinachavoshi.github.io/3d_printer_agentic_models/studio/) (Library → router wall shelf):
[OpenSCAD Playground](https://ochafik.com/openscad2/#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)

## Key Parameters
- `unit_d` (128 mm) and `clearance` (1.5 mm): router diameter and the gap around it. Change `unit_d` to fit another round router or smart speaker.
- `wall_t` (3.5 mm): curved wall thickness.
- `back_full` (on): run the curved wall all the way up the wall plate. Turn it off to use `back_h_min` (60 mm) instead.
- `meet_angle` (45°): where the wall's top edge blends into the floor, in degrees past the router's sides.
- `cable_side` (both / left / right / none), `slot_w` (30 mm), `slot_h` (18 mm), `slot_x` (30 mm): the cable slots at the wall.
- `hole_r` (28 mm) and `hole_shift` (−6 mm): size and position of the teardrop opening in the floor (0 = solid floor).
- `plate_w` (110 mm), `plate_h` (110 mm) and `plate_t` (5 mm): wall plate size.
- `screw_x`, `screw_low_z`, `screw_high_z`: screw hole positions. `screw_d` (4.5 mm) and `screw_head_d` (9 mm): hole and countersink sizes.
- `orient` (print / in_use): lay it out for printing, or show it the way it hangs on the wall.

## License
This model is free to use, modify, and edit for personal applications with attribution.

*   ✖ **Sharing without ATTRIBUTION** (Attribution is required)
*   ✔ **Remix Culture allowed** (You can modify and edit the models)
*   ✖ **Commercial Use** (Free for personal applications only)
*   ✖ **Free Cultural Works**
*   ✖ **Meets Open Definition**
