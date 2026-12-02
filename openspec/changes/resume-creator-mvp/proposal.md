# Resume Creator MVP

## Intent
Build a minimal Phoenix LiveView resume/CV creator with constrained, row-based editing, Scandinavian visual restraint, local persistence, and print/export.

## Scope
- Single-page LiveView editor at `/`
- Resume fields: name, headline, contact, summary, experience, education, skills
- Save/load from SQLite (single-user local document)
- Print/export via browser print stylesheet (`window.print`)
- Constrained-todo/precision UI: dense rows, hairlines, tokenized neutral palette, one primary action

## Non-goals
- Auth/multi-user accounts
- PDF generation service
- Rich text editor

## Verification
- `mix test`
- `mix precommit`
