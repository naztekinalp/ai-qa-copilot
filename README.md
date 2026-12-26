# AI QA Copilot

> Senior QA thinking, available on demand.

![AI QA Copilot](https://img.shields.io/badge/AI-Claude%20%7C%20GPT-purple)
![Status](https://img.shields.io/badge/status-active-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)

**AI QA Copilot** is a conversational quality partner that helps teams design better tests, surface real risks, prioritize automation, and make clearer quality decisions — without waiting for a senior QA to be free.

Designed for teams already using Claude Code, ChatGPT, or similar LLMs in their daily workflow.

---

## Screenshots

![Professional Chat](screenshots/chat-professional.jpg)

---

## What it does well

- Turns user stories into structured, risk-aware test cases (Gherkin + tables)
- Performs practical risk analysis with business impact
- Suggests automation priority based on risk and change frequency
- Explains failing tests and proposes next steps
- Drafts release quality summaries stakeholders can actually read
- Highlights missing edge cases

## Example

**You:** Generate test cases for a login feature with account lockout after 5 failed attempts.

**Copilot** produces:
- Full Gherkin scenarios (happy path, lockout, recovery, brute-force protection)
- Priority and risk tags
- Automation recommendations
- Security and edge-case considerations

See `/examples` and `/prompts` for ready-to-use templates.

## Why it exists

Senior QA judgment is scarce. This project packages practical patterns, prompts, and examples so teams can raise the quality of their test design and risk thinking even when a dedicated senior is not in the room.

## How to use

1. Copy a prompt from `/prompts`
2. Paste into Claude Code / Claude / ChatGPT
3. Add your user story, diff, or failing test
4. Get structured, actionable output

Works especially well alongside Playwright and TypeScript projects.

## Who it's for

- QA Leads who want to scale their thinking across more features
- Developers practicing shift-left testing
- Teams building AI-assisted quality workflows

## Roadmap

- Lightweight web chat interface
- Direct Jira / Linear / GitHub Issues integration
- Shared team prompt library
- Codebase-aware suggestions

---

**Naz Tekinalp**  
QA Lead & Project Manager focused on practical AI-native quality engineering.
