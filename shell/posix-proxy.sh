# Temporary proxy toggle functions for zsh / bash.
# Source this file from ~/.zshrc or ~/.bashrc, or copy the functions directly.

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
