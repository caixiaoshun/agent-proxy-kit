# Claude Code 本地代理配置

通过项目根目录下的 `.claude/settings.local.json` 为 Claude Code 注入代理环境变量。配置仅在 Claude Code 会话及其启动的子进程中生效，不会修改系统级代理。

## 配置步骤

在目标项目工作区根目录复制模板文件 [settings.local.example.json](settings.local.example.json) 为 `.claude/settings.local.json`：

### macOS / Linux

```sh
mkdir -p .claude
cp path/to/agent-proxy-kit/cli/claude-code/settings.local.example.json .claude/settings.local.json
```

### Windows（PowerShell）

```powershell
New-Item -ItemType Directory -Force -Path .claude | Out-Null
Copy-Item path\to\agent-proxy-kit\cli\claude-code\settings.local.example.json .claude\settings.local.json
```

## 模板内容参考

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

按需将 `HTTP_PROXY` / `HTTPS_PROXY` 改为本地代理客户端监听的端口（默认 `http://127.0.0.1:7897`）。

## 说明与注意事项

- `ANTHROPIC_BASE_URL`、`ANTHROPIC_AUTH_TOKEN` 和 `API_TIMEOUT_MS` 是可选的 API 提供方配置；只有使用兼容的自定义 API 服务时才需要设置，并请将示例地址和 Token 替换为自己的值。若不使用自定义 API 服务，可删除这三项，只保留代理变量。
- 请勿将真实 Token 或 `.claude/settings.local.json` 提交到版本库。建议确保目标项目的 `.gitignore` 已忽略 `.claude/settings.local.json`（本仓库的 `.gitignore` 已默认忽略此文件）。
- 修改保存后，重新启动 Claude Code 会话即可生效。

---

[返回主目录](../../README.md)
