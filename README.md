# GoPro HERO11 Mini – TPU case with 4-finger mount

TPU case for the GoPro HERO11 Mini, designed for the 3-finger GoPro mount of an FPV drone (iFlight Nazgul F5D).

The bottom mount has four fingers: **TPU finger | the camera's own 2 folding GoPro feet | TPU finger**. They clamp around the drone mount's 3 fingers with a single M5 screw. In a crash, the camera is held both by its own feet and by the case.

![Preview](<Gopro 11 Mini Case - 4 doigts (aperçu).png>)

## Files

| File | Purpose |
|---|---|
| `Gopro 11 Mini Case - 4 doigts.3mf` | **Ready-to-print part.** Open it in any slicer (PrusaSlicer, OrcaSlicer, Bambu Studio, Cura). |
| `Gopro 11 Mini Case - 4 doigts.scad` | Parametric source (OpenSCAD). Adds the TPU fingers, the M5 hole and the opening for the GoPro feet. |
| `gopro11mini_case_body.stl` | Original case without its fingers, closed bottom. The `.scad` imports it. |
| `Gopro 11 Mini Case.3mf` | Unmodified original model (see Credits). |

## Printing

- **Material: TPU** (flexible). No settings are stored in the `.3mf`.
- Print it as it is oriented in the file, bottom down.
- Tip: first print only the bottom ~12 mm (the slicer's *Cut* tool) to check the fit on the drone mount.
- Hardware: the stack is 19 + 2 × 5 = 29 mm wide, which is too long for the standard GoPro thumb screw. Use an **M5 × 35–40 mm screw and a nylon-insert lock nut**.

## Modifying

1. Install OpenSCAD. A recent development snapshot is recommended, because its Manifold engine renders much faster than 2021.01. On macOS: `brew install --cask openscad@snapshot`.
2. Open the `.scad`, keeping `gopro11mini_case_body.stl` in the same folder. The main parameters are in *Window › Customizer*: finger gap, finger thickness, screw hole and axis position.
3. Press F6 to render, then *File › Export › 3MF* to overwrite the printable `.3mf`.

## Credits and license

This is a remix of:

- **"GoPro hero 11 mini mount"** by **Krejouche**: <https://www.printables.com/model/1053934>, licensed CC BY-NC 4.0. It is itself a remix of
- **"GoPro Hero 11 Black Mini FPV drone mount"** by **FpvBeyondEarth**.

This remix is distributed under the same license, **[Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/)** (see `LICENSE`). You may share and adapt it with attribution, for non-commercial purposes only.
