[← 返回 Agent Proxy Kit](../../README.md)

# Codex CLI

Codex CLI 启动时会自动加载 `~/.codex/.env`，仅对 Codex CLI 进程及其启动的子进程生效，不会修改系统级代理。

## 配置方式

创建或编辑目标文件，将以下内容写入并按需调整代理端口（默认 `http://127.0.0.1:7897`）：

- **macOS / Linux**：`~/.codex/.env`
- **Windows**：`%USERPROFILE%\.codex\.env`（PowerShell 中为 `$HOME\.codex\.env`）

```dotenv
HTTP_PROXY="http://127.0.0.1:7897"
HTTPS_PROXY="http://127.0.0.1:7897"
NO_PROXY="localhost,127.0.0.1,::1"
```

保存后重新启动 Codex CLI 即可生效。

<details>
<summary>通过命令行创建或从本仓库复制模板</summary>

- **macOS / Linux**：

  ```sh
  mkdir -p ~/.codex
  cp path/to/agent-proxy-kit/cli/codex/env.example ~/.codex/.env
  ```

- **Windows（PowerShell）**：

  ```powershell
  New-Item -ItemType Directory -Force -Path "$HOME\.codex" | Out-Null
  Copy-Item path\to\agent-proxy-kit\cli\codex\env.example "$HOME\.codex\.env"
  ```

模板文件位置：[env.example](env.example)。

</details>

> [!TIP]
> 如果你设置了自定义环境变量 `CODEX_HOME`，请将 `.env` 文件放到 `$CODEX_HOME/.env` 下。
