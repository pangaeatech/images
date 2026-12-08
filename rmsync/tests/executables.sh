#!/usr/bin/env bash
set -euo pipefail

for executable in bash jq curl pandoc zip unzip gh node npm; do
  command_path=$(command -v "$executable")
  test -n "$command_path"
  test -x "$command_path"
done
