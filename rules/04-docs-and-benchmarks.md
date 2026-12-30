# Documentation and benchmarks

Applies to: All Markdown files, everything under `docs/`, and all benchmark reports.

Write for a new contributor who knows the general technology but nothing about this project. Use plain language, active voice, and concrete details. Define uncommon abbreviations on first use. Describe only behavior that exists; put future ideas in the roadmap.

## Project README

Order the main sections as follows:

1. **What it solves.** One or two sentences on the problem and who has it, followed by what the project does. Show current status and CI badge if available.
2. **Key capabilities.** A short list of the distinguishing behavior. Skip lists of every library used.
3. **Architecture.** A Mermaid diagram showing the main components, external dependencies, and the direction of data flow, plus a few sentences explaining it. Link to `ARCHITECTURE.md`.
4. **Quickstart.** At most five commands from a clean checkout to a working result, excluding prerequisites such as installed runtimes. Show the expected output. Prefer local defaults that run without paid accounts, while clearly labeling any mock mode.
5. **Configuration.** A table with variable name, purpose, default, whether it is required, and whether it is secret.
6. **Benchmarks.** A concise summary table and a link to the full report. If no benchmark has been run, say "Not yet measured" and give the command to run it.
7. **Development.** How to run tests, lint, and build locally.
8. **Roadmap.** A short list of intended next steps, clearly separated from current features.
9. **Contributing and license.** Links to the corresponding files.

Verify the quickstart from a clean environment whenever you change it. Remove any placeholder text before the first release.

## Architecture document and ADRs

- Keep `ARCHITECTURE.md` at the repository root, based on `docs/ARCHITECTURE.template.md`. It describes the system as it exists now: context, components, main flows, contracts, data, failure modes, security, observability, and deployment.
- Write an ADR at `docs/adr/NNNN-title.md` for every non-trivial decision: choosing a datastore, protocol, or deployment model; changing a public contract; adding a significant dependency; or choosing between designs with meaningfully different costs or failure modes. Routine implementation choices do not need an ADR.
- Number ADRs sequentially starting at `0001`, using lowercase kebab-case titles, for example `docs/adr/0001-use-postgres-for-idempotency.md`. `0000-adr-template.md` is the template and is never edited into a real decision.
- Use the statuses `Proposed`, `Accepted`, `Rejected`, `Superseded by ADR-NNNN`, and `Deprecated`.
- Do not rewrite an accepted ADR to change its decision. Write a new ADR and update the old one's status to point to it. Fixing typos or adding links is fine.
- Record the alternatives that were genuinely considered and the conditions under which the decision should be revisited.

## Benchmarks

- Never invent, estimate, or extrapolate benchmark numbers. Never present numbers from another project, a vendor, or a mock run as measurements of this project.
- Use `docs/BENCHMARKS.template.md` and store reports in `docs/benchmarks/`, named `YYYY-MM-DD-short-description.md`.
- Record the commit SHA, hardware and runtime versions, exact command, dataset and its size, concurrency, warm-up period, duration or number of iterations, and whether caches were cold or warm.
- Report p50, p95, and p99 latency with units; throughput; error rate; and cost, including the pricing source and date. If a field is not applicable, write "N/A" and the reason. If it was not measured, write "Not measured".
- Compute percentiles from individual measurements or correctly merged histograms. Do not average percentiles from separate runs.
- Compare before and after under the same conditions. Run enough repetitions to judge variance, and report sample counts; p99 from a handful of requests is not meaningful.
- Separate measurements taken against mock providers from those taken against real providers. State any limitation that affects interpretation.
- When removing a negative or unexpected result, check whether it was a measurement error. Otherwise report it.

## Keeping docs accurate

- Change documentation in the same PR as the behavior it describes.
- Use relative links within the repository. Use permanent links to a commit or release tag when referring to code from an external article.
- Do not include real customer data, personal information, internal URLs, or credentials in examples. Use clearly fictitious values.
