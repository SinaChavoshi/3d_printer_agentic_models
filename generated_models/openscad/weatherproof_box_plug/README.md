# Weatherproof Box Closure Plug, 1/2" and 3/4" (with rotating cable pass-through)

![Render](render.png)

## Description
Closure plugs for the threaded hubs of weatherproof (die-cast) outlet boxes, in the two common hub sizes. Both have a 14 TPI NPT thread (1:16 taper) that also starts in straight-threaded hubs, and both are 1/4" (6.35 mm) thick.

| Hub size | Thread outside diameter | Head diameter |
| :--- | :--- | :--- |
| **1/2"** | 0.840" (21.3 mm) | 1" (25.4 mm) |
| **3/4"** | 1.050" (26.7 mm) | 1-1/4" (31.75 mm) |

**Which size do I need?** Pipe-thread sizes are trade names, not measurements: a "1/2 inch" hub has a thread about 0.84" across, and a hub whose hole measures about 1" across is the 3/4" size. If you are unsure, print the small solid plug in both sizes and see which one screws in.

Each size comes in two versions:

- **Cable pass-through (print-in-place):** a free-spinning centre disc with a rounded 10.6 × 5.6 mm slot for a flat cable such as 14/3 (about 10 × 5 mm). Thread the cable through the disc, then screw the plug in: the outer ring turns while the disc and the cable stay put. A triangular ridge around the middle of the disc runs in a matching groove in the plug, so the disc is captive but turns freely. The ridge flanks, the groove and the bed chamfers are all 30° from vertical, so nothing sags, and the two parts print together with 0.3 mm clearance.
- **Solid plug:** a plain closure plug with a screwdriver slot.

An optional 1.5 mm TPU washer seals under the head.

![Versions](variants.png)

### Printing
- Print head-down as modelled, no supports.
- PETG or ASA for outdoor use; 100 % infill (or 6+ walls) so the thread is solid. The thinnest walls in the 1/2" cable plug are about 1.2 mm (at the ends of the cable slot) and 1.3 mm (between the groove and the thread); the 3/4" cable plug has about 2.5 mm.
- If the disc comes out stiff or fused, raise `gap` to 0.35–0.4. If the thread binds, raise `fit`; if it is loose, lower it.
- Seal the thread with PTFE tape or the washer, and seal around the cable with silicone: the rotating joint is not watertight.

> [!NOTE]
> Standard NM ("Romex") cable is not rated for wet locations (UF-B is the outdoor type), and inspectors usually expect a listed cable fitting where a cable enters a box. Use this where that is acceptable.

## Download

**1/2" hub**
- [⬇️ `weatherproof_box_plug_1-2in_cable_pass_through.stl`](weatherproof_box_plug_1-2in_cable_pass_through.stl) (3171 KB): plug with the rotating cable disc, printed in one piece
- [⬇️ `weatherproof_box_plug_1-2in_solid.stl`](weatherproof_box_plug_1-2in_solid.stl) (3021 KB): solid closure plug
- [⬇️ `weatherproof_box_plug_1-2in_washer_tpu.stl`](weatherproof_box_plug_1-2in_washer_tpu.stl) (47 KB): sealing washer (TPU)

**3/4" hub**
- [⬇️ `weatherproof_box_plug_3-4in_cable_pass_through.stl`](weatherproof_box_plug_3-4in_cable_pass_through.stl) (3180 KB): plug with the rotating cable disc, printed in one piece
- [⬇️ `weatherproof_box_plug_3-4in_solid.stl`](weatherproof_box_plug_3-4in_solid.stl) (3030 KB): solid closure plug
- [⬇️ `weatherproof_box_plug_3-4in_washer_tpu.stl`](weatherproof_box_plug_3-4in_washer_tpu.stl) (47 KB): sealing washer (TPU)

Binary STLs rendered from the `.scad` with OpenSCAD 2025 (Manifold backend); each one is watertight. On GitHub, click a file for an interactive 3D preview, then use **Download raw file**. To change dimensions, use the playground link below.

## Try it out
To modify the model or print an STL/3MF file, you can view this live in the OpenSCAD playground by following this link:
[OpenSCAD Playground](https://ochafik.com/openscad2/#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)

## Key Parameters
- `hub`: `"1/2"` or `"3/4"`; sets the thread, head and disc sizes together.
- `part`: `cable_plug`, `plug` or `washer`.
- `total_h` (6.35 mm), `head_h` (2 mm): plug thickness.
- `fit` (0.25 mm), `taper`: thread clearance and taper.
- `cable_w` (10 mm), `cable_t` (5 mm), `cable_clear` (0.6 mm): cable slot.
- `ridge_depth` (0.7 mm), `ridge_angle` (30°), `gap` (0.3 mm): rotating disc and interlock.

## License
This model is free to use, modify, and edit for personal applications with attribution.

*   ✖ **Sharing without ATTRIBUTION** (Attribution is required)
*   ✔ **Remix Culture allowed** (You can modify and edit the models)
*   ✖ **Commercial Use** (Free for personal applications only)
*   ✖ **Free Cultural Works**
*   ✖ **Meets Open Definition**
