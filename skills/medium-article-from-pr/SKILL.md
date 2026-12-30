---
name: medium-article-from-pr
description: Turn a merged pull request, its ADR, and recorded benchmark results into a human-readable engineering article for Medium. Use when drafting or revising a technical write-up based on shipped code.
---

# Write a Medium article from a pull request

## 1. Gather evidence

Read the merged PR description, review discussion, final diff, related ADRs, `ARCHITECTURE.md`, and benchmark reports. Note the PR URL, the merged commit SHA, the release tag if one exists, and the repository URL.

If the PR is not merged, do not describe it as shipped. Ask whether to wait or write explicitly about work in progress.

Build a private list of claims and their evidence:

| Claim | Evidence |
| --- | --- |
| Design decision | ADR path and status |
| Implementation detail | File and symbol at the merged commit |
| Performance or cost result | Benchmark report and conditions |

Resolve contradictions in favor of the merged code and mention them to the user. Check review comments for lessons: a rejected approach or a bug found during review often makes the article more useful.

## 2. Find one central idea

Choose a single question the article answers, such as why a particular design handles a failure safely. Aim for 1,200–2,000 words unless the subject needs more. Do not try to summarize the entire repository.

Write in the first person as the engineer who did the work. Use short paragraphs, concrete nouns, and active verbs. Explain jargon when it first appears. Avoid marketing language, exaggerated claims, and phrases such as "game-changing" or "in today's fast-paced world".

## 3. Structure the article

### Hook and problem

Open with a concrete situation: a failing request, a surprising measurement, or an operational constraint that actually appears in the source material. Explain who is affected and what the previous behavior was. End this section with the goal and the main constraint.

### Architecture and trade-offs

Describe the final design with a simple diagram or a clear textual flow. Medium does not generally render Mermaid code blocks, so provide a Mermaid source separately and mark where the rendered image should be inserted. Explain why this design was chosen, which alternatives were considered, and what the choice costs.

### Step-by-step implementation

Follow one request or operation through the code in three to five steps. Include only short excerpts, usually 5–20 lines, and explain each excerpt before or after it. Use actual code. If you simplify an excerpt, say what was omitted and preserve its behavior.

### Production benchmarks and lessons

Present measured results in a small table with the environment, dataset, concurrency, and units. Call results **production** results only if they came from a production deployment. Otherwise title the section **Benchmark results and lessons** and describe the local or test environment accurately.

If no benchmarks exist, omit numeric performance claims and state that performance has not been measured. Include limitations, remaining trade-offs, and what you would change next.

### Links and closing

End with links to:

- The repository.
- The exact pull request.
- The exact merged commit or release tag.
- The ADR at that same commit.

Use permanent GitHub links such as:

```text
https://github.com/<owner>/<repo>/pull/<number>
https://github.com/<owner>/<repo>/commit/<full-sha>
https://github.com/<owner>/<repo>/blob/<full-sha>/<path>
```

Use the project's real owner and repository; never invent URLs.

## 4. Check confidentiality and accuracy

Remove secrets, personal data, customer names, internal hostnames, and proprietary details. If the source repository is private, warn the user that readers will not be able to open the links, and do not publish private code excerpts without approval.

Compare every code excerpt and number with its source. Verify that links point to the intended files. Do not invent anecdotes, incidents, team decisions, or quotes.

## 5. Deliver the draft

Provide three title options, one subtitle, the article, any diagram source, and a separate short list of factual questions for the author. Save the draft only where the user requests; by default return it without adding it to the repository. Do not publish it. Publishing is the author's decision.
