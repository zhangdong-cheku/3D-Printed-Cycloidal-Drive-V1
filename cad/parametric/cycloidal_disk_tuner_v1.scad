// ============================================================================
// 3D-Printed-Cycloidal-Drive-V1 — Parametric Epitrochoid Cycloidal Disk Tuner (v1.3.0)
// Note on V1 70.115:1 Architecture:
//   V1 combines a 3D-printed planetary input stage (ratio ~4.674:1) with a 15-lobe
//   (16-pin) cycloidal output stage (15:1) -> total reduction = 70.115:1.
//   Default disk outer envelope (~55.1 mm OD, 4.7 mm thickness) is calibrated to the
//   measured STEP/STL cycloidal disk series; adjust `print_clearance` (0.12~0.22 mm)
//   in AISCAD Customizer to tune backlash for your printer nozzle & filament.
// ============================================================================

$fn = 72;

ring_pin_count   = 16;    // Z_p: fixed outer ring pins (cycloid lobe count = Z_p - 1 = 15)
ring_pcd         = 59.0;  // Pitch circle diameter of ring pins (mm -> tip OD ~55.1 mm)
ring_pin_d       = 5.0;   // Ring pin roller diameter (mm)
eccentricity     = 1.15;  // Eccentric offset e (mm)
disk_thickness   = 4.70;  // Measured single cycloidal disk thickness (mm)
center_bearing_d = 18.0;  // 6701-2RS eccentric bearing OD (12x18x4 mm)
output_pin_count = 6;     // Number of MR106 output pin holes
output_pcd       = 31.0;  // Output pin pitch circle diameter (mm)
output_pin_d     = 10.0;  // MR106 bearing outer diameter (mm)
print_clearance  = 0.16;  // FDM radial clearance compensation (mm)
samples          = 240;

function cycloid_pt(t, R, r_pin, e, N) =
    let(
        psi = atan2(sin((1 - N) * t), (R / (e * N)) - cos((1 - N) * t)),
        x = R * cos(t) - r_pin * cos(t + psi) - e * cos(N * t),
        y = -R * sin(t) + r_pin * sin(t + psi) + e * sin(N * t)
    ) [x, y];

module cycloidal_disk() {
    R = ring_pcd / 2;
    r_pin = ring_pin_d / 2 + print_clearance;
    pts = [for (i = [0 : samples - 1]) cycloid_pt(i * 360 / samples, R, r_pin, eccentricity, ring_pin_count)];

    linear_extrude(height = disk_thickness)
        difference() {
            polygon(points = pts);
            circle(d = center_bearing_d + print_clearance);
            for (k = [0 : output_pin_count - 1]) {
                ang = k * 360 / output_pin_count;
                translate([(output_pcd / 2) * cos(ang), (output_pcd / 2) * sin(ang)])
                    circle(d = output_pin_d + 2 * eccentricity + print_clearance);
            }
        }
}

cycloidal_disk();
