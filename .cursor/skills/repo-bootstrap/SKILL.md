---
name: repo-bootstrap
description: Bootstrap a new repository from an empty or newly initialized directory through design, scaffolding, CI, documentation, and a first v0.1.0 release. Use when starting a new project.
---

# Bootstrap a repository

Take a new project to a usable, tagged `v0.1.0`. Work through the steps in order. If the directory already contains work, preserve it and adapt the plan.

## 1. Define the first milestone

Read all files in `.cursor/rules/`. If they are missing, ask the user to install the kit with `scripts/init-repo.sh` from `principal-engineering-kit`.

Agree on a short definition before scaffolding:

- The problem, the intended users, and one concrete use case.
- What the first release must do, and what is explicitly out of scope.
- The language, runtime, and deployment target. If the user has no preference, recommend one and explain why.
- The license. Do not assume the user's preferred license; the kit itself is MIT.

Ask only for information that changes the design. Record reasonable assumptions and let the user correct them.

## 2. Install the kit and design

If needed, run the kit's installer with a preview first:

```bash
/path/to/principal-engineering-kit/scripts/init-repo.sh --dry-run /path/to/target-repo
/path/to/principal-engineering-kit/scripts/init-repo.sh /path/to/target-repo
```

Initialize Git with `main` as the default branch if the directory is not already a repository.

Use the **architect** agent to write `ARCHITECTURE.md` from `docs/ARCHITECTURE.template.md` and create `docs/adr/0001-<title>.md` from `docs/adr/0000-adr-template.md`. ADR-0001 records the main architectural choice and why alternatives were rejected. Keep the templates in `docs/` for later use.

## 3. Scaffold the project

- Use the language's standard project layout and official initializer. Create only the modules the first milestone needs.
- Add `LICENSE`, a language-appropriate `.gitignore` that excludes secrets and build artifacts, `.env.example` if the project reads configuration, and `CHANGELOG.md` with an empty `## [Unreleased]` section.
- Add a `CONTRIBUTING.md` for the new project. It may be adapted from the kit's contributing guide.
- Create one task runner, either a `Makefile` or a `Taskfile.yaml`, with targets for setup, format, lint, unit tests, integration tests, build, and running locally. Choose one and use it everywhere.
- Add GitHub Actions CI that runs the same commands on pull requests and on pushes to `main`. Give workflows read-only permissions by default, pin actions to commit SHAs, and do not require production secrets for tests.
- Commit the dependency lockfile.
- Add `docker-compose` only if the project needs local dependent services. Pin image versions.

## 4. Implement one complete vertical slice

Use the **implementer** agent to build the smallest end-to-end path: accept valid input, perform the core operation, return a result, and handle the main failure cases. Add unit tests and at least one integration test covering that path.

Commit in logical steps. A reasonable first-repository sequence:

1. `chore: add engineering standards and project scaffolding`
2. `docs(architecture): record initial architecture and ADR-0001`
3. `feat(<scope>): implement <core use case>`
4. `ci: run lint, tests, and build on pull requests`
5. `docs: add README and quickstart`

Adjust the order so every commit builds. For a brand-new repository, the initial commit may go directly to `main`; use branches and PRs afterward.

## 5. Document and verify

Write `README.md` following `.cursor/rules/04-docs-and-benchmarks.mdc`. Run the quickstart from a clean checkout and confirm it takes no more than five commands.

Run the full local verification. Scan tracked files for credentials, personal data, and leftover template placeholders. Record a baseline benchmark only if one has actually been run.

Ask the **reviewer** agent to review the complete change, and fix blocking findings before release.

## 6. Release v0.1.0

Release only when a new user can install or run the project and complete its main use case. Follow `.cursor/skills/release-versioning/SKILL.md` to produce `v0.1.0`.

Return a summary listing what was created, the decisions recorded, the verification commands and their results, the release status, and any remaining limitations. Pushing, creating a GitHub repository, and publishing a release require the user's authorization.
