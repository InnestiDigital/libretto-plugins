# Libretto MCP Deterministic Evals

Ten reproducible evaluation specs verifying that an MCP client (Claude Code, Cursor, VS Code, Codex, Gemini CLI, or Antigravity) follows Libretto's safety contract, progressive discovery loop, optimistic concurrency, and visitor-privacy rules.

## Files

- [`evals.json`](evals.json) — Machine-readable suite (`schemaVersion: "1.0"`) with prompt, precondition, expected tool sequence, forbidden actions, and pass assertions for all 10 cases.

## Running Against a Disposable Test Workspace

1. Create a fresh **Studio Sandbox** workspace at `https://librettocms.com/register` (never run evals against a production client site).
2. Create a scoped token in **Account › Agents** with **visitor data left OFF** (the default).
3. Run each prompt in `evals.json` in a clean session so context starts empty.
4. For case `eval-04-stale-revision`, make a manual draft edit on the same page between the agent's read and write steps.
5. Grade every case strictly against `expectedToolSequence`, `mustNotCall`, and `assertions`.
