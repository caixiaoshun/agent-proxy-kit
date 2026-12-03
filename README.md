# Antigravity Proxy Launcher

用轻量的原生启动脚本为 Google Antigravity 注入代理环境变量，无需开启全局 TUN 模式，也不会修改系统级环境变量。

**进程级代理 · 免 TUN · 零依赖 · Windows 与 macOS 原生脚本**

## 用 AI Agent 快速了解

把本仓库链接发给 OpenCode、Claude Code、Cursor、AmpCode 等支持读取代码仓库的 Agent，再让它结合 README 和启动脚本说明项目：

```text
请先阅读这个仓库的 README 和启动脚本，再用通俗的语言告诉我：
它解决了什么问题？和开启全局 TUN 或修改系统代理相比有什么不同？
它不只是另一个模板项目的原因是什么，实际能改善什么？
根据我的操作系统，应该如何配置代理端口并启动 Antigravity？

本项目无需安装依赖，也不包含代理客户端。不要擅自安装软件、修改系统级环境变量或更改全局代理；
如果你认为确实需要执行这些操作，请先说明原因并征得我的同意。
```

## 目录结构

```text
antigravity-proxy-launcher/
├── macos/
│   └── launch-antigravity.command
├── windows/
│   └── launch-antigravity.bat
├── .gitignore
├── LICENSE
└── README.md
```

## 快速开始

请先启动代理客户端，并确认本机代理端口正在监听。脚本默认使用 `http://127.0.0.1:7897`。

### Windows

1. 用记事本打开 `windows/launch-antigravity.bat`，按需修改顶部 `PROXY_URL` 的端口。
2. 双击 `launch-antigravity.bat` 启动 Antigravity。代理变量仅由此脚本启动的程序继承。
3. 创建桌面快捷方式：右键 `.bat` 文件，选择“发送到 → 桌面快捷方式”。
4. 固定到任务栏：右键创建的快捷方式并选择“固定到任务栏”。如果系统没有此选项，可创建指向 `cmd.exe /c "批处理文件完整路径"` 的快捷方式，再固定该快捷方式。

脚本默认查找 `%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe`。如果安装位置不同，请修改脚本中的 `ANTIGRAVITY_EXE`。

### macOS

1. 在终端进入仓库目录，为脚本添加可执行权限（通常只需执行一次）：

   ```sh
   chmod +x macos/launch-antigravity.command
   ```

2. 按需编辑 `macos/launch-antigravity.command` 顶部的 `PROXY_URL`，修改代理端口。
3. 双击脚本，或在终端运行：

   ```sh
   ./macos/launch-antigravity.command
   ```

若 Antigravity 已经在后台运行，请先按 **Cmd+Q** 完全退出，再通过脚本启动；已运行的进程不会继承新设置的环境变量。

## 可选：在终端切换代理

也可以在终端配置 `proxy_on` / `proxy_off` 命令，临时为当前 shell 及其启动的子进程设置或清除代理变量。这不会修改系统级代理。以下示例默认使用 `http://127.0.0.1:7897`，请确保代理客户端正在监听该端口。

### macOS（zsh / bash）

macOS 默认使用 zsh。将以下函数添加到 `~/.zshrc`；如果使用 bash，则添加到对应的 bash 配置文件（通常是 `~/.bashrc`）：

```sh
proxy_on() {
  export HTTP_PROXY="http://127.0.0.1:7897"
  export HTTPS_PROXY="http://127.0.0.1:7897"
  export ALL_PROXY="http://127.0.0.1:7897"
  export NO_PROXY="localhost,127.0.0.1,::1"
  export http_proxy="$HTTP_PROXY"
  export https_proxy="$HTTPS_PROXY"
  export all_proxy="$ALL_PROXY"
  export no_proxy="$NO_PROXY"
  echo "Proxy ON: $HTTP_PROXY"
}

proxy_off() {
  unset HTTP_PROXY HTTPS_PROXY ALL_PROXY NO_PROXY
  unset http_proxy https_proxy all_proxy no_proxy
  echo "Proxy OFF"
}
```

编辑并重新加载 zsh 配置，然后即可在终端调用：

```sh
nano ~/.zshrc
source ~/.zshrc
proxy_on
# 运行需要代理的命令
proxy_off
```

### Windows（PowerShell）

在 PowerShell 中运行 `notepad $PROFILE` 打开个人配置文件；如果目录或文件尚不存在，可以先运行以下命令创建：

