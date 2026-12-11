#!/bin/sh
# Runs when the container starts, before nginx: writes config.js with the address
# of the API from the environment variable API_BASE, so that the same image works
# on your laptop and in the cloud. Without API_BASE, config.js stays as it is.
set -eu
if [ -n "${API_BASE:-}" ]; then
    echo "const API_BASE = \"$API_BASE\";" > /usr/share/nginx/html/config.js
    echo "write-config.sh: API_BASE is $API_BASE"
fi
