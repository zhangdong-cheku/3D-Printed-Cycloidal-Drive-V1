// ============================================================================
// 3D-Printed-Cycloidal-Drive-V1 — Missing Bearing Spacer Replacement (Issue #1)
// Parametric MR106-2RS (6x10x3 mm) Output Pin Bearing Spacer (Set of 6)
// Open directly in AISCAD (https://github.com/zhangdong-cheku/AISCAD) or OpenSCAD
// ============================================================================

$fn = 72;

// --- Parametric Dimensions (mm) ---
pin_od          = 6.0;    // Output pin nominal diameter (fits MR106 ID 6 mm)
clearance_id    = 0.20;   // FDM inner bore clearance (+0.15~0.25 mm)
spacer_od       = 8.6;    // Outer diameter (clears MR106 outer race, contacts inner race)
spacer_height   = 4.2;    // Axial spacing between the 2 MR106 bearings on each pin
chamfer         = 0.4;    // End-face chamfer to prevent elephant-foot binding
array_count     = 6;      // Set of 6 spacers required per reducer
array_pitch     = 14.0;   // Print-bed spacing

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
        cylinder(h = spacer_height + 2, d = id, center = true);
    }
}

for (i = [0 : array_count - 1]) {
    col = i % 3;
    row = floor(i / 3);
    translate([col * array_pitch, row * array_pitch, spacer_height / 2])
        single_spacer();
}
