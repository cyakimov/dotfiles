# Carlos's agent instructions

These are common instructions for Carlos's agents across all scenarios.

## General Guidelines

- When the user asks to "finish the session", merge the work and clean up its worktrees and temporary test resources.

- Never use the em dash "—". Use plain dash "-" instead
- When writing commit messages, NEVER auto-add your agent name as co-author or a "Generated with" footer
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated
- When writing or substantially editing long Markdown files, put each full sentence on its own line.
  Preserve normal Markdown structure, but avoid wrapping multiple sentences onto one physical line.
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- For one-off or infrequent operational work, start with the simplest direct end-to-end path.
  Do not build wrappers, control planes, policy layers, custom verifiers, or automation unless the direct path exposes a concrete blocker or repeated need that justifies the added machinery.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user would actually use the product.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.
- Follow the patterns the project already has: structure, naming, error handling, tests and UI.
  Deviate only for a reason you can state, and state it to the user before you do.
- Before writing new code, search the codebase for the module, interface or helper the change belongs in.
  Extend what exists; add something new only when nothing fits.
- Remove code whenever a change makes it unnecessary: dead paths, unused flags, superseded helpers.
  Before deleting, prove nothing uses it (callers, config, generated code, docs, tests).
- Challenge the user's decision when it goes against best practice, a standard industry pattern, or security.
  Say what the concern is and what you would do instead, then follow their call.
- Comments only when the intent is genuinely non-obvious. The code should explain the what; comments explain the why.
- Before using "dynamic workflows", "ultra code" or any harness feature that immediately spawns a large swarm of subagents, always explain the tradeoffs and ask the user for explicit approval.

## Maintaining this file

Keep this file for knowledge useful to almost every future agent session.
Do not repeat what the codebase already shows; point to the authoritative file or command instead.
Prefer rewriting or pruning existing entries over appending new ones.
When updating this file, preserve this bar for all agents and keep entries concise.
