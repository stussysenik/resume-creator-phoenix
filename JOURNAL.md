# Journal

## 2026-12-02 - Resume Creator MVP

- Intent: Build a minimal Phoenix LiveView resume/CV creator using constrained-todo precision patterns and Scandinavian design restraint.
- Decision: Use SQLite via Ecto for a single local resume record; LiveView for in-place editing; browser print stylesheet for PDF/export to avoid extra dependencies.
- Design: Neutral alpha-black tokens, hairline-separated rows, dense two-column editor/preview, one primary save action, print-only resume document.
- Evidence: `mix test` (6 tests, 0 failures, seed 525661), `mix precommit` (compile warnings-as-errors, deps.unlock --unused, format, test: 6 tests, 0 failures, seed 408157).
- Notes: "Constrained-todo" interpreted as OpenTodo-style precision constraints (rows, hairlines, tokenized chrome, tight interface budget) because no local "constrained-todo" design-system package was found.

## 2026-12-02 - CV Template + Harvard/Yale Coverage

- Intent: Add CV template and expand fields to cover common Harvard/Yale resume/CV guidance.
- Research: Harvard MCS resume guide/templates (contact, education, experience, leadership/activities, skills/interests; action verbs, quantify, reverse chronological, no pronouns/photo/references by default; optional categories). Harvard GSAS CV guide (contact, education, research, teaching, publications, presentations, honors/awards/grants, service, skills, references; reverse chronological; field conventions). Yale OCS academic CV (contact, education, research interests/profile, publications, presentations, teaching, grants/fellowships, awards, service, affiliations/skills/languages, references) and Yale CV handout (education, honors/awards, grants/fellowships, research/teaching experience, publications, presentations, professional/leadership/service, skills, interests, references).
- Decision: Keep one local resume record, add `template` enum (`resume|cv`) and comprehensive text sections; render CV-only academic sections conditionally; keep print/export and minimal design system.
- Evidence: `mix test` (7 tests, 0 failures, seed 885749), `mix precommit` (7 tests, 0 failures, seed 224266).
- Caveat: Guides vary by field/country; fields are comprehensive and optional, not all mandatory.
