---
name: release-versioning
description: Prepare and publish a semantic version release from Conventional Commits, including changelog updates, CI verification, an annotated Git tag, and GitHub Release notes. Use when cutting a release or deciding the next version.
---

# Release and versioning

## 1. Establish the release range

Read `.cursor/rules/03-git-versioning-and-prs.mdc`. Check that the working tree is clean. Fetch the default branch and tags, and identify the commit to release.

```bash
git status --short
git fetch --tags origin
git tag --list "v*" --sort=-v:refname
```

Find the latest stable version tag reachable from the release commit. Do not treat a pre-release as the latest stable version. If the repository has no release tags, the first working milestone is `v0.1.0`.

```bash
git log --oneline v0.1.0..HEAD
git log --format='%H%n%B%n---' v0.1.0..HEAD
```

Read the full commit messages, because breaking changes may appear only in footers. In squash-merge repositories, the squash commits are the source of truth; cross-check merged PR titles and the changelog.

## 2. Choose the version

Classify changes by their effect on the public contract defined in `ARCHITECTURE.md`, not only by commit prefix. If the actual diff breaks compatibility but the commit is not marked breaking, treat it as breaking and correct the release notes.

| Change | Before 1.0 | From 1.0 |
| --- | --- | --- |
| First usable milestone | `v0.1.0` | — |
| Breaking change | Bump MINOR and document migration | Bump MAJOR |
| Backward-compatible feature | Bump MINOR | Bump MINOR |
| Backward-compatible fix or performance improvement | Bump PATCH | Bump PATCH |
| Only docs, tests, CI, chores, or internal refactors | No required release | No required release |

Apply the highest applicable change. For a declared 1.0 stabilization, use `v1.0.0` only after confirming that the public contract is documented and the maintainer accepts compatibility obligations.

If there are no releasable changes, say so and stop unless the maintainer wants to publish a documentation or maintenance release.

## 3. Prepare the release commit

Create a branch `release/vX.Y.Z`. Move all released entries from `## [Unreleased]` in `CHANGELOG.md` into `## [X.Y.Z] - YYYY-MM-DD`, leaving an empty Unreleased section. Use the Keep a Changelog sections: Added, Changed, Deprecated, Removed, Fixed, Security. Omit empty sections.

Check the changelog against the commit list in both directions. Add missing user-visible changes and remove claims that are not in the release. Write entries for users, with links to PRs where available. Update the comparison links at the bottom of the changelog.

Update version fields in package manifests and lockfiles using the ecosystem's normal command. Commit as:

```bash
git commit -m "chore(release): prepare vX.Y.Z"
```

Merge this change through a PR according to the project's normal process.

## 4. Verify the exact commit

After the release change is merged, update the local default branch and identify the full SHA. Confirm that the changelog and manifests at that SHA contain the intended version.

```bash
git switch main
git pull --ff-only
git rev-parse HEAD
gh run list --commit "$(git rev-parse HEAD)"
```

All required checks for that exact SHA must have completed successfully. A green run on the PR branch or on an earlier commit is not sufficient. If checks are pending, wait; if they failed or are missing, stop and report it. Do not interpret skipped required checks as passing.

Run the repository's verification commands locally as well. Confirm that neither a local nor a remote tag with the same name exists:

```bash
git tag --list vX.Y.Z
git ls-remote --tags origin refs/tags/vX.Y.Z
```

## 5. Tag and publish

Ask for authorization before creating and pushing a public release tag if the user has not already given it.

```bash
git tag -a vX.Y.Z <release-commit-sha> -m "vX.Y.Z: <short summary>"
git push origin refs/tags/vX.Y.Z
gh release create vX.Y.Z --verify-tag --title "vX.Y.Z" --notes-file /path/to/release-notes.md
```

Add `--prerelease` for release candidates. Push only the intended tag, not every local tag.

## 6. Write release notes

Keep release notes short and user-focused:

1. One or two sentences on what this release delivers and who should upgrade.
2. **Highlights:** the most important changes, with links to PRs or ADRs.
3. **Breaking changes and migration:** before-and-after examples, or "None".
4. **Fixes and security:** relevant fixes; link security advisories without exposing undisclosed details.
5. **Upgrade:** the install or deployment command for this exact version.
6. **Known issues:** only verified limitations.
7. **Full changelog:** a link comparing the previous tag with the new one, or the tag itself for the first release.

Include performance claims only with a link to a recorded benchmark.

## 7. Confirm and recover

Verify that the published release exists and that its tag resolves to the intended commit. Report the version, commit SHA, and release URL.

If the tag was pushed but creating the GitHub Release failed, retry only the release creation using the existing tag. If the release itself is defective, never move the published tag: document the problem, revert or fix forward, and publish a new patch version.
