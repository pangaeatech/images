set -euo pipefail

[ -n "$BASH_VERSION" ] || { echo "This script must be run in bash" >&2; exit 1; }

test "$(id -u)" -eq 65532
test "$(pwd)" = /home/nonroot/work

test_file=$(mktemp "$PWD/.container-test.XXXXXX")
trap 'rm -f "$test_file"' EXIT
printf 'writable\n' > "$test_file"
test -s "$test_file"

test_file=$(mktemp "/tmp/.container-test.XXXXXX")
trap 'rm -f "$test_file"' EXIT
printf 'writable\n' > "$test_file"
test -s "$test_file"

printf '{"value":42}\n' | jq -e '.value == 42' >/dev/null
node -e "if (process.version === '') process.exit(1)"
python3 -c 'import sys; assert sys.version_info >= (3, 13)'
dotnet --version >/dev/null
pwsh -NoProfile -Command '$PSVersionTable.PSVersion.Major -ge 7' >/dev/null
git lfs version >/dev/null
playwright --version >/dev/null
nvim --headless '+quit' >/dev/null 2>&1
opencode --version >/dev/null

playwright screenshot --browser chromium https://google.com shot.png
test -s shot.png

npm install prettier
