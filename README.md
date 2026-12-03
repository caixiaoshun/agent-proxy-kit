# Agent Proxy Kit

为 Google Antigravity、Claude Code、Codex CLI 及终端提供轻量的局部代理脚本与配置模板，无需开启全局 TUN 模式，也不会修改系统级环境变量。

**局部作用域代理 · 免 TUN · 零依赖 · 原生脚本与配置模板**

## 支持的工具与配置

| 分类 | 工具 / 场景 | 代理机制 | 适用平台 | 脚本 / 模板 | 详细说明 |
| --- | --- | --- | --- | --- | --- |
| 桌面应用 (`apps/`) | Google Antigravity | 启动脚本进程级注入环境变量 | Windows / macOS | [launch-antigravity.bat](apps/antigravity/windows/launch-antigravity.bat) · [launch-antigravity.command](apps/antigravity/macos/launch-antigravity.command) | [使用说明](apps/antigravity/README.md) |
| CLI 工具 (`cli/`) | Claude Code | 项目本地配置 `.claude/settings.local.json` | 跨平台 | [settings.local.example.json](cli/claude-code/settings.local.example.json) | [使用说明](cli/claude-code/README.md) |
| CLI 工具 (`cli/`) | Codex CLI | 用户配置 `~/.codex/.env` | 跨平台 | [env.example](cli/codex/env.example) | [使用说明](cli/codex/README.md) |
| 终端会话 (`shell/`) | zsh / bash / PowerShell | `proxy_on` / `proxy_off` 临时切换当前会话代理 | macOS / Linux / Windows | [posix-proxy.sh](shell/posix-proxy.sh) · [powershell-proxy.ps1](shell/powershell-proxy.ps1) | [使用说明](shell/README.md) |

## 用 AI Agent 快速了解

把本仓库链接发给 Claude Code、Codex、OpenCode、Cursor、Antigravity 等支持读取代码仓库的 AI Agent，让它结合目录中的脚本与配置模板为你说明或协助配置：

```text
请先阅读这个仓库的 README.md，以及 apps/、cli/、shell/ 下的说明文档、脚本和配置模板，再用通俗的语言告诉我：
1. 这个仓库包含哪三类局部代理方案（桌面应用启动脚本、CLI 工具配置、终端临时开关），它们各自适用于什么场景？
2. 和开启全局 TUN 模式或修改系统级代理相比，这种“按工具/进程隔离代理”的做法有什么优势？
3. 根据我的操作系统和我想配置的工具（例如 Google Antigravity、Claude Code、Codex CLI 或终端 Shell），我应该修改哪个文件、填入什么本地代理端口，并如何验证生效？

注意事项：本项目零依赖，也不包含代理客户端。不要擅自安装软件、修改系统级环境变量、更改全局代理，或把我的真实 API Token 写入可提交文件；如果你认为确实需要执行高影响操作，请先说明原因并征得我的同意。
```

## 目录结构

```text
agent-proxy-kit/
├── apps/
│   └── antigravity/
│       ├── macos/
│       │   └── launch-antigravity.command
│       ├── windows/
│       │   └── launch-antigravity.bat
│       └── README.md
├── cli/
│   ├── claude-code/
│   │   ├── README.md
│   │   └── settings.local.example.json
│   └── codex/
│       ├── README.md
│       └── env.example
├── shell/
│   ├── README.md
│   ├── posix-proxy.sh
│   └── powershell-proxy.ps1
├── .gitattributes
├── .gitignore
├── LICENSE
└── README.md
```

## 使用前提

1. 请先启动本机代理客户端（如 Clash Verge / Mihomo、Clash、v2rayN 等）。
2. 确认本机代理端口正在监听；本仓库所有脚本与模板默认使用 `http://127.0.0.1:7897`。
3. 按需参考上方表格进入对应工具的说明文档完成配置。

## 常见代理端口参考

端口可能因客户端版本或个人配置而不同，请以代理客户端中的本地监听设置为准。

| 代理客户端 | 常见本地端口 | 类型 / 说明 |
| --- | ---: | --- |
| Clash Verge / Mihomo | `7897` | 常见 HTTP / mixed 端口 |
| Clash | `7890` | 常见 HTTP / mixed 端口 |
| v2rayN | `10808` | 常见 SOCKS 端口；HTTP 端口常见为 `10809` |

## 常见问题 / FAQ

- **这些脚本和配置修改了系统代理吗？** 没有。`HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY` 和 `NO_PROXY` 只在对应进程、CLI 会话或当前终端及其子进程中生效。
- **如何更换代理端口？** 将对应启动脚本中的 `PROXY_URL`、配置模板中的代理地址或 `proxy_on` 传入的 URL 改为代理客户端实际监听的地址（例如 `http://127.0.0.1:7890`）。
- **为什么需要先启动代理客户端？** 本仓库只负责注入代理环境变量或提供配置模板，不会启动或管理代理客户端本身；请确认本机地址和端口可用。
- **桌面应用启动后代理似乎没有生效？** 已运行中的进程不会继承新的环境变量。请先完全退出应用（例如在 macOS 中按 **Cmd+Q** 彻底退出 Antigravity），再通过启动脚本重新打开。
