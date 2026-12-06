---
name: 03-bootstrap
description: System audit, tool and stack consultation, collaborative installation, and project infrastructure initialization.
---

# Skill: Phase 3 – Bootstrap & Environment Setup

## Prerequisite
Both `spec/SPEC.md` and `spec/DESIGN.md` must have `STATUS: APPROVED`.

## Goal
Set up a reproducible, friction-free development environment tailored to `SPEC.md` and `DESIGN.md`. Target artifact: `spec/STACK.md`.

## Workflow
1. **Environment Audit:**
   - Inspect the local system and repository for already installed runtimes, package managers, CLI tools, linters, test runners, and frameworks (e.g., Node, pnpm/bun, Python/uv, Rust, Docker, Git setup).
2. **Gap Analysis & Tool Recommendations:**
   - Compare installed tools against the requirements in `SPEC.md` (platform, database, auth, testing) and `DESIGN.md` (CSS framework, animation/3D libraries).
   - Present a clear list of missing or recommended tools.
   - **Explanation Rule:** Whenever recommending a tool that is new or unfamiliar to the user, briefly explain in plain language: **What is it? What does it do? Why does it help here?** Ask for user confirmation before installing tools.
3. **Setup & Verification:**
   - Initialize the project scaffold, install dependencies, configure linters, type-checkers, test runners, and the design tokens from `spec/DESIGN.md`.
   - Verify that build, lint, and a smoke test pass cleanly.
   - Document all exact commands (`install`, `dev`, `test`, `lint`, `build`), versions, and folder conventions in `spec/STACK.md`.

## Phase Completion
1. Mark `spec/STACK.md` as `STATUS: APPROVED`.
2. Generate an initial atomic task breakdown in `spec/TASKS.md` (from `.workflow/templates/TASKS.template.md`).
3. Update `spec/PROGRESS.md` to phase `04-implementation` and recommend starting a fresh session for the Implementation Orchestrator.
