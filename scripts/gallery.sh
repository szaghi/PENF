#!/usr/bin/env bash
# Render the gallery of the landing pages: terminal captures of the gallery examples, as SVG images.
#
#   docs/examples/src/<name>.f90                        the examples: kinds, stringify, bits
#   docs/public/gallery/<name>.svg and <name>-dark.svg  generated here, never edited by hand
#
# PENF draws no figures: the gallery shows what its examples print. The library is built by fobis (mode static-gnu:
# gfortran, on the CPU) in a temporary directory; each example is compiled against it with the mode's flags, run, and
# its output captured, after the command that runs it. Each image is a terminal window of 76 columns and at least 16
# lines showing one capture, rendered by scripts/ansi2svg.py in the documentation's colours (light and dark). The
# examples print no timings, addresses nor sizes of the machine's memory: running it twice gives the same bytes.
#
# Usage: bash scripts/gallery.sh      (FC=/path/to/gfortran: another gfortran)
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
examples=$root/docs/examples/src
gallery=$root/docs/public/gallery
FC=${FC:-gfortran}
export CUDA_VISIBLE_DEVICES= # the gallery shows CPU runs
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$root"
fobis build --mode static-gnu --build-dir "$work/lib/" > "$work/build.log" 2>&1 || { cat "$work/build.log"; exit 1; }
mkdir -p "$gallery"
rm -f -- "$gallery"/*.svg
image() { # image NAME TITLE: build and run docs/examples/src/NAME.f90, render its output
  local name=$1 title=$2
  "$FC" -O2 -frealloc-lhs -I "$work/lib/mod" "$examples/$name.f90" "$work/lib/libpenf.a" -o "$work/$name"
  { echo "\$ ./$name"; (cd "$work" && "./$name"); } > "$work/$name.txt"
  python3 "$root/scripts/ansi2svg.py" --theme light --cols 76 --rows 16 --title "$title" "$work/$name.txt" \
          "$gallery/$name.svg"
  python3 "$root/scripts/ansi2svg.py" --theme dark --cols 76 --rows 16 --title "$title" "$work/$name.txt" \
          "$gallery/$name-dark.svg"
}
image kinds     'kinds: the portable kinds'
image stringify 'stringify: numbers to strings and back'
image bits      'bits: sizes, bit patterns, byte order'
echo "gallery: $(ls "$gallery"/*.svg | wc -l) images in docs/public/gallery"
