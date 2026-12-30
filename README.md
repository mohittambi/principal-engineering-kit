# Principal Engineering Kit

A reusable set of engineering rules, skills, agent roles, GitHub templates, and documentation templates for building and maintaining software repositories. It works with any AI coding assistant and with Go, Python, TypeScript, Terraform, and other stacks.

The kit makes engineering decisions consistent across repositories and leaves a public record that other people can understand. Someone discovering a project through GitHub, a code review, or a technical article should be able to see what was built, why it was built that way, and how it was verified.

## Core principles

- **Readability first.** Code reads from top to bottom, uses precise domain names, and comments explain why.
- **Decide before building.** Record significant design choices and their trade-offs in architecture decision records.
- **Design for operation.** Set timeouts, bound retries, make state changes safe to repeat, and include telemetry and security from the start.
- **One understandable change at a time.** Use focused branches, logical commits, and pull requests that explain the problem and the solution.
- **Evidence over claims.** Tests, benchmarks, release notes, and articles report only what actually happened.
- **Right-size the process.** A typo fix does not need an ADR. A change to a public contract or a datastore does.

## Quickstart

Run these commands from the directory containing this kit. Bash 3.2 or later and standard Unix utilities are required.

```bash
git clone https://github.com/mohittambi/principal-engineering-kit.git
cd principal-engineering-kit
./scripts/init-repo.sh --dry-run ../my-service
./scripts/init-repo.sh ../my-service
```

Open `../my-service` with your AI coding assistant and ask:

> Read AGENTS.md and use skills/repo-bootstrap/SKILL.md to start this project. It should <describe the project and its users>.

The installer creates the target directory if necessary and copies `AGENTS.md`, `rules/`, `skills/`, `agents/`, `.github/`, and `docs/`. It does not copy this repository's README, license, or changelog, because each project needs its own.

### Installer behavior

| Command | Behavior |
| --- | --- |
| `./scripts/init-repo.sh <target>` | Copy missing files and skip existing files that differ. |
| `./scripts/init-repo.sh --dry-run <target>` | Show planned changes without writing anything. |
| `./scripts/init-repo.sh --force <target>` | Overwrite existing kit files with the versions from this kit. |
| `./scripts/init-repo.sh --help` | Show usage. |

If the target already has an `AGENTS.md` or other files in these shared folders, the installer preserves them by default. Merge the kit's instructions into your existing file, or use `--force` to replace it.

The installer never deletes files in the target and refuses to write through symbolic links inside it. Review the resulting changes with `git diff` before committing.

### Enable pull request checks

After installing, make **Conventional Commit title** a required status check in the target repository's branch protection or ruleset. The workflow validates PR titles; combine it with squash merging if you want the same titles to become the commits on the default branch.

## Use with any AI coding assistant

The kit is stored once, in plain Markdown. [`AGENTS.md`](AGENTS.md) at the repository root is the common entry point. It sends the assistant to the standards in `rules/`, the reusable workflows in `skills/*/SKILL.md`, and the role descriptions in `agents/`.

| Assistant | How to use the kit |
| --- | --- |
| **OpenAI Codex** | Open the repository. Codex reads the root `AGENTS.md` automatically. |
| **Claude Code** | Open the repository. Current versions read `AGENTS.md` when there is no `CLAUDE.md`. If the repository already has a `CLAUDE.md`, or you use an older version, add a line containing `@AGENTS.md` to `CLAUDE.md`. |
| **GitHub Copilot** | Open the repository and use Copilot Chat or Copilot's coding agent. Copilot reads `AGENTS.md`. If a Copilot mode or its settings do not load that file, attach `AGENTS.md` as context or add a reference to it in `.github/copilot-instructions.md`. |
| **Any other assistant** | If it supports `AGENTS.md`, no setup is needed. Otherwise, ask it to read `AGENTS.md` before starting, or attach that file to the conversation. For assistants that only load their own instruction file, create that file with a reference to `AGENTS.md`. |

