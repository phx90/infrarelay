#!/usr/bin/env bash
set -Eeuo pipefail
trap 'printf "error: command failed at line %s\n" "$LINENO" >&2' ERR
require() { command -v "$1" >/dev/null 2>&1 || { printf "error: required command not found: %s\n" "$1" >&2; exit 127; }; }
