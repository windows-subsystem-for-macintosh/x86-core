# WSM · x86-core

[English](#english) · [中文](#中文)

---

## English

The **x86-64 core** of [WSM (Windows Subsystem for Macintosh)](https://github.com/windows-subsystem-for-macintosh).

This repository owns the x86-64 baseline of the project:

- Intel-native instruction execution on x86-64 hosts.
- Linux ABI bridging between the Windows/WSL2 side and the x86-64 environment.
- Reference machine: macOS Tahoe 26.6.2 (build 25G83); local entry point `WSM-Local.cmd`.

**Status.** The command-line path is verifiable today; the desktop port is not complete yet. Expect rough edges.

**Part of WSM.** Sibling repositories: [arm-core](https://github.com/windows-subsystem-for-macintosh/arm-core) (ARM64 core) · [d3dmetal-graphics](https://github.com/windows-subsystem-for-macintosh/metald3d-graphics) (Metal → Direct3D 12 backend).

## 中文

[WSM（Windows Subsystem for Macintosh）](https://github.com/windows-subsystem-for-macintosh) 的 **x86-64 核心**。

本仓库负责项目的 x86-64 基线：

- 在 x86-64 宿主上执行 Intel 原生指令。
- Windows/WSL2 侧与 x86-64 环境之间的 Linux ABI 桥接。
- 参考机型：macOS Tahoe 26.6.2（build 25G83）；本机入口 `WSM-Local.cmd`。

**状态。** 命令行路径当前可验证；桌面移植尚未完成，粗糙属预期内。

**同属 WSM。** 相关仓库：[arm-core](https://github.com/windows-subsystem-for-macintosh/arm-core)（ARM64 核心）· [d3dmetal-graphics](https://github.com/windows-subsystem-for-macintosh/metald3d-graphics)（Metal → Direct3D 12 后端）。