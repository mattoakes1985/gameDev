#!/usr/bin/env bash
# Validate portable harness state without assuming an engine, language or build tool.
set -euo pipefail

if [[ "$#" -ne 1 ]]; then
  echo "Usage: $0 /absolute/path/to/game-project" >&2
  exit 64
fi

project_root="$1"
if [[ ! -d "$project_root" ]]; then
  echo "Project directory does not exist: $project_root" >&2
  exit 66
fi

failures=0
fail() { printf 'FAIL  %s\n' "$*" >&2; failures=$((failures + 1)); }
pass() { printf 'PASS  %s\n' "$*"; }
require_file() {
  local relative_path="$1"
  if [[ -f "$project_root/$relative_path" ]]; then pass "$relative_path"; else fail "Missing $relative_path"; fi
}

required_files=(
  "AGENTS.md"
  ".ai-game/config.yaml"
  ".ai-game/STATE.md"
  ".ai-game/DECISIONS.md"
  ".ai-game/PROMPTS.md"
  ".ai-game/PRODUCT_BRIEF.md"
  ".ai-game/ROADMAP.md"
  ".ai-game/DELIVERY_REVIEW_TEMPLATE.md"
  ".ai-game/ITERATION_LOG.csv"
  ".ai-game/evidence/README.md"
  ".ai-game/evidence/manifest.jsonl"
  ".ai-game/research/README.md"
  ".ai-game/research/DOSSIER_TEMPLATE.md"
)
for relative_path in "${required_files[@]}"; do require_file "$relative_path"; done

config="$project_root/.ai-game/config.yaml"
state="$project_root/.ai-game/STATE.md"
log="$project_root/.ai-game/ITERATION_LOG.csv"
manifest="$project_root/.ai-game/evidence/manifest.jsonl"
product_brief="$project_root/.ai-game/PRODUCT_BRIEF.md"
roadmap="$project_root/.ai-game/ROADMAP.md"

if [[ -f "$config" ]]; then
  for pattern in '^project:' '^  name:' '^  one_sentence_goal:' '^  target_platform:' '^commands:' '^  build:' '^  test:' '^proof_ladder:' '^  l0_static:' '^  l5_human_playtest:' '^truth_scenarios:' '^budgets:'; do
    if grep -Eq "$pattern" "$config"; then :; else fail "config.yaml lacks required field matching $pattern"; fi
  done
fi

if [[ -f "$state" ]]; then
  for field in 'Task ID' 'Roadmap item' 'Turn type' 'Outcome' 'Allowed scope' 'Explicit exclusions' 'Acceptance proof' 'Run budget' 'Stop condition' 'Status'; do
    if grep -Fq "**$field:**" "$state"; then :; else fail "STATE.md lacks active-task field: $field"; fi
  done
fi

if [[ -f "$config" && -f "$state" && -f "$log" && -f "$manifest" && -f "$product_brief" && -f "$roadmap" ]]; then
  if grep -RIn --exclude='DOSSIER_TEMPLATE.md' --exclude='VISUAL_REVIEW_TEMPLATE.md' --exclude='DELIVERY_REVIEW_TEMPLATE.md' --exclude='ADAPTER_TEMPLATE.md' 'REPLACE_ME' "$config" "$state" "$log" "$manifest" "$product_brief" "$roadmap" >/dev/null; then
    fail "Unresolved REPLACE_ME placeholder in active harness records"
  else
    pass "No unresolved placeholders in active harness records"
  fi
fi

expected_header='date,task_id,turn_type,budget,actual_cost_or_time,result,evidence_path,rework_cause,next_action'
if [[ -f "$log" ]]; then
  if [[ "$(head -n 1 "$log")" != "$expected_header" ]]; then
    fail "ITERATION_LOG.csv has an unexpected header"
  fi
  if ! awk -F',' 'NR > 1 && NF > 0 && NF != 9 { exit 1 }' "$log"; then
    fail "ITERATION_LOG.csv contains a row without nine comma-separated fields"
  fi
fi

if [[ -f "$manifest" ]]; then
  line_number=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    line_number=$((line_number + 1))
    [[ -z "$line" ]] && continue
    if [[ ! "$line" =~ ^\{.*\}$ ]]; then fail "manifest.jsonl:$line_number is not a JSON object"; continue; fi
    for key in task_id captured_at_utc scenario_id evidence_level kind path build_id observation; do
      if [[ "$line" != *"\"$key\""* ]]; then fail "manifest.jsonl:$line_number lacks $key"; fi
    done
    evidence_path="$(sed -n 's/.*"path":"\([^"]*\)".*/\1/p' <<<"$line")"
    if [[ -n "$evidence_path" && "$evidence_path" != REPLACE_ME && ! -f "$project_root/$evidence_path" ]]; then
      fail "manifest.jsonl:$line_number references missing evidence: $evidence_path"
    fi
  done < "$manifest"
fi

if [[ "$failures" -gt 0 ]]; then
  printf '\nHarness doctor found %d issue(s).\n' "$failures" >&2
  exit 1
fi

printf '\nHarness doctor passed.\n'
