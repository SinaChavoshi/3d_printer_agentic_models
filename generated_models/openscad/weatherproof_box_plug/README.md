# 1/2" Weatherproof Box Closure Plug (with rotating cable pass-through)

![Render](render.png)

## Description
A closure plug for the 1/2" threaded hubs of weatherproof (die-cast) outlet boxes, sized like the stock plugs: a 1" (25.4 mm) head and 1/4" (6.35 mm) thick overall, with a 1/2" NPT thread (14 TPI, 1:16 taper) that also starts in straight-threaded hubs.

It comes in two versions:

- **Cable pass-through (print-in-place):** a free-spinning centre disc with a rounded 10.6 × 5.6 mm slot for a flat cable such as 14/3 (about 10 × 5 mm). Thread the cable through the disc, then screw the plug in: the outer ring turns while the disc and the cable stay put. A triangular ridge around the middle of the disc runs in a matching groove in the plug, so the disc is captive but turns freely. The ridge flanks, the groove and the bed chamfers are all 30° from vertical, so nothing sags, and the two parts print together with 0.3 mm clearance.
- **Solid plug:** a plain closure plug with a screwdriver slot.

An optional 1.5 mm TPU washer seals under the head.

![Versions](variants.png)

### Printing
- Print head-down as modelled, no supports.
- PETG or ASA for outdoor use; 100 % infill (or 6+ walls) so the thread and the thin walls are solid. The thinnest walls are about 1.2 mm (at the ends of the cable slot) and 1.3 mm (between the groove and the thread).
- If the disc comes out stiff or fused, raise `gap` to 0.35–0.4. If the thread binds, raise `fit`; if it is loose, lower it.
- Seal the thread with PTFE tape or the washer, and seal around the cable with silicone: the rotating joint is not watertight.

> [!NOTE]
> Standard NM ("Romex") cable is not rated for wet locations (UF-B is the outdoor type), and inspectors usually expect a listed cable fitting where a cable enters a box. Use this where that is acceptable.

## Download

- [⬇️ `weatherproof_box_plug_cable_pass_through.stl`](weatherproof_box_plug_cable_pass_through.stl) (3171 KB): plug with the rotating cable disc, printed in one piece
- [⬇️ `weatherproof_box_plug_solid.stl`](weatherproof_box_plug_solid.stl) (3021 KB): solid closure plug
- [⬇️ `weatherproof_box_plug_washer_tpu.stl`](weatherproof_box_plug_washer_tpu.stl) (47 KB): sealing washer (TPU)

Binary STLs rendered from the `.scad` with OpenSCAD 2025 (Manifold backend); each one is watertight. On GitHub, click a file for an interactive 3D preview, then use **Download raw file**. To change dimensions, use the playground link below.

