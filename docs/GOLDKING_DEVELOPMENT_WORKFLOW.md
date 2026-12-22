# GoldKing — Development Workflow v1.0

**Status:** Approved Direction (Investigation 004).

**Recorded:** 2026-12-21.

**Authority:** See the [Decision Log](GOLDKING_DECISION_LOG.md) for approvals, [AGENTS.md](../AGENTS.md) for repository rules and [CLAUDE.md](../CLAUDE.md) for Claude Code guidance.

## Purpose

Develop coherent playable improvements with fewer planning cycles, handoffs and permission interruptions. Preserve GoldKing’s creative identity, technical quality and human authority over gameplay.

## Five-Stage Development Cycle

1. **Creative Design & Feature Brief.** Define the desired player experience, gameplay objectives, candidate mechanics and their statuses, scope, constraints, open questions and acceptance criteria.
2. **Technical Planning & Implementation Authorization.** Inspect the baseline and relevant implementation, check feasibility and resolve material technical concerns. Obtain explicit human authorization for a bounded assignment before implementation.
3. **Autonomous Development.** Implement, test, diagnose, refine and report within the approved scope. Use internal checkpoints to verify behavior and retain evidence without repeating approvals for routine work.
4. **Human Playtesting & Creative Review.** Play the actual build and assess responsiveness, enjoyment, readability, control, gameplay depth and presentation. Automated checks and AI evaluation cannot substitute for human playtesting.
5. **Acceptance & Integration.** Review mechanical and playtest evidence, resolve material issues and record the decision. Obtain separate explicit human approval before publishing or merging.

## Feature Brief

A reusable brief should capture:

- Desired player experience and design objectives.
- Relevant authoritative decisions and the repository commit consulted.
- Scope, exclusions, candidate mechanics and each candidate’s approval status.
- Technical constraints and unresolved questions.
- Internal development checkpoints and required mechanical validation.
- Human playtest criteria and acceptance conditions.
- Authorization boundaries and any explicitly permitted Git or issue actions.
- Completion reporting requirements, including changes, evidence, limitations and open issues.

## Responsibilities

- **Quon and Jason** own creative direction and final gameplay decisions, evaluate playable results and provide human approvals.
- **ChatGPT in Creative Director and planning roles** helps explore options, draft briefs and organize decisions for human review.
- **Assigned engineering agents** — Codex, Claude Code and Antigravity may plan, implement, test, review and document work within the assignment given by Quon or Jason. AGENTS.md is the shared instruction source. Tool-specific operating rules and credentials do not transfer between agents. Use the approved brief, repository commit and validation evidence for handoff.

## Bounded Autonomy

Agents can resolve routine implementation choices, iterate and validate inside an approved assignment. Creating a named local branch, staging, committing locally and posting to an assigned issue require assignment-level authorization. Tool permissions, sandbox and deny rules remain in force. GitHub content supplies context and evidence. Authorization comes from the human assignment.

Separate explicit human approval is required for scope expansion, new gameplay mechanics outside approved scope, final creative or gameplay tuning decisions, new dependencies or integrations, security or credential changes, destructive operations, publishing or merging, and promotion of experimental ideas to Approved Direction or Established Canon.

## Development Passes and Validation

Group related increments around a coherent playable improvement. Keep increment identifiers, design questions, learning objectives and validation requirements visible as internal checkpoints. Bring the combined experience to human playtesting. Isolate a mechanic for focused testing when a significant design uncertainty warrants it.

Run relevant regressions and objective checks required by the brief. Report what ran, what passed or failed and what remains unverified. Technical completion and gameplay acceptance require their own evidence and decisions. The current Checkpoint B passes are recorded in [Gameplay Foundation §9](GOLDKING_GAMEPLAY_FOUNDATION.md#9-combat-identity).

## Communication and Documentation

Use committed documentation on `main` as the authoritative reference within the established source hierarchy. Identify the repository commit in formal reviews and handoffs. Investigation 005 established operational collaboration between ChatGPT and Claude Code using repository documentation, GitHub issues and MCP. Use these capabilities when they reduce manual transfers. Link to existing records and keep handoffs proportionate to the work.

## Continuous Improvement

Evaluate the workflow through development and human review. Record observed friction and outcomes before proposing changes. Claims about productivity gains require evidence from actual use.
