# Changelog / 更新日志

本项目遵循 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.0.0/) 风格记录重要变更。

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
