# Example: Risk Analysis

**User:** We're shipping a new payment retry feature. What are the risks?

**Copilot:**  
Main risks:
1. Duplicate charges (high)
2. Partial failures leaving inconsistent state (high)
3. Retry storms under load (medium)
4. Missing idempotency keys (high)

Recommended tests:
- Concurrent retry simulation
- Network failure mid-transaction
- Idempotency key collision
- Load test with 10x normal traffic
