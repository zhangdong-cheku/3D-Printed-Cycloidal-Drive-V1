// ============================================================================
// 3D-Printed-Cycloidal-Drive-V1 — Parametric Epitrochoid Cycloidal Disk Tuner
// Adjust `print_clearance` (0.10~0.25 mm) to match your 3D printer tolerance
// ============================================================================

$fn = 64;

ring_pin_count   = 16;    // Z_p: fixed outer ring pins (lobe count = Z_p - 1 = 15)
ring_pcd         = 54.0;  // Pitch circle diameter of ring pins (mm)
ring_pin_d       = 5.0;   // Ring pin roller diameter (mm)
eccentricity     = 1.25;  // Eccentric offset e (mm)
disk_thickness   = 6.0;   // Single cycloidal disk thickness (mm)
center_bearing_d = 18.0;  // 6701-2RS bearing OD (12x18x4 mm)
output_pin_count = 6;     // Number of MR106 output pin holes
output_pcd       = 32.0;  // Output pin pitch circle diameter (mm)
output_pin_d     = 10.0;  // MR106 outer diameter (mm)
print_clearance  = 0.16;  // FDM backlash / clearance compensation (mm)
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
