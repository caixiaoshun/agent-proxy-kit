# Google Antigravity 代理启动脚本

通过原生启动脚本在进程级为 Google Antigravity 注入 `HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY` 与 `NO_PROXY` 环境变量，无需开启全局 TUN 模式，也不会修改系统级代理。

使用前请先启动代理客户端，并确认本地代理端口正在监听。脚本默认使用 `http://127.0.0.1:7897`。

## Windows

1. 用记事本打开 [launch-antigravity.bat](windows/launch-antigravity.bat)，按需修改顶部 `PROXY_URL` 的端口。
2. 双击 `launch-antigravity.bat` 启动 Antigravity。代理变量仅由此脚本启动的程序继承。
3. 创建桌面快捷方式：右键 `.bat` 文件，选择“发送到 → 桌面快捷方式”。
4. 固定到任务栏：右键创建的快捷方式并选择“固定到任务栏”。如果系统没有此选项，可创建指向 `cmd.exe /c "批处理文件完整路径"` 的快捷方式，再固定该快捷方式。

脚本默认查找 `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`。如果安装位置不同，请修改脚本中的 `ANTIGRAVITY_EXE`。

## macOS

1. 在终端进入仓库根目录，为脚本添加可执行权限（通常只需执行一次）：

   ```sh
   chmod +x apps/antigravity/macos/launch-antigravity.command
   ```

2. 按需编辑 [launch-antigravity.command](macos/launch-antigravity.command) 顶部的 `PROXY_URL`，修改代理端口。
3. 双击脚本，或在终端运行：

   ```sh
   ./apps/antigravity/macos/launch-antigravity.command
   ```

若 Antigravity 已经在后台运行，请先按 **Cmd+Q** 完全退出，再通过脚本启动；已运行的进程不会继承新设置的环境变量。

## 常见问题

- **Windows 找不到程序怎么办？** 确认 Antigravity 已安装；若安装路径不同，修改 `ANTIGRAVITY_EXE` 为 `Antigravity.exe` 的实际路径。
- **macOS 启动后代理似乎没有生效？** 确认代理客户端正在运行，并先用 **Cmd+Q** 完全退出已打开的 Antigravity，再通过脚本启动。

---

[返回主目录](../../README.md)
