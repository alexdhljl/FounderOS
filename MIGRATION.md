# FounderOS Adoption and Migration

Canonical repository: `https://github.com/alexdhljl/FounderOS`

## Add FounderOS to an existing repository

From the target repository root:

```powershell
git submodule add https://github.com/alexdhljl/FounderOS.git founderos
& .\founderos\scripts\initialize-project.ps1 -ProjectName "My Project" -ProjectSlug "my-project"
```

The script creates missing operating files without overwriting existing work.

## Pin a project to v1.0.0

```powershell
git -C founderos fetch --tags
git -C founderos checkout v1.0.0
git add .gitmodules founderos
git commit -m "adopt FounderOS v1.0.0"
```

Pinning a tag makes the project's operating rules deterministic. Use `main` only when the project should receive FounderOS changes continuously.

## Upgrade to a newer FounderOS version

```powershell
git -C founderos fetch --tags
git -C founderos checkout v1.1.0
git add founderos
git commit -m "upgrade FounderOS to v1.1.0"
```

Review the FounderOS changelog before upgrading.

## Clone a project that already uses FounderOS

```powershell
git clone --recurse-submodules <project-url>
```

For an existing clone:

```powershell
git submodule update --init --recursive
```

## Migrate a copied `founderos/` folder

1. Preserve project-specific edits by moving them into the consuming project's root `AGENTS.md` or a file under `founderos/projects/` in the canonical repository.
2. Remove the copied folder from the consuming repository.
3. Add the canonical repository as a submodule at `founderos`.
4. Pin the desired release tag.
5. Commit only `.gitmodules`, the submodule pointer, and intentional project overrides.

## Project-specific overrides

The consuming repository's root `AGENTS.md` should define precedence and reference one active brief, for example:

```text
founderos/projects/gatherroo.md
```

Current explicit user requests and project-specific rules must remain above generic FounderOS modules in precedence.

