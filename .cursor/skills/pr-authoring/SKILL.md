---
name: pr-authoring
description: Review the current diff, organize commits, and write a pull request description that outside open-source reviewers and readers of technical articles can understand. Use before opening or updating a pull request.
---

# Author a pull request

## 1. Inspect the complete change

Read `.cursor/rules/03-git-versioning-and-prs.mdc`. Identify the actual base branch rather than assuming it.

```bash
git status --short
git fetch origin
git log --oneline origin/main..HEAD
git diff --stat origin/main...HEAD
git diff origin/main...HEAD
git diff HEAD
```

Replace `origin/main` with the real base. Inspect untracked files separately. If there is no remote, compare against the local default branch.

Read every changed file. Check that the branch name follows `type/short-kebab-summary` and that all changes serve one goal. Remove unrelated formatting, debug code, generated artifacts, and accidental files. If unrelated fixes are necessary, put them in a separate PR.

## 2. Check size and boundaries

Count reviewable changed lines, excluding lockfiles and generated files. If the count is well above 400, look for a split into dependent PRs that each leave the project working. If the PR must stay together, explain the reason.

Check for secrets, personal data, internal URLs, and credentials in test fixtures. If you find a committed secret, stop and tell the user; deleting it in a later commit does not remove it from history.

## 3. Organize commits

Order commits so each one is understandable and keeps the project working. Prefer this logical order:

1. Contract, schema, or data-model changes.
2. Core implementation and its tests.
3. Integration with callers, configuration, and telemetry.
4. Documentation and changelog updates that span the change.

Do not separate a behavior change from its tests merely to follow this order. If commits are already clear, leave them.

Only rebase or amend commits that have not been shared, or when the user explicitly authorizes rewriting the branch. If the repository uses squash merging, the PR title becomes the final commit; still keep the branch history readable because reviewers read individual commits.

Write each commit as a Conventional Commit. Use the body to explain why a step exists when the subject alone is insufficient.

## 4. Verify

Run formatting, linting, type checks, and the relevant unit and integration tests. Run benchmarks only when the change affects performance or cost, and save results using `docs/BENCHMARKS.template.md`.

Record exact commands and actual outcomes. Distinguish tests that passed, failed, were skipped, and were not run.

## 5. Draft the description

Use `.github/PULL_REQUEST_TEMPLATE.md`. Base every statement on the final diff, the relevant ADR, and the verification output.

- **Title:** a Conventional Commit describing the whole PR.
- **Summary & Why:** describe the user's or operator's problem in plain language, what happened before, and what happens now. Link issues.
- **Architecture / Trade-offs:** explain the chosen design, at least one real alternative when a meaningful choice was made, and why it lost. Link the ADR. Add a small Mermaid diagram if the flow is hard to explain in prose.
- **Step-by-Step Walkthrough:** list the order in which to read the change. For each step, name the file or symbol and explain what it does and why. Follow the execution path rather than the alphabetical file list.
- **Verification & Benchmarks:** include commands, results, and benchmark conditions. Mention manual checks. Write "No benchmark run" if none was needed.
- **Rollback / Risk Notes:** include failure modes, compatibility, migrations, and the exact way to revert or disable the change.
- **Checklist:** check only items that are true. Mark irrelevant items as not applicable.

Scale the description to the diff. For a small fix, keep the same structure but shorten each section to a sentence or two. Remove the template's instructional comments.

## 6. Review and finish

Have the **reviewer** agent check the diff and description together. Fix discrepancies: every file or behavior named in the description must match the code, and every significant behavior in the code must be mentioned.

Save the drafted description outside the tracked source tree, for example in a temporary file. Open a draft PR only if the user has authorized publishing:

```bash
gh pr create --draft --base main --title "feat(scope): describe change" --body-file /path/to/pr-description.md
```

When later commits change the design, update the PR description as well. The final description should describe the merged result, because it remains a permanent reference.
