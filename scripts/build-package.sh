#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM_DIR="${UPSTREAM_DIR:-$ROOT/upstream}"
OUT_DIR="${OUT_DIR:-$ROOT/dist}"
CONTENT_DIR="$OUT_DIR/content"
STARLING_REV="2354d6bb3a5d31d070ffe64a67fe27e5e7c5b2dc"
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
python3 - "$UPSTREAM_DIR/native/package.py" "$STARLING_MIXINS_REV" "$STARLING_REV" <<'PY'
import pathlib, re, sys

package_path = pathlib.Path(sys.argv[1])
mixins_revision, starling_revision = sys.argv[2:]
package_source = package_path.read_text(encoding="utf-8")
package_source, package_count = re.subn(
    r'(?m)^MIXINS = "[0-9a-f]{40}"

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
,
    f'MIXINS = "{mixins_revision}"',
    package_source,
)
if package_count != 1:
    raise SystemExit(
        f"expected exactly one MIXINS pin in {package_path}, found {package_count}"
    )
package_path.write_text(package_source, encoding="utf-8")

# The tested revision must be the revision recorded inside the shipped .hnmod too.
manifest_path = package_path.parent / "mixins" / "orbital" / "horizon-mixin.toml"
manifest = manifest_path.read_text(encoding="utf-8")
manifest, horizon_count = re.subn(
    r'(?m)^horizon_revision = "[0-9a-f]{40}"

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
,
    f'horizon_revision = "{starling_revision}"',
    manifest,
)
if horizon_count != 1:
    raise SystemExit(
        f"expected exactly one horizon_revision pin in {manifest_path}, found {horizon_count}"
    )
manifest_path.write_text(manifest, encoding="utf-8")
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
