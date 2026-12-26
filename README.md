# AI QA Copilot

> Your always-available senior QA partner.

![AI QA Copilot](https://img.shields.io/badge/AI-Claude%20%7C%20GPT-purple)
![Status](https://img.shields.io/badge/status-active-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)

**AI QA Copilot** is a conversational quality assistant that helps you design tests, assess risk, prioritize automation, and make better quality decisions — in natural language.

---

## Screenshots

![Professional Chat](screenshots/chat-professional.jpg)

![Chat Interface](screenshots/chat-example.svg)

---

## What you can ask it

- “Generate test cases for this user story”
- “What are the biggest risks in this feature?”
- “Which modules should we automate first?”
- “Explain this failing test and suggest a fix”
- “Draft a release quality summary”
- “What edge cases am I missing?”

## Example Conversation

**You:** Generate test cases for a login feature with account lockout after 5 failed attempts.

**Copilot:**
```gherkin
Feature: Login with lockout
  Scenario: Successful login
    Given valid credentials
    When user submits the form
    Then dashboard is displayed

  Scenario: Lockout after 5 failures
    Given 5 consecutive failed attempts
    When user tries again
    Then account is locked for 15 minutes
```
Plus risk tags, priority, and automation suggestions.

See `/examples` and `/prompts` for more.

## Who it is for

- QA Leads who want to scale their thinking
- Developers who want better test coverage
- Teams adopting AI-assisted quality practices

---

**Created by Naz Tekinalp** — Building practical AI tools for quality engineering.
