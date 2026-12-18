# 3D 打印机器人摆线轮减速器 V1（70.115:1） — 系统技术规格说明书（中文）

[English System Specification](./SYSTEM_SPEC_EN.md) | [完整项目全套方案](./FULL_SOLUTION_ZH.md) | [设计优化指南](./DESIGN_OPTIMIZATION.md) | [返回主页](../README.md)

---

## 1. 系统定位与总体架构

**3D 打印机器人摆线轮减速器 V1（70.115:1） (`3D-Printed-Cycloidal-Drive-V1`)** 是 **MOOC2.AI · 墨刻具身工场 · 张工的车库** 开源具身机器人硬件与软件生态的核心组成模块（开源协议：`CC-BY-SA-4.0`）。

```mermaid
flowchart TB
    MECH["机械与结构层<br/>SolidWorks / STEP / STL / 参数化 .scad"] --> ACT["执行与传感层<br/>电机 / 舵机 / 编码器 / 视觉模组"]
    ACT --> MCU["嵌入式控制层<br/>ESP32 / ESP32-S3 / Mega2560 闭环与安全保护"]
    MCU <-->|"串口 / BLE / Wi-Fi UDP"| SDK["上位机与 SDK 层<br/>experiments/repeatability/analyze_repeatability.py + pytest 测试套件"]
    SDK --> ECO["MOOC2.AI 具身生态<br/>AISCAD 仿真 / 遥操作 / 整机集成"]
```

## 2. 机械子系统规范

- **结构与运动学参数**：一级行星（模数 1.5：11 齿太阳轮 + 3×14 齿行星轮）+ 二级 180° 错相双摆线针轮，总减速比 **70.115:1**；配置 `MR106-2RS` ×13、`6701-2RS` ×5、`6809ZZ` ×2 轴承及 22 枚 `M3×4×5` 热熔铜螺母。
- **参数化设计优化件**：[`cad/parametric/bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad)（补全 Issue #1 缺失的 0 字节 `2.轴承间隔环` 参数化模型（一套 6 件）+ 摆线齿隙调节器 [`cycloidal_disk_tuner_v1.scad`](../cad/parametric/cycloidal_disk_tuner_v1.scad)）
- **制造与切片工艺**：拓竹 PLA / PETG-CF | STEP 高精度导入切片 | 层高 0.16 mm | 壳体 50%~60% / 摆线与行星轮 70% / 太阳轮 80% | 虎头 0# 润滑脂

## 3. 电气与供电系统规范

- **核心电控与配电**：Arduino Mega2560 + AS5600 磁编码器（I2C `0x36`，400 kHz）+ 双向无刷电调（`Pin 9` PWM：`1470 us` 中立、`1510~1545 us` 正转、`1430~1395 us` 反转）+ 无刷电机 + 12V 稳压电源。
- **共地与保护规范**：所有执行器动力电源（5V/12V/15V/24V）均须独立供电并与主控逻辑地单点共地；调试阶段优先使用带过流限流保护的直流稳压电源。

## 4. 通信协议与软件栈规范

- **通信协议**：串口 `115200 bps`：`ANGLE <170~350>` 设定目标角，`STOP` 中立位急停，`STATUS`/`JSON` 查询当前运行状态与实测角度，`RESET_FAULT` 清除传感器故障锁存。
- **核心 Python SDK**：[`experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py)
- **自动化验证套件**：[`tests/test_repeatability.py`](../tests/test_repeatability.py)（通过 `pytest` 离线验证核心算法、协议编解码与安全限幅逻辑）

## 5. 安全联锁与故障排查

| 故障现象 | 常见原因 | 排查与解决措施 |
|---|---|---|
| 上电无响应或频繁复位 | 动力电源压降过大或未共地 | 检查独立供电电流裕量并在电源入口并联大容量低 ESR 滤波电容 |
| 机构卡滞、异响或背隙偏大 | 3D 打印孔径收缩、未涂润滑脂或偏心组装 | 按 [设计优化指南](./DESIGN_OPTIMIZATION.md) 调整 `.scad` 间隙并涂抹虎头 0# 润滑脂 |
| 无线/串口断连或误动作 | 波特率不匹配、Wi-Fi 非 2.4GHz 或未设安全限位 | 核对 115200 bps / 2.4GHz 网络；固件与 SDK 均已内置断连保护与软限位 |
