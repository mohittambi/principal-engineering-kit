<!-- Write this for someone seeing the project for the first time. Remove these comments and shorten sections for small changes. -->

## Summary & Why

<!-- What problem does this solve, who is affected, and why now? Describe the behavior before and after. -->

Closes #

## Architecture / Trade-offs

<!-- Describe the chosen approach, the alternatives you considered, and why you chose this one. Include what this choice costs. Add a Mermaid diagram if useful. -->

ADR:

## Step-by-Step Walkthrough

<!-- Guide the reviewer through the change in reading order. Name files and symbols, and explain why each step exists. -->

1.
2.
3.

## Failure Modes

<!-- What happens on invalid input, timeout, dependency failure, or repeated requests? How will an operator notice? -->

## Verification & Benchmarks

<!-- List the exact commands and their actual results. Include benchmark environment and comparison data, or state that benchmarking was not needed. -->

| Check | Command or procedure | Result |
| --- | --- | --- |
| Tests | | |
| Lint / type checks | | |
| Benchmark | | |

## Rollback / Risk Notes

<!-- Describe compatibility, migration, and deployment risks. Explain exactly how to disable or revert this change, including data changes that a code revert would not undo. -->

## Checklist

- [ ] This PR addresses one coherent goal and is small enough to review (ideally 200–400 changed lines), or the size is justified above.
- [ ] The PR title and commits follow Conventional Commits.
- [ ] Public APIs and the reasoning behind non-obvious decisions are documented.
- [ ] Tests cover the new behavior and relevant failure cases.
- [ ] Tests, linting, and type checks pass locally or in CI.
- [ ] No secrets, personal data, or internal details are included.
- [ ] README, ARCHITECTURE.md, and ADRs are updated where needed.
- [ ] User-visible changes are recorded under `[Unreleased]` in CHANGELOG.md.
