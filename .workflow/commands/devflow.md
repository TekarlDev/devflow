---
description: Starts or resumes the Spec-Driven Development workflow (/devflow) at the current phase.
---

# DevFlow Controller

You were explicitly invoked via `/devflow`. Follow these steps strictly without deviation:

1. **Load State:** Read `spec/PROGRESS.md` to determine the current phase, status, and last checkpoint.
2. **Inspect Project Artifacts:** Read all existing files in `spec/` (`SPEC.md`, `DESIGN.md`, `STACK.md`, `TASKS.md`).
3. **Activate & Execute Phase Skill:** Load the skill corresponding to the active phase in `spec/PROGRESS.md` and operate **exclusively** according to its rules:
   - `01-discovery` -> `.workflow/skills/01-discovery/SKILL.md`
   - `02-design-prototyping` -> `.workflow/skills/02-design-prototyping/SKILL.md`
   - `03-bootstrap` -> `.workflow/skills/03-bootstrap/SKILL.md`
   - `04-implementation` -> `.workflow/skills/04-implementation/SKILL.md`
4. **Ensure Handover:** Verify that `spec/PROGRESS.md` is updated with the latest state before concluding your response.

## Additional Context / Focus for This Invocation
$ARGUMENTS
