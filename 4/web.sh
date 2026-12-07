#!/usr/bin/env bash
set -euo pipefail

setup() {
  export DEBIAN_FRONTEND=noninteractive

  apt-get update
  apt-get install --yes --no-install-recommends apache2 ca-certificates unzip wget
  rm -rf /var/lib/apt/lists/*

  site_dir="$(mktemp -d)"
  trap 'rm -rf "$site_dir"' EXIT

  wget --quiet --output-document="$site_dir/site.zip" \
    https://www.tooplate.com/zip-templates/2117_infinite_loop.zip
  unzip -qo "$site_dir/site.zip" -d "$site_dir"
  cp -a "$site_dir/2117_infinite_loop/." /var/www/html/

  rm -rf "$site_dir"
  trap - EXIT
}

case "${1:-start}" in
  setup)
    setup
    ;;
  start)
    exec apache2ctl -D FOREGROUND
    ;;
  *)
    printf 'Usage: %s [setup|start]\n' "$0" >&2
    exit 2
    ;;
esac