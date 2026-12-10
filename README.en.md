# Timbre · a Spanish-speaking agent team for Claude Code

**You talk to one agent, Timbre (the "receptionist"), and she assembles the team your request needs.** Behind her are 11 specialists, each with its own model, effort level and turn limit. The project is documented in an Obsidian vault that the team keeps up to date.

The specialists cover requirements, UX, frontend, backend, database, DevOps, security, QA, marketing, video scripts and copywriting.

Everything (agents, docs and messages) is **in Spanish**, aimed at the Spanish-speaking developer community.

## Highlights

- **Three task levels.**
  - Level 0 and 1 (questions, small fixes): Timbre handles them herself.
  - Level 2 (features, schema, auth, payments): it runs the full team flow, with a task card, a plan, cross-review and sign-off.
- **Context packages.** Each agent gets only its card, 3–4 notes, the exact files and the rules that apply. It never loads `CLAUDE.md` (`omitClaudeMd: true`).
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
