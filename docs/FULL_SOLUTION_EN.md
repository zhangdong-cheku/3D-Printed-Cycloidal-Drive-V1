# 3D-Printed Cycloidal Drive V1 (70.115:1) — Complete End-to-End Turnkey Project Solution

[中文全套方案](./FULL_SOLUTION_ZH.md) | [English System Spec](./SYSTEM_SPEC_EN.md) | [Design Optimization Guide](./DESIGN_OPTIMIZATION.md) | [Machine-Readable BOM.csv](../bom/BOM.csv)

---

## Phase 1: BOM Sourcing & Budget

- **Estimated Hardware Budget**: 纯机械结构约 ¥115（含闭环电控约 ¥230）
- **Machine-Readable BOM**: [`../bom/BOM.csv`](../bom/BOM.csv)

| Category | Component | Specification | Qty | Ref Unit Price (CNY) | Notes |
|---|---|---|---:|---:|---|
| 轴承 | MR106-2RS | 6x10x3 mm 双面密封 | 13 | ¥1.44 | 输出销轴 x12 + 中心 x1 |
| 轴承 | 6701-2RS | 12x18x4 mm 双面密封 | 5 | ¥1.84 | 摆线轮 x2 + 行星轮 x3 |
| 轴承 | 6809ZZ | 45x58x7 mm | 2 | ¥3.11 | 主输出支撑 |
| 紧固件 | M3 内六角螺钉 | M3x55(4)/25(6)/16(8)/8(4) | 22 | ¥0.15 | 建议按盒采购 |
| 嵌件 | M3 热熔铜螺母 | M3x4x5 mm | 22 | ¥0.13 | 电烙铁预埋 |
| 标准件 | 六角铜隔离柱 | M4x12 mm | 4 | ¥0.33 | 行星架定位 |
| 电控 | Arduino Mega2560 + AS5600 + 双向电调 | I2C 0x36 / Pin 9 | 1套 | ¥110 | 位置闭环测试套件 |
| 润滑 | 虎头 0# 润滑脂 | 低黏度塑料兼容 | 1支 | ¥48 | 齿面与滚子涂抹 |

---

## Phase 2: 3D Printing, Fabrication & Parametric Tuning

1. Fabricate baseline mechanical parts from the repository's `.SLDPRT` / `.STEP` / `.STL` / `.3MF` files.
2. Open [`../cad/parametric/bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad) in **[AISCAD](https://github.com/zhangdong-cheku/AISCAD)** or OpenSCAD to customize clearances/dimensions for your printer and export `.STL`.
3. **Recommended Print Profile**: `拓竹 PLA / PETG-CF | STEP 高精度导入切片 | 层高 0.16 mm | 壳体 50%~60% / 摆线与行星轮 70% / 太阳轮 80% | 虎头 0# 润滑脂`

---

## Phase 3: Mechanical Assembly & Lubrication

1. Press-fit brass heat-set inserts vertically at `240–260 °C` and allow full cooling before assembly.
2. Center every servo to `90°` under power **before** fastening horns; lubricate all cycloidal/gear meshes with NLGI #0 grease prior to closing housings.
3. Hand-verify full smooth range of motion with zero binding before energizing motors.

---

## Phase 4: Electrical Wiring & Staged Power-Up

- **Electrical Architecture**: Arduino Mega2560 + AS5600 encoder (I2C `0x36`, 400 kHz) + bidirectional ESC (`Pin 9` PWM: `1470 us` neutral, `1510–1545 us` forward, `1430–1395 us` reverse) + BLDC motor + 12V PSU.
- **Safe Bring-Up Sequence**:
  1. Continuity-check main power rails for shorts with power off.
  2. Power MCU over USB alone; flash firmware and verify sensor/serial telemetry.
  3. Enable a current-limited DC bench supply on the actuator bus and test each axis at low speed.

---

## Phase 5: Firmware Flashing, SDK & Automated Tests

1. Flash firmware per the main [README_EN.md](../README_EN.md), substituting your local Wi-Fi SSID/password or joint IDs.
2. Run offline automated verification tests:
   ```bash
   python -m pytest -v tests/test_repeatability.py
   ```
3. Reference SDK module: [`../experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py)

---

## Phase 6: Commissioning & Acceptance Checklist

- [ ] 手盘输入轴顺滑无周期性卡点，反向空程背隙明显小于 2°。
- [ ] 使用 `position_lock_v2.ino` 上电安全进入中立位 `1470 us`，断开 AS5600 I2C 线时自动触发 `as5600_i2c_disconnect` 急停。
- [ ] 运行 `python experiments/repeatability/analyze_repeatability.py` 输出 120 组统计摘要，且 `pytest tests/test_repeatability.py` 通过。
