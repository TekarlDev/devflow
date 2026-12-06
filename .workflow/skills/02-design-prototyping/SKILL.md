---
name: 02-design-prototyping
description: Global design decisions, visual research, and fast zero-build throwaway prototypes to lock in look and feel.
---

# Skill: Phase 2 – Design & Throwaway Prototyping

## Prerequisite
Check `spec/SPEC.md`. If its status is not `STATUS: APPROVED`, stop immediately and refer back to Phase 1.

## Goal
Establish global visual guardrails (visual direction, color palette, typography, shapes/radii, layout density, animation style, and any 3D/canvas requirements such as Three.js) and document them in `spec/DESIGN.md` — **without** building a full application upfront.

## Workflow
1. **Research & Inspiration:**
   - Derive 2–3 fitting visual directions from `spec/SPEC.md` (target audience, platform, tone).
   - Suggest concrete style references, design systems, font pairings, and inspiration sources (e.g., Mobbin, Dribbble, Awwwards, Godly, Radix/shadcn patterns, CodePen motion examples) tailored to the project.
   - Identify any specialized visual libraries needed (e.g., Three.js, GSAP, Framer Motion, charting libraries) so Phase 3 (Bootstrap) can account for them.
2. **Zero-Build Throwaway Prototypes:**
   - Create standalone, browser-ready HTML/CSS/CDN-JS prototypes inside `spec/prototypes/` (e.g., `variant-a.html`, `variant-b.html`) using CDN resources (Tailwind CDN, Google Fonts CDN, Three.js CDN, etc.).
   - These prototypes demonstrate **only** look and feel: typography hierarchy, color tokens, buttons/inputs, card/component shapes, spacing, and micro-animations based on a representative screen from `SPEC.md`.
   - No build step, no business logic, no backend.
3. **Iteration & Lock-In:**
   - Let the user compare variants, combine favorites based on feedback, and record the final decisions (including concrete CSS variables / design tokens) in `spec/DESIGN.md`.

## Phase Completion
1. Mark `spec/DESIGN.md` as `STATUS: APPROVED`.
2. Update `spec/PROGRESS.md` to phase `03-bootstrap` and note that starting a fresh session is recommended.
