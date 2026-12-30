<!-- Copy this file to ARCHITECTURE.md at the repository root. Replace prompts with project-specific content. Write "N/A" with a reason for sections that do not apply. -->

# Architecture

## Context and goals

<!-- What problem does the system solve, and for whom? List the main use cases and explicit non-goals. -->

## Requirements and constraints

| Requirement | Target or constraint | Source |
| --- | --- | --- |
| Traffic and data volume | | |
| Latency and availability | | |
| Consistency | | |
| Security and privacy | | |
| Cost | | |

## System overview

<!-- Replace this example with the actual components and flows. -->

```mermaid
flowchart LR
    Client[Client] --> API[API adapter]
    API --> Service[Application service]
    Service --> Store[(Storage)]
    Service --> External[External dependency]
```

## Components and repository layout

| Component or directory | Responsibility | Depends on |
| --- | --- | --- |
| | | |

<!-- State which dependency directions are forbidden. -->

## Main flows

<!-- Describe the primary request or job step by step. Include sequence diagrams for asynchronous or multi-service flows. -->

## Public contracts

<!-- Define exactly what Semantic Versioning protects: APIs, events, CLI, configuration, exported packages, or Terraform interfaces. Link to schemas. -->

## Data

<!-- Describe ownership, storage choices, schemas, retention, consistency boundaries, backups, and migrations. -->

## Configuration and deployment

<!-- Describe runtime environments, configuration sources, secret management, deployment process, and rollback. -->

## Failure modes and resilience

| Failure | Detection | System behavior | Recovery |
| --- | --- | --- | --- |
| Dependency timeout | | | |
| Duplicate request or message | | | |
| Overload | | | |
| Process termination | | | |

<!-- Record timeout budgets, retry limits, circuit breakers, idempotency guarantees, and shutdown behavior. -->

## Security and privacy

<!-- List trust boundaries, authentication and authorization, sensitive data, redaction points, and encryption. -->

## Observability

<!-- List key metrics, traces, logs, and alerts. Explain how an operator traces one request and which alerts require action. -->

## Testing strategy

<!-- Describe unit, integration, and end-to-end test boundaries and which dependencies are real in each. -->

## Decisions

<!-- Link to ADRs in docs/adr/. -->

| ADR | Decision | Status |
| --- | --- | --- |
| | | |
