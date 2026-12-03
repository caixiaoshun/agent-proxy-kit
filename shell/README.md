# 终端临时代理开关（proxy_on / proxy_off）

在当前终端会话中快速开启或关闭 `proxy_on` / `proxy_off` 函数。这些环境变量仅影响当前 Shell 会话及其启动的子进程，不会修改系统级代理。

> 如果需要为桌面应用（如 Google Antigravity）注入代理，请使用对应应用的启动脚本，例如 [Antigravity 启动脚本](../apps/antigravity/README.md)。

使用前请确保本机代理客户端已启动并正在监听（默认地址为 `http://127.0.0.1:7897`）。

## macOS / Linux（zsh / bash）

macOS 默认使用 zsh（配置文件为 `~/.zshrc`）；若使用 bash，则对应 `~/.bashrc`。

### 方式一：直接引入本仓库脚本（推荐）

在 `~/.zshrc`（或 `~/.bashrc`）中添加一行：

```sh
source "/path/to/agent-proxy-kit/shell/posix-proxy.sh"
```

### 方式二：直接复制函数到配置文件

也可以直接把 [posix-proxy.sh](posix-proxy.sh) 的内容粘贴到 `~/.zshrc`（或 `~/.bashrc`）：

```sh
proxy_on() {
  export HTTP_PROXY="${1:-http://127.0.0.1:7897}"
  export HTTPS_PROXY="$HTTP_PROXY"
  export ALL_PROXY="$HTTP_PROXY"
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

### 重新加载与使用

```sh
source ~/.zshrc
proxy_on
# 或指定其他代理地址：
proxy_on "http://127.0.0.1:7890"
# 运行需要代理的命令后关闭：
proxy_off
```

## Windows（PowerShell）

在 PowerShell 中运行 `notepad $PROFILE` 打开个人配置文件；如果目录或文件尚不存在，可以先运行以下命令创建：

```powershell
New-Item -ItemType Directory -Force -Path (Split-Path $PROFILE)
New-Item -ItemType File -Force -Path $PROFILE
notepad $PROFILE
```

### 方式一：在 `$PROFILE` 中点引入脚本（推荐）

在 `$PROFILE` 中添加一行：

```powershell
. "C:\path\to\agent-proxy-kit\shell\powershell-proxy.ps1"
```

### 方式二：直接复制函数到 `$PROFILE`

也可以直接把 [powershell-proxy.ps1](powershell-proxy.ps1) 的内容粘贴到 `$PROFILE` 并保存：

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

### 重新加载与使用

重新打开 PowerShell，或运行 `. $PROFILE` 加载配置，即可在当前终端使用：

```powershell
. $PROFILE
proxy_on
# 也可以传入其他代理地址：
proxy_on "http://127.0.0.1:7890"
# 关闭当前终端代理：
proxy_off
```

---

[返回主目录](../README.md)
