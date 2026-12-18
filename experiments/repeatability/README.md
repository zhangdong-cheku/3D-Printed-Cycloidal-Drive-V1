# 重复定位精度实验数据说明 / Repeatability Experiment Data Specification

## 1. 测试台架配置 / Test Bench Setup
- **主控与闭环**：Arduino Mega 2560 + AS5600 12-bit 磁编码器（输出端绝对角反馈）+ 双向无刷电调 + 5010 无刷电机。
- **减速比**：行星前级 + 摆线后级复合减速 `70.115 : 1`。
- **测量仪器**：0.01 mm 分辨率杠杆百分表，测头垂直抵靠在输出法兰拨杆半径 `R = 50.0 mm` 处（`1° ≈ 0.873 mm` 弧长）。

## 2. `data.xlsx` 字段与单位定义 / Column Definitions & Units

| 列名 / Column | 物理含义 | 单位 / Unit | 备注 |
|---|---|---|---|
| 测试序号 (`Trial`) | 同一目标角度下的连续往复定位次数 | 无量纲 (`#`) | 正向接近 / 反向接近分组记录 |
| 目标角度 (`Target Angle`) | 串口下发给闭环控制器的设定角 | 度 (`deg`, `°`) | 例：`90.0°`、`180.0°` |
| 编码器读数 (`AS5600 Angle`) | 稳态停机后输出端 AS5600 折算角度 | 度 (`deg`, `°`) | 12-bit 原始值 `0..4095 -> 0..360°` |
| 百分表测量误差 (`Dial Indicator Error`) | 百分表相对首次基准位置的线位移偏差 | **毫米 (`mm`)** | 作用半径 `R = 50.0 mm`；折算角误差 `Δθ(°) = arctan(ΔL / 50.0) × 180 / π` |

## 3. 复现统计脚本 / Running Statistical Analysis

```bash
python experiments/repeatability/analyze_repeatability.py
pytest -v tests
```
