<div align="center">

# 3D-Printed Cycloidal Drive V1

**70.115:1 3D-Printed Planetary–Cycloidal Compound Robot Actuator (V1)**  
Planetary + Dual-Disk Cycloidal Reduction · FDM PLA Printing · Arduino Mega2560 + AS5600 + Bidirectional ESC PID Firmware · 120-Trial Repeatability Dataset

[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC%20BY--SA%204.0-f59f00.svg)](./LICENSE)
[![Ratio](https://img.shields.io/badge/Gear%20Ratio-70.115%3A1-2563eb.svg)](#specifications--measured-benchmarks)
[![Firmware](https://img.shields.io/badge/Control-Mega2560%20%2B%20AS5600%20PID-0f766e.svg)](#closed-loop-firmware--repeatability-experiments)
[![Upgrade](https://img.shields.io/badge/Next%20Gen-Cycloidal%20Drive%20V2%20(225%3A1)-7c3aed.svg)](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2)

[简体中文](./README.md) | **English**

</div>

---

<p align="center">
  <a href="https://www.bilibili.com/video/BV1g6nszREnb">
    <img src="./assets/video_cover.jpg" alt="Watch Bilibili Demo Video" width="640"/>
  </a>
  <br/>
  <sub>Click the thumbnail to watch the demo video on Bilibili (offline video also included at <a href="./assets/行星摆线减速机视频.mp4">assets/行星摆线减速机视频.mp4</a>)</sub>
</p>

## Overview

**3D-Printed-Cycloidal-Drive-V1** is an open-source, low-cost **70.115:1 compound planetary–cycloidal robotic joint reducer** inspired by the Berkeley open-source robot joint architecture, created by **MOOC2.AI · ZhangGong Garage** and licensed under **[CC-BY-SA-4.0](./LICENSE)**.

It pairs a first-stage planetary gear train with a second-stage **dual 180°-offset cycloidal pinwheel reducer** engineered for desktop FDM 3D printing (e.g. Bambu Lab + PLA). The repository also includes the **Arduino Mega2560 + AS5600 + Bidirectional ESC closed-loop PID firmware** and a **120-trial dial-gauge & encoder repeatability dataset with Python plotting scripts**.

> [!TIP]
> **v1.1.0 Reorganization (Community Issue #1 Resolved)**: Reorganized legacy folders into clean `cad/`, `firmware/`, `experiments/`, `docs/`, and `assets/` modules; removed corrupted 0-byte `2.轴承间隔环,需6个.SLDPRT` (with exact replacement specs & V2 link in [`cad/README.md`](./cad/README.md)), temp lock files, duplicates, and accidental `get-pip.py`; standardized `LICENSE` to CC-BY-SA-4.0; and replaced inaccurate placeholder text with verified 3D-printed hardware specs. For a higher **225:1 double-cycloidal ratio** with **ESP32 SimpleFOC + BLE**, see **[`3D-Printed-Cycloidal-Drive-V2`](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2)**.

<p align="center">
  <img src="./assets/cycloidal_reducer_exploded_view.png" alt="70.115:1 Planetary-Cycloidal Reducer Exploded View" width="640"/>
</p>

---

## Specifications & Measured Benchmarks

| Parameter | Specification / Measurement | Notes |
|---|---|---|
| **Transmission** | Stage-1 Planetary + Stage-2 Dual Cycloidal | 180°-offset dual cycloidal disks minimize vibration |
| **Total Gear Ratio** | **70.115 : 1** | M1.5 11T sun gear, 3× 14T planet gears + cycloidal stage |
| **Fabrication** | Desktop FDM 3D Printing (PLA) | 50–60% shell infill, 70% cycloidal/planet, 80% sun gear |
| **Bearings** | `6809ZZ` ×2, `6701-2RS` ×5, `MR106-2RS` ×13 | Verified sizes listed in BOM below |
| **Closed-Loop Control** | Arduino Mega2560 + AS5600 (`0x36`) + Bidirectional ESC (`Pin 9`) | 3200 Hz median-filtered sampling, 1000 Hz PID |
| **Repeatability Dataset** | `n = 120` trials ([`experiments/repeatability/data.xlsx`](./experiments/repeatability/data.xlsx)) | Encoder angle delta mean `-1.19°`, std `0.53°` |
| **Lubrication** | NLGI #0 low-viscosity grease | Apply lightly to gear teeth & output pins |

---

<!-- AISCAD_SECTION_START -->
## ⚡ AISCAD High-Precision Parametric CAD (`.scadz`) & Multi-Body Simulation (v1.5.0 · AISCAD v0.3.0+)

> **Required CAD & Simulation Tool**: All parametric CAD assets and multi-body mechanism assemblies in this repository have been refactored to **v1.5.0 high-precision native `.scadz` packages** powered by **[AISCAD (v0.3.0+)](https://github.com/zhangdong-cheku/AISCAD)**. Quantitatively verified at **Modeling Fidelity `99.0%` & Simulation Maturity `97.7%` (Overall `98.3%` ≥ 90%)**.

<p align="center">
  <img src="./aiscad/cycloidal_drive_v1_aiscad_sim.gif" alt="3D-Printed-Cycloidal-Drive-V1 AISCAD v0.3.0 High-Precision Physics Simulation GIF" width="700"/>
</p>

| Evaluation Metric | v1.5.0 (AISCAD v0.3.0) Verified Score | Architecture & Physics Details |
|---|---|---|
| **Modeling Fidelity** | **`99.0%`** (`22` parts / `16,232` triangles) | 22-part metrology bench assembly (11-pin housing, **v0.3.0 `0.5°` 720-point high-density analytical epitrochoid disk**, eccentric shaft, 6×MR106 pins & `8.0×6.16×2.0mm` spacers, 5010 BLDC bell, AS5600 pod, R=50mm dial gauge) + **MuJoCo 4.1.0 real lobe-to-pin contact meshing** |
| **Simulation Maturity** | **`97.7%`** (`MuJoCo 4.1.0`, `17/23` active nodes) | Overall Maturity **`98.3%`** (zero solver stall, 28-frame live-recorded HQ GIF `428.1 KB`) |

| `.scadz` Archive | Type | How to Open & Simulate |
|---|---|---|
| **[`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz)** | **⚡ v1.5.0 High-Fidelity Multi-Body Simulation Assembly** (`AISCAD v0.3.0+`) | Open in **[AISCAD v0.3.0+](https://github.com/zhangdong-cheku/AISCAD)** and click **"▶ Start Physics Simulation"** to reproduce the live dynamics above (see [`aiscad/README.md`](./aiscad/README.md)) |
| [`aiscad/bearing_spacer_mr106.scadz`](./aiscad/bearing_spacer_mr106.scadz) | Parametric Part/Kit `.scadz` (with `preview.stl`) | Open in AISCAD Customizer & export printable STL |
| [`aiscad/cycloidal_disk_tuner_v1.scadz`](./aiscad/cycloidal_disk_tuner_v1.scadz) | Parametric Part/Kit `.scadz` (with `preview.stl`) | Open in AISCAD Customizer & export printable STL |
| [`cad/parametric/bearing_spacer_mr106.scadz`](./cad/parametric/bearing_spacer_mr106.scadz) | Parametric Part/Kit `.scadz` (with `preview.stl`) | Open in AISCAD Customizer & export printable STL |
| [`cad/parametric/cycloidal_disk_tuner_v1.scadz`](./cad/parametric/cycloidal_disk_tuner_v1.scadz) | Parametric Part/Kit `.scadz` (with `preview.stl`) | Open in AISCAD Customizer & export printable STL |

---
<!-- AISCAD_SECTION_END -->

## Repository Structure

```text
3D-Printed-Cycloidal-Drive-V1/
├── cad/                               # 14 valid SolidWorks (.SLDPRT) parts & motor bracket (.STEP)
│   └── README.md                      # Parts inventory, missing spacer note & slicing tips
├── firmware/
│   └── position_lock/
│       ├── 2025_9_22_position_lock.ino  # Mega2560 + AS5600 + Bidirectional ESC PID firmware
│       └── readme.txt                 # Firmware design & serial command reference
├── experiments/
│   └── repeatability/                 # 120-trial repeatability dataset, Python scripts & charts
│       ├── data.xlsx
│       ├── requirements.txt
│       └── *.py / *.png
├── docs/
│   ├── ASSEMBLY.md                    # Markdown step-by-step assembly manual
│   ├── 装配详解.docx                  # Original illustrated Word assembly guide
│   ├── Bom表.xlsx                     # Original Excel BOM with sourcing links
│   └── 打印说明.txt                   # Original 3D-printing & lubrication notes
├── assets/                            # Exploded view, demo video, part renders & QR code
├── CHANGELOG.md
├── CONTRIBUTING.md
└── LICENSE                            # CC-BY-SA-4.0 License
```

---

## Verified Bill of Materials (BOM)

| Category | Part | Verified Dimension / Spec | Qty | Notes |
|---|---|---|---:|---|
| Bearings | `MR106-2RS` | 6 × 10 × 3 mm (sealed) | 13 | 12 output pin rollers + 1 output center |
| Bearings | `6701-2RS` | 12 × 18 × 4 mm (sealed) | 5 | 2 cycloidal disks + 3 planet gears |
| Bearings | `6809ZZ` | 45 × 58 × 7 mm | 2 | Main output housing support |
| Screws | M3 Socket Head | M3×55 (×4), M3×25 (×6), M3×16 (×8), M3×8 (×4) | 22 | Buy spare packs |
| Inserts | Heat-Set Brass Nuts | M3 × 4 × 5 mm | 22 | Installed with soldering iron |
| Standoffs | Hex Brass Standoffs | M4 × 12 mm | Set | Planetary carrier alignment |
| Control *(optional)* | Closed-Loop Kit | Arduino Mega2560 + BLDC + Bidirectional ESC + AS5600 | 1 set | Closed-loop position control |

---

## Closed-Loop Firmware & Repeatability Experiments

- **CAD & Assembly**: See [`cad/README.md`](./cad/README.md) and [`docs/ASSEMBLY.md`](./docs/ASSEMBLY.md). Export `.SLDPRT` as `.STEP` before slicing to minimize facet stepping.
- **Firmware**: Flash [`firmware/position_lock/2025_9_22_position_lock.ino`](./firmware/position_lock/2025_9_22_position_lock.ino) to an Arduino Mega2560 with AS5600 on I2C (`0x36`) and bidirectional ESC on `Pin 9`.
- **Reproduce Charts**:
  ```bash
  cd experiments/repeatability
  pip install -r requirements.txt
  python BoxPlot_Enhanced.py
  ```

<p align="center">
  <img src="./experiments/repeatability/箱线图_散点图.png" alt="Repeatability Error Boxplot and Scatter Analysis" width="680"/>
</p>

---

## Complete Engineering Suite & Turnkey Solution

This repository ships with **optimized firmware/code, AISCAD-compatible parametric CAD, bilingual system specs, a turnkey reproduction guide, machine-readable BOM, and automated `pytest` tests**:

| Deliverable | Path | Highlights |
|---|---|---|
| **English System Spec** | [`docs/SYSTEM_SPEC_EN.md`](./docs/SYSTEM_SPEC_EN.md) | Architecture, mechanical/electrical budgets, protocol & troubleshooting |
| **中文系统技术说明** | [`docs/SYSTEM_SPEC_ZH.md`](./docs/SYSTEM_SPEC_ZH.md) | Full Chinese technical specification |
| **Turnkey Full Solution** | [`docs/FULL_SOLUTION_EN.md`](./docs/FULL_SOLUTION_EN.md) / [中文](./docs/FULL_SOLUTION_ZH.md) | Sourcing, slicing profile, assembly, staged power-up & acceptance checks |
| **Design & Code Optimization** | [`docs/DESIGN_OPTIMIZATION.md`](./docs/DESIGN_OPTIMIZATION.md) | Tolerances, DFM, power/EMI design & firmware/SDK upgrades |
| **Parametric CAD (`.scad`)** | [`cad/parametric/bearing_spacer_mr106.scad`](./cad/parametric/bearing_spacer_mr106.scad) | Opens directly in [AISCAD](https://github.com/zhangdong-cheku/AISCAD) for tuning & simulation |
| **Machine-Readable BOM** | [`bom/BOM.csv`](./bom/BOM.csv) | Clean UTF-8 CSV ready for spreadsheets & sourcing |
| **Python SDK & Unit Tests** | [`experiments/repeatability/analyze_repeatability.py`](./experiments/repeatability/analyze_repeatability.py) · [`tests/test_repeatability.py`](./tests/test_repeatability.py) | Run `pytest -v tests/test_repeatability.py` |

---

## MOOC2.AI Open-Source Robotics Ecosystem

| Category | Repository | Description |
|---|---|---|
| CAD & Simulation | [AISCAD](https://github.com/zhangdong-cheku/AISCAD) | Parametric 3D CAD, `.scadz` multi-part disassembly, MuJoCo/Rapier physics, voxel FEM & offline AI studio |
| Arms & Actuators | **[3D-Printed-Cycloidal-Drive-V1](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V1)** | **This repo**: 70.115:1 planetary-cycloidal 3D-printed reducer with repeatability data |
| Arms & Actuators | [3D-Printed-Cycloidal-Drive-V2](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2) | 225:1 double-cycloidal actuator with SimpleFOC & Python BLE host |
| Arms & Actuators | [6-DOF_Articulated_Robot_ArmV1](https://github.com/zhangdong-cheku/6-DOF_Articulated_Robot_ArmV1) | 6-DOF articulated robotic arm built on these cycloidal joints |
| Arms & Actuators | [MOOC2_ROBOT](https://github.com/zhangdong-cheku/MOOC2_ROBOT) | MOOC2-ROBOT desktop embodied robotic arm |
| End-Effectors | [Multi-Finger-Dexterous-Manipulator](https://github.com/zhangdong-cheku/Multi-Finger-Dexterous-Manipulator) | 10-servo 5-finger dexterous hand |
| End-Effectors | [Rotary_Gripper_EE](https://github.com/zhangdong-cheku/Rotary_Gripper_EE) | Rotary wrist gripper end-effector |
| Perception & Teleop | [Embodied_Perception_Head](https://github.com/zhangdong-cheku/Embodied_Perception_Head) | Bionic animatronic head |
| Perception & Teleop | [Embodied_Learning_Operator](https://github.com/zhangdong-cheku/Embodied_Learning_Operator) | 4-channel AS5600 teleoperation leader arm |
| Perception & Teleop | [Hand-Vision-Perception-System](https://github.com/zhangdong-cheku/Hand-Vision-Perception-System) | Visual hand pose perception system |
| Perception & Teleop | [Robotic-Arm-Teleoperation-System](https://github.com/zhangdong-cheku/Robotic-Arm-Teleoperation-System) | Remote robotic arm teleoperation architecture |
| Mobile Platforms | [VLS-AGV](https://github.com/zhangdong-cheku/VLS-AGV) | Vertical Linear Stage AGV |
| Mobile Platforms | [Dual-Arm_Wheeled_Robot](https://github.com/zhangdong-cheku/Dual-Arm_Wheeled_Robot) | Dual-arm wheeled humanoid robot roadmap |

---

## Acknowledgments & Community

Thanks to **Guowen Yue (岳国文)** and **Yuxin Tian (田宇鑫)** for design iteration and repeatability benchmarking, **Prof. Dong Zhang (张冬)** for project guidance, and all team members.

<p align="center">
  <img src="./assets/QQ群.png" alt="Community QQ Group QR Code" width="320"/>
</p>

## License

Licensed under **[Creative Commons Attribution-ShareAlike 4.0 International (CC-BY-SA-4.0)](./LICENSE)**.
