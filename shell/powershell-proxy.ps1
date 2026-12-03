# Temporary proxy toggle functions for Windows PowerShell.
# Dot-source this file in $PROFILE, or copy the functions directly.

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
