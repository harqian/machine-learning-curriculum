#!/usr/bin/env bash
# build a .tex to ./build/ with the shared cls/ on the path (no latexmk needed).
# usage: ./build.sh [notes/fundamentals.tex]   (defaults to that file)
set -uo pipefail
cd "$(dirname "$0")"
export TEXINPUTS="./cls//:${TEXINPUTS:-}"
mkdir -p build
TARGET="${1:-notes/fundamentals.tex}"
base="$(basename "${TARGET%.tex}")"
for pass in 1 2; do            # 2 passes: refs / cleveref / tcolorbox numbering
  lualatex -interaction=nonstopmode -file-line-error \
    -output-directory=build "$TARGET" > "build/${base}.buildlog" 2>&1
done
if grep -qE "^!|Fatal error" "build/${base}.buildlog"; then
  echo "BUILD ERRORS in build/${base}.buildlog:"
  grep -nE "^!|Fatal error" "build/${base}.buildlog" | head
  exit 1
fi
echo "OK -> build/${base}.pdf"
