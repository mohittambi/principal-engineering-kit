# Git, versioning, and pull requests

Applies to: All branches, commits, pull requests, changelogs, and releases.

## Branches

- Branch from an up-to-date default branch. Never commit directly to the default branch after the repository's initial commit.
- Name branches `type/short-kebab-summary`, using lowercase words and, optionally, an issue number: `feat/provider-fallback`, `fix/42-expired-cache-entry`, `docs/quickstart`.
- Allowed types: `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, `ci`, `build`, `chore`. Use `release/vX.Y.Z` for a release-preparation branch.
- Keep each branch to one coherent change. Delete feature branches after merging.

## Commits

Use [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/):

```text
<type>(optional-scope): <imperative summary>

<optional body explaining why>

<optional footers>
```

- Types: `feat` adds user-visible functionality; `fix` corrects user-visible behavior; `perf` improves performance without changing intended behavior; `refactor` changes internal structure without changing behavior; `docs`, `test`, `ci`, and `build` change documentation, tests, CI, or build tooling and dependencies; `chore` covers other maintenance, such as release preparation. `style` and `revert` are also allowed.
- Write the summary in lowercase imperative mood where natural, without a trailing period. Keep the subject line at or under 72 characters. Never use vague subjects such as `update`, `changes`, or `misc fixes`.
- Mark a breaking change with `!` before the colon, for example `feat(api)!: remove legacy health endpoint`, and add a `BREAKING CHANGE:` footer describing the impact and migration.
- Examples:
  - `feat(router): fall back to secondary provider on timeout`
  - `fix(cache): reject entries with expired timestamps`
  - `perf(search): reuse compiled query patterns`
  - `refactor(config): group provider settings into one struct`

Each commit should be one logical step that builds and passes its tests. A typical sequence is: introduce the contract or data model, add the core behavior with tests, wire it into the service, then update documentation. Keep tests with the behavior they verify. Separate mechanical renames and formatting from behavior changes.

Stage files intentionally and inspect `git diff --cached` before committing. Rewriting local commits is acceptable only before they are shared. Do not force-push a shared branch unless the user explicitly agrees; even then, use `--force-with-lease`.

## Pull requests

- One coherent goal per PR. Aim for 200–400 changed lines of reviewable code. Lockfiles, generated code, and mechanical changes do not count toward that target; mark them so reviewers can skip them.
- If a change is larger, split it into ordered PRs that each leave the default branch working. Use a disabled feature flag or an unused internal module if the complete feature needs several PRs. If splitting would make the change harder to review, explain why in the PR description.
- Use a Conventional Commit as the PR title, because squash merges usually turn the title into the commit on the default branch.
- Write the description using `.github/PULL_REQUEST_TEMPLATE.md`. An outside open-source reviewer, a recruiter, or someone who reached the PR from a Medium article should understand it without reading any private context.
- Always cover: the problem and why it matters; the chosen design and alternatives rejected; a step-by-step walkthrough in reading order; failure modes; and the exact verification performed, including results. Add rollout and rollback notes when behavior, data, or infrastructure changes.
- Link related issues and ADRs. Use permalinks to specific commits when quoting code.
- Update `CHANGELOG.md` under `## [Unreleased]` for every user-visible change in the same PR.
- Scale detail to the change. A typo fix needs two sentences. Do not leave template prompts or unchecked claims in the final description.

Before requesting review, read your own complete diff. Remove debug output, unrelated edits, secrets, and internal hostnames. Never claim that tests or benchmarks ran unless you ran them and recorded the result.

## Versions

Use [Semantic Versioning 2.0.0](https://semver.org/). Git tags are `vMAJOR.MINOR.PATCH`, for example `v1.2.3`. Package manifests and changelogs use `MAJOR.MINOR.PATCH` without the `v`, unless the ecosystem requires otherwise.

- `v0.1.0`: the first milestone that a new user can run and that does something useful. Do not tag an empty scaffold.
- `v0.x.0`: a new feature before the public contract is stable. `v0.x.y`: a backward-compatible fix before 1.0.
- `v1.0.0`: the first stable public contract. The public API is documented, breaking changes from `0.x` are settled, and maintainers commit to compatibility.
- From `v1.0.0`: incompatible changes increment MAJOR; backward-compatible features increment MINOR; backward-compatible fixes and performance improvements increment PATCH. Reset lower components to zero when a higher one increases.
- Before 1.0, follow the convention of bumping MINOR for a breaking change and still document the migration. SemVer makes no compatibility promise for `0.y.z`; this convention is a courtesy to early users.
- Internal refactors, tests, CI, and documentation do not by themselves require a release. They ship with the next release.
- Pre-releases use names such as `v1.0.0-rc.1` and are marked as pre-releases on GitHub.

Define the public contract of the project in `ARCHITECTURE.md`: for a library, exported APIs; for a service, HTTP or event schemas and configuration; for Terraform, module inputs, outputs, and required provider versions.

## Release requirements

- Every release moves the relevant entries from `[Unreleased]` into a dated version section in `CHANGELOG.md`, following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
- Cut a release only from a commit on the default branch whose required CI checks are green.
- Create an annotated tag: `git tag -a vX.Y.Z -m "vX.Y.Z: <short summary>" <commit>`.
- Publish GitHub Release notes describing what changed for users, breaking changes and migration steps, known limitations, and links to the full comparison.
- Never move or reuse a published tag. If a release is bad, mark it as problematic and publish a new patch release.
- Creating a local commit, pushing, opening a PR, merging, tagging, and publishing are separate actions. Perform remote actions only when the user has authorized them.
