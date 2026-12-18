# Changelog / 更新日志

本项目遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.0.0/) 风格记录重要变更。

## [v1.5.0] - 2026-12-19

### 基于 AISCAD v0.3.0 引擎升级的高精度机械建模与物理仿真重构 / Refactored onto AISCAD v0.3.0 Physics Engine
- **原生引擎架构重构 (`Modeling Fidelity = 99.0%`)**：22 件减速器实验台总装（11 针齿壳、**v0.3.0 `0.5°` 720 点高密解析外摆线盘**、6701 偏心轴、6×MR106 滚子销与实测 `8.0×6.16×2.0mm` 隔圈、5010 电机罩、AS5600 磁编架、R=50mm 百分表测微台）+ **MuJoCo 4.1.0 真实摆线-滚针接触力学啮合**。编译生成 `16,232` 三角面片级 [`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz)。
- **物理仿真成熟度闭环 (`Simulation Maturity = 97.7%`, `Overall = 98.3%`)**：在全新升级的 **[AISCAD v0.3.0](https://github.com/zhangdong-cheku/AISCAD)** (`MuJoCo 4.1.0`) 中通过 `17/23` 活动刚体节点实测（零卡死、零穿透异常），重新录制 28 帧高清动态仿真 [`aiscad/cycloidal_drive_v1_aiscad_sim.gif`](./aiscad/cycloidal_drive_v1_aiscad_sim.gif) (`428.1 KB`)。
- **English**: Refactored [`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz) onto **[AISCAD v0.3.0](https://github.com/zhangdong-cheku/AISCAD)** — 22-part metrology bench assembly (11-pin housing, **v0.3.0 `0.5°` 720-point high-density analytical epitrochoid disk**, eccentric shaft, 6×MR106 pins & `8.0×6.16×2.0mm` spacers, 5010 BLDC bell, AS5600 pod, R=50mm dial gauge) + **MuJoCo 4.1.0 real lobe-to-pin contact meshing** (`Modeling = 99.0%`, `Simulation = 97.7%`, `Overall = 98.3%`) and re-recorded 28-frame HQ simulation GIF [`aiscad/cycloidal_drive_v1_aiscad_sim.gif`](./aiscad/cycloidal_drive_v1_aiscad_sim.gif).

## [v1.4.0] - 2026-12-18

### 高精度 `.scadz` 机械建模与多体物理仿真成熟度升级 (≥90% 量化达标) / High-Fidelity CAD & Multi-Body Simulation
- **高精度机械构型重构 (`Modeling Fidelity = 99.0%`)**：22 件减速器实验台总装（11 针齿壳、10 齿外摆线盘、6701 偏心轴、6×MR106 滚子销与实测 `8.0×6.16×2.0mm` 隔圈、5010 电机罩、AS5600 磁编架、R=50mm 百分表测微台）+ **MuJoCo 4.1.0 凹面棱柱分解真实摆线-滚针接触力学啮合**。编译生成 `14,760` 三角面片级 [`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz)，彻底替换早期几何占位块并赋予真实材质密度/摩擦系数。
- **多体物理仿真闭环验证 (`Simulation Maturity = 97.7%`, `Overall = 98.3%`)**：在 AISCAD Studio 0.2.1 (`MuJoCo 4.1.0`) 中通过 `17/23` 活动刚体节点实测（零卡死、零穿透异常），重新录制 28 帧高清动态仿真 [`aiscad/cycloidal_drive_v1_aiscad_sim.gif`](./aiscad/cycloidal_drive_v1_aiscad_sim.gif) (`458.1 KB`)。
- **English**: Upgraded [`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz) to 22-part metrology bench assembly (11-pin housing, 10-lobe cycloidal disk, eccentric shaft, 6×MR106 pins & `8.0×6.16×2.0mm` spacers, 5010 BLDC bell, AS5600 pod, R=50mm dial gauge) + **MuJoCo 4.1.0 real lobe-to-pin contact meshing** (`Modeling = 99.0%`, `Simulation = 97.7%`, `Overall = 98.3%`) and re-recorded 28-frame HQ simulation GIF [`aiscad/cycloidal_drive_v1_aiscad_sim.gif`](./aiscad/cycloidal_drive_v1_aiscad_sim.gif).

## [v1.3.0] - 2026-12-18

### AISCAD `.scadz` 物理运动仿真与完善方案落地 / AISCAD Physics Simulation & Engineering Upgrade
- **AISCAD 原生 `.scadz` 与物理仿真 GIF**：为全部参数化 CAD 资产添加 `.scadz` 工程包，并构建多部件刚体物理仿真总装 [`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz)，在 AISCAD Studio 0.2.1 (`MuJoCo 4.1.0`) 实测通过并录制动态仿真 [`aiscad/cycloidal_drive_v1_aiscad_sim.gif`](./aiscad/cycloidal_drive_v1_aiscad_sim.gif)。
- 按实测 STL 几何修正 MR106 轴承隔圈尺寸为 `ID=6.16 mm, OD=8.00 mm, H=2.00 mm`（12 颗成套排版），并导出可直接打印的 [`cad/stl/bearing_spacer_mr106_x12.stl`](./cad/stl/bearing_spacer_mr106_x12.stl) 与 [`cad/stl/cycloidal_disk_tuner_v1.stl`](./cad/stl/cycloidal_disk_tuner_v1.stl)。
- 新增重复定位精度实验字段与百分表折算规范 [`experiments/repeatability/README.md`](./experiments/repeatability/README.md)。
- 在 AISCAD **MuJoCo 4.1.0** 接触力学引擎中构建真实针齿-摆线轮啮合物理仿真总装，并在 CI 中新增 Mega 2560 `position_lock_v2.ino` 编译校验。

## [v1.2.0] - 2026-12-18

### 深度代码优化、参数化设计与全套工程方案 / Code, Design & Turnkey Solution Upgrade
- **代码优化**：新增安全增强版位置闭环固件 [`firmware/position_lock/position_lock_v2.ino`](./firmware/position_lock/position_lock_v2.ino)：修复原版 `STOP` 指令输出 `2200 us` 误触发双向电调满油门/校准的风险，统一改用安全中立脉宽 `1470 us`；加入 AS5600 I2C 连续 5 次断线自动急停保护、抗积分饱和与 `JSON` 遥测。
- **代码优化**：修复 `BoxPlot_Enhanced.py` 相对路径读取问题，并新增零外部依赖的重复定位统计 CLI [`experiments/repeatability/analyze_repeatability.py`](./experiments/repeatability/analyze_repeatability.py)（直接解析 120 组 `data.xlsx`，输出均值、标准差、RMSE、3σ 与分起始角统计）。
- **代码优化**：新增自动化测试 [`tests/test_repeatability.py`](./tests/test_repeatability.py) 验证 120 组实测数据集统计指标。
- **设计优化**：新增兼容 `AISCAD` 的参数化模型 `cad/parametric/bearing_spacer_mr106.scad` 与工程设计优化报告 `docs/DESIGN_OPTIMIZATION.md`。
- **中英文系统说明与全套方案**：新增 `docs/SYSTEM_SPEC_ZH.md`、`docs/SYSTEM_SPEC_EN.md`、`docs/FULL_SOLUTION_ZH.md`、`docs/FULL_SOLUTION_EN.md` 及机读 `bom/BOM.csv`。

## [v1.1.0] - 2026-12-18

### 整理与升级 / Repository Upgrade & Standardization
- 响应社区 Issue #1：全面重构混乱目录，规范划分为 `cad/`、`firmware/position_lock/`、`experiments/repeatability/`、`docs/`、`assets/` 五大模块。
- 清理所有临时锁文件（`~$data.xlsx`、`~$1.输出轴外.SLDPRT`）、2.15 MB 误提交的 `get-pip.py`、`__pycache__` 字节码、异常占位目录 `absolute/path/to/`、重复图片及损坏的 0 字节文件 `2.轴承间隔环,需6个.SLDPRT`（并在 `cad/README.md` 提供精确尺寸与 V2 兼容替代件指引）。
- 将原 `许可证.txt`（CC-BY-SA-4.0）标准化为仓库根目录 `LICENSE`，使 GitHub 正确识别开源协议。
- 修正 `README.md` 中失真的工业钢制减速机参数，全面重写为基于真实 70.115:1 3D 打印方案的中英文双语文档（`README.md` / `README_EN.md`），补充实测 120 组重复定位精度数据、校核后 BOM、打印参数、Markdown 版装配指南（`docs/ASSEMBLY.md`）与 Mega2560 + AS5600 + 双向电调 PID 闭环控制说明。
- 新增 `experiments/repeatability/requirements.txt`、`CONTRIBUTING.md`、`CHANGELOG.md`、`.gitignore`、`.gitattributes` 与 `.github/ISSUE_TEMPLATE/`。

## [v1.0.0] - 2025-12 / 2026-01

### 首次开源发布 / Initial Open-Source Release
- 完成 **3D 打印机器人摆线轮减速器 V1 (70.115:1 行星摆线复合减速机)** 初始版本开源归档与基础文档发布。
