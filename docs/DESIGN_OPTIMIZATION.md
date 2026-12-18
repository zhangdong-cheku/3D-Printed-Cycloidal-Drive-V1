# 设计优化与代码升级报告 / Design & Code Optimization Guide

> 适用项目：**3D 打印机器人摆线轮减速器 V1（70.115:1） (`3D-Printed-Cycloidal-Drive-V1`)** · 开源协议：`CC-BY-SA-4.0` · 参数化 CAD 兼容 **[AISCAD](https://github.com/zhangdong-cheku/AISCAD)**

---

## 一、参数化 CAD 设计优化（AISCAD / OpenSCAD 原生兼容）

- **新增参数化模型**：[`../cad/parametric/bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad)
- **解决的工程痛点**：补全 Issue #1 缺失的 0 字节 `2.轴承间隔环` 参数化模型（一套 6 件）+ 摆线齿隙调节器 [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad)
- **English Summary**: Parametric replacement for missing 0-byte `2.轴承间隔环` (set of 6) + epitrochoid FDM clearance tuner [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad)

> [!TIP]
> 直接在 **[AISCAD](https://github.com/zhangdong-cheku/AISCAD)** 中打开 `.scad` 文件，即可实时拖动右侧参数滑块调节公差与尺寸、执行多零件 `.scadz` 拆解与体素 FEM 校核，并一键导出 `.STL` / `.STEP` / `.3MF` 用于 3D 打印。

---

## 二、机械结构、3D 打印 DFM 与电控设计优化（中文）

1. **补齐 Issue #1 缺失零件**：提供参数化 [`bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad) 一键生成 6 件倒角轴承间隔环（`ID=6.2 mm`, `OD=8.6 mm`, `H=4.2 mm`），避免象脚粘连外圈。
2. **摆线齿隙精准微调**：通过 [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad) 中的 `print_clearance`（默认 `0.16 mm`，步进 `0.02 mm`）适配不同拓竹/FDM 机器的收缩率，在零卡滞与低背隙间取得最优平衡。
3. **太阳轮与行星级强化**：太阳轮与电机轴为过盈配合，建议 **80% 填充 + 5 层壁** 并沿水平面打印；若连续高负载运行建议改用 **PETG-CF / 尼龙 PA-CF** 替代 PLA 防止电机温升软化。
4. **从 V1 升级至 V2**：如需更高减速比（`225:1`）和 ESP32 FOC 电流环控制，建议直接采用双摆线 V2 仓库 [`3D-Printed-Cycloidal-Drive-V2`](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2)。

### 推荐 3D 打印与加工工艺参数
- `拓竹 PLA / PETG-CF | STEP 高精度导入切片 | 层高 0.16 mm | 壳体 50%~60% / 摆线与行星轮 70% / 太阳轮 80% | 虎头 0# 润滑脂`

---

## 三、Mechanical, DFM & Electrical Optimizations (English)

1. **Missing Spacer Restored (Issue #1)**: Print 6 chamfered spacers directly from [`bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad) (`ID=6.2 mm`, `OD=8.6 mm`, `H=4.2 mm`).
2. **FDM Backlash Compensation**: Sweep `print_clearance` (`0.12–0.22 mm`) in [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad) to match your printer's extrusion profile.
3. **Sun Gear Thermal Resistance**: Print the press-fit sun gear at **80% infill / 5 perimeters**; switch to **PETG-CF or PA-CF** if motor shaft temperature exceeds 50 °C.
4. **Upgrade Path**: For 225:1 ratio and FOC torque/current control, migrate to [`3D-Printed-Cycloidal-Drive-V2`](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2).

---

## 四、代码架构与安全优化摘要 / Code Optimization Summary

### 中文
- 新增安全增强版位置闭环固件 [`firmware/position_lock/position_lock_v2.ino`](../firmware/position_lock/position_lock_v2.ino)：修复原版 `STOP` 指令输出 `2200 us` 误触发双向电调满油门/校准的风险，统一改用安全中立脉宽 `1470 us`；加入 AS5600 I2C 连续 5 次断线自动急停保护、抗积分饱和与 `JSON` 遥测。
- 修复 `BoxPlot_Enhanced.py` 相对路径读取问题，并新增零外部依赖的重复定位统计 CLI [`experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py)（直接解析 120 组 `data.xlsx`，输出均值、标准差、RMSE、3σ 与分起始角统计）。
- 新增自动化测试 [`tests/test_repeatability.py`](../tests/test_repeatability.py) 验证 120 组实测数据集统计指标。

### English
- Added safety-hardened firmware [`firmware/position_lock/position_lock_v2.ino`](../firmware/position_lock/position_lock_v2.ino): replaced risky `2200 us` `STOP` pulse with safe `1470 us` neutral, added 5-miss AS5600 I2C disconnect failsafe, PID anti-windup, and JSON status telemetry.
- Fixed relative path resolution in `BoxPlot_Enhanced.py` and added stdlib-only analytics CLI [`experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py) reporting mean, stdev, RMSE, and 3-sigma across all 120 trials.
- Added `pytest` verification in [`tests/test_repeatability.py`](../tests/test_repeatability.py).

### 本地自动化测试命令 / Verification Command
```bash
pytest -v tests/test_repeatability.py
```
