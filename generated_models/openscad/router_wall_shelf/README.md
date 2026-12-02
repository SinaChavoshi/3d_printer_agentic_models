# Router Wall Shelf (TP-Link HB810)

![Render](render.png)

## Description
A wall shelf for a round, tower-style mesh router. It is sized for the TP-Link HB810 (128 mm across, 236 mm tall; the same body as the Deco BE85). Mount it halfway up a wall for better WiFi coverage than on the floor or behind furniture.

![In use, with the router shown in blue](in_use.png)

- **Deep cup:** the router stands in a cup 133 mm across inside, 5 mm more than the router, so it drops in easily without rattling. The wall wraps all the way round, 80 mm tall at the back and sloping to 45 mm at the front. The only gap is a 1-inch opening at the front, so the router's front shows. The wall curves smoothly down into that opening rather than ending in a sharp cut. The router is held on every side, so it can't slide or tip off.
- **Cable channel behind the router:** the cup stands 28 mm (about an inch) out from the wall. Behind it is a 52 mm wide channel, open at the bottom, and the back of the cup opens into it. The power and Ethernet plugs in the router's back come straight out into the channel, and the cables drop straight down behind the shelf. There's 30 mm from the router's back to the wall.
- **Side walls:** two 5 mm walls run from the wall plate to the cup, either side of the channel, and carry the weight.
- **Spoked floor:** a light floor with a ring in the middle and six spokes, with a 14 mm solid rim for the router's base to rest on.

![From above: the cable channel and the spoked floor](top.png)

### Printing
The STL is laid out to print **tilted 45°, resting on the bottom edge of the wall plate**. A small flat is cut along that edge so it sits on the bed. Every layer then runs straight from the wall plate into the shelf, so the joint between them is as strong as the plastic itself, not just the bond between layers. Every face is at most 45° from vertical, so it **prints without supports**.

The part only touches the bed along that one edge, and the cup leans out over it as it grows. **Use a wide brim** (10 mm or more) and print at a moderate speed. PETG or PLA, 4 walls, 25–30 % infill. On the bed it is 140 × 179 mm and 141 mm tall.

![Print orientation: tilted 45° on the wall plate's bottom edge](on_bed.png)

### Mounting
Four countersunk holes inside the cable channel take #8 or 4 mm wood screws. In drywall use wall anchors, or screw into a stud. Fit the screws before putting the router in, then plug in the cables, feed them down the channel, and lower the router into the cup with its ports facing the wall.

![From behind: the channel and the side walls](back_channel.png)

## Download

- [⬇️ `router_wall_shelf.stl`](router_wall_shelf.stl) (245 KB): the shelf, laid out for printing at 45°

Binary STL rendered from the `.scad` with OpenSCAD 2025 (Manifold backend); watertight. On GitHub, click a file for an interactive 3D preview, then use **Download raw file**. To change dimensions, use the playground link below.

## Try it out
To view or change the model in your browser, open it in the OpenSCAD Playground or in [OpenSCAD Agent Studio](https://sinachavoshi.github.io/3d_printer_agentic_models/studio/) (Library → router wall shelf):
[OpenSCAD Playground](https://ochafik.com/openscad2/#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)

## Key Parameters
- `unit_d` (128 mm) and `clearance` (2.5 mm each side): router diameter and the room around it. Change `unit_d` to fit another round router or smart speaker.
- `back_h` (80 mm) and `front_h` (45 mm): cup wall height at the back and front. `wall_t` (3.5 mm) and `floor_t` (4 mm): thicknesses.
- `front_gap` (25.4 mm) and `dip_w` (30 mm): the opening at the front, and how far each side the wall curves down into it.
- `wall_gap` (28 mm) and `channel_w` (52 mm): room behind the router for plugs, and the width of the cable channel. Raise `wall_gap` if your plugs are longer.
- `side_t` (5 mm) and `plate_t` (5 mm): side wall and wall plate thickness.
- `hub_r`, `hub_hole_r`, `rim_w`, `spokes`, `spoke_w`: the spoked floor (set `spokes` to 0 for a solid floor).
- `screw_x`, `screw_low_z`, `screw_high_from_top`, `screw_d`, `screw_head_d`: screw holes.
- `orient` (print / in_use) and `bed_flat` (9 mm): lay it out for printing at 45° (with the flat on the bed edge), or show it the way it hangs on the wall.

## License
This model is free to use, modify, and edit for personal applications with attribution.

*   ✖ **Sharing without ATTRIBUTION** (Attribution is required)
*   ✔ **Remix Culture allowed** (You can modify and edit the models)
*   ✖ **Commercial Use** (Free for personal applications only)
*   ✖ **Free Cultural Works**
*   ✖ **Meets Open Definition**