## Try it out
To modify the model or print an STL/3MF file, you can view this live in the OpenSCAD playground by following this link:
[OpenSCAD Playground](https://ochafik.com/openscad2/#H4sIAAAAAAAC/6VZbW/juBH+K4TRYqWN/JqX29q9K+62d9t+6F2AbHEfkiCgLdpiV5ZUUYqTLPLf+8yQ1JudvQ81FllbJGeGM888M6S+jgpZyr0ZLb+O5KbSj+paVsloOZqmel3KUiszzQuVmY2Mp+pJ7osUT36SRm/M9OPNp/E+j2s8mtCEUTTaKlnVpYK821EqX57HdabzbHQfjR5lSVpeo5HJ63LDU75C+/+jbZNnlcoqEjAV39NHzKeLu5H4mOYGZojrtN6JbV6K32FXosqizPOt+K2uUlWJn/InZUTwuAjt2rsMUm42pToYobMqF9JJq5JSyVjFIqnXAuulOHTF5VbcOn+aiBv9gnmp/qKwSglT5ZsvooAVZsni5xAXLC4nF2K/D0UCsRGUXNDTq8n5JT+tEo1F+aMqZZpGzoZfrz87O0QwvxCfr/+JkeX8SlSyUGU4IemsAfGsxPfibrSR61Q9kO670VIUJbY01tm4SOVGsUnioKsEm9mWSo1NobNMZzuxgUPhuVibDRTKSiTSYJJJ84o8yToErUoxxjrIoOm5+PVf9mck5BouEZfiScxntKOJ+GwtJ5fYJdhKXu8SfkKqIvqWCUPedypoiM3U2ZJ/QKgqRUlGAmOZEYdEp6oRIWQWO+mmks+iqKuJ+FFUpZbZrk4lLY13EJN1FPDCss4o4tjUXlabhBTsENlHRQ8bM0j8F6UKw4+qQ86uNlBZUN5MgCe4k3U4BXBR9gXOgzvPZyJWgGKZ7wUCW+mNRGhNLjIsIoUU7gSGGrHPS9qUzNyiST+sPqAmTzX264DejSc7MS5hU8lhGwg4SAPokogchueZTIGmfwujZEqG2GEbeqOxvzqL+bdiuLZAuyZE8bNxnB8yEUiyPVZpquIwwsaEqYsih4sicf3z508CafjjzY+cjghlnOclRuazmfgz/LzVaUozrs5gQZoaa/QNjLLutgDiHV5//uVnhj3Np0Fr8oq3AG/nsLgDNV5jdKrBFojoVmRKIZmhACrei9trOOZevMem2EXuM8yglRCw57Z9FAn71yq/99J+s2kLhS/KSiUPPcReKuX+SjQfyKRx4FDuFeAdEUPcgXwqmT4kbg0xQ3+NIwdLFZkyxrGI05Y02iazzsJGW7NMBOQn8HUltHFODp2QTSL3WxIym1wOhPAQQJFnDS7eGZefCvg3d9mu1MUDwL1JwLGg5auBiC2wpsppkWqsocnCT+4EkI0NZlifIXahk1r63c2PdlfKWNeGOFrJTdKR68NjiciFW2NAdAMjQNAuOsTVTLN32V7+Jy9dBDFvPjnvRJDmNQTNM5tYCmRQswuV0U4mHy5mdyNshFm70V2VteoHmOme5zDJw9GN1GArU6OwylSl1LukgritboDLAVsM8EJ+QW5sUoVqn4H/KQm5JCAMSwxrw6kBMWudxYBTmh+gC4/SPDcgtJQgATr0Gj4MPH9xyQTnkeG27tK20oUPwEfOSZ0ZkKAI2nTCFtPn0AbGPj34KPeCzPBzeR0jsZvaA/zaumNrjpdSOSk9CHekdFLBl63OanYY73eIX/UE79uqSKl+TDsB53CEtoDpJ1YGUqnctPi9OkqsFr+cl5BAAeIqdZdxaXmIVQGBZNJ3w9TOD2IrLSUeVT2DkvOFc9RL7wrF3JQgdX7ka65hwo73qpcI/krzuzXMyB1tcieLHhjPB3YOWpEWlGtVHZTK2mrO1JutVUNGLO/iDTaygHDIwyIyrV+q4zx7hy6mNspT11aX4L5UPqMiZizooaRcgKJW7RSpmAUdT4Urq5nKY6IoB5cCSZmfLPMe+TdcsBusW6gTgBzST9L1sJbbTbp1FgpMhIs/WsdzvSm/25rFFtj6ZfOEJA0h2UkQDhz1ROgXQpL1p21Gaxaz1Z1tqsb4QBXpjfkHmI4p4CFVNNXXtbGwdWrVjCeeV8R7wcTcz1cxZMexqZ4pfdG7bWQFbVfW9Y5xbFQA7wdw8sy51xP5VCxgAThzdVL6gLadkLkT4iSOkeDMz38TnR1OxflCLMUsXPnMgn28qpO7p+HEqpvkgrAdptLpAk2LTWFORS/3xVUO51Bs6VsOswJsax977BMU35k2wJ0Ydj/epcPnqDrwPXWQyOgc/ZsKapykYHoVUKc5h4/k2gQLRLTG93kYir3OgnmEQDwFswgexOPZZHYZwv7Z5C8huc0e8bxTjWINAbyus8iiOBRf77gQMfg+EPjoV5GnzztMvaXaFmiM3c6W2Xh+H7JJkugNIHkvNLRBVmmDCTifWbmEPLcRnhKGVjB9bkuMbnITyJBWvgejZ/h+f08mvzZWG7TtXwIY6N0OEI4TyYWh5MMejibERMDYC+E9otrof7VAsoqRbar0Hmh2TR906iDNBypCdawCi/aeBAg+aEPPxnbXPZRyhkWtvMHHoFnmtm2jdBocr4S47xZwBI7hXDZcgkxdckTwVPaonnT1TFUu7Os5jqzNJ08EUfMtXLUrN8/YM5glSAbbLOetAWPh25Sz/pzFiTle+isH8DT0k9PAd9Gm0TYusd6iCikUsn6skjpNW0igHahQHAJUl7CpXOhdTlWOFdK7aCa5DgvtH8WmLoZuRQ01OJOr4BYBwL9OE3/MOEiKxqMxnGMPKVjkvzcc/ZaE3ng3Ur1otbIxn5igXdNV1l3/2n5F+xn0DhI/gFr7mjrJDuLtTQblYJvcRKmgTf3unPA4BTp+dIaDW9mhTCXNzog+7HGk57Uzmmzr4uJiCDGHGyLeh3UeP7ewYKA5XqbWJWB2CH0ugNxsr464W5EWe07+6dgnll3JasdLq29AvddsnsA81vxDptuxo8huF+mvSQK44iXE9mSm0BA1vvIXE0dNqV3Hsvc6jiGVqBJt9Z4Ot4OzxJrP7M6F3Eh7tm7SrSkBHeImh9xH4ta13uO2r+sNRKLt/u47zNgM+7I7Fk1hPzEP8e+U+mYV9JwuyXwyelPX2Td1Rb760y5m7S870VcmqPooH4mKO5dZyzZ2Pp648cIlzvrZHmF8Tx7RQQdNECBZSFPZ0wwzUGRvldLadO/NBjcD3O3S4edkEDds13EY3657fJvcf0SffLs1KPG4e6qozOMAEg4QsvoWWXJim//WuKgL2jhCSuNTSuv7oZAGbSyDMy0SvfX420HbySl93HEcOw/u3yDGgf2Ljv2eyVvLL+79eYWuL+mM76JzVtrYuFSWT9p0+aqJEp2E6RDRaWzosEs0hXYGJ1ZcWvv74d7NcNTcUfgLXyv/QK2FO+Sfic5RGxWvGaoGQ29QnW3w+v1QJ2rhUSHmikHNze0YrSit7sg0KBLBgbqR0PE+cb4uYQLXssqT+8WHhk17fiLEv9UTdIl/5QpTY3N4lA4rH/GBlKOFA6j3IrYaFh++N/6mma3Huva2T08dL3V7E8j0IIJOMbP39P66ia+96aKJuc3424PwJLrHHs5jd1LmoNhKXK8xoekpqLfmKe5/29KfUYBPV2F78P1jJ7zZJ/mTc9c3p+HZE+FPoWd0q9SXxIAdWEs9kL27H15Jhz3IrYZT/aRuwI8m+ZcBYeMOPspLQ/dzQVMzg5PZyikifuCL2AjC7N0e4wHDj4htSvcG/C5jjms1IhquOXTDD52rRlHTmze3AdB5qqJa0gw7Sj/ZNzVvKrRvRhqFo1e8i1RP9F7il7xE3Vr8Ha8PzeNu1H98zo+rdIQXlo9aHegFKa6JcH9G3+g9B8b3dVppWhjrKi9HS7rHtdNV82tT4yXgHleE7snr6+v/AC/Hrp51HQAA)

## Key Parameters
- `part`: `cable_plug`, `plug` or `washer`.
- `head_d` (25.4 mm), `total_h` (6.35 mm), `head_h` (2 mm): plug size.
- `major_d` (21.34 mm), `pitch` (14 TPI), `taper`, `fit` (0.25 mm): thread.
- `cable_w` (10 mm), `cable_t` (5 mm), `cable_clear` (0.6 mm): cable slot.
- `disc_r` (6.5 mm), `ridge_depth` (0.7 mm), `ridge_angle` (30°), `gap` (0.3 mm): rotating disc and interlock.

## License
This model is free to use, modify, and edit for personal applications with attribution.

*   ✖ **Sharing without ATTRIBUTION** (Attribution is required)
*   ✔ **Remix Culture allowed** (You can modify and edit the models)
*   ✖ **Commercial Use** (Free for personal applications only)
*   ✖ **Free Cultural Works**
*   ✖ **Meets Open Definition**
