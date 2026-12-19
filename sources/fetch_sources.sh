#!/usr/bin/env bash
set -euo pipefail

# Clone every upstream GitHub repository in the source catalog into one parent directory.
# Each clone retains its own .git history and upstream license/notice files.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="${1:-$ROOT/upstream}"
mkdir -p "$DEST"
repos=(
  "https://github.com/alchaincyf/huashu-design.git"
  "https://github.com/Leonxlnx/taste-skill.git"
  "https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git"
  "https://github.com/pbakaus/impeccable.git"
  "https://github.com/anthropics/skills.git"
  "https://github.com/vercel-labs/agent-skills.git"
  "https://github.com/emilkowalski/skills.git"
  "https://github.com/hugohe3/ppt-master.git"
  "https://github.com/zarazhangrui/frontend-slides.git"
  "https://github.com/op7418/guizang-ppt-skill.git"
  "https://github.com/nicobailon/visual-explainer.git"
  "https://github.com/shadcn-ui/ui.git"
  "https://github.com/recharts/recharts.git"
  "https://github.com/apache/echarts.git"
  "https://github.com/xyflow/xyflow.git"
  "https://github.com/mermaid-js/mermaid.git"
  "https://github.com/d3/d3.git"
)
for url in "${repos[@]}"; do
  name="${url##*/}"; name="${name%.git}"
  target="$DEST/$name"
  if [[ -d "$target/.git" ]]; then echo "SKIP existing: $name"; continue; fi
  echo "CLONE $url"
  git clone --depth 1 "$url" "$target"
  if [[ ! -f "$target/LICENSE" && ! -f "$target/LICENSE.md" && ! -f "$target/COPYING" ]]; then
    echo "REVIEW LICENSE: $name (no top-level LICENSE/COPYING found)"
  fi
done
echo "Fetched upstream repositories into: $DEST"
echo "Review every upstream license and README before redistribution or production use."
