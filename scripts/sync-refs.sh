#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
  '') mode=sync ;;
  --check) mode=check ;;
  *) echo "Usage: $0 [--check]" >&2; exit 2 ;;
esac
suite="$(cd "$(dirname "${BASH_SOURCE[0]}")/../suites/issue-workflow" && pwd)"
status=0

sync_refs() {
  local skill=$1 doc dest
  shift
  for doc in "$@"; do
    dest="$suite/skills/$skill/references/$doc"
    if ! cmp -s "$suite/docs/$doc" "$dest"; then
      if [[ $mode == check ]]; then
        echo "Missing or stale: $skill/references/$doc" >&2
        status=1
      else
        mkdir -p "$(dirname "$dest")"
        cp "$suite/docs/$doc" "$dest"
      fi
    fi
  done
}

sync_refs issue-check entry-rules.md stages.md
sync_refs issue-next entry-rules.md stages.md handoff.md
sync_refs issue-small entry-rules.md stages.md handoff.md
sync_refs issue-handoff entry-rules.md handoff.md
sync_refs issue-resume entry-rules.md handoff.md
exit "$status"
