# @ermand/agent-skills

Production-grade engineering skills for AI coding agents (Claude Code, OpenCode, Codex, Cursor).

Skills encode the workflows, quality gates, and best practices that senior engineers use when building software. These ones are packaged so AI agents follow them consistently across every phase of development.

## Commands

```
 Code: DEFINE          PLAN           BUILD          VERIFY         REVIEW          SHIP
 ┌──────┐      ┌──────┐      ┌──────┐      ┌──────┐      ┌──────┐      ┌──────┐
 │ Idea │ ───▶ │ Spec │ ───▶ │ Code │ ───▶ │ Test │ ───▶ │  QA  │ ───▶ │  Go  │
 │Refine│      │  PRD │      │ Impl │      │Debug │      │ Gate │      │ Live │
 └──────┘      └──────┘      └──────┘      └──────┘      └──────┘      └──────┘
  /spec          /plan          /build        /test         /review       /ship 
```

10 slash commands that map to the development lifecycle. `/grill-me` and `/diagnose` ship for OpenCode only. Each one activates the right skills automatically.

| What you're doing | Command | Key principle |
|-------------------|---------|---------------|
| Define what to build | `/spec` | Spec before code |
| Plan how to build it | `/plan` | Small, atomic tasks |
| Build incrementally | `/build` | One slice at a time |
| Prove it works | `/test` | Tests are proof |
| Review before merge | `/review` | Improve code health |
| Simplify the code | `/code-simplify` | Clarity over cleverness |
| Harden package installs | `/security-age-gate` | Delay fresh package versions |
| Stress-test a plan | `/grill-me` | Resolve decision branches |
| Diagnose a hard bug | `/diagnose` | Reproduce before fixing |
| Ship to production | `/ship` | Faster is safer |

Skills also activate automatically based on what you're doing — designing an API triggers `api-and-interface-design`, building UI triggers `frontend-ui-engineering`, and so on.

## Install

