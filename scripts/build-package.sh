#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM_DIR="${UPSTREAM_DIR:-$ROOT/upstream}"
OUT_DIR="${OUT_DIR:-$ROOT/dist}"
CONTENT_DIR="$OUT_DIR/content"
STARLING_MIXINS_REV="5a64af938ec86b00d53d16a408aabc0038fb3e57"

fail() { echo "build-package: $*" >&2; exit 1; }

[ -d "$UPSTREAM_DIR/.git" ] || fail "UPSTREAM_DIR must be a checkout of Stink-O/orbital-laser at v0.5.13"
[ -f "$UPSTREAM_DIR/native/assemble.sh" ] || fail "upstream native/assemble.sh is missing"
[ -f "$UPSTREAM_DIR/native/package.py" ] || fail "upstream native/package.py is missing"
[ -f "$UPSTREAM_DIR/orbital-laser-mod/horizon-mod.toml" ] || fail "upstream native content manifest is missing"

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR" "$CONTENT_DIR"

echo "Assembling the upstream native engine..."
REPO="$UPSTREAM_DIR" REF=HEAD bash "$UPSTREAM_DIR/native/assemble.sh"

echo "Staging the native content package..."
cp "$UPSTREAM_DIR/orbital-laser-mod/horizon-mod.toml" "$CONTENT_DIR/horizon-mod.toml"
cp -a "$UPSTREAM_DIR/orbital-laser-mod/assets" "$CONTENT_DIR/assets"
cp -a "$UPSTREAM_DIR/orbital-laser-mod/data" "$CONTENT_DIR/data"
mkdir -p "$CONTENT_DIR/assets/orbital/sounds"
cp "$UPSTREAM_DIR/orbital-sounds/assets/orbital/sounds.json" "$CONTENT_DIR/assets/orbital/sounds.json"
cp -a "$UPSTREAM_DIR/orbital-sounds/assets/orbital/sounds/." "$CONTENT_DIR/assets/orbital/sounds/"
cp "$UPSTREAM_DIR/LICENSE" "$CONTENT_DIR/assets/orbital/license.txt"

echo "Pinning the package to Starling's native-mod toolchain..."
python3 - "$UPSTREAM_DIR/native/package.py" "$STARLING_MIXINS_REV" <<'PY'
import pathlib, re, sys
path = pathlib.Path(sys.argv[1])
revision = sys.argv[2]
source = path.read_text(encoding="utf-8")
updated, count = re.subn(
    r'(?m)^MIXINS = "[0-9a-f]{40}"$',
    f'MIXINS = "{revision}"',
    source,
)
if count != 1:
    raise SystemExit(f"expected exactly one MIXINS pin in {path}, found {count}")
path.write_text(updated, encoding="utf-8")
PY

echo "Packaging orbital.hnmod..."
python3 "$UPSTREAM_DIR/native/package.py" "$CONTENT_DIR" "$OUT_DIR"
[ -s "$OUT_DIR/orbital.hnmod" ] || fail "package.py did not create orbital.hnmod"

cat > "$OUT_DIR/build-info.txt" <<EOF
package=orbital.hnmod
upstream_repository=https://github.com/Stink-O/orbital-laser
upstream_tag=v0.5.13
starling_version=0.9.2
starling_commit=2354d6bb3a5d31d070ffe64a67fe27e5e7c5b2dc
starling_mixins_revision=$STARLING_MIXINS_REV
native_feature_baseline=0.5.12
EOF

rm -rf "$CONTENT_DIR"
echo "Created $OUT_DIR/orbital.hnmod"
