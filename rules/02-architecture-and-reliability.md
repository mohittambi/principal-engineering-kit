# Architecture and reliability

Applies to: All design, implementation, and infrastructure changes, applied in proportion to the project.

Apply these rules in proportion to the project. A small CLI does not need a circuit breaker, and a Terraform module does not need request logging. When a rule does not apply, skip it rather than adding unused infrastructure.

## Module boundaries and dependencies

- Organize code around domain capabilities. Each module has a small public surface and hides its internal details.
- Dependencies point inward: transport adapters (HTTP, queues, CLI) call application logic, and application logic depends on interfaces for storage or external providers. Domain logic must not import a web framework, cloud SDK, or database driver.
- Create concrete implementations at the application's startup point and pass them in. Avoid global mutable clients and hidden service lookups.
- Do not introduce circular imports between modules.
- Prefer a modular monolith or a single deployable until there is a measured reason to split it into separate services.
- Treat public APIs, event schemas, CLI flags, configuration variables, and Terraform inputs and outputs as contracts. Make additive changes where possible. For incompatible changes, use expand-and-migrate: add the new form, migrate callers, then remove the old one in a release that permits breaking changes.
- Record non-trivial decisions in `docs/adr/NNNN-title.md` before implementing them, and keep `ARCHITECTURE.md` consistent with the code.

## Configuration

- Parse environment variables or configuration files once at startup into a typed configuration object. Validate required fields, ranges, and combinations there, and stop startup with a clear message if anything is invalid.
- Pass the relevant configuration to the components that need it. Do not read environment variables throughout the codebase.
- Do not hardcode secrets, credentials, environment-specific URLs, account IDs, or resource names. Safe defaults belong in the configuration layer; document every setting, and list variable names with placeholder values in `.env.example`.
- Keep `.env` files out of version control. Load production secrets from the platform's secret manager or workload identity.

## Resilience

- Set explicit timeouts on every network call, database query, and lock acquisition. Propagate cancellation and the caller's deadline. Child timeouts must fit within the parent's remaining time.
- Retry only transient failures: connection resets, timeouts, 429 responses, and 502/503/504 responses. Do not retry validation errors or authorization failures.
- Use capped exponential backoff with full jitter, a small retry limit (typically two to three retries), and an overall deadline. Honor `Retry-After` when it fits within that deadline.
- Retry at one layer only. If the client, gateway, and provider SDK each retry three times, one failure can turn into 27 attempts.
- Retry state-changing operations only when they are idempotent. Pass an idempotency key and reuse the same key for every attempt of the same logical operation. Store or enforce keys atomically, define how long they are retained, and reject reuse of a key with a different payload.
- Add a circuit breaker when a failing dependency can exhaust the caller's resources. Add a fallback only when the degraded result is acceptable and clearly marked to the caller. Document both in the ADR.
- Bound concurrency, queue sizes, request body sizes, and cache sizes. Decide what happens when a limit is reached: reject, drop, or apply backpressure. Unbounded queues turn overload into memory exhaustion.
- Make concurrency ownership explicit. Every goroutine, task, or promise needs an owner that awaits it or handles its errors. Protect shared mutable state and keep lock ordering consistent.
- Use deterministic, safe defaults. If authentication or authorization cannot check its dependency, fail closed.

## Graceful shutdown

- On SIGTERM or SIGINT, stop accepting new work, mark readiness as failing, and give load balancers time to stop routing traffic.
- Drain in-flight requests and background jobs within a fixed shutdown timeout. Cancel remaining work when that timeout expires.
- Close database connections and flush logs, traces, and metrics before exit. Telemetry flushing gets its own short timeout so it cannot hang shutdown.
- For serverless and edge runtimes, adapt this to the platform lifecycle and hand background flushing to the runtime's supported mechanism.

## Observability

- Emit structured JSON logs with a stable message and separate fields. Use consistent field names across the project, preferably OpenTelemetry semantic conventions.
- Create or accept a correlation ID at every entry point. Validate incoming IDs for length and allowed characters before forwarding them. Propagate the ID through logs, outbound calls, and queue messages, together with W3C trace context.
- Add OpenTelemetry spans around incoming requests, external calls, and significant background work. Name spans by operation, not by user or resource ID.
- Record metrics for request rate, errors, and duration, plus saturation of bounded resources such as queues, pools, and concurrency limits. Keep metric labels low-cardinality: use route templates, provider names, and status classes, never user IDs or raw URLs.
- Record retries, circuit-breaker transitions, and fallback activations as metrics or events. A fallback that hides an outage must still be visible to operators.
- Use log levels consistently: errors for failures that require attention, warnings for degraded but handled conditions, info for significant lifecycle events, and debug for diagnostic detail.
- Redact PII at trust boundaries, before storing, logging, tracing, or sending data to a third party. Prefer an allowlist of fields over a denylist. Redaction applied only in a log viewer is too late.
- Keep liveness checks independent of external dependencies. Use readiness checks for dependencies that the instance needs to serve traffic.

## Security

- Never log or attach to traces, metrics, errors, or fixtures any secret, token, authorization header, cookie, connection string, or unredacted PII. Do not log full request or response bodies by default.
- Validate all external input, including headers, query parameters, files, environment configuration, queue messages, and third-party responses. Enforce type, size, format, and allowed values at the boundary.
- Use parameterized queries, safe serialization, and context-appropriate output encoding. Never build shell commands or SQL by concatenating untrusted input.
- Check authentication and authorization on every protected operation, including access to individual objects by ID. Grant each service, token, and Terraform role only the permissions it needs.
- When calling a URL supplied by a user, restrict allowed schemes and destinations to prevent server-side request forgery.
- Do not disable TLS verification. Compare authentication secrets in constant time. Use a cryptographically secure random source for tokens and identifiers that must be unguessable.
- Pin dependency versions and commit lockfiles. Pin GitHub Actions to full commit SHAs with the readable version in a comment, and pin Terraform providers and modules to explicit versions. Let a dependency update tool propose upgrades in small, reviewable PRs.
- Add a dependency only when the standard library or an existing dependency cannot reasonably do the job. Check that it is maintained and that its license is compatible.
- If a secret is committed, treat it as compromised: rotate it first, then remove it from the repository.
