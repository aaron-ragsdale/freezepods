# FreezePods enclosure — V12

A screw-free, 3D-printable micro:bit reaction pod. V12 is the design selected after physical prototype testing.

![Exploded assembly](graphics/exploded-assembly.svg)

## Printable models

| Model | Purpose |
|---|---|
| [Base STL](FreezePods_base.stl) | Four straight supports with L-shaped locating lips and battery connector clearance |
| [Lid STL](FreezePods_lid.stl) | Press-fit rim, LED window and aligned guide holes |
| [58 mm pusher STL](FreezePods_pusher_58mm.stl) | Smaller flat-contact ring |
| [80 mm pusher STL](FreezePods_pusher_80mm.stl) | Larger flat-contact ring |
| [OpenSCAD source](FreezePods.scad) | Editable parametric CAD |

Print one base, one lid and either pusher. Both sizes use the same base and lid.

## Dimensions

All dimensions are in mm.

| Parameter | V12 |
|---|---:|
| Base diameter | 90 |
| Lid diameter | 95 |
| Board pocket | 51.8 × 41.8 |
| Pusher outside diameter | 58 or 80 |
| Pusher inside diameter | 31 |
| Ring thickness | 4.5 |
| Flat leg length | 5.33 |
| Leg diameter | 6.2 |
| Guide diameter | 6.6 |
| Radial sliding clearance | 0.2 |
| Left guide center (X,Y) | (-20.75, -0.35) |
| Right guide center (X,Y) | (18.55, -0.35) |

Coordinates are for the LED face up with USB toward +Y. The right guide was shifted 0.8 mm from V11, and both legs were extended 0.25 mm. The base is unchanged from V10.

## Printing and assembly

Suggested starting settings: 0.2 mm layers, 0.4 mm nozzle, four walls, 20% infill; PLA or PETG. Check slicer preview for the lid shoulder. Print the base floor-down, lid outer face-down, and pusher ring face-down with legs upward.

1. Connect the battery pack and route the cable in the base.
2. Seat the micro:bit face up with the battery connector above the narrowed support.
3. Align the LED window and button holes, then press the lid onto the base.
4. Lower the flat pusher legs through the guide holes. No fasteners, hooks or separate springs are required.
5. Check button activation and free return using gentle taps around the ring. Do not force the ring down if the switches bottom out first.

The design was selected by the builder after iterative fit testing; other printers, materials and board revisions may require tolerance adjustments. Nominal available travel is 0.43 mm, calculated from the earlier STEP height assumption rather than measured switch travel. Verify each assembled pod before use.

## Customize

Open the source in [OpenSCAD](https://openscad.org/). Set `part` to `base`, `lid`, `pusher`, `coupon` or `assembly`. Set `ring_od` to 58 or 80 for the desired pusher. Render with F6 and export STL. The coupon is a guide-fit test only. The board pocket dimensions are independent of the nominal board preview geometry.

[Back to FreezePods Game Lab](../README.md)
