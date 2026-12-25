#!/usr/bin/env bash
# Say whether a Claude run ended because the usage limit of the account was
# reached, so that the comments give the cause and not only "no verdict". Prints
# one sentence with the message of Claude Code, which says when the limit resets,
# or nothing when the run ended in any other way or the file cannot be read.
#
# Only the `result` message counts, and only when it is an API error: the text of
# the agent never does.
#
# Usage: usage-limit.sh <execution-file-or-empty>
set -euo pipefail

file="${1:-}"
[ -n "$file" ] && [ -f "$file" ] || exit 0

jq -r '
  [.[]? | select(.type == "result")] | last
  | select(. != null and .is_error == true
           and (.api_error == "usage_limit_reached" or .api_error_status == 429))
  | (.result // "" | tostring | gsub("[ \r\n`@<>]+"; " ") | .[:200]) as $said
  | "Claude'"'"'s usage limit was reached" + (if $said == "" then "" else " (\"\($said)\")" end) + "."
' "$file" 2>/dev/null || true
