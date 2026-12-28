# WSM · x86-core

The x86-64 core of [WSM (Windows Subsystem for Macintosh)](https://github.com/windows-subsystem-for-macintosh).

[English](#english) · [中文](#中文)

---

## English

This repository is the public baseline record of the x86-64 side of WSM: Intel-native instruction execution with Linux ABI bridging on x86-64 hosts (reference machine: macOS Tahoe 26.6.2, build 25G83).

Contents:

- `WSM-Local.cmd` — launch entry of the x86-64 native-instruction path.
- `baseline-x86/` — the baseline change record: `DIFF_FILE.patch` (the full change set as one git binary patch), `ROLLBACK.sh` (revert), and `route.py` / `verify.py` (the provenance checks that produced the record).

**Reproduce (public route).**

1. Inspect the routing of the recorded baseline: `python3 baseline-x86/route.py`.
2. Apply the change set to your own x86-64 WSL2 baseline tree: `git apply baseline-x86/DIFF_FILE.patch`; revert with `baseline-x86/ROLLBACK.sh`.
3. `route.py` and `verify.py` expect the original workspace layout (sibling `wsl-native/` and `gpu-ops/` trees); they are kept as the provenance record of how the baseline was produced, not as standalone tools.

**Status.** The command-line path is verifiable today; the desktop port is not complete yet. Expect rough edges.

**Part of WSM.** Sibling repositories: [arm-core](https://github.com/windows-subsystem-for-macintosh/arm-core) (ARM64 core) · [metald3d-graphics](https://github.com/windows-subsystem-for-macintosh/metald3d-graphics) (Metal → Direct3D 12 backend).

## 中文

[WSM（Windows Subsystem for Macintosh）](https://github.com/windows-subsystem-for-macintosh) 的 **x86-64 核心**：在 x86-64 宿主上执行 Intel 原生指令并完成 Linux ABI 桥接（参考机型：macOS Tahoe 26.6.2，build 25G83）。

内容：

- `WSM-Local.cmd` —— x86-64 原生指令路径的启动入口。
- `baseline-x86/` —— 基线变更记录：`DIFF_FILE.patch`（完整变更集，单个 git 二进制补丁）、`ROLLBACK.sh`（回退）、`route.py` / `verify.py`（产生该记录的校验脚本）。

**复现（公开路线）。**

1. 查看所记录基线的路由：`python3 baseline-x86/route.py`。
2. 将变更集应用到你自己的 x86-64 WSL2 基线树：`git apply baseline-x86/DIFF_FILE.patch`；用 `baseline-x86/ROLLBACK.sh` 回退。
3. `route.py` 与 `verify.py` 假定多仓并列的目录布局（相邻的 `wsl-native/` 与 `gpu-ops/` 目录），作为基线产生过程的存证保留，不是独立工具。

**状态。** 命令行路径当前可验证；桌面移植尚未完成，粗糙属预期内。

**同属 WSM。** 相关仓库：[arm-core](https://github.com/windows-subsystem-for-macintosh/arm-core)（ARM64 核心）· [metald3d-graphics](https://github.com/windows-subsystem-for-macintosh/metald3d-graphics)（Metal → Direct3D 12 后端）。