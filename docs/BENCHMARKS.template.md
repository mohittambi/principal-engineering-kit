<!-- Copy to docs/benchmarks/YYYY-MM-DD-short-description.md. Fill in measured values only. Use "Not measured" or "N/A" with a reason instead of guessing. -->

# Benchmark: <name>

## Question

<!-- What are we measuring, and what result would change a decision? -->

## Environment

| Field | Value |
| --- | --- |
| Date | |
| Commit SHA (and whether the working tree was modified) | |
| Baseline commit SHA, if comparing | |
| Environment type (local, CI, staging, production) | |
| Hardware: CPU, cores, memory, GPU if relevant | |
| Operating system and runtime versions | |
| Dependency versions and deployment topology | |
| Load generator location and configuration | |

## Workload

| Field | Value |
| --- | --- |
| Dataset: name, version or checksum, and size | |
| Request or input distribution | |
| Concurrency and offered request rate | |
| Warm-up | |
| Duration, iterations, and number of independent runs | |
| Cache state (cold, warm, disabled) | |
| Real or mocked external dependencies | |

## Command

```bash
# Exact command used, with secrets represented by variable names.
```

## Results

<!-- Add one table or additional rows for each scenario. Keep units consistent. -->

| Scenario | Requests | p50 latency (ms) | p95 latency (ms) | p99 latency (ms) | Throughput (requests/s) | Error rate |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Baseline | | | | | | |
| Current | | | | | | |

## Cost

| Item | Measured usage | Unit price | Cost per 1,000 requests or other stated unit |
| --- | --- | --- | --- |
| | | | |

<!-- Give the pricing source and the date accessed. Distinguish measured billing data from cost calculated from measured usage. State currency. -->

## Interpretation and limitations

<!-- Explain variation between runs, bottlenecks, and anything that limits generalization. Compare only runs made under equivalent conditions. -->

## Raw output

<!-- Link to saved raw output or artifacts, after removing sensitive data. -->
