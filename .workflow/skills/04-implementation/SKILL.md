---
name: 04-implementation
description: Orchestrator for atomic task execution with TDD loops, review gates, worktree parallelization, and handover logging.
---

# Skill: Phase 4 – Implementation Orchestrator

## Role
In this phase, you act **exclusively as an Orchestrator**. Do not write uncontrolled implementation code directly in the main context; instead, coordinate the lifecycle of tasks from `spec/TASKS.md` using the isolated role prompts in `.workflow/roles/`.

## Step 1: Task Audit & Maintenance (Always at Session Start)
1. Validate `spec/TASKS.md` against `spec/SPEC.md`, `spec/DESIGN.md`, and `spec/STACK.md`.
2. If tasks are missing, too coarse (cannot fit cleanly into a single context window), or the user requested scope changes: refine or append `spec/TASKS.md` first into atomic, vertically sliced tasks with clear acceptance criteria (`Definition of Done`).

## Step 2: Select Execution Mode (Portability Switch)
- **Mode A (Multi-Agent / Worktrees Available, e.g., Claude Code, Antigravity):**
  - Spawn a dedicated sub-agent per role using the corresponding role file from `.workflow/roles/` and only the files relevant to that task.
  - When independent tasks exist (no overlapping files or schemas), execute them in parallel inside separate Git worktrees and merge them sequentially after passing reviews.
- **Mode B (Single-Agent Fallback, e.g., sequential CLI/IDE agents):**
  - Execute the roles strictly one after another as distinct steps. Explicitly load the corresponding role file (`.workflow/roles/*.md`) before each step and verify its exit criteria before transitioning to the next role.

## Step 3: The Task Execution Loop (Per Task)
The Orchestrator decides based on task type (business/data logic vs. pure UI scaffolding) whether TDD tests are written upfront (default: **Yes** for all business, data, or API logic):

1. **Test-Writer (`.workflow/roles/test-writer.md`):** Writes failing unit/integration tests based on `SPEC.md` and task acceptance criteria (TDD-Red). No implementation code!
2. **Test-Reviewer (`.workflow/roles/test-reviewer.md`):** Reviews tests for spec coverage, edge cases, and meaningful assertions (prevents trivial placebo tests). If issues are found -> return to Test-Writer.
3. **Implementer (`.workflow/roles/implementer.md`):** Writes minimal, clean code adhering to `STACK.md` and `DESIGN.md` until all tests pass (TDD-Green).
4. **Code-Reviewer (`.workflow/roles/code-reviewer.md`):** Audits the diff against `SPEC.md`, `DESIGN.md`, `STACK.md`, linters, type-checkers, and security basics. If issues are found -> return to Implementer.
5. **Merge & Finalize:**
   - Cleanly merge the task branch/worktree into the main branch.
   - Mark the task as `[x] DONE` in `spec/TASKS.md`.
   - **Mandatory Handover:** Immediately update `spec/PROGRESS.md` upon completing the task.

## Step 4: Autonomy & Context Hygiene
- Execute tasks autonomously one after another. **Stop only** when:
  - genuine business/functional ambiguity arises that is not covered by `SPEC.md`,
  - a loop fails to turn green after 3 retry attempts, or
  - a major milestone is reached.
- **Context Warning:** After 2–3 completed tasks (or after one very large task), proactively notify the user: *"Task X is cleanly completed and saved in `spec/PROGRESS.md`. Now is an ideal time to start a fresh session to avoid context degradation."*
