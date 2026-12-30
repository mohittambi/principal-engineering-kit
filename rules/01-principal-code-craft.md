# Code craft

Applies to: All code changes, including application code, tests, scripts, and infrastructure.

Write code so that an engineer who has never seen this repository can read a module once, from top to bottom, and explain what it does. Optimize for the next reader, not for the shortest diff. Follow the idioms and formatter of the language already used in the repository; the examples below only illustrate the rules.

## Structure the code as a story

- Put the main entry point first, followed by the helpers it calls, in the order they are used. The entry point should read like a summary of the operation.
- Reject invalid input at the start with guard clauses and early returns. Keep the successful path at the lowest indentation level.
- Give each function one job and one level of abstraction. As a rough guide, aim for fewer than 40 lines and no more than two levels of nesting. Extract a named helper when doing so explains a step; do not split a short, linear sequence that is easier to read in place.
- Prefer intermediate variables with meaningful names over dense one-liners. A ternary is fine for a single choice; do not nest them.
- Introduce an interface only at a real boundary: an external dependency, a second implementation that already exists, or a test seam that is actually needed. Duplicating a few lines twice is cheaper than the wrong abstraction. Generalize when the third case shows the shared pattern.
- Keep functions free of hidden side effects where practical. If a function changes state or performs I/O, say so in its name.
- Avoid deep inheritance and metaprogramming. Prefer plain data and composition.

```typescript
// Read top to bottom: reject bad input, compute the result, then return it.
export function calculateRefund(payment: Payment, requestedAmountCents: number): Refund {
  if (!Number.isInteger(requestedAmountCents) || requestedAmountCents <= 0) {
    throw new InvalidRefundError("Refund amount must be a positive whole number of cents");
  }
  const refundableAmountCents = payment.capturedAmountCents - payment.refundedAmountCents;
  if (requestedAmountCents > refundableAmountCents) {
    throw new InvalidRefundError(`Refund exceeds the refundable balance of ${refundableAmountCents} cents`);
  }

  return {
    paymentId: payment.id,
    amountCents: requestedAmountCents,
    isFullRefund: requestedAmountCents === refundableAmountCents,
  };
}
```

## Name things precisely

- Use the domain's vocabulary consistently. If the product calls something an invoice, do not also call it a bill or a record. Avoid vague names such as `data`, `info`, `item`, `temp`, `result2`, `handle`, and `processData`; add the domain noun (`invoicePayload`, `validateInvoice`).
- Use nouns for types and values, and verb phrases for functions: `Invoice`, `overdueInvoices`, `findOverdueInvoices`. Collections are plural: `providers`, not `providerList`, unless the data structure itself matters.
- Start booleans with `is`, `has`, `should`, or `can`, adapted to the language's casing: `isExpired`, `has_permission`, `ShouldRetry`, `CanFailover`. Avoid negatives such as `isNotDisabled`, which produce double negatives in conditions.
- Include units in every numeric value whose unit is not obvious from its type: `timeoutMs`, `maxRetries`, `tokenBudget`, `payloadSizeBytes`, `amountCents`. For Go, a `time.Duration` carries its own unit, so the name can omit it. State a consistent definition when naming limits; in this kit, `maxRetries` means attempts after the first one.
- Use single-letter names only for short, obvious loop indexes or idiomatic Go receivers (`g *Gateway`). Inside a long loop body, name the index after what it indexes.
- Use explicit word spelling and consistent acronym casing. Follow the language convention: Go uses `userID`; TypeScript and Python should use one project-wide convention.
- Replace unexplained literals with named constants. `0`, `1`, and empty values used for their obvious meaning do not need names.

## Declare variables deliberately

- Declare each variable as close as possible to its first use, in the narrowest scope that needs it.
- Default to immutable bindings: `const` in TypeScript, `final` in Java, tuples or frozen dataclasses in Python, and values that are not reassigned in Go. Reassign only when the operation genuinely accumulates or updates state.
- Do not reuse one variable for unrelated meanings across a function.
- Use specific types at public boundaries. When a function takes more than three or four arguments, or several arguments of the same type, group related ones into a named struct or options object.
- Use an enum or a union instead of passing bare booleans whose meaning is unclear at the call site.

## Comment on why

- Write comments for the reasoning a reader cannot recover from the code: invariants, ordering constraints, trade-offs, upstream quirks, and non-obvious edge cases.
- Do not narrate syntax. Delete comments like `// increment i` or `// get the user` above `getUser()`. If the code itself needs a comment to say what it does, rename or restructure it first.
- Write a brief doc comment for every exported function, class, type, module, and Terraform module. State what it does, important preconditions, what it returns, and which errors callers must handle. Start Go doc comments with the identifier's name.
- When a performance trick makes code less obvious, explain the constraint and link to the benchmark that justifies it.
- Mark deferred work as `TODO(<issue-or-owner>): <what remains and why>`. Remove commented-out code; Git history keeps it.
- Update comments in the same change as the code they describe. A stale comment is worse than none.

```go
// Retrying this POST is safe only because the provider stores idempotency keys
// for 24 hours. Do not reuse this client for providers without that guarantee.
```

## Handle errors explicitly

- Validate external input at the boundary and fail before any state changes.
- Wrap errors with the operation that failed and a safe identifier, while preserving the original cause: Go `fmt.Errorf("load invoice %s: %w", invoiceID, err)`, Python `raise InvoiceLoadError(...) from err`, TypeScript `new Error(..., { cause })`.
- Never silently swallow an error. Handle it, return it, or, if ignoring it is intentional, explain in a comment why that is safe. Avoid empty `catch` blocks, bare Python `except:`, and discarded Go errors with `_`.
- Log an error once, at the layer that makes a decision about it. Logging and returning the same error at every layer creates duplicate alerts.
- Return typed or distinguishable errors when callers need to react differently. Do not make callers parse error message strings.
- Never use exceptions for normal control flow, and never return a misleading default value to hide a failure.
- Release files, locks, connections, and subscriptions on every path with `defer`, context managers, or `finally`.

## Test with the code

- Add or update tests for every behavior change. Name tests after the scenario and expected behavior, such as `rejects refund larger than remaining balance`.
- Cover the main success path, invalid input, boundaries, and dependency failures. Use table-driven or parameterized tests when several cases share the same setup.
- Test observable behavior rather than private implementation details. Keep tests deterministic: control time, randomness, and external services.
