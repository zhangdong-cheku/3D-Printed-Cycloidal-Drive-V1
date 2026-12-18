// ============================================================================
// 3D-Printed-Cycloidal-Drive-V1 — MR106 Bearing Spacer (CAD-Measured v1.3.0)
// Exact dimensions verified from sister CAD STL (`0.24.轴承隔圈，需要两组12个.STL`):
//   Inner Bore ID = 6.16 mm (6.00 mm pin + 0.16 mm FDM clearance)
//   Outer Diameter OD = 8.00 mm (contacts MR106 inner race, clears 10 mm outer race)
//   Height H = 2.00 mm (2 sets of 6 = 12 spacers per reducer)
// Open directly in AISCAD (https://github.com/zhangdong-cheku/AISCAD) or OpenSCAD
// ============================================================================

$fn = 72;

pin_od        = 6.00;   // Output pin nominal diameter (fits MR106 ID 6 mm)
clearance_id  = 0.16;   // Measured FDM inner bore clearance -> ID = 6.16 mm
spacer_od     = 8.00;   // Exact CAD outer diameter (mm)
spacer_height = 2.00;   // Exact CAD axial spacer thickness (mm)
chamfer       = 0.25;   // End-face deburring chamfer (mm)
array_count   = 12;     // Complete 2x6 = 12 spacer tray
array_pitch   = 12.0;   // Print-bed spacing (mm)

module single_spacer() {
    id = pin_od + clearance_id;
    difference() {
        union() {
            cylinder(h = spacer_height - 2 * chamfer, d = spacer_od, center = true);
            translate([0, 0, (spacer_height - chamfer) / 2])
                cylinder(h = chamfer, d1 = spacer_od, d2 = spacer_od - 2 * chamfer, center = true);
            translate([0, 0, -(spacer_height - chamfer) / 2])
                cylinder(h = chamfer, d1 = spacer_od - 2 * chamfer, d2 = spacer_od, center = true);
        }
        cylinder(h = spacer_height + 1.0, d = id, center = true);
    }
}

for (i = [0 : array_count - 1]) {
    col = i % 4;
    row = floor(i / 4);
    translate([col * array_pitch, row * array_pitch, spacer_height / 2])
        single_spacer();
}
