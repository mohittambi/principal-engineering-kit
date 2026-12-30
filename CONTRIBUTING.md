# Contributing

Thank you for contributing. Start with [`AGENTS.md`](AGENTS.md) when working with an AI coding assistant. This guide applies to this kit and can serve as the starting point for repositories that adopt it. For a substantial change, open an issue first so maintainers and contributors can agree on the problem before implementation.

## Branches

Create a branch from the latest default branch. Use one of these prefixes followed by a short lowercase kebab-case summary:

| Prefix | Use | Example |
| --- | --- | --- |
| `feat/` | New functionality | `feat/provider-fallback` |
| `fix/` | Bug fix | `fix/expired-cache-entry` |
| `docs/` | Documentation only | `docs/clarify-quickstart` |
| `refactor/` | Internal change without behavior change | `refactor/config-loader` |
| `perf/` | Performance improvement | `perf/reduce-query-allocations` |
| `chore/` | Maintenance | `chore/update-dependencies` |

For focused supporting work, you may also use `test/`, `ci/`, and `build/`. Release preparation uses `release/vX.Y.Z`. Keep one goal per branch.

## Commits

Follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):

```text
type(optional-scope): imperative summary
```

Examples:

```text
feat(router): add fallback for provider timeouts
fix(cache): discard expired entries on read
docs(readme): correct local startup command
```

Use `feat`, `fix`, `perf`, `refactor`, `docs`, `test`, `ci`, `build`, `chore`, `style`, or `revert`. Keep the first line within 72 characters. Explain the reason for the change in the body when it is not obvious.

Mark breaking changes with `!` and include a migration note:

```text
feat(config)!: replace legacy timeout setting

BREAKING CHANGE: Replace REQUEST_TIMEOUT with REQUEST_TIMEOUT_MS and specify the value in milliseconds.
```

Order commits as logical steps, include tests with the behavior they cover, and keep unrelated formatting or renames separate.

## Pull request size

Aim for 200–400 changed lines, excluding lockfiles, generated files, and mechanical changes. Smaller is welcome. Split larger work into a sequence of PRs, each leaving the default branch usable. If a change cannot reasonably be split, explain why in the description.

Squash merging is preferred: the PR title must follow Conventional Commits because it becomes the commit on the default branch.

## Pull request description

Use the [pull request template](.github/PULL_REQUEST_TEMPLATE.md). Write for a reviewer who has no prior knowledge of the discussion.

- **Summary & Why:** the problem, who experiences it, and what changes.
- **Architecture / Trade-offs:** the chosen approach, alternatives considered, and links to ADRs.
- **Step-by-Step Walkthrough:** the recommended reading order and the purpose of each main file or symbol.
- **Verification & Benchmarks:** exact commands and actual results. Never include estimated numbers presented as measurements.
- **Rollback / Risk Notes:** compatibility concerns, failure modes, and how to undo the change safely.

Keep descriptions proportional to the change. Update the description if the implementation changes during review.

## Review and security

Run the project's formatting, linting, type checks, and tests before requesting review. Address review comments or explain why you disagree. Never commit secrets, personal information, or confidential project details. Report security vulnerabilities privately through the repository's GitHub Security tab when private reporting is enabled.

## Versioning

Projects use [Semantic Versioning](https://semver.org/): `MAJOR.MINOR.PATCH`. Git tags add a `v` prefix, such as `v1.2.0`.

| Version | Meaning |
| --- | --- |
| `v0.1.0` | First working milestone that others can use. |
| `v0.x.0` | New feature before 1.0; also used for incompatible changes before 1.0, with migration notes. |
| `v0.x.y` | Backward-compatible fix before 1.0. |
| `v1.0.0` | First stable public contract. |
| `v2.0.0`, `v3.0.0`, … | Incompatible change to a stable public contract. |
| `v1.1.0`, `v1.2.0`, … | Backward-compatible functionality after 1.0. |
| `v1.1.1`, `v1.1.2`, … | Backward-compatible fixes after 1.0. |

Add user-visible changes to the `[Unreleased]` section of [CHANGELOG.md](CHANGELOG.md) in the same PR. Each release moves those entries into a dated section and is published as an annotated Git tag with GitHub Release notes. Published tags are never moved or reused.

For this kit, the public contract consists of installed file paths, installer options and default behavior, and the required conventions in the rules. Removing a rule file or changing the installer so it overwrites files by default would be a breaking change.

## Changes to this kit

Keep shared guidance independent of programming languages and AI coding tools. Maintain one shared copy of instructions in `AGENTS.md`, `rules/`, `skills/`, and `agents/`. Write new rules as plain Markdown with a title and an `Applies to:` line. When adding a rule, put it where the reader will encounter the decision, update `AGENTS.md` and the README map if files change, and check that cross-references between rules, skills, agents, and templates remain valid. Test installer changes with both a new directory and an existing directory containing customized files.
