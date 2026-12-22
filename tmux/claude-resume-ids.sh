#!/usr/bin/env bash
set -euo pipefail
file="$1"
map="$(mktemp)"
trap 'rm -f "$map" "$file.tmp"' EXIT

while IFS=$'\t' read -r pid pane id; do
  kill -0 "$pid" 2>/dev/null || continue
  key="$(tmux display-message -p -t "$pane" '#{session_name}|#{window_index}|#{pane_index}')" || continue
  printf '%s\t%s\n' "$key" "$id" >> "$map"
done < <(jq -r 'select(.tmux) | [.pid, (.tmux | split(".") | last), .sessionId] | @tsv' "$HOME"/.claude/sessions/*.json)

awk -F'\t' -v OFS='\t' '
  NR == FNR { ids[$1] = $2; next }
  $1 == "pane" && $11 ~ /^:claude( |$)/ {
    key = $2 "|" $3 "|" $6
    if (key in ids) $11 = ":claude --model=opus --resume " ids[key]
  }
  { print }
' "$map" "$file" > "$file.tmp"
mv "$file.tmp" "$file"