Commands and hooks: see [Commands and Hooks](#commands-and-hooks) below.

### Install Skills

Superpowers skills are no longer bundled. Install Ponytail and Matt Pocock's skills alongside this collection:

```bash
npx skills add DietrichGebert/ponytail -g --skill '*' -y
npx skills add mattpocock/skills -g --skill '*' -y
```

These commands install skill files. For always-on Ponytail, follow its [plugin installation instructions](https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md). The `/build` and `/test` commands use `tdd`.

The Matt Pocock skills kept in `skills/` are copies of his current versions. After `npx skills update`, run `scripts/sync-matt-skills.sh` to refresh them.

To set up a new machine with the full global skill set I use (this repo, Matt Pocock, Ponytail, and others), run `scripts/install-skills.sh`. It needs `npx` and `git`.

**All skills:**
```bash
npx skills@latest add ermand/agents-skills
```

**Individual skills (examples):**
```bash
npx skills@latest add ermand/agents-skills --skill analysing-codebase
```
```bash
npx skills@latest add ermand/agents-skills --skill code-review
```

## Skills

| Skill | Description |
|-------|-------------|
| `analysing-codebase` | Analyzes an existing codebase and generates structured documentation for onboarding engineers and AI agents. Use when asked to document a codebase, onboard to a new project, create CLAUDE.md or AGENTS.md, or generate architecture, API, or domain documentation. |
| `analysing-codebase-full` | Comprehensive 4-phase codebase analysis generating 12 documentation files including architecture, data models, business rules, API reference, and AI agent context files. Use when thorough onboarding documentation is needed, when the compact version lacks sufficient detail, or for large/complex codebases. |
| `api-and-interface-design` | Guides stable API and interface design. Use when designing APIs, module boundaries, or any public interface. Use when creating REST or GraphQL endpoints, defining type contracts between modules, or establishing boundaries between frontend and backend. |
| `browser-testing-with-devtools` | Tests in real browsers via Chrome DevTools MCP. Use when building or debugging anything that runs in a browser. Use when you need to inspect the DOM, capture console errors, analyze network requests, profile performance, or verify visual output with real runtime data. Requires the chrome-devtools MCP server to be configured. |
| `ci-cd-and-automation` | Automates CI/CD pipeline setup. Use when setting up or modifying build and deployment pipelines. Use when you need to automate quality gates, configure test runners in CI, or establish deployment strategies. |
| `code-review` | Review the changes since a fixed point (commit, branch, tag, or merge-base) along two axes: Standards (does the code follow this repo's documented coding standards?) and Spec (does the code match what the originating issue/spec asked for?). Runs both reviews in parallel sub-agents and reports them side by side. Use when the user wants to review a branch, a PR, work-in-progress changes, or asks to "review since X". |
| `code-review-and-quality` | Conducts multi-axis code review. Use before merging any change. Use when reviewing code written by yourself, another agent, or a human. Use when you need to assess code quality across multiple dimensions before it enters the main branch. |
| `code-simplification` | Simplifies code for clarity. Use when refactoring code for clarity without changing behavior. Use when code works but is harder to read, maintain, or extend than it should be. Use when reviewing code that has accumulated unnecessary complexity. |
| `codebase-design` | Shared vocabulary for designing deep modules. Use when designing or improving a module's interface, finding deepening opportunities, deciding where a seam goes, or making code more testable or AI-navigable. |
| `context-engineering` | Optimizes agent context setup. Use when starting a new session, when agent output quality degrades, when switching between tasks, or when you need to configure rules files and context for a project. |
| `debugging-and-error-recovery` | Guides systematic root-cause debugging. Use when tests fail, builds break, behavior doesn't match expectations, or you encounter any unexpected error. Use when you need a systematic approach to finding and fixing the root cause rather than guessing. |
| `deprecation-and-migration` | Manages deprecation and migration. Use when removing old systems, APIs, or features. Use when migrating users from one implementation to another. Use when deciding whether to maintain or sunset existing code. |
| `diagnosing-bugs` | Diagnosis loop for hard bugs and performance regressions. Use when the user says "diagnose"/"debug this", or reports something broken/throwing/failing/slow. |
| `documentation-and-adrs` | Records decisions and documentation. Use when making architectural decisions, changing public APIs, shipping features, or when you need to record context that future engineers and agents will need to understand the codebase. |
| `domain-modeling` | Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a GLOSSARY.md, or recording or editing an ADR. |
| `doubt-driven-development` | Subjects every non-trivial decision to a fresh-context adversarial review before it stands. Use when correctness matters more than speed, when working in unfamiliar code, when stakes are high (production, security-sensitive logic, irreversible operations), or any time a confident output would be cheaper to verify now than to debug later. |
| `find-skills` | Helps users discover and install agent skills when they ask questions like "how do I do X", "find a skill for X", "is there a skill that can...", or express interest in extending capabilities. This skill should be used when the user is looking for functionality that might exist as an installable skill. |
| `frontend-design` | Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one. From [anthropics/skills](https://github.com/anthropics/skills). |
| `frontend-ui-engineering` | Builds production-quality, accessible, responsive user-facing UIs. Use when building or modifying interfaces and pages, creating components, implementing layouts, meeting WCAG accessibility requirements, managing state, or when the output needs to look and feel production-quality rather than AI-generated. |
| `git-workflow-and-versioning` | Structures git workflow practices. Use when making any code change. Use when committing, branching, resolving conflicts, or when you need to organize work across multiple parallel streams. Use when cutting a release, choosing a semantic version bump, tagging, or writing a changelog. |
| `grill-me` | A relentless interview to sharpen a plan or design. |
| `grill-with-docs` | A relentless interview to sharpen a plan or design, which also creates docs (ADRs and glossary) as it goes. |
| `grilling` | Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases. |
| `handoff` | Compact the current conversation into a handoff document for another agent to pick up. |
| `idea-refine` | Refines raw ideas into sharp, actionable concepts through structured divergent and convergent thinking. Use when an idea is still vague, when you need to stress-test assumptions before committing to a plan, or when you want to expand options before converging on one. Triggers on "ideate", "refine this idea", or "stress-test my plan". |
| `improve-codebase-architecture` | Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one you pick. |
| `incremental-implementation` | Delivers changes incrementally. Use when implementing any feature or change that touches more than one file. Use when you're about to write a large amount of code at once, or when a task feels too big to land in one step. |
| `package-release-age-gates` | Use when hardening JavaScript npm dependencies against fresh package publishes, supply-chain attacks, typosquatting windows, compromised package updates, or configuring minimum release age gates for npm, pnpm, Yarn, or Bun. |
| `performance-optimization` | Optimizes application performance across frontend, backend, queries, and databases. Use when performance requirements exist, when you suspect performance regressions, when Core Web Vitals or load times need improvement, when N+1 query patterns need fixing, or when profiling reveals bottlenecks. |
| `planning-and-task-breakdown` | Breaks work into ordered tasks. Use when you have a spec or clear requirements and need to break work into implementable tasks. Use when a task feels too large to start, when you need to estimate scope, or when parallel work is possible. |
| `pok-code-review` | Review POK FinTech backend changes (pokpay-ltd/backend): standards, spec compliance, payment correctness, security, performance, and tests. Posts inline GitHub findings for PR reviews unless told not to. |
| `prototype` | Build a throwaway prototype to answer a design question. Use to sanity-check a state model or logic, or explore what a UI should look like. |
| `security-and-hardening` | Hardens code against vulnerabilities. Use when handling user input, authentication, data storage, or external integrations. Use when building any feature that accepts untrusted data, manages user sessions, or interacts with third-party services. Use when personal data or privacy compliance (GDPR, CCPA) is involved. |
| `setup-matt-pocock-skills` | Configure a repo for the engineering skills: issue tracker, triage label vocabulary, and domain doc layout. Run once before first use of the other engineering skills. |
| `shipping-and-launch` | Prepares production launches. Use when preparing to deploy to production. Use when you need a pre-launch checklist, when setting up monitoring, when planning a staged rollout, or when you need a rollback strategy. |
| `source-driven-development` | Grounds every implementation decision in official documentation. Use when you want authoritative, source-cited code free from outdated patterns. Use when building with any framework or library where correctness matters. |
| `spec-driven-development` | Creates specs before coding. Use when starting a new project, feature, or significant change and no specification exists yet. Use when requirements are unclear, ambiguous, or only exist as a vague idea. Use when a single requirement spans several independently testable capabilities and needs decomposing into a capability map of modules before specifying. |
| `tdd` | Test-driven development. Use when the user wants to build features or fix bugs test-first, mentions "red-green-refactor", or wants integration tests. |
| `teach` | Teach the user a new skill or concept, within this workspace. |
| `triage` | Move issues and external PRs through a state machine of triage roles, categorise, verify, grill if needed, and write agent-ready briefs. |
| `unslop` | Cut AI tells from any writing. Must always apply. |
| `using-agent-skills` | Discovers and invokes agent skills. Use when starting a session or when you need to discover which skill applies to the current task. This is the meta-skill that governs how all other skills are discovered and invoked. |
| `write-a-prd` | Create a PRD through user interview, codebase exploration, and module design, then submit as a GitHub issue. Use when user wants to write a PRD, create a product requirements document, or plan a new feature. |
| `writing-great-skills` | Reference for writing and editing skills well: the vocabulary and principles that make a skill predictable. |

## How Skills Work

Skills act as specialized workflows that agents follow to complete tasks more effectively. While some skills establish behavioral patterns (like TDD or systematic debugging), others generate artifacts.

For example, using the `analysing-codebase-full` skill generates the following documentation:

**Agent context files** (auto-read by each tool):

| Tool | File |
|------|------|
| Claude Code / OpenCode | `CLAUDE.md` |
| Codex | `AGENTS.md` |
| Cursor | `.cursor/rules/<project-name>.mdc` |
| Copilot / VS Code | `.github/copilot-instructions.md` |

**Documentation** (in `./docs/`):

- `ARCHITECTURE.md` — system overview, C4 diagrams, request lifecycle, infrastructure
- `DATA_MODELS.md` — full schema, ER diagram, relationships, indexes
- `DOMAIN_MAP.md` — bounded contexts, ubiquitous language glossary
- `API_REFERENCE.md` — every endpoint, grouped by domain
- `BUSINESS_RULES.md` — rules with file:line citations, state machines
- `PATTERNS_AND_CONVENTIONS.md` — architectural patterns with real code examples
- `GETTING_STARTED.md` — clone-to-running-app guide, every .env key
- `CODEBASE_MAP.md` — navigation index and change impact map for AI agents
- `TECH_STACK.md` *(full only)* — languages, frameworks, CI/CD, tooling
- `TESTING_GUIDE.md` *(full only)* — test strategy, factories, mocking, coverage
- `DECISION_LOG.md` *(full only)* — architectural decisions and trade-offs

## Commands and Hooks

This repository also includes custom Slash Commands and Tool Hooks for **Claude Code**, **OpenCode**, and **Codex CLI**. These provide structured workflows (e.g. `/plan`, `/review`, `/ship`) and automatic triggers (e.g. run linters, play sounds, send notifications) to enhance your agent's capabilities.

### For Claude Code

Claude Code supports custom user-defined commands and tool hooks to orchestrate workflows.

**Install Commands:**
Copy the commands from the `.claude/commands` directory into your project's or global `.claude` directory:
```bash
# Global installation (recommended)
cp -r node_modules/@ermand/agent-skills/.claude/commands ~/.claude/

# Or per-project installation
mkdir -p .claude
cp -r node_modules/@ermand/agent-skills/.claude/commands .claude/
```

**Install Hooks:**
If you want to use the included Python hooks (for MacOS notifications, audio cues, linting, etc.):
```bash
cp -r node_modules/@ermand/agent-skills/hooks ~/.claude/
```
*Note: Make sure to review the Python hooks and adjust any hardcoded paths or requirements as needed for your local environment.*

### For OpenCode

OpenCode shares a similar command architecture and can utilize custom personas/commands.

**Install Commands and Skills:**
```bash
mkdir -p ~/.config/opencode/commands ~/.config/opencode/skills
cp -r node_modules/@ermand/agent-skills/.opencode/commands/* ~/.config/opencode/commands/
cp -r node_modules/@ermand/agent-skills/skills/* ~/.config/opencode/skills/
```
Restart OpenCode after installing commands or skills.

### For Codex CLI

Codex CLI loads custom slash prompts from `~/.codex/prompts/` and reads `~/.codex/AGENTS.md` as global context. Codex has no built-in skill loader, so the bundled prompts and AGENTS.md template direct the agent to read skill files from `~/.codex/skills/<name>/SKILL.md` on demand.

**Install Commands and Skills:**
```bash
mkdir -p ~/.codex/prompts ~/.codex/skills
cp -r node_modules/@ermand/agent-skills/.codex/prompts/* ~/.codex/prompts/
cp -r node_modules/@ermand/agent-skills/skills/* ~/.codex/skills/
```

**Wire skills into AGENTS.md:**
Append the contents of `node_modules/@ermand/agent-skills/.codex/AGENTS.md` to your global `~/.codex/AGENTS.md` (create the file if it doesn't exist). This adds a skill index so Codex knows when to load each skill.

```bash
cat node_modules/@ermand/agent-skills/.codex/AGENTS.md >> ~/.codex/AGENTS.md
```

### Available Commands

Once installed, you can trigger these workflows directly in your CLI by typing `/` followed by the command name:

- `/plan` - Initiates a structured planning phase before writing any code.
- `/spec` - Generates a detailed specification document.
- `/build` - Guides the agent through the implementation phase.
- `/test` - Enforces a testing workflow (e.g., TDD).
- `/review` - Triggers a self-review or peer-review of the written code.
- `/ship` - Prepares the code for deployment or merging (linting, tests, finalizing PRs).
- `/code-simplify` - Refactors code to reduce complexity and improve readability.
- `/code-review` - Performs a multi-axis code review on the current diff or files.
- `/security-age-gate` - Adds or updates package release-age gate configs for npm, pnpm, Yarn, or Bun.
- `/grill-me` *(OpenCode)* - Stress-tests a plan or design through a focused interview.
- `/diagnose` *(OpenCode)* - Uses `diagnosing-bugs` to diagnose hard bugs or performance regressions systematically.
- `/interview` / `/pr-open` - Facilitates user interviews for requirements or drafts PR descriptions.

## License

MIT © [Ermand Durro](https://github.com/ermand)
