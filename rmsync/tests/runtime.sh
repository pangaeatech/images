set -euo pipefail

[ -n "$BASH_VERSION" ] || { echo "This script must be run in bash" >&2; exit 1; }

test "$(id -u)" -eq 1001
test "$(pwd)" = /work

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
npm --version >/dev/null
curl --version >/dev/null
pandoc --from=markdown --to=plain <<< 'test' | grep -q test

npm install prettier
