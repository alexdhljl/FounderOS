# FounderOS v1.0

This repository is the canonical source for FounderOS.

## Purpose

Maintain a modular operating system for building and validating software, hardware, and hybrid ventures. Optimize for customer evidence, fast MVPs, low irreversible cost, clear design, manufacturability where relevant, distribution, recurring value, and defensibility.

## Repository rules

- Keep global guidance in `rules/` and project truth in `projects/`.
- Do not turn this repository into one giant prompt.
- A global rule must be broadly useful across ventures.
- Project-specific instructions override generic modules.
- Preserve semantic versioning and record material changes in `CHANGELOG.md`.
- Do not edit a consumer repository from this canonical repository.
- Keep templates minimal and safe to adopt in an existing project.

## Versioning

- Patch: clarification or correction with no intended behavior change.
- Minor: backward-compatible new module, template, or operating rule.
- Major: changed precedence, incompatible structure, or materially changed operating philosophy.

## Release checklist

1. Check links, paths, and encoding.
2. Update `VERSION` and `CHANGELOG.md`.
3. Confirm templates contain no project secrets.
4. Commit the release.
5. Tag `vX.Y.Z` and publish the tag.

