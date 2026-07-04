# GatherRoo — Project Brief

## Mission

GatherRoo is the benefit layer for every community. It helps enduring communities create and share local merchant benefits that strengthen belonging and drive measurable local visits.

GatherRoo is not a coupon marketplace, event-registration product, ticketing tool, chat app, CRM, or project-management suite.

## Customers and users

- Initial economic customer: community leaders and organizations that need recurring member value.
- Supply-side partner: local merchants seeking attributable visits and trusted community distribution.
- End user: a community member claiming and redeeming a relevant local benefit.

## Core loop

Create Community → Create Benefit → Merchant Approval → Share → Claim → Redeem → Track.

Any feature that does not strengthen this loop requires explicit evidence and approval.

## Product principles

- Leader-first workflow; merchants never create offers.
- Community identity before coupon inventory.
- Tasks should take under 30 seconds where practical.
- One obvious next action per screen.
- Merchant access should be lightweight, preferably secure magic links.
- The first community should be valuable before network effects exist.
- Do not introduce event, attendee, ticket, chat, CRM, or project-management concepts.
- Localization must be complete; never ship mixed-language screens.

## Current MVP scope

- Discover communities and benefits
- Create and manage multiple communities
- Predefined categories and multiple tags
- Add initial members by validated email rows
- Create a merchant benefit with limited editable fields
- Merchant digital approval of platform fee and community reward
- Shareable community benefit page
- Claim code and merchant redemption
- Small leader analytics and small merchant daily summary

## Business hypotheses to validate

1. Community leaders will repeatedly share merchant benefits to increase member value.
2. Merchants will approve a simple per-redemption fee for trusted local distribution.
3. Members will redeem frequently enough to create measurable merchant ROI.
4. Community rewards can reinforce leader participation without damaging trust.

## North-star and guardrails

Primary value metric: verified benefit redemptions per active community per month.

Guardrails:

- Active communities with at least one live benefit
- Claim-to-redemption conversion
- Merchant repeat participation
- Leader retention
- Support burden and fraud rate
- Gross margin per redemption

## Visual direction

Editorial, photographic, warm, and restrained. Use generous whitespace, strong typography, clear hierarchy, white cards, subtle borders, deep green as primary, and limited orange/blue support accents. Avoid visual noise and generic coupon-site aesthetics.

## Current technical direction

Next.js App Router, React, TypeScript, Tailwind CSS, and shadcn-style components. Use Supabase/Vercel when persistent production infrastructure is required. Keep dependencies and operational complexity low.

## Stage

Foundation MVP / customer-validation stage. Optimize for pilots and evidence, not broad platform expansion.

## Immediate founder question

Can one leader onboard one community, activate one merchant, and produce real redemptions within seven days without hands-on product support?

