#!/usr/bin/env bash
set -euo pipefail

for executable in bash curl jq pandoc zip unzip gh doxygen node npm npx git git-lfs python3 pip3 poetry dotnet pwsh nvim rcup hub opencode playwright; do
  command_path=$(command -v "$executable")
  test -n "$command_path"
  test -x "$command_path"
done
