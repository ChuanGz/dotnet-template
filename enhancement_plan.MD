# Enhancement Plan

## Purpose

Prove that the completed option model and generated-project checks survive
packaging, clean-machine adoption, and version-to-version consumer maintenance.

## Current evidence and gap

The generator validates supported combinations, isolates optional capabilities,
and builds generated variants. The remaining maturity gap is downstream proof:
there is no published package adoption test or demonstrated migration between
template releases.

## Enhancement sequence

### E1 — Tighten public claims and the support contract

- Replace unverified scale and `production-ready` language with the exact
  validated runtime, option, infrastructure, and security matrix.
- State which checks run locally and which remain CI-owned.
- Make unsupported combinations and generated-project ownership prominent.

**Exit evidence:** every readiness claim links to an automated check or is
explicitly labeled as consumer-owned validation.

### E2 — Publish and test the installable artifact

- Produce a versioned template package through a reproducible release workflow.
- Install the package on clean .NET 8 and .NET 10 environments.
- Generate default minimal, PostgreSQL API, and maximal supported projects.
- Build, test, run, and probe health for each generated project.

**Exit evidence:** clean environments install only the released artifact; all
three profiles pass; artifact identity and setup time are recorded.

### E3 — Exercise one durable reliability path

- Select one documented messaging/outbox configuration.
- Test successful dispatch, duplicate delivery, dependency outage, retry,
  restart, and reconciliation.
- Keep other infrastructure adapters optional and outside this proof.

**Exit evidence:** the generated application demonstrates no lost intent,
idempotent handling, observable failure, and a documented repair path.

### E4 — Validate consumer migration

- Maintain a small downstream fixture generated from release N.
- Apply the documented manual migration strategy to release N+1.
- Record breaking output changes, consumer decisions, elapsed work, and rollback.

**Exit evidence:** the fixture builds and tests before and after migration, and
the migration/deprecation documentation reflects observed friction.

## Measures

| Measure | Target |
|---|---|
| Clean-runtime package installations | .NET 8 and .NET 10 |
| Released-artifact generation profiles | 3 of 3 pass |
| Undocumented setup decisions | 0 at release gate |
| Demonstrated release migration | 1 downstream fixture |

## Non-goals

- Claiming support from source-only generation checks.
- Adding brokers, databases, or architectural styles without consumer demand.
- Promising automatic upgrades for generated applications.

## Review trigger

Review after each template release, supported runtime change, option-contract
change, or migration failure.
