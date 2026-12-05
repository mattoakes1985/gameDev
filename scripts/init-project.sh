#!/usr/bin/env bash
set -euo pipefail

if [[ "$#" -ne 1 && "$#" -ne 3 ]]; then
  echo "Usage: $0 /absolute/path/to/existing-game-project [--module module-name]" >&2
  exit 64
fi

target_dir="$1"
if [[ ! -d "$target_dir" ]]; then
  echo "Target must be an existing directory: $target_dir" >&2
  exit 66
fi

module_name=""
if [[ "$#" -eq 3 ]]; then
  if [[ "$2" != "--module" ]]; then
    echo "Expected --module before the module name." >&2
    exit 64
  fi
  module_name="$3"
fi

script_dir="$(cd -- "$(dirname -- "$0")" && pwd)"
harness_dir="$(cd -- "$script_dir/.." && pwd)"
template_dir="$harness_dir/templates"
module_source=""

if [[ -n "$module_name" ]]; then
  module_source="$harness_dir/modules/$module_name/README.md"
  if [[ ! -f "$module_source" ]]; then
    echo "Unknown module '$module_name'. See $harness_dir/modules/." >&2
    exit 65
  fi
fi

copy_if_missing() {
  local source_path="$1"
  local relative_path="$2"
  local destination_path="$target_dir/$relative_path"

  mkdir -p "$(dirname -- "$destination_path")"
  if [[ -e "$destination_path" ]]; then
    echo "Skipped existing $relative_path"
    return
  fi
  cp "$source_path" "$destination_path"
  echo "Created $relative_path"
}

copy_if_missing "$template_dir/AGENTS.md" "AGENTS.md"
copy_if_missing "$template_dir/.ai-game/config.yaml" ".ai-game/config.yaml"
copy_if_missing "$template_dir/.ai-game/STATE.md" ".ai-game/STATE.md"
copy_if_missing "$template_dir/.ai-game/DECISIONS.md" ".ai-game/DECISIONS.md"
copy_if_missing "$template_dir/.ai-game/ITERATION_LOG.csv" ".ai-game/ITERATION_LOG.csv"
copy_if_missing "$template_dir/.ai-game/PROMPTS.md" ".ai-game/PROMPTS.md"
copy_if_missing "$template_dir/.ai-game/PRODUCT_BRIEF.md" ".ai-game/PRODUCT_BRIEF.md"
copy_if_missing "$template_dir/.ai-game/ROADMAP.md" ".ai-game/ROADMAP.md"
copy_if_missing "$template_dir/.ai-game/DELIVERY_REVIEW_TEMPLATE.md" ".ai-game/DELIVERY_REVIEW_TEMPLATE.md"
copy_if_missing "$template_dir/.ai-game/evidence/README.md" ".ai-game/evidence/README.md"
copy_if_missing "$template_dir/.ai-game/evidence/manifest.jsonl" ".ai-game/evidence/manifest.jsonl"
copy_if_missing "$template_dir/.ai-game/evidence/VISUAL_REVIEW_TEMPLATE.md" ".ai-game/evidence/VISUAL_REVIEW_TEMPLATE.md"
copy_if_missing "$template_dir/.ai-game/research/README.md" ".ai-game/research/README.md"
copy_if_missing "$template_dir/.ai-game/research/DOSSIER_TEMPLATE.md" ".ai-game/research/DOSSIER_TEMPLATE.md"
copy_if_missing "$template_dir/.ai-game/research/TECHNOLOGY_DECISION_TEMPLATE.md" ".ai-game/research/TECHNOLOGY_DECISION_TEMPLATE.md"
copy_if_missing "$template_dir/.ai-game/research/ART_PRODUCTION_BRIEF_TEMPLATE.md" ".ai-game/research/ART_PRODUCTION_BRIEF_TEMPLATE.md"
copy_if_missing "$template_dir/.ai-game/assets/README.md" ".ai-game/assets/README.md"
copy_if_missing "$template_dir/.ai-game/assets/ASSET_MANIFEST.csv" ".ai-game/assets/ASSET_MANIFEST.csv"

if [[ -n "$module_name" ]]; then
  copy_if_missing "$module_source" ".ai-game/modules/$module_name/README.md"
fi

echo
echo "Harness installed without overwriting files."
echo "Next: fill in config.yaml, PRODUCT_BRIEF.md, ROADMAP.md and STATE.md, then commit the harness files."

