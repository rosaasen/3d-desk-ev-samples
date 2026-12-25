# 3D Desk Samples: SKÅDIS Test Hook and Gridfinity 1x1 Test Bin

Two free, print-ready test models for desk organisation, released under the MIT license.
Print them to check fit on your SKÅDIS board and Gridfinity baseplate before printing a full set.

![SKÅDIS test hook](previews/skadis-test-hook.png)

![Gridfinity 1x1 test bin](previews/gridfinity-1x1-test-bin.png)

## Models

| Model | Source | Print file | Size (X x Y x Z) | Filament (estimate) |
|---|---|---|---|---|
| SKÅDIS test hook | [models/skadis-test-hook/skadis-test-hook.scad](models/skadis-test-hook/skadis-test-hook.scad) | [models/skadis-test-hook/skadis-test-hook.stl](models/skadis-test-hook/skadis-test-hook.stl) | 36.9 x 68.0 x 4.6 mm | about 3 g PLA |
| Gridfinity 1x1 test bin | [models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.scad](models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.scad) | [models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.stl](models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.stl) | 41.5 x 41.5 x 21.0 mm | about 10–13 g PLA |

Filament figures are estimates from the model volume, not slicer output. Print time depends on the printer and profile.

### SKÅDIS test hook

- Two drop-in clips, 40 mm apart vertically, for two slots in one column.
- Clip thickness 4.6 mm for the 5.0 mm slot. Gap behind the board 5.3 mm for the 5.0 mm board.
- Front hook projects 25 mm from the front of the spine, with a lip about 8 mm high.
- Mounting: push both clips through the slots, then slide the hook down until it locks.
- Print orientation: already laid on its side, flat on Z = 0. No supports.

### Gridfinity 1x1 test bin

- Footprint 41.5 x 41.5 mm on the 42 mm Gridfinity grid.
- Base profile 4.75 mm: 0.80 mm chamfer at 45°, 1.80 mm straight section, 2.15 mm chamfer at 45°. Corner radius 3.75 mm.
- Height 3U = 21 mm overall, base included, without a stacking lip.
- Walls 1.2 mm, with a rounded scoop where the floor meets the front wall.
- Print orientation: base on the build plate, Z = 0. No supports. The base chamfers are 45°.

## Recommended Print Settings

| Setting | Value |
|---|---|
| Nozzle | 0.4 mm |
| Layer height | 0.20 mm |
| Material | PLA or PETG |
| Walls | 3 perimeters |
| Infill | 15–20 % gyroid or grid |
| Supports | None |
| Brim | Not required |

The STL files are already in print orientation.

## Full Packs

- SKÅDIS & Gridfinity 3D Desk Pack — $14 — **Coming soon**
- EV Charger Holders Pack — $9 — **Coming soon**

<!-- Uncomment when published:
- [SKÅDIS & Gridfinity 3D Desk Pack — $14](https://rosaasen.gumroad.com/l/vkatr)
- [EV Charger Holders Pack — $9](https://rosaasen.gumroad.com/l/szimrm)
-->

## Recompile with OpenSCAD

Both models are parametric. Edit the variables at the top of the .scad file, then export:

```sh
openscad -o models/skadis-test-hook/skadis-test-hook.stl models/skadis-test-hook/skadis-test-hook.scad
openscad -o models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.stl models/gridfinity-1x1-test-bin/gridfinity-1x1-test-bin.scad
```

Tested with OpenSCAD 2021.01.

## License

MIT License, Copyright (c) 2026 ROSÅSEN AS. See [LICENSE](LICENSE).

These are independent designs made to fit IKEA SKÅDIS boards and the Gridfinity system. They are not affiliated with or endorsed by IKEA or Gridfinity. SKÅDIS is a trademark of IKEA. Gridfinity is a design by Zack Freedman.
