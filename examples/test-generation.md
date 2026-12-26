# Example: Test Generation

**User:** Generate tests for a password reset flow.

**Copilot:**

### Risks
- Token reuse
- Expired tokens
- Account enumeration

### Scenarios
```gherkin
Scenario: Successful password reset
  Given a user requests a reset
  When they use a valid token
  Then their password is updated

Scenario: Expired token
  Given a token older than 1 hour
  When the user tries to reset
  Then they see an error
```
