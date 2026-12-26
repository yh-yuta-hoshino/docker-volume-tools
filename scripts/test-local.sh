#!/bin/sh
set -eu
for script in h2v-copy.sh v2v-copy.sh; do
    bash -n "$script"
    if output=$(bash "$script"); then exit 1; else test "$?" = 1; fi
    case "$output" in "Usage: $script "*) ;; *) exit 1 ;; esac
done

# Only the stub and realpath are visible to the copy scripts.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
ln -s "$(command -v realpath)" "$tmp/realpath"
cat > "$tmp/docker" <<'STUB'
#!/bin/bash
printf '%s\0' "$@" > "$TRACE"
STUB
chmod +x "$tmp/docker"
export TRACE="$tmp/actual"
bash_path=$(command -v bash)
run_copy() {
    PATH="$tmp" "$bash_path" "$@" >/dev/null
}
if run_copy h2v-copy.sh "$tmp/missing" dest; then exit 1; else test "$?" = 1; fi
test ! -e "$TRACE"
mkdir "$tmp/source dir"
check_copy() {
    printf '%s\0' run --rm -v "$2:/SRC:ro" -v dest:/DST alpine ash -c \
        'rm -rf /DST/* && cp -av /SRC/. /DST/' > "$tmp/expected"
    : > "$TRACE"
    run_copy "$1" "$2" dest
    cmp "$tmp/expected" "$TRACE"
}
check_copy h2v-copy.sh "$(realpath "$tmp/source dir")"
check_copy v2v-copy.sh source
echo 'Copy script checks passed'
