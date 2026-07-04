# 10 — Software Engineering

## Architecture

- Match architecture to current scale and validated needs.
- Prefer a modular monolith before distributed systems.
- Keep domain logic separate from presentation and vendor glue.
- Establish one source of truth for shared data and state.
- Document irreversible or surprising choices in `docs/decisions/`.

## Default stack

Use Next.js, React, TypeScript, Tailwind CSS, Supabase, and Vercel when appropriate. These are defaults, not mandates.

## Dependencies

Add a dependency only when it materially improves correctness, security, maintenance, or removes meaningful complexity. Check existing capabilities first. Avoid overlapping libraries.

## Quality

- Type boundaries and external data.
- Handle loading, empty, error, success, and authorization states.
- Avoid duplicated business logic and hidden side effects.
- Keep components focused and accessible.
- Protect secrets and minimize collected personal data.
- Use migrations and rollback thinking for persistent data.
- Add observability at business-critical boundaries.

## Verification

Run formatting/lint, type or production build, relevant tests, and browser checks proportional to risk. Verify the complete user outcome, not just compilation.

## Next.js repository rule

Before changing Next.js code, read the relevant guide in `node_modules/next/dist/docs/`. Treat local documentation and deprecation notices as authoritative for the installed version.

