# 3D 打印机器人摆线轮减速器 V1（70.115:1） — 完整项目全套实施方案（从零复刻到联调验收）

[English Full Solution](./FULL_SOLUTION_EN.md) | [中文系统说明](./SYSTEM_SPEC_ZH.md) | [设计优化指南](./DESIGN_OPTIMIZATION.md) | [机读 BOM.csv](../bom/BOM.csv)

---

## 阶段一：物料采购与预算清单

- **整套预估预算**：纯机械结构约 ¥115（含闭环电控约 ¥230）
- **可导入采购软件的机读清单**：[`../bom/BOM.csv`](../bom/BOM.csv)

| 类别 | 器件名称 | 规格型号 | 数量 | 参考单价 | 备注 |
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

## 阶段二：3D 打印、机加工与参数化定制

1. **原始 CAD 加工**：使用仓库现有 SolidWorks / `.STEP` / `.STL` / `.3MF` 文件切片或委托机加工。
2. **参数化增强件**：在 **[AISCAD](https://github.com/zhangdong-cheku/AISCAD)** 或 OpenSCAD 中打开 [`../cad/parametric/bearing_spacer_mr106.scad`](../cad/parametric/bearing_spacer_mr106.scad)，按实测打印机公差微调并导出 `.STL` 打印。
3. **推荐打印工艺**：`拓竹 PLA / PETG-CF | STEP 高精度导入切片 | 层高 0.16 mm | 壳体 50%~60% / 摆线与行星轮 70% / 太阳轮 80% | 虎头 0# 润滑脂`

---

## 阶段三：机械装配与润滑动调

1. 核对全部轴承、热熔铜螺母、销轴与紧固件数量，先用烙铁（`240°C~260°C`）垂直压入所有热熔螺母并冷却定型。
2. 涉及舵机类关节，**严禁在未上电归中前紧固摇臂**；涉及摆线/齿轮类关节，合盖前务必在齿面和滚子处均匀涂抹低黏度润滑脂（虎头 0#）。
3. 机械总装完成后先手动盘动各自由度，确认全程顺滑无干涉后再接入电机动力。

---

## 阶段四：电气接线与分级上电检查

- **电控方案**：Arduino Mega2560 + AS5600 磁编码器（I2C `0x36`，400 kHz）+ 双向无刷电调（`Pin 9` PWM：`1470 us` 中立、`1510~1545 us` 正转、`1430~1395 us` 反转）+ 无刷电机 + 12V 稳压电源。
- **分级上电准则**：
  1. 断电状态下使用万用表蜂鸣档确认主电源正负极无短路。
  2. 先仅给主控板 USB 供电，烧录固件并确认串口/传感器读数正常。
  3. 再接入经限流设置的动力电源，空载低速验证每个执行器旋转方向与软限位。

---

## 阶段五：固件烧录、Python SDK 部署与自动化测试

1. 按仓库主 [README.md](../README.md) 及子目录固件说明烧录对应下位机程序（所有 Wi-Fi 凭据与设备 ID 已脱敏为占位符，请按实际环境填写）。
2. 安装 Python 依赖并执行离线回归单元测试：
   ```bash
   python -m pytest -v tests/test_repeatability.py
   ```
3. 核心 SDK 入口：[`../experiments/repeatability/analyze_repeatability.py`](../experiments/repeatability/analyze_repeatability.py)

---

## 阶段六：整机联调验收清单（Acceptance Checklist）

- [ ] 手盘输入轴顺滑无周期性卡点，反向空程背隙明显小于 2°。
- [ ] 使用 `position_lock_v2.ino` 上电安全进入中立位 `1470 us`，断开 AS5600 I2C 线时自动触发 `as5600_i2c_disconnect` 急停。
- [ ] 运行 `python experiments/repeatability/analyze_repeatability.py` 输出 120 组统计摘要，且 `pytest tests/test_repeatability.py` 通过。

---

## 阶段七：开源平台维护与同步发布

完成二次开发或硬件改版后，可参考工作区根目录的 `OPEN_SOURCE_PUBLISH_GUIDE.md` 或使用标准 Git 工作流同步至 GitHub / Gitee / GitCode（务必确保不提交 `~$*` 锁文件、`__pycache__` 及个人 Wi-Fi 密码）。
