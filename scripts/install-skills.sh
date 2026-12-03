#!/bin/sh
# Install the global skills used on my main machine. Needs node (npx) and git.
# Regenerate the list from ~/.agents/.skill-lock.json when it changes.
set -e
add() { src=$1; shift; npx -y skills add "$src" -g -y --skill "$@"; }

add callstackincubator/agent-skills react-native-best-practices
add DietrichGebert/ponytail ponytail
add dzhng/jevgrep jevgrep
add GoogleChrome/modern-web-guidance modern-web-guidance
add humanlayer/skills show-me
add mattpocock/skills ask-matt chief-of-staff claude-handoff code-review codebase-design design-an-interface diagnosing-bugs domain-modeling git-guardrails-claude-code grill-me grill-with-docs grilling handoff implement implement-spec improve-codebase-architecture loop-me pr prototype research resolving-merge-conflicts retro setup-matt-pocock-skills software-factory tdd teach to-questionnaire to-spec to-tickets triage wait-what wayfinder wizard write-a-prd writing-beats writing-for-agents writing-fragments writing-shape zoom-out
add Nutlope/hallmark hallmark
add typesafe-ai/skills typesafe-ai
add vercel-labs/agent-skills vercel-react-native-skills
add ermand/agents-skills pok-code-review unslop browser-testing-with-devtools

# Codex/Claude workflow skills from dotfiles (symlinked so edits stay in the repo)
[ -d ~/Code/dotfiles ] || git clone git@github.com:ermand/dotfiles.git ~/Code/dotfiles
for s in claude-code-review interview pr-open test; do
  ln -sfn ~/Code/dotfiles/codex/skills/$s ~/.agents/skills/$s
  mkdir -p ~/.claude/skills && ln -sfn ../../.agents/skills/$s ~/.claude/skills/$s
done