Some assistants discover skills or custom agents only in their own configuration folders. The kit keeps one shared copy of each file. `AGENTS.md` tells the assistant where to find and read every skill and role, so the same workflow works whether or not the assistant automatically discovers those files. A single assistant can adopt each role in turn; if it supports separate agents, it can pass a file from `agents/` to that agent.

## Directory map

```text
.
├── README.md
├── AGENTS.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── rules/
│   ├── 01-principal-code-craft.md
│   ├── 02-architecture-and-reliability.md
│   ├── 03-git-versioning-and-prs.md
│   └── 04-docs-and-benchmarks.md
├── skills/
│   ├── repo-bootstrap/SKILL.md
│   ├── pr-authoring/SKILL.md
│   ├── release-versioning/SKILL.md
│   └── medium-article-from-pr/SKILL.md
├── agents/
│   ├── architect.md
│   ├── implementer.md
│   ├── reviewer.md
│   └── tech-writer.md
├── .github/
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   └── feature_request.md
│   └── workflows/
│       └── pr-hygiene.yml
├── docs/
│   ├── ARCHITECTURE.template.md
│   ├── BENCHMARKS.template.md
│   └── adr/
│       └── 0000-adr-template.md
└── scripts/
    └── init-repo.sh
```

| Component | Role |
| --- | --- |
| **Entry point** | `AGENTS.md`, the shared starting point for every AI coding assistant. |
| **Rules** | Persistent standards. The code, architecture, and Git rules apply to every task; the documentation rule applies to Markdown and `docs/`. |
| **Skills** | Repeatable procedures for bootstrapping, preparing a PR, releasing, and writing an article. |
| **Agents** | Specialized roles with defined responsibilities and outputs. The reviewer is read-only. |
| **GitHub templates** | Collect consistent information from contributors and validate PR titles in CI. |
| **Documentation templates** | Give architecture documents, benchmark reports, and ADRs a consistent structure. |

## From idea to published article

```mermaid
flowchart LR
    Idea[Idea or issue] --> ADR[Architect: architecture and ADR]
    ADR --> Code[Implementer: code and tests]
    Code --> PR[PR authoring and review]
    PR --> Release[Versioned release]
    Release --> Article[Medium article]
```

1. **Idea.** Capture the problem in a feature request or bug report. For a new project, start with `repo-bootstrap`.
2. **Design and ADR.** The **architect** clarifies requirements, defines contracts and failure modes, updates `ARCHITECTURE.md`, and writes an ADR for each significant decision.
3. **Implementation.** The **implementer** builds the design in small steps with tests, following the code and reliability rules.
4. **Pull request.** Use `pr-authoring` to inspect the diff, organize commits, and write the description. The **reviewer** checks both the code and the explanation. Merge after CI passes.
5. **Release.** Use `release-versioning` to choose the Semantic Version, update the changelog, verify CI, create an annotated tag, and publish release notes.
6. **Medium article.** Use `medium-article-from-pr`, optionally with the **tech-writer**, to turn the merged PR, ADR, and benchmark report into an article with links to the exact code.

Small fixes can go directly from implementation to a PR. The same rules still apply, with less ceremony.

## Customizing and updating

Change shared standards in this repository first, then run the installer again in consuming projects. Preview with `--dry-run --force` to see which files would change. If a project has customized a kit file, merge those changes manually instead of forcing an overwrite.

Add language-specific rules to a consuming project as separate numbered Markdown files, such as `rules/10-go.md`. Start each file with a title and an `Applies to:` line that describes its scope, then reference it from the project's `AGENTS.md`. This keeps shared rules easy to update.

### Updating a project installed from 0.1.0

Version 0.2.0 moves the rules, skills, and agent roles to the top-level `rules/`, `skills/`, and `agents/` folders and converts the rules to plain Markdown. The installer never deletes files. After running it, copy any custom changes from the previous folders into the new files, update any links in your project's own documentation, and remove the previous kit files to avoid conflicting instructions.

## Contributing and license

See [CONTRIBUTING.md](CONTRIBUTING.md) for branch, commit, pull request, and versioning conventions. Released under the [MIT License](LICENSE).
