# FounderOS v1.0

FounderOS is a modular operating manual for building several companies with consistent judgment. It is intentionally compact: the root `AGENTS.md` routes work to the smallest relevant rule set instead of loading one enormous prompt.

Canonical repository: [github.com/alexdhljl/FounderOS](https://github.com/alexdhljl/FounderOS)

Current release: `v1.0.0`

## Structure

- `rules/`: reusable operating modules by discipline.
- `projects/`: project-specific mission, customer, boundaries, stage, and success metrics.
- `templates/`: starter files for a new repository.

## Reuse in a new project

1. Add this repository as a Git submodule named `founderos`.
2. Run `founderos/scripts/initialize-project.ps1` or copy `templates/project-AGENTS.md` to the repository root as `AGENTS.md`.
3. Create `founderos/projects/<project>.md` from `templates/project-brief.md`.
4. Replace the active-project references in root `AGENTS.md`.
5. Add `README.md`, `ROADMAP.md`, `TODO.md`, `CHANGELOG.md`, and `PATENT.md` only where relevant.
6. Keep global rules generic; put project-specific truth in the project brief.

See [MIGRATION.md](./MIGRATION.md) for exact adoption, pinning, cloning, and upgrade commands.

## Maintenance

- Change a global rule only when it should affect every project.
- Change a project brief when the customer, product boundary, stage, or economics change.
- Prefer explicit decision records over quietly changing historical rationale.
- Review FounderOS quarterly and remove rules that do not improve decisions.
