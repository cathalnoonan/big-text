#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

docker run --rm \
  --name big-text \
  -p 8080:80 \
  -v "$SCRIPT_DIR/public:/usr/share/nginx/html:ro" \
  nginx:alpine
