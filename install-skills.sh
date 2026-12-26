#!/usr/bin/env bash
set -euo pipefail

agent_args=()
if (( $# )); then
  agent_args=(--agent "$@")
fi

add() {
  npx --yes skills add "$@" --global --yes "${agent_args[@]}"
}

add Orchestra-Research/AI-Research-SKILLs --skill \
  ara-research-manager ara-rigor-reviewer autoresearch brainstorming-research-ideas \
  creative-thinking-for-research academic-plotting systems-paper-writing

add anthropics/skills --skill skill-creator

add mattpocock/skills

add juliusbrussee/caveman --skill caveman caveman-commit

add cursor/plugins --skill create-verification-skill maintain-verification-skill sharpen

add vercel-labs/skills --skill find-skills
