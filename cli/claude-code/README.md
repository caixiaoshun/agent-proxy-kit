[← 返回 Agent Proxy Kit](../../README.md)

# Claude Code

通过目标项目根目录的 `.claude/settings.local.json` 为当前工作区的 Claude Code 会话及其子进程注入环境变量，不会修改系统级代理。

## 方案一：仅配置代理（最常用）

在目标项目工作区根目录创建 `.claude/settings.local.json`，直接写入以下内容（将 `7897` 替换为本机代理客户端监听的端口）：

```json
{
  "env": {
    "HTTP_PROXY": "http://127.0.0.1:7897",
    "HTTPS_PROXY": "http://127.0.0.1:7897",
    "NO_PROXY": "localhost,127.0.0.1,::1"
  }
}
```

保存后重新启动 Claude Code 会话即可生效。

## 方案二：代理 + 自定义 API 提供方（可选）

如果同时需要连接兼容的自定义 API 服务，可参考 [settings.local.example.json](settings.local.example.json) 配置以下字段（仅在使用自定义 API 服务时才需要 `ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN` 与 `API_TIMEOUT_MS`，请将示例地址和 Token 替换为自己的值）：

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

<details>
<summary>已克隆本仓库？通过命令行直接复制模板</summary>

- **macOS / Linux**：

  ```sh
  mkdir -p .claude
  cp path/to/agent-proxy-kit/cli/claude-code/settings.local.example.json .claude/settings.local.json
  ```

- **Windows（PowerShell）**：

  ```powershell
  New-Item -ItemType Directory -Force -Path .claude | Out-Null
  Copy-Item path\to\agent-proxy-kit\cli\claude-code\settings.local.example.json .claude\settings.local.json
  ```

</details>

> [!WARNING]
> 切勿将真实 API Token 或 `.claude/settings.local.json` 提交到 Git 仓库。请确认目标项目的 `.gitignore` 已包含 `.claude/settings.local.json`（本仓库的 `.gitignore` 已默认忽略此文件）。
