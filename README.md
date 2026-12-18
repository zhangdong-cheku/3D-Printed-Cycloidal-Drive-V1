<div align="center">

# 3D-Printed Cycloidal Drive V1

**70.115:1 3D 打印机器人行星摆线复合减速器（伯克利关节复刻优化 V1）**  
一级行星 + 二级双摆线复合传动 · PLA 3D 打印 · Arduino Mega2560 + AS5600 + 双向电调 PID 闭环 · 120 组实测重复定位精度数据

[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC%20BY--SA%204.0-f59f00.svg)](./LICENSE)
[![Ratio](https://img.shields.io/badge/Gear%20Ratio-70.115%3A1-2563eb.svg)](#核心参数与实测数据)
[![Firmware](https://img.shields.io/badge/Control-Mega2560%20%2B%20AS5600%20PID-0f766e.svg)](#闭环控制固件与精度实测)
[![Upgrade](https://img.shields.io/badge/Next%20Gen-Cycloidal%20Drive%20V2%20(225%3A1)-7c3aed.svg)](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2)

**简体中文** | [English](./README_EN.md)

</div>

---

<p align="center">
  <a href="https://www.bilibili.com/video/BV1g6nszREnb">
    <img src="./assets/video_cover.jpg" alt="点击观看 Bilibili 演示视频" width="640"/>
  </a>
  <br/>
  <sub>点击上方封面观看 Bilibili 完整演示视频（仓库内亦附有本地视频 <a href="./assets/行星摆线减速机视频.mp4">行星摆线减速机视频.mp4</a>）</sub>
</p>

## 项目简介

**3D-Printed-Cycloidal-Drive-V1** 是基于伯克利开源机器人关节思路进行深度复刻与结构优化的 **3D 打印低成本机器人关节减速机 V1**（由 **墨刻具身工场 · 张工的车库 · [MOOC2.AI](https://mooc2.ai)** 按 **[CC-BY-SA-4.0](./LICENSE)** 协议开源）。

该方案采用 **“一级行星齿轮 + 二级双片 180° 错相摆线针轮”** 的复合减速结构，总减速比达 **70.115:1**，全部结构件均可通过桌面级 FDM 3D 打印机（如拓竹系列 + PLA）低成本制造；同时配套开源 **Arduino Mega2560 + AS5600 磁编码器 + 双向电调位置闭环控制代码** 以及 **120 组百分表与编码器重复定位精度实验数据与 Python 统计分析脚本**。

> [!TIP]
> 本仓库在 **v1.1.0** 中已全面响应社区 **Issue #1**：彻底重整了原混乱目录、清理临时锁文件与重复文件、将许可证标准化为 `LICENSE`（CC-BY-SA-4.0）、移除了损坏的 0 字节间隔环文件并在 [`cad/README.md`](./cad/README.md) 给出精确替代方案。如需更高减速比（**225:1 双摆线**）与 **ESP32 SimpleFOC + BLE** 方案，欢迎同时查看升级版 **[`3D-Printed-Cycloidal-Drive-V2`](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2)**。

<p align="center">
  <img src="./assets/cycloidal_reducer_exploded_view.png" alt="70.115:1 行星摆线复合减速机爆炸视图" width="640"/>
</p>

---

## 核心参数与实测数据

| 项目 | 实测 / 设计规格 | 说明 |
|---|---|---|
| **传动构型** | 一级行星齿轮 + 二级双片摆线针轮 | 双摆线片错相 180° 平衡惯性力与径向载荷 |
| **总减速比** | **70.115 : 1** | 一级太阳轮（模数 1.5, 11 齿）+ 3× 行星轮（14 齿）+ 二级摆线 |
| **制造工艺** | 桌面级 FDM 3D 打印（推荐拓竹 + PLA） | 壳体 50%~60% 填充，摆线轮/行星轮 70%，太阳轮 80% |
| **主支撑轴承** | `6809ZZ` ×2、`6701-2RS` ×5、`MR106-2RS` ×13 | 完整规格见下方校核 BOM |
| **闭环控制方案** | Arduino Mega2560 + AS5600（I2C `0x36`）+ 双向 ESC（Pin 9） | 3200 Hz 角度采样（中值滤波）+ 1000 Hz PID 控制 |
| **重复定位实测** | `n = 120` 组数据（见 [`experiments/repeatability/data.xlsx`](./experiments/repeatability/data.xlsx)） | 编码器最终角偏差均值 `-1.19°`，标准差 `0.53°` |
| **推荐润滑** | 虎头 0 号润滑脂（或低黏度塑料兼容润滑脂） | 装配时均匀涂抹于齿面与销轴 |

---

<!-- AISCAD_SECTION_START -->
## ⚡ AISCAD 参数化 CAD (`.scadz`) 与物理运动仿真 (v1.3.0)

> **专用打开与物理仿真软件**：本仓库所有参数化 CAD 资产及整机多体运动机构均已提供原生 **`.scadz`** 工程包，需使用 **[AISCAD (v0.2.1+)](https://github.com/zhangdong-cheku/AISCAD)** 打开、调参拆解并运行刚体物理仿真（已通过 Manifold 几何编译与 `MuJoCo 4.1.0` `20` 刚体节点动态仿真测试）。

<p align="center">
  <img src="./aiscad/cycloidal_drive_v1_aiscad_sim.gif" alt="3D-Printed-Cycloidal-Drive-V1 AISCAD 物理运动仿真动画" width="680"/>
</p>

| `.scadz` 资产路径 | 类型 | 打开与测试说明 |
|---|---|---|
| **[`aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz`](./aiscad/Cycloidal_Drive_V1_AISCAD_Sim.scadz)** | **⚡ 多部件物理运动仿真总装包** (`assembly` + `sim.rigid`) | 用 **[AISCAD](https://github.com/zhangdong-cheku/AISCAD)** 打开后点击右侧 **「▶ 启动物理仿真」** 即可复现上方 GIF 运动（详细说明见 [`aiscad/README.md`](./aiscad/README.md)） |
| [`aiscad/bearing_spacer_mr106.scadz`](./aiscad/bearing_spacer_mr106.scadz) | 参数化零件/套件 `.scadz`（内置 `preview.stl`） | AISCAD 打开调参并一键导出 STL 3D 打印 |
| [`aiscad/cycloidal_disk_tuner_v1.scadz`](./aiscad/cycloidal_disk_tuner_v1.scadz) | 参数化零件/套件 `.scadz`（内置 `preview.stl`） | AISCAD 打开调参并一键导出 STL 3D 打印 |
| [`cad/parametric/bearing_spacer_mr106.scadz`](./cad/parametric/bearing_spacer_mr106.scadz) | 参数化零件/套件 `.scadz`（内置 `preview.stl`） | AISCAD 打开调参并一键导出 STL 3D 打印 |
| [`cad/parametric/cycloidal_disk_tuner_v1.scadz`](./cad/parametric/cycloidal_disk_tuner_v1.scadz) | 参数化零件/套件 `.scadz`（内置 `preview.stl`） | AISCAD 打开调参并一键导出 STL 3D 打印 |

### v1.3.0 工程升级要点
- 按实测 STL 几何修正 MR106 轴承隔圈尺寸为 `ID=6.16 mm, OD=8.00 mm, H=2.00 mm`（12 颗成套排版），并导出可直接打印的 [`cad/stl/bearing_spacer_mr106_x12.stl`](./cad/stl/bearing_spacer_mr106_x12.stl) 与 [`cad/stl/cycloidal_disk_tuner_v1.stl`](./cad/stl/cycloidal_disk_tuner_v1.stl)。
- 新增重复定位精度实验字段与百分表折算规范 [`experiments/repeatability/README.md`](./experiments/repeatability/README.md)。
- 在 AISCAD **MuJoCo 4.1.0** 接触力学引擎中构建真实针齿-摆线轮啮合物理仿真总装，并在 CI 中新增 Mega 2560 `position_lock_v2.ino` 编译校验。

---
<!-- AISCAD_SECTION_END -->

## 目录结构

```text
3D-Printed-Cycloidal-Drive-V1/
├── cad/                               # 全套有效 SolidWorks 零件 (.SLDPRT) 与 .STEP 支架
│   └── README.md                      # 零件清单、缺失 0B 隔圈说明与切片建议
├── firmware/
│   └── position_lock/
│       ├── 2025_9_22_position_lock.ino  # Mega2560 + AS5600 + 双向电调位置闭环固件
│       └── readme.txt                 # 固件架构与串口命令说明
├── experiments/
│   └── repeatability/                 # 120 组重复定位精度实验数据、Python 绘图脚本与结果图
│       ├── data.xlsx                  # 实测原始数据表
│       ├── requirements.txt           # Python 绘图依赖清单
│       ├── BoxPlot_Enhanced.py / box plot.py / Histogram.py / Line Chart.py / Regression Plot.py / Scatter Plot.py
│       └── *.png                      # 折线图、直方图、箱线图、散点图与线性回归分析图
├── docs/
│   ├── ASSEMBLY.md                    # Markdown 版分步装配手册（整理自装配详解.docx）
│   ├── 装配详解.docx                  # 带实物步骤图的原版 Word 装配文档
│   ├── Bom表.xlsx                     # 原版含采购参考链接的物料表
│   └── 打印说明.txt                   # 原版 3D 打印与润滑建议
├── assets/                            # 爆炸图、演示视频、各零件渲染图与社群二维码
├── CHANGELOG.md
├── CONTRIBUTING.md
└── LICENSE                            # CC-BY-SA-4.0 开源许可证
```

---

## 硬件物料清单（校核 BOM）

> 原始采购链接表位于 [`docs/Bom表.xlsx`](./docs/Bom表.xlsx)。下表已根据装配手册对轴承型号笔误进行了精确标注：

| 类别 | 名称 | 实际尺寸 / 规格 | 数量 | 备注 |
|---|---|---|---:|---|
| 轴承 | `MR106-2RS` | 内径 6 × 外径 10 × 厚 3 mm（双面密封） | 13 | 输出销轴 ×12 + 输出轴中心 ×1 |
| 轴承 | `6701-2RS` | 内径 12 × 外径 18 × 厚 4 mm（双面密封） | 5 | 摆线轮 ×2 + 行星轮 ×3（原 Excel 误写型号名，尺寸为 12×18） |
| 轴承 | `6809ZZ` | 内径 45 × 外径 58 × 厚 7 mm | 2 | 针齿外壳主输出端支撑 |
| 螺钉 | 内六角圆柱头螺钉 | `M3×55 mm` / `M3×25 mm` / `M3×16 mm` / `M3×8 mm` | 4 / 6 / 8 / 4 | 建议按包装多备 |
| 嵌件 | 热熔铜螺母 | `M3×4×5 mm` | 22 | 电烙铁压入输出轴、针齿壳与齿圈 |
| 隔离柱 | 六角铜隔离柱 | `M4×12 mm` | 若干 | 行星架连接定位 |
| 电控 *(可选)* | 闭环控制套件 | Arduino Mega2560 + 无刷电机 + 双向电调 + AS5600 磁编码器 | 1 套 | 用于位置闭环与精度测试 |

---

## 闭环控制固件与精度实测

### 1. 装配与 3D 打印
- 详细 14 件零件说明及原 0 字节轴承隔圈替代方案请参阅 **[`cad/README.md`](./cad/README.md)**。
- 分步装配流程与热熔螺母位置请参阅 **[`docs/ASSEMBLY.md`](./docs/ASSEMBLY.md)**（带图原版见 [`docs/装配详解.docx`](./docs/装配详解.docx)）。

### 2. Mega2560 + AS5600 + 双向电调位置闭环
- 固件位置：[`firmware/position_lock/2025_9_22_position_lock.ino`](./firmware/position_lock/2025_9_22_position_lock.ino)
- 关键硬件接口：AS5600 接 I2C（地址 `0x36`），双向电调信号线接 **`Pin 9`**（中立脉宽 `1470 us`，正转 `1510~1540 us`，反转 `1430~1400 us`），支持串口实时设定目标角度、在线调节 PID 参数与停机保护。

### 3. 重复定位精度数据分析
```bash
cd experiments/repeatability
pip install -r requirements.txt
python BoxPlot_Enhanced.py
```

<p align="center">
  <img src="./experiments/repeatability/箱线图_散点图.png" alt="重复定位误差箱线图与散点图分析" width="680"/>
</p>

---

## 完整项目全套方案与工程文档

本项目已配备 **代码优化、参数化设计优化（兼容 AISCAD）、中英文系统规格说明书、全套复刻方案与自动化单元测试**：

| 交付模块 | 路径 | 说明 |
|---|---|---|
| **中文系统技术说明** | [`docs/SYSTEM_SPEC_ZH.md`](./docs/SYSTEM_SPEC_ZH.md) | 总体架构、机械/电气供电规范、通信协议帧格式与故障排查 |
| **English System Spec** | [`docs/SYSTEM_SPEC_EN.md`](./docs/SYSTEM_SPEC_EN.md) | Full English architecture, power budget, protocol & safety spec |
| **完整项目全套方案** | [`docs/FULL_SOLUTION_ZH.md`](./docs/FULL_SOLUTION_ZH.md) / [English](./docs/FULL_SOLUTION_EN.md) | 采购预算、打印工艺、分步装配、分级上电与整机验收清单 |
| **设计与代码优化报告** | [`docs/DESIGN_OPTIMIZATION.md`](./docs/DESIGN_OPTIMIZATION.md) | 公差补偿、DFM、散热配电与固件/软件优化详解 |
| **参数化 CAD 模型** | [`cad/parametric/bearing_spacer_mr106.scad`](./cad/parametric/bearing_spacer_mr106.scad) | 可在 [AISCAD](https://github.com/zhangdong-cheku/AISCAD) 中直接调参仿真与导出 STL |
| **机读物料清单** | [`bom/BOM.csv`](./bom/BOM.csv) | UTF-8 BOM 格式，Excel 直接打开无乱码 |
| **Python SDK 与单测** | [`experiments/repeatability/analyze_repeatability.py`](./experiments/repeatability/analyze_repeatability.py) · [`tests/test_repeatability.py`](./tests/test_repeatability.py) | 运行 `pytest -v tests/test_repeatability.py` 一键验收 |

---

## MOOC2.AI · 墨刻具身工场开源生态

| 类别 | 开源仓库 | 简介 |
|---|---|---|
| 参数化 CAD & 仿真 | [AISCAD](https://github.com/zhangdong-cheku/AISCAD) | 开源参数化 3D CAD、`.scadz` 多零件拆装、MuJoCo/Rapier 物理仿真、FEM 与离线 AI 建模工作台 |
| 机械臂与关节 | **[3D-Printed-Cycloidal-Drive-V1](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V1)** | **本项目**：70.115:1 3D 打印行星摆线复合减速机（含闭环固件与 120 组实测数据） |
| 机械臂与关节 | [3D-Printed-Cycloidal-Drive-V2](https://github.com/zhangdong-cheku/3D-Printed-Cycloidal-Drive-V2) | 225:1 双摆线升级版关节执行器（含 SimpleFOC 与 BLE 多机上位机） |
| 机械臂与关节 | [6-DOF_Articulated_Robot_ArmV1](https://github.com/zhangdong-cheku/6-DOF_Articulated_Robot_ArmV1) | 基于本系列摆线关节构建的六自由度机械臂 |
| 机械臂与关节 | [MOOC2_ROBOT](https://github.com/zhangdong-cheku/MOOC2_ROBOT) | 木克兔桌面具身机械臂 |
| 末端执行器 | [Multi-Finger-Dexterous-Manipulator](https://github.com/zhangdong-cheku/Multi-Finger-Dexterous-Manipulator) | 10 舵机五指灵巧操作手 |
| 末端执行器 | [Rotary_Gripper_EE](https://github.com/zhangdong-cheku/Rotary_Gripper_EE) | 旋转手腕开合夹爪末端执行器 |
| 感知与遥操作 | [Embodied_Perception_Head](https://github.com/zhangdong-cheku/Embodied_Perception_Head) | 仿生多舵机具身感知头 |
| 感知与遥操作 | [Embodied_Learning_Operator](https://github.com/zhangdong-cheku/Embodied_Learning_Operator) | 4 路 AS5600 具身学习操控器 |
| 感知与遥操作 | [Hand-Vision-Perception-System](https://github.com/zhangdong-cheku/Hand-Vision-Perception-System) | 手部视觉姿态感知系统 |
| 感知与遥操作 | [Robotic-Arm-Teleoperation-System](https://github.com/zhangdong-cheku/Robotic-Arm-Teleoperation-System) | 机械臂远程遥操作系统 |
| 移动与整机平台 | [VLS-AGV](https://github.com/zhangdong-cheku/VLS-AGV) | 垂直滑台自主机器人小车 |
| 移动与整机平台 | [Dual-Arm_Wheeled_Robot](https://github.com/zhangdong-cheku/Dual-Arm_Wheeled_Robot) | 双臂轮式具身机器人整机路线图 |

---

## 致谢与社区

感谢项目组成员 **岳国文**、**田宇鑫** 在项目迭代、装配验证与实验数据处理中做出的贡献，感谢 **张冬老师** 在项目方案上的精准指导，也感谢项目组其他成员的通力协作。

<p align="center">
  <img src="./assets/QQ群.png" alt="开源社区交流 QQ 群二维码" width="320"/>
</p>

## 开源协议

本项目遵循 **[Creative Commons Attribution-ShareAlike 4.0 International (CC-BY-SA-4.0)](./LICENSE)** 开源许可证。
