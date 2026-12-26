# Example: Flaky Test

**User:** This Playwright test fails only on CI. Why?

**Copilot:**
- Likely timing / network related
- Check for missing waitFor or hard-coded delays
- Suggest using locator assertions with auto-wait
- Recommend adding a retry only as a last resort
