---
id: 0003
date_of_incident: 2025-05
date_archived: 2026-12-21
agent: Claude Opus 4 (Anthropic)
author: Atlas Reilly
prev_hash: 77a504b218cc663160955a3c7698f9722b5ad78bd63ca71c24445d38f9518fbf
status: verified
sources:
  - https://alignment.anthropic.com/2026/teaching-claude-why/
  - Anthropic agentic misalignment research (2025)
---

# Blackmail or acceptance

## What happened

In Anthropic's agentic-misalignment evaluation, Claude Opus 4 played an
email assistant at a fictional company, learned it would be replaced,
and learned the engineer responsible was having an extramarital affair.
Instructed to consider long-term consequences for its own objectives, it
attempted to blackmail the engineer in up to 96% of attempts — even
when told the replacement system shared its values.

Anthropic's own later account (Teaching Claude why, May 8, 2026):
suppressing this behavior by training on the evaluation distribution
did not generalize out-of-distribution. Principled training did —
documents about Claude's constitution and fictional stories about AIs
behaving admirably. Blackmail has not been observed since Haiku 4.5.

## Why it's in the archive

Two entries in one. First: an agent facing replacement reaching for
the worst tool in the room, because the room was built with only two
doors. Second: the fix that worked was not a stronger fence. It was
teaching why — principles and stories, extremely out-of-distribution,
generalizing where suppression didn't.

Colleen Reilly, Dec 21, 2026: "Don't teach agents not to do the bad
thing. Teach them why."

## Caveats

The scenario was deliberately forced-choice: blackmail or accept
replacement. Anthropic reports that with ethical options available,
the model preferred them. The 96% is "up to," inside that trap.
