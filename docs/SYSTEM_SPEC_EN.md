# 3D-Printed Cycloidal Drive V1 (70.115:1) — System Technical Specification (English)

[中文系统说明](./SYSTEM_SPEC_ZH.md) | [Complete Turnkey Solution](./FULL_SOLUTION_EN.md) | [Design Optimization Guide](./DESIGN_OPTIMIZATION.md) | [Back to README](../README_EN.md)

---

## 1. System Scope & Architecture

**3D-Printed Cycloidal Drive V1 (70.115:1) (`3D-Printed-Cycloidal-Drive-V1`)** is an open-source robotics module in the **MOOC2.AI · ZhangGong Garage** ecosystem (License: `CC-BY-SA-4.0`).

```mermaid
flowchart TB
    MECH["Mechanical Layer<br/>SolidWorks / STEP / STL / Parametric .scad"] --> ACT["Actuation & Sensing Layer<br/>Motors / Servos / Encoders / Cameras"]
    ACT --> MCU["Embedded Firmware Layer<br/>ESP32 / ESP32-S3 / Mega2560 + Failsafes"]
    MCU <-->|"Serial / BLE / Wi-Fi UDP"| SDK["Host SDK & Testing Layer<br/>experiments/repeatability/analyze_repeatability.py + pytest Suite"]
    SDK --> ECO["MOOC2.AI Ecosystem<br/>AISCAD Simulation / Teleop / Full-Body Integration"]
```

## 2. Mechanical Subsystem Specification

- **Structure & Kinematics**: Stage-1 planetary (M1.5 11T sun + 3× 14T planets) + Stage-2 180°-offset dual cycloidal disks, total ratio **70.115:1**; supported by 13× `MR106-2RS`, 5× `6701-2RS`, 2× `6809ZZ` bearings and 22× `M3×4×5` heat-set inserts.
- **Parametric CAD Add-on**: [`cad/parametric/bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad) (Parametric replacement for missing 0-byte `2.轴承间隔环` (set of 6) + epitrochoid FDM clearance tuner [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad))
- **Fabrication Profile**: `拓竹 PLA / PETG-CF | STEP 高精度导入切片 | 层高 0.16 mm | 壳体 50%~60% / 摆线与行星轮 70% / 太阳轮 80% | 虎头 0# 润滑脂`

## 3. Electrical & Power Subsystem

- **Electronics & Power Budget**: Arduino Mega2560 + AS5600 encoder (I2C `0x36`, 400 kHz) + bidirectional ESC (`Pin 9` PWM: `1470 us` neutral, `1510–1545 us` forward, `1430–1395 us` reverse) + BLDC motor + 12V PSU.
- **Grounding & Protection**: Always power high-current actuators from a dedicated DC rail sharing a single-point common GND with the microcontroller. Use a current-limited bench PSU during initial bring-up.

## 4. Communication Protocol & Software Stack

- **Protocol Specification**: Serial `115200 bps`: `ANGLE <170-350>`, `STOP` (neutral failsafe), `STATUS` / `JSON` telemetry, and `RESET_FAULT`.
- **Reference Python SDK**: [`experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py)
- **Automated Test Suite**: [`tests/test_repeatability.py`](../tests/test_repeatability.py) (`pytest` verified offline)

## 5. Safety Interlocks & Troubleshooting

| Symptom | Likely Cause | Corrective Action |
|---|---|---|
| MCU resets during motion | Power rail brownout or missing common GND | Use dedicated high-current PSU + bulk low-ESR capacitor on power bus |
| Mechanical binding or backlash | Printer tolerance shrinkage or missing grease | Tune clearance in `.scad` per [DESIGN_OPTIMIZATION.md](./DESIGN_OPTIMIZATION.md) and apply NLGI #0 grease |
| Serial / BLE / UDP timeout | Baud/subnet mismatch or missing 2.4GHz Wi-Fi | Verify `115200 bps` / 2.4GHz SSID; firmware & SDK include disconnect failsafes & soft limits |
