[← 返回 Agent Proxy Kit](../README.md)

# 终端临时代理开关（proxy_on / proxy_off）

为当前 Shell 会话及其子进程按需开关代理，不会修改系统级代理。使用前请确认本机代理客户端正在监听（默认地址 `http://127.0.0.1:7897`）。

> [!NOTE]
> 这些命令只作用于当前终端；若需要为桌面应用（如 Google Antigravity）配置代理，请使用 [apps/antigravity/README.md](../apps/antigravity/README.md)。

## macOS / Linux（zsh / bash）

macOS 默认使用 zsh（配置文件为 `~/.zshrc`）；若使用 bash，则对应 `~/.bashrc`。将以下函数添加到配置文件中：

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

<details>
<summary>已克隆本仓库？也可以直接 source 引入脚本</summary>

在 `~/.zshrc`（或 `~/.bashrc`）中添加一行即可直接加载 [posix-proxy.sh](posix-proxy.sh)：

```sh
source "/path/to/agent-proxy-kit/shell/posix-proxy.sh"
```

</details>

### 生效与验证

```sh
source ~/.zshrc
proxy_on
# 或临时指定其他端口：
proxy_on "http://127.0.0.1:7890"
# 验证当前环境变量：
env | grep -i proxy
# 用完后关闭：
proxy_off
```

## Windows（PowerShell）

运行 `notepad $PROFILE` 打开个人配置文件；若目录或文件尚不存在，可先执行以下命令创建：

```powershell
New-Item -ItemType Directory -Force -Path (Split-Path $PROFILE)
New-Item -ItemType File -Force -Path $PROFILE
notepad $PROFILE
```

将以下函数粘贴到 `$PROFILE` 并保存：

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

<details>
<summary>已克隆本仓库？也可以在 $PROFILE 中点引入脚本</summary>

在 `$PROFILE` 中添加一行即可直接加载 [powershell-proxy.ps1](powershell-proxy.ps1)：

```powershell
. "C:\path\to\agent-proxy-kit\shell\powershell-proxy.ps1"
```

</details>

### 生效与验证

```powershell
. $PROFILE
proxy_on
# 或临时指定其他端口：
proxy_on "http://127.0.0.1:7890"
# 验证当前环境变量：
Get-ChildItem Env:*PROXY*
# 用完后关闭：
proxy_off
```
