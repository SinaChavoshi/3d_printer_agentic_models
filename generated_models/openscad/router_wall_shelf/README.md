# Router Wall Shelf (TP-Link HB810)

![Render](render.png)

## Description
A compact, support-free wall shelf for a round, tower-style mesh router. It is sized for the TP-Link HB810 (128 mm across, 236 mm tall; the same body as the Deco BE85). Mount it halfway up a wall for better WiFi coverage than on the floor or behind furniture.

![In use, with the router shown in blue](in_use.png)

- **Flush to the wall:** the router stands right against the wall plate, so the shelf sticks out only 140 mm, no further than the router itself.
- **Holds the router:** the router stands in a cup with a curved wall around the back and sides, with 1.5 mm of clearance. The wall runs all the way up the wall plate (102 mm), and its top edge slopes in one straight line down to the floor. It blends into the floor 29° past the router's sides at full thickness, with no abrupt end.
- **Secure:** the wall is 32 mm tall beside the router and braces the shelf against the wall plate over its whole width and height. It wraps far enough round that the front opening (122 mm, measured where the wall is still 8 mm tall) is narrower than the router, so it can't slide off. It also stops the router tipping.
- **Cables:** each side has a cable slot right at the wall. It runs under the curved wall (18 mm tall) and through the floor. Run the cables from the router's ports into either slot and they drop straight down the wall.
- **Light:** a teardrop-shaped opening in the floor saves plastic. The router still rests on at least 14 mm of floor at the front and 30 mm at the back and sides. The corners behind the router are trimmed to the least material that still prints without support. Their sides meet the wall plate in a clean straight line: the screw bores and cable slots stay inside them.

![Cable slot at the wall, under the curved wall](cable_slot.png)

### Printing
The STL is laid out for printing: wall side flat on the bed, shelf pointing up. It prints in one go with no supports. No surface overhangs more than 30° from vertical:
- The curved wall blends into the floor just before its inside would start to overhang, so it keeps its full thickness right to the end.
- The top edge of the wall slopes upwards.
- The floor opening and the cable slots are pointed, with 30° sides.
- The screw holes point straight up.

Size on the bed: 138 × 110 mm footprint, 140 mm tall. PETG (or PLA), 4+ walls, 25–30 % infill.

![Print orientation: wall plate on the bed](on_bed.png)

### Mounting
Four countersunk holes take #8 or 4 mm wood screws. You reach them through 10 mm bores in the curved wall, so any screwdriver with a shaft longer than 20 mm will reach. In drywall use wall anchors, or screw into a stud. Fit the screws before putting the router in.

## Download

- [⬇️ `router_wall_shelf.stl`](router_wall_shelf.stl) (151 KB): the shelf, laid out for printing (wall side down)

Binary STL rendered from the `.scad` with OpenSCAD 2025 (Manifold backend); watertight. On GitHub, click a file for an interactive 3D preview, then use **Download raw file**. To change dimensions, use the playground link below.

## Try it out
To view or change the model in your browser, open it in the OpenSCAD Playground or in [OpenSCAD Agent Studio](https://sinachavoshi.github.io/3d_printer_agentic_models/studio/) (Library → router wall shelf):
[OpenSCAD Playground](https://ochafik.com/openscad2/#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)

## Key Parameters
- `unit_d` (128 mm) and `clearance` (1.5 mm): router diameter and the gap around it. Change `unit_d` to fit another round router or smart speaker.
- `wall_t` (3.5 mm): curved wall thickness.
- `back_full` (on): run the curved wall all the way up the wall plate. Turn it off to use `back_h_min` (60 mm) instead.
- `meet_angle` (29°, 30° max): where the wall's top edge blends into the floor, in degrees past the router's sides.
- `cable_side` (both / left / right / none), `slot_w` (28 mm), `slot_h` (18 mm), `slot_x` (23 mm): the cable slots at the wall.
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
