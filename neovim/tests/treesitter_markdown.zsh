#!/bin/zsh

set -eu

fixture=$(mktemp "${TMPDIR:-/tmp}/nvim-treesitter-markdown.XXXXXX.md")
trap 'rm -f "$fixture"' EXIT

print -r -- $'```lua\nx\n```' > "$fixture"

output=$(nvim --headless "$fixture" '+redraw!' '+qa!' 2>&1 || true)

if [[ "$output" == *"attempt to call method 'range'"* ]]; then
  print -u2 -r -- "FAIL: reproduced the Tree-sitter range error"
  exit 1
fi

print -r -- "PASS: Markdown Tree-sitter highlighting completed without the range error"
