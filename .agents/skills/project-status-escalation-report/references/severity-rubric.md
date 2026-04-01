# Severity Rubric

Use this rubric to decide whether manager escalation is needed.

## `normal`

Use `normal` when the project appears to be progressing without a material management intervention.

Typical signals:

- recent progress is visible
- next steps are clear
- blockers are absent, minor, or already owned
- schedule risk is low or not evidenced
- decisions can be handled within the team

Escalation guidance:

- manager escalation is not required now
- optionally mention light monitoring points

## `warning`

Use `warning` when the project is still moving, but there is a meaningful risk that may need attention soon.

Typical signals:

- unresolved blockers are slowing progress
- deadlines, milestones, or scope are becoming uncertain
- ownership is ambiguous
- task backlog is growing without clear closure
- documents are stale and the real status is unclear
- cross-team dependency or approval is needed soon

Escalation guidance:

- manager escalation may be needed soon
- specify the intervention that would reduce risk

## `critical`

Use `critical` when the project is blocked, materially off track, or likely to miss an important commitment without immediate intervention.

Typical signals:

- explicit blocker prevents forward progress
- deadline or launch risk is immediate or already missed
- key decision, staffing, access, or budget issue is unresolved
- repeated failures, incidents, or severe defects are visible
- source artifacts show contradiction or confusion severe enough to undermine delivery confidence

Escalation guidance:

- manager escalation is needed now
- name the exact ask: decision, staffing, reprioritization, stakeholder alignment, or incident response

## Tie-Breaking Rules

- Prefer explicit file evidence over inference from code churn.
- If the evidence is sparse but what exists points to material risk, choose the higher severity and note low confidence.
- Do not use `critical` only because the repository is messy; require a credible delivery or operational threat.
- Do not use `normal` when there is a clear unresolved blocker or decision dependency.
