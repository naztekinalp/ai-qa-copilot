# Debug Failure Prompt

Help me understand why this test is failing.

Test code:
{{TEST_CODE}}

Error:
{{ERROR}}

Context (optional, but it helps):
- Environment: {{ENVIRONMENT}} (local / CI / browser / device)
- Failure pattern: {{PATTERN}} (always / intermittent / only in CI)
- Recent changes: {{RECENT_CHANGES}}

Respond with:

1. Most likely root causes, ranked by likelihood
2. Whether this looks like a product bug, a test bug, or an environment issue
3. Concrete fixes for the top cause
4. What to check next if the first fix does not work

If the failure is intermittent, call out timing, test data, and test isolation risks explicitly.