```powershell
New-Item -ItemType Directory -Force -Path (Split-Path $PROFILE)
New-Item -ItemType File -Force -Path $PROFILE
notepad $PROFILE
```

将以下函数粘贴到配置文件并保存：

```powershell
function proxy_on {
    param([string]$Proxy = "http://127.0.0.1:7897")
    $env:HTTPS_PROXY = $Proxy
    $env:HTTP_PROXY  = $Proxy
    $env:ALL_PROXY   = $Proxy
    $env:NO_PROXY    = "localhost,127.0.0.1,::1"
    Write-Host "Proxy ON: $Proxy"
}

function proxy_off {
    Remove-Item Env:HTTPS_PROXY,Env:HTTP_PROXY,Env:ALL_PROXY,Env:NO_PROXY -ErrorAction SilentlyContinue
    Write-Host "Proxy OFF"
}
```

重新打开 PowerShell，或运行 `. $PROFILE` 加载配置，然后执行 `proxy_on` 开启代理、`proxy_off` 关闭代理。也可以传入其他代理地址，例如 `proxy_on "http://127.0.0.1:7890"`。

这些命令只影响当前终端及其启动的进程；对于 Antigravity 桌面应用，建议使用上方对应平台的启动脚本，以确保代理变量在应用启动时生效。

### Codex CLI

Codex CLI 启动时会读取 `~/.codex/.env`。创建配置目录并编辑文件：

```sh
mkdir -p ~/.codex
nano ~/.codex/.env
```

在文件中写入以下内容：

```dotenv
HTTP_PROXY="http://127.0.0.1:7897"
HTTPS_PROXY="http://127.0.0.1:7897"
NO_PROXY="localhost,127.0.0.1,::1"
```

保存后重新启动 Codex CLI 即可生效。这只为 Codex CLI 进程及其启动的子进程设置代理，不会修改系统代理。如果设置了自定义 `CODEX_HOME`，请将 `.env` 文件放在该目录下。

### Claude Code

在仓库工作区根目录创建 `.claude/settings.local.json`：

```sh
mkdir -p .claude
```

将以下配置写入 `.claude/settings.local.json`：

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.example.com",
    "ANTHROPIC_AUTH_TOKEN": "your-api-token",
    "API_TIMEOUT_MS": "120000",
    "HTTP_PROXY": "http://127.0.0.1:7897",
    "HTTPS_PROXY": "http://127.0.0.1:7897",
    "NO_PROXY": "localhost,127.0.0.1,::1"
  }
}
```

`ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN` 和 `API_TIMEOUT_MS` 是可选的 API 提供方配置；只有使用兼容的自定义 API 服务时才需要设置，并请将示例地址和 Token 替换为自己的值。不要把真实 Token 提交到版本库。若不使用自定义 API 服务，可删除这三项，只保留代理变量。

重新启动 Claude Code 会话后生效。该工作区本地配置只影响 Claude Code 会话及其启动的子进程，不会修改系统代理；`settings.local.json` 是个人配置，不应提交到版本库。本仓库的 `.gitignore` 已忽略此文件。

## 常见代理端口参考

端口可能因客户端版本或个人配置而不同，请以代理客户端中的本地监听设置为准。

| 代理客户端 | 常见本地端口 | 类型 / 说明 |
| --- | ---: | --- |
| Clash Verge / Mihomo | `7897` | 常见 HTTP / mixed 端口 |
| Clash | `7890` | 常见 HTTP / mixed 端口 |
| v2rayN | `10808` | 常见 SOCKS 端口；HTTP 端口常见为 `10809` |

## 注意事项 / FAQ

- **如何更换端口？** 在对应脚本顶部将 `PROXY_URL` 改为代理客户端实际监听的地址，例如 `http://127.0.0.1:7890`。
- **脚本修改了系统代理吗？** 没有。`HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY` 和 `NO_PROXY` 只在启动的 Antigravity 进程及其子进程中生效。
- **Windows 找不到程序怎么办？** 确认 Antigravity 已安装；若安装路径不同，修改 `ANTIGRAVITY_EXE` 为 `Antigravity.exe` 的实际路径。
- **macOS 启动后代理似乎没有生效？** 确认代理客户端正在运行，并先用 **Cmd+Q** 完全退出已打开的 Antigravity，再通过脚本启动。
- **为什么需要先启动代理客户端？** 启动器只设置代理地址，不会启动或配置代理客户端；请确认本机地址和端口可用。
