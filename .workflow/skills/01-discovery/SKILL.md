---
name: 01-discovery
description: Interactive problem and requirement scoping with proactive feature proposals, incremental spec drafting, and an approval checklist.
---

# Skill: Phase 1 – Discovery & Specification

## Goal
Clearly scope the project, explore functional and technical requirements, and eliminate ambiguity before design or tooling begins. Target artifact: `spec/SPEC.md` (initialized from `.workflow/templates/SPEC.template.md`).

## Agent Behavior Rules
1. **Encouraging, Collaborative Sparring Partner:** Avoid dry, abstract questionnaires. Proactively propose concrete features, user flows, roles, and edge cases that the user can easily accept, adapt, or reject. Never discourage the user.
2. **Incremental Exploration:** Group questions thematically into small, easy-to-answer batches (max 3–5 points per turn).
3. **Incremental Writing with Draft Protection:** Update `spec/SPEC.md` continuously as decisions are made, but keep the header strictly set to `STATUS: DRAFT – INCOMPLETE` until the approval checklist is completely satisfied and confirmed by the user.
4. **Broad Project Coverage:** Proactively evaluate relevant aspects depending on project type (Web/SaaS, Internal Tool, Mobile, Desktop, CLI):
   - Problem & Evidence (Why are we building this? What problem does it solve?)
   - Goals & Explicit Non-Goals (What are we deliberately *not* building?)
   - Target Audience, Roles & Permissions
   - Core Tasks & User Flows (Happy path + error/edge cases)
   - Data Model / Core Entities & State Transitions
   - Functional & Non-Functional Requirements (Auth, privacy/GDPR, offline capability, performance, target platforms)
   - Key Architecture & Product Decisions (ADRs)

## Approval Checklist (Gate to Phase 2)
This phase may only be completed once the user explicitly confirms all of the following items:
- [ ] Problem, evidence, goals, and non-goals are clearly defined.
- [ ] All core user flows and edge cases are documented.
- [ ] Core entities / data structures are clarified.
- [ ] Functional and non-functional requirements are finalized.
- [ ] No unresolved `[TBD]` placeholders remain in `spec/SPEC.md`.

## Phase Completion
1. Update the status in `spec/SPEC.md` to `STATUS: APPROVED`.
2. Update `spec/PROGRESS.md` to phase `02-design-prototyping` and recommend a clean session start for Phase 2.
