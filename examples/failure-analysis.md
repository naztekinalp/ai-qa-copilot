# Example: Failure Analysis

**User:** This test is failing intermittently in CI. Help.

**Copilot:**
Likely causes:
1. Race condition (timing)
2. Shared test data
3. External dependency flakiness

Suggested fixes:
- Add explicit waits or retries
- Isolate test data
- Mock external services
- Check for order-dependent tests

I can also generate a more stable version of the test if you share the code.
