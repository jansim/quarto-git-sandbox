#!/usr/bin/env bash
# Render the documentation book, then the reveal.js deck beside it.
# A book only renders its chapters, so the deck is rendered on its own.
#
#   ./docs/build.sh        -> docs/_site/
set -euo pipefail
cd "$(dirname "$0")"
quarto render "$@"
quarto render deck.qmd "$@"
mv deck.html _site/deck.html
