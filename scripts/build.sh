#!/usr/bin/env bash
# Build the CV from cv.typ.
#
#   scripts/build.sh            write CV_Martin_Farkas.pdf
#   scripts/build.sh out.pdf    write another file
#
# Needs typst (the version pinned in mise.toml), curl, unzip and sha256sum.
# Fonts are downloaded once into .cache/fonts and checked against pinned
# checksums. System fonts are ignored, so the PDF does not depend on the
# machine it is built on.
set -euo pipefail

cd "$(dirname "$0")/.."
out=${1:-CV_Martin_Farkas.pdf}
fonts=.cache/fonts

die() { echo "error: $*" >&2; exit 1; }

for tool in typst curl unzip sha256sum; do
  command -v "$tool" >/dev/null || die "$tool is not installed"
done

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# fetch_fonts NAME SHA256 URL PATTERN...
# Download a release archive, verify it, and unpack the font files that match.
fetch_fonts() {
  local name=$1 sha=$2 url=$3
  shift 3
  local dir=$fonts/$name
  if [[ -f $dir/.sha256 && $(<"$dir/.sha256") == "$sha" ]]; then
    return
  fi
  echo "fetching $name"
  curl -fsSL --retry 3 -o "$tmp/$name.zip" "$url" || die "could not download $url"
  echo "$sha  $tmp/$name.zip" | sha256sum --check --quiet || die "checksum mismatch for $url"
  rm -rf "$dir"
  mkdir -p "$dir"
  unzip -q -j "$tmp/$name.zip" "$@" -d "$dir"
  echo "$sha" > "$dir/.sha256"
}

# The version the fontawesome Typst package (0.6.0) takes its icon map from.
fetch_fonts font-awesome-7.0.0 \
  4409b8438d3b8382a502e59facc1d4ab5353b788943efaffb566a5682936c3fe \
  https://github.com/FortAwesome/Font-Awesome/releases/download/7.0.0/fontawesome-free-7.0.0-desktop.zip \
  '*/otfs/*.otf'

typst --version
typst compile --ignore-system-fonts --font-path "$fonts" cv.typ "$out" 2>&1 | tee "$tmp/typst.log"

# A missing font family is only a warning: Typst substitutes another font and
# carries on. That is how the wrong typeface gets published, so treat it as an error.
if grep -q '^warning' "$tmp/typst.log"; then
  die "Typst reported warnings; see above"
fi
echo "wrote $out"
