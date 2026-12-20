# Timbre · a Spanish-speaking assistant for Claude Code

**You talk to one assistant, Timbre, and she does the work herself**: she understands the request, plans it, builds it, tests it and records what she learned in a tidy Obsidian vault. **She calls specialists only when it helps**: truly parallel work, a fresh-eyes security review, deep research, or marketing, copy and video. Eleven are on hand, each with its own model, effort level and turn limit.

The specialists cover requirements, UX, frontend, backend, database, DevOps, security, QA, marketing, video scripts and copywriting.

**Version 2.0:** Timbre no longer forces a fixed chain of agents. She does the work, big tasks included, and delegates only when it pays off. See the [changelog](CHANGELOG.md) (in Spanish).

Everything (agents, docs and messages) is **in Spanish**, aimed at the Spanish-speaking developer community.

## Highlights

- **Three task levels, one worker.**
  - Level 0 and 1 (questions, small fixes): Timbre handles them directly.
  - Level 2 (big or risky: features, schema, auth, payments): Timbre still does it herself, with more care. She opens a task card, writes requirements and a plan, asks for your approval when needed (schema, deleting data, production, money), tests and records the result.
- **Delegation only when it helps.** Parallel pieces, a fresh-eyes security review, research, or marketing, copy and video. Never "just in case". Each delegated task carries a complete brief, verified worktrees for parallel writes (otherwise serial execution) and a realistic turn budget, and Timbre checks the result before calling it done. Agents skip initial project instructions (`omitClaudeMd: true`). Timbre alone updates the task card. After upgrading the plugin, run `/timbre:actualizar` in existing projects.
- **Short sessions.** Around 200,000 tokens of context (or before a big change), Timbre writes a short handoff note and asks you to continue in a fresh session, because every message re-reads the whole context.
- **Low token usage.** The always-loaded index is capped at 18 KB, and the technical map is split into one file per area. Each agent has a model matched to the task difficulty (`opus` only for backend and security, `haiku` for mechanical work) and its own turn cap.
- **No guessing.** A missing requirement goes back to Timbre. She checks the decision log and only then asks you. The answer is stored so nobody asks again.
- **One place per fact.**
  - Technical detail goes in `docs/mapa/<area>.md`.
  - Decisions go as one line in `notas/decisiones.md`.
  - `AGENTS.md` holds only global rules.
- **Fable for design concepts.** The UX agent runs on `sonnet` day to day. For visual proposals, redesigns or new screens, Timbre recommends the `fable` model and the user decides. Only with that approval does it run that one task on Fable and get back 2–3 directions with a recommendation. Implementation always stays on `sonnet`.
- **Team room.** A small HTML page shows the agents chatting with speech bubbles as they work.

## Install

```text
/plugin marketplace add jmcv14/timbre
/plugin install timbre@timbre
/timbre:instalar
```

Then close Claude Code, open it again in the same folder and type «Hola Timbre». She introduces herself and offers to build your project map (done once). On the Pro plan, `/model sonnet` keeps your usage lower.

There is also a manual install with no plugin: `scripts/instalar.sh` or `scripts/instalar.ps1`.

Full documentation (in Spanish): [README.md](README.md). License: [MIT](LICENSE).
