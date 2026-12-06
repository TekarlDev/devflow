# DevFlow — Portable Spec-Driven Development for AI Coding Agents

**DevFlow** is a lightweight, repo-self-contained workflow template that brings discipline, predictability, and cross-tool portability to AI-assisted software development.

Instead of letting AI agents jump straight into "vibe coding" (leading to context degradation, architectural drift, and compounding bugs), DevFlow enforces a structured **4-phase lifecycle** triggered by a single universal command: `/devflow`.

---

## Why DevFlow?

- **100% Tool-Portable:** Start Discovery in **Claude Code**, prototype in **Cursor**, bootstrap in **OpenCode**, and run the implementation orchestrator in **Antigravity** or **Codex**. All state lives in the repository (`spec/`), never trapped in a chat session.
- **Opt-In by Design:** Does not hijack `AGENTS.md` or `CLAUDE.md`. Regular Q&A and ad-hoc chats remain untouched—the workflow only activates when you explicitly invoke `/devflow`.
- **Anti-Vibe-Coding Guardrails:** Enforces ambiguity elimination before coding, visual throwaway prototypes without build overhead, atomic vertical task slicing, and a strict **Test-Writer → Test-Reviewer → Implementer → Code-Reviewer** loop.
- **Clean Session Resets:** Automatic handover snapshots (`spec/PROGRESS.md`) after every completed task let you reset context windows anytime without losing momentum.

---

## The 4-Phase Lifecycle

| Phase | Skill | Goal & Key Deliverable |
| :--- | :--- | :--- |
| **01. Discovery** | `01-discovery` | Collaborative problem scoping, proactive feature suggestions, goals/non-goals, data models, and edge cases. Protected by an explicit approval checklist. → `spec/SPEC.md` |
| **02. Design & Prototyping** | `02-design-prototyping` | Visual direction, typography, color tokens, and zero-build throwaway HTML/CSS/CDN prototypes (`spec/prototypes/`) before committing to heavy tooling. → `spec/DESIGN.md` |
| **03. Bootstrap** | `03-bootstrap` | System audit, stack recommendations (with clear explanations), dependency setup, and verification of build/lint/test commands. → `spec/STACK.md` & initial `spec/TASKS.md` |
| **04. Implementation** | `04-implementation` | Autonomous **Orchestrator** executing atomic tasks via isolated roles (`test-writer`, `test-reviewer`, `implementer`, `code-reviewer`), parallel Git worktrees (where supported), and mandatory `PROGRESS.md` handovers. |

---

## Quick Start

### 1. Clone DevFlow
```bash
git clone [https://github.com/](https://github.com/)TekarlDev/devflow.git ~/devflow
```

### 2. Initialize a New Project
Run `init-devflow.sh` inside your target project directory (or pass the project name and path):

```bash
~/devflow/init-devflow.sh "My Awesome App" ~/projects/my-awesome-app
```

This script will:
1. Copy the `.workflow/` engine (skills, isolated role prompts, templates, and `/devflow` command) into your project.
2. Create relative symlinks so `/devflow` works out-of-the-box across **Claude Code**, **OpenCode**, **Antigravity**, **Cursor**, and **Codex**.
3. Scaffold `spec/` from clean templates without overwriting existing project files.

### 3. Run `/devflow` in Any Agent
Open your preferred AI coding agent in the project folder and run:

```text
/devflow I want to build a time-tracking web app for freelancers
```

To continue in a fresh session—or after switching to a different AI tool—simply open a new chat and type:

```text
/devflow
```

---

## Repository Structure

```text
├── init-devflow.sh                  # Project initializer & skill updater
└── .workflow/
    ├── commands/
    │   └── devflow.md               # Single source of truth for /devflow
    ├── skills/
    │   ├── 01-discovery/SKILL.md
    │   ├── 02-design-prototyping/SKILL.md
    │   ├── 03-bootstrap/SKILL.md
    │   └── 04-implementation/SKILL.md
    ├── roles/                       # Isolated sub-agent / step prompts
    │   ├── test-writer.md
    │   ├── test-reviewer.md
    │   ├── implementer.md
    │   └── code-reviewer.md
    └── templates/                   # Markdown templates scaffolded into spec/
        ├── PROGRESS.template.md
        ├── SPEC.template.md
        ├── DESIGN.template.md
        ├── STACK.template.md
        └── TASKS.template.md
```

When initialized in a target project, all generated project state is cleanly separated into `spec/`:

```text
your-project/
├── .workflow/                       # Reusable workflow engine
├── .claude/commands/devflow.md      # Symlink -> .workflow/commands/devflow.md
├── .opencode/commands/devflow.md    # Symlink -> .workflow/commands/devflow.md
├── .agent/workflows/devflow.md      # Symlink -> .workflow/commands/devflow.md
├── .cursor/commands/devflow.md      # Symlink -> .workflow/commands/devflow.md
├── .codex/prompts/devflow.md        # Symlink -> .workflow/commands/devflow.md
└── spec/                            # Single source of truth for project state
    ├── PROGRESS.md
    ├── SPEC.md
    ├── DESIGN.md
    ├── STACK.md
    ├── TASKS.md
    └── prototypes/
```

---

## Updating Existing Projects

If you improve a skill, role prompt, or template in your `devflow` repository, simply re-run `init-devflow.sh` on any existing project:

```bash
~/devflow/init-devflow.sh "My Awesome App" ~/projects/my-awesome-app
```

`.workflow/` will be updated to the latest version while all your project files in `spec/` remain untouched.

---

## License

MIT
