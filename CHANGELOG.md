# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.0] - 2026-12-30

### Added

- A root `AGENTS.md` that directs coding agents to the shared rules, skill workflows, and agent roles.
- README instructions for using the kit with Claude Code, OpenAI Codex, GitHub Copilot, and other AI coding assistants.

### Changed

- Switched to a tool-agnostic layout with `AGENTS.md`, `rules/`, `skills/`, and `agents/`, so the same files work across AI coding tools.
- Moved and converted the four rules to plain Markdown in `rules/`, with each file stating what it applies to.
- Moved the skill workflows to `skills/` and the agent role descriptions to `agents/`.
- Updated `scripts/init-repo.sh` to install `AGENTS.md` and the new folders while preserving existing files unless `--force` is passed.

### Migration

- This layout change is incompatible with 0.1.0. Run the installer again, move any customizations to the new files, and update references to old paths. The installer does not delete the previous files; remove them after merging your changes.

## [0.1.0] - 2026-12-30

### Added

- Initial release of the Principal Engineering Kit for language-agnostic repository setup.
- Markdown rules for readable code, architecture and reliability, Git and pull request conventions, and documentation and benchmarks.
- Reusable skills for bootstrapping a repository, authoring pull requests, publishing semantic releases, and writing technical articles from merged work.
- Architect, implementer, reviewer, and technical writer agent roles.
- Repository pull request, feature request, and bug report templates.
- A continuous integration workflow that validates Conventional Commit pull request titles.
- Templates for architecture documents, benchmark reports, and architecture decision records.
- An installer, `scripts/init-repo.sh`, that preserves existing files by default and supports forced updates and dry runs.
- Contribution guidance, an open-source license, and instructions for the full workflow from idea to published article.

[Unreleased]: https://github.com/mohittambi/principal-engineering-kit/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/mohittambi/principal-engineering-kit/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/mohittambi/principal-engineering-kit/releases/tag/v0.1.0
