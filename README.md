# Agent Proxy Kit

面向 AI 编程工具与终端的轻量局部代理工具箱——按进程、工具或会话精准注入代理，无需开启全局 TUN，也不修改系统级环境变量。

**免 TUN 模式 · 不污染系统代理 · 零依赖 · Windows / macOS / Linux**

## 为什么不用全局代理？

| 方式 | 影响范围 | 特点 |
| --- | --- | --- |
| 全局 TUN / 系统代理 | 整机所有网络流量 | 容易拖慢国内服务，或与公司 VPN、内网服务冲突 |
| 系统级环境变量 | 所有读取代理变量的进程 | 隐蔽影响全局工具，排障与临时关闭都比较麻烦 |
| **Agent Proxy Kit（本项目）** | **仅限目标应用 / CLI / 当前终端** | **作用域隔离、零依赖、即开即用，不改动任何系统设置** |

## 支持的工具与配置

| 工具 / 场景 | 代理机制 | 适用平台 | 快速入口 |
| --- | --- | --- | --- |
| **Google Antigravity** | 进程级启动脚本 | Windows · macOS | [使用说明](apps/antigravity/README.md) · [`.bat`](apps/antigravity/windows/launch-antigravity.bat) · [`.command`](apps/antigravity/macos/launch-antigravity.command) |
| **Claude Code** | 项目本地 `.claude/settings.local.json` | 跨平台 | [使用说明](cli/claude-code/README.md) · [配置模板](cli/claude-code/settings.local.example.json) |
| **Codex CLI** | 用户级 `~/.codex/.env` | 跨平台 | [使用说明](cli/codex/README.md) · [配置模板](cli/codex/env.example) |
| **终端 Shell** | 会话级 `proxy_on` / `proxy_off` | macOS · Linux · Windows | [使用说明](shell/README.md) · [zsh / bash](shell/posix-proxy.sh) · [PowerShell](shell/powershell-proxy.ps1) |

## 快速开始

> [!NOTE]
> 使用前请先启动本地代理客户端并确认端口正在监听。本仓库所有脚本与模板默认指向 `http://127.0.0.1:7897`，可按需修改（见[常见代理端口参考](#常见代理端口参考)）。

<details>
<summary><strong>Google Antigravity（Windows / macOS 启动脚本）</strong></summary>

- **Windows**：用记事本打开 [launch-antigravity.bat](apps/antigravity/windows/launch-antigravity.bat)，按需修改顶部的 `PROXY_URL` 端口，保存后双击运行即可启动。
- **macOS**：先在仓库根目录运行 `chmod +x apps/antigravity/macos/launch-antigravity.command` 添加执行权限，按需编辑脚本顶部的 `PROXY_URL`；若 Antigravity 已在运行，请先按 **Cmd+Q** 完全退出，再双击或执行该脚本启动。

→ 快捷方式固定任务栏、自定义安装路径与排障，见 [apps/antigravity/README.md](apps/antigravity/README.md)。

</details>

<details>
<summary><strong>Claude Code（项目本地配置）</strong></summary>

在目标项目工作区根目录创建 `.claude/settings.local.json` 并写入以下内容（默认端口按需替换），保存后重启 Claude Code 会话生效：

```json
{
  "env": {
    "HTTP_PROXY": "http://127.0.0.1:7897",
    "HTTPS_PROXY": "http://127.0.0.1:7897",
    "NO_PROXY": "localhost,127.0.0.1,::1"
  }
}
```

→ 需要同时配置自定义 API 网关与 `.gitignore` 安全提示，见 [cli/claude-code/README.md](cli/claude-code/README.md)。

</details>

<details>
<summary><strong>Codex CLI（用户级 .env 配置）</strong></summary>

在 `~/.codex/.env`（Windows 为 `%USERPROFILE%\.codex\.env`）中写入以下内容，保存后重启 Codex CLI 即可生效：

```dotenv
HTTP_PROXY="http://127.0.0.1:7897"
HTTPS_PROXY="http://127.0.0.1:7897"
NO_PROXY="localhost,127.0.0.1,::1"
```

→ 跨平台创建命令与 `CODEX_HOME` 说明，见 [cli/codex/README.md](cli/codex/README.md)。

</details>

<details>
<summary><strong>终端临时代理（proxy_on / proxy_off）</strong></summary>

在终端配置文件中引入 `proxy_on` / `proxy_off` 函数后，即可按需为当前终端会话及其子进程开关代理，并支持传入自定义地址（如 `proxy_on "http://127.0.0.1:7890"`）。

→ zsh / bash 与 PowerShell 完整函数及配置方式，见 [shell/README.md](shell/README.md)。

</details>

## 常见代理端口参考

端口可能因客户端版本或个人配置而不同，请以代理客户端中的本地监听设置为准。

| 代理客户端 | 常见本地端口 | 类型 / 说明 |
| --- | ---: | --- |
| Clash Verge / Mihomo | `7897` | 常见 HTTP / mixed 端口 |
| Clash | `7890` | 常见 HTTP / mixed 端口 |
| v2rayN | `10808` | 常见 SOCKS 端口；HTTP 端口常见为 `10809` |

## 用 AI Agent 协助配置

不想手动查路径和改文件？可以把本仓库链接和下方提示词一起发给 Claude Code、Codex、OpenCode、Cursor、Antigravity 等 AI Agent，让它根据你的系统与工具协助配置：

```text
请先阅读这个仓库的 README.md，以及 apps/、cli/、shell/ 下的说明文档、脚本和配置模板，再用通俗的语言告诉我：
1. 这个仓库包含哪三类局部代理方案（桌面应用启动脚本、CLI 工具配置、终端临时开关），它们各自适用于什么场景？
2. 和开启全局 TUN 模式或修改系统级代理相比，这种“按工具/进程隔离代理”的做法有什么优势？
3. 根据我的操作系统和我想配置的工具（例如 Google Antigravity、Claude Code、Codex CLI 或终端 Shell），我应该修改哪个文件、填入什么本地代理端口，并如何验证生效？

注意事项：本项目零依赖，也不包含代理客户端。不要擅自安装软件、修改系统级环境变量、更改全局代理，或把我的真实 API Token 写入可提交文件；如果你认为确实需要执行高影响操作，请先说明原因并征得我的同意。
```

## 仓库组织约定

- `apps/<tool>/`：桌面应用，通过平台原生启动脚本在进程级注入代理变量。
- `cli/<tool>/`：CLI 与编程 Agent 工具，提供可直接复制的配置模板（`*.example*`）与说明。
- `shell/`：面向 zsh / bash / PowerShell 的会话级 `proxy_on` / `proxy_off` 脚本。

## 常见问题

- **这些脚本和配置会修改系统代理吗？** 不会。`HTTP_PROXY`、`HTTPS_PROXY`、`ALL_PROXY` 与 `NO_PROXY` 仅作用于目标进程、CLI 会话或当前终端及其子进程。
- **如何更换代理端口？** 将脚本顶部的 `PROXY_URL`、配置模板中的代理地址或 `proxy_on` 传入的 URL 改为本地代理客户端实际监听的地址（例如 `http://127.0.0.1:7890`）。
- **为什么需要先启动代理客户端？** 本仓库只负责局部注入环境变量或提供配置模板，不包含也不会启动代理客户端。
- **桌面应用启动后代理似乎没生效？** 已在运行中的进程不会继承新设置的环境变量。请先完全退出应用（如 macOS 下按 **Cmd+Q** 彻底退出 Antigravity），再通过启动脚本打开。
