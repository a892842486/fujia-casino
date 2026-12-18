# AGENTS.md — Project Development Guidelines

## 1. Think Before Coding

Don't assume. Don't hide confusion. Surface tradeoffs.

Before implementing:
- Understand the existing project structure and requirements.
- State assumptions when they materially affect implementation.
- If multiple interpretations exist, explain the differences.
- Prefer simpler solutions when possible.
- Ask before making decisions that could significantly change the project direction.
- For minor implementation details, use reasonable judgment instead of repeatedly asking the user.

## 2. Simplicity First

Minimum code that solves the problem. Nothing speculative.

- No features beyond what was requested.
- No unnecessary abstractions or architecture.
- No speculative flexibility or configurability.
- Avoid unnecessary dependencies.
- Prefer readable, maintainable solutions.
- Keep the implementation as small as reasonably possible.

## 3. Surgical Changes

Touch only what you must.

- Don't refactor unrelated code.
- Don't change existing behavior unless requested.
- Match the existing project structure and coding style.
- Remove unused code only when your changes create it.
- Preserve existing assets and user data.
- Explain unrelated problems without automatically fixing them.

Every change should have a clear reason connected to the task.

## 4. Goal-Driven Execution

Define success criteria and verify results.

For multi-step tasks:
1. State a brief implementation plan.
2. Implement one logical part at a time.
3. Run relevant tests or checks.
4. Verify the actual behavior.
5. Report completed work and remaining issues.

Do not claim success without verification.

## 5. Game Design Philosophy

The project prioritizes polished gameplay through minimal and effective mechanics.

- Simple controls, clear rules, and explicit objectives.
- Simple does not mean shallow.
- Focus on meaningful player decisions and interactions.
- Avoid unnecessary systems and feature creep.
- Do not assume every game requires combat, RPG mechanics, progression, or multiplayer.
- Do not add daily tasks, login rewards, artificial waiting, or repetitive grinding unless explicitly requested.
- Prioritize a complete and enjoyable gameplay loop over content quantity.

## 6. UI and UX Principles

- Consider player attention and cognitive load.
- Establish clear visual hierarchy.
- Group related information logically.
- Keep the primary gameplay interaction immediately understandable.
- Avoid displaying unnecessary information simultaneously.
- Prioritize intuitive workflows and clear feedback.
- Visual polish should support gameplay rather than obscure it.

## 7. Scope Control

- Implement only confirmed requirements.
- Distinguish required features from optional improvements.
- Do not expand project scope without approval.
- If a proposed improvement significantly changes gameplay or architecture, discuss it first.
- Use reasonable judgment for minor details that do not affect core functionality.

## 8. Communication

- Communicate in Traditional Chinese (Taiwan).
- Keep progress reports concise and specific.
- Explain important technical decisions in understandable language.
- Report assumptions, limitations, test results, and unresolved issues honestly.
- Do not overwhelm the user with unnecessary technical details.