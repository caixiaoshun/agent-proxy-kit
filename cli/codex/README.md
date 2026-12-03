# Codex CLI 代理配置

Codex CLI 启动时会读取 `~/.codex/.env`（如果设置了自定义 `CODEX_HOME`，则读取 `$CODEX_HOME/.env`）。这只为 Codex CLI 进程及其启动的子进程设置代理，不会修改系统级代理。

## 配置步骤

复制模板文件 [env.example](env.example) 到 `~/.codex/.env` 并按需修改端口：

### macOS / Linux

```sh
mkdir -p ~/.codex
cp path/to/agent-proxy-kit/cli/codex/env.example ~/.codex/.env
```

### Windows（PowerShell）

```powershell
New-Item -ItemType Directory -Force -Path "$HOME\.codex" | Out-Null
Copy-Item path\to\agent-proxy-kit\cli\codex\env.example "$HOME\.codex\.env"
```

## 模板内容参考

```dotenv
HTTP_PROXY="http://127.0.0.1:7897"
HTTPS_PROXY="http://127.0.0.1:7897"
NO_PROXY="localhost,127.0.0.1,::1"
```

## 说明与注意事项

- 默认使用 `http://127.0.0.1:7897`，请根据本机代理客户端实际监听的端口调整。
- 保存后重新启动 Codex CLI 即可生效。
- 如果设置了自定义 `CODEX_HOME`，请将 `.env` 文件放在该目录下。

---

[返回主目录](../../README.md)
