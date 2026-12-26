# AI QA Copilot

> Your always-available senior QA partner.

![AI QA Copilot](https://img.shields.io/badge/AI-Claude%20%7C%20GPT-purple)
![Status](https://img.shields.io/badge/status-active-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)
![TypeScript](https://img.shields.io/badge/language-TypeScript-blue)

**AI QA Copilot** is a conversational quality assistant that helps you design tests, assess risk, prioritize automation, and make better quality decisions — in natural language.

Built for teams that use **Claude Code**, ChatGPT, or any LLM in their daily QA workflow.

---

## Screenshots

![Chat Interface](screenshots/chat-example.svg)

![Interface](screenshots/chat.svg)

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

## Why it exists

Senior QA thinking is expensive and not always available. AI QA Copilot brings that thinking to every feature, every release, and every team member.

## Core Capabilities

- Test case generation (Gherkin + table)
- Risk analysis with business impact
- Automation prioritization
- Failure explanation & debugging hints
- Release readiness commentary
- Structured, actionable output

## Using with Claude Code

1. Copy a prompt from `/prompts`
2. Paste it into Claude Code (or any Claude chat)
3. Add your user story, diff, or failing test
4. Get structured, ready-to-use output

Works especially well alongside Playwright and TypeScript projects.

## Prompt Library

All system prompts are included so you can use them directly in:
- Claude / Claude Code
- ChatGPT
- Your own agent
- CI or review workflows

See `/prompts` for ready-to-copy templates.

## Examples

- `examples/risk-analysis.md` — Payment method risks
- More in `/examples`

## Roadmap

- [ ] Web chat interface
- [ ] Jira / Linear / GitHub Issues integration
- [ ] Memory of past decisions
- [ ] Codebase-aware suggestions
- [ ] Team shared knowledge base

## Who it's for

- QA Leads who want to scale their thinking
- Developers who want better test coverage without a full QA team
- Teams adopting AI-assisted quality practices (especially with Claude Code)

---

**Created by Naz Tekinalp** — Building practical AI tools for quality engineering.
