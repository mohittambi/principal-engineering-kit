# Principal Engineering Kit

A reusable set of Cursor rules, skills, subagents, GitHub templates, and documentation templates for building and maintaining software repositories. It is language-agnostic and works for Go, Python, TypeScript, Terraform, and other stacks.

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

Open `../my-service` in Cursor and ask:

> Use the repo-bootstrap skill to start this project. It should <describe the project and its users>.

The installer creates the target directory if necessary and copies `.cursor/`, `.github/`, and `docs/`. It does not copy this repository's README, license, or changelog, because each project needs its own.

### Installer behavior

| Command | Behavior |
| --- | --- |
| `./scripts/init-repo.sh <target>` | Copy missing files and skip existing files that differ. |
| `./scripts/init-repo.sh --dry-run <target>` | Show planned changes without writing anything. |
| `./scripts/init-repo.sh --force <target>` | Overwrite existing kit files with the versions from this kit. |
| `./scripts/init-repo.sh --help` | Show usage. |

The installer never deletes files in the target and refuses to write through symbolic links inside it. Review the resulting changes with `git diff` before committing.

### Enable pull request checks

After installing, make **Conventional Commit title** a required status check in the target repository's branch protection or ruleset. The workflow validates PR titles; combine it with squash merging if you want the same titles to become the commits on the default branch.

## Directory map

```text
.
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── .cursor/
│   ├── rules/
│   │   ├── 01-principal-code-craft.mdc
│   │   ├── 02-architecture-and-reliability.mdc
│   │   ├── 03-git-versioning-and-prs.mdc
│   │   └── 04-docs-and-benchmarks.mdc
│   ├── skills/
│   │   ├── repo-bootstrap/SKILL.md
│   │   ├── pr-authoring/SKILL.md
│   │   ├── release-versioning/SKILL.md
│   │   └── medium-article-from-pr/SKILL.md
│   └── agents/
│       ├── architect.md
│       ├── implementer.md
│       ├── reviewer.md
│       └── tech-writer.md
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

Add language-specific rules to a consuming project as separate numbered files, such as `.cursor/rules/10-go.mdc`, scoped with `globs`. This keeps shared rules easy to update.

## Contributing and license

See [CONTRIBUTING.md](CONTRIBUTING.md) for branch, commit, pull request, and versioning conventions. Released under the [MIT License](LICENSE).
