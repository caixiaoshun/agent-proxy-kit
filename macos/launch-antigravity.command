#!/bin/sh

PROXY_URL="http://127.0.0.1:7897"

export HTTP_PROXY="$PROXY_URL"
export HTTPS_PROXY="$PROXY_URL"
export ALL_PROXY="$PROXY_URL"
export NO_PROXY="localhost,127.0.0.1,::1"

# If Antigravity is already running in the background, quit it completely (Cmd+Q)
# before launching it here so it inherits these proxy environment variables.
open -a "Antigravity"
