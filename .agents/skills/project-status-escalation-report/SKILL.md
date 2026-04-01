---
name: project-status-escalation-report
description: Generate a bilingual project status report from files in a local project directory and assess whether manager escalation is needed using a three-level severity model. Use when Codex needs to inspect one of several sibling projects, summarize current status in Japanese and English, identify risks or blockers from project artifacts, and recommend `normal`, `warning`, or `critical` escalation based on evidence found in documents, notes, plans, logs, or source files.
---

# Project Status Escalation Report

## Overview

Inspect one project directory at a time, derive the current status from its files, and produce a concise status report in Japanese and English.
End every report with an evidence-based escalation decision for a manager using the rubric in [references/severity-rubric.md](./references/severity-rubric.md), the Japanese quick reference in [references/severity-rubric-ja.md](./references/severity-rubric-ja.md), and the structure in [references/report-template.md](./references/report-template.md).

## Workflow

### 1. Select the project

Start from the user's current working directory unless the user names another base path.
List non-hidden top-level directories and treat them as candidate projects.
If there is more than one candidate, ask the user to choose one before analyzing.
If there is exactly one candidate, state the assumption and continue.
Do not merge multiple projects into a single report unless the user explicitly asks for portfolio-level reporting.

### 2. Gather evidence from files

Prioritize human-written project artifacts before inferring from code:

- `README*`, `docs/`, `spec*`, `plan*`, `roadmap*`
- `status*`, `report*`, `progress*`, `update*`, `notes*`
- `todo*`, `task*`, `issue*`, `risk*`, `blocker*`
- `CHANGELOG*`, `meeting*`, `minutes*`, `decision*`
- recent logs or source files only when documents are sparse or stale

Use fast file discovery such as `rg --files` or `find` and then inspect the highest-signal files first.
Favor recency, explicit status statements, open tasks, deadlines, blockers, failures, and owner references.
Ignore noise unless it is the only source of truth:

- dependency caches
- build artifacts
- vendored libraries
- binary assets without readable metadata
- generated lockfiles unless they indicate recent activity timing

### 3. Derive the current project state

Build a status view from explicit evidence first, then limited inference.
Capture at minimum:

- current objective or deliverable
- latest meaningful progress
- open risks, blockers, or ambiguity
- likely next steps
- confidence level based on the amount and freshness of evidence

When evidence is weak, say so directly instead of inventing confidence.
If files disagree, surface the disagreement and treat it as a risk.

### 4. Score escalation severity

Read [references/severity-rubric.md](./references/severity-rubric.md) before finalizing the report. If you need a compact Japanese decision aid, also read [references/severity-rubric-ja.md](./references/severity-rubric-ja.md).
Classify the project as exactly one of:

- `normal`
- `warning`
- `critical`

Base the decision on evidence, not tone. Prefer the higher severity when there is a clear unresolved blocker, deadline risk, or decision dependency.
State whether manager escalation is needed now, and if so, what the manager should help with.
State 2-4 concrete judgment signals that led to the severity choice.

### 5. Write the report

Use the output structure in [references/report-template.md](./references/report-template.md).
Produce both Japanese and English sections in the same response.
Keep both language sections aligned in meaning; do not let one contain materially different conclusions.
Render the escalation section in Japanese, even though the severity values themselves remain `normal`, `warning`, or `critical`.
Make the report concise and managerial:

- lead with the project name and overall state
- summarize evidence-backed progress
- call out blockers and risks clearly
- end with the Japanese escalation judgment and required action

### 6. Cite evidence

Reference the files that support key conclusions.
Prefer clickable file paths with line numbers when practical.
If the conclusion is an inference rather than a direct statement from a file, label it as an inference.

## Operating Rules

- Ask the user to choose a project before analysis when multiple project directories are present.
- Stay within the selected project unless the user asks for cross-project comparison.
- Prefer recent and explicit project-management artifacts over broad codebase speculation.
- Report uncertainty plainly when the project folder is sparse, empty, or outdated.
- Standardize the severity label to `warning` even if the user informally writes `waring`.
- Do not recommend escalation without naming the concrete trigger.
- Do not bury critical risks inside the bilingual summary; surface them in both languages.

## Suggested Commands

Use commands like these as needed:

```bash
find . -maxdepth 1 -type d
rg --files <project-dir>
rg -n "blocker|risk|deadline|delay|issue|todo|next step|status|milestone" <project-dir>
find <project-dir> -type f | xargs ls -lt
```

## Output Quality Bar

- Japanese and English summaries must both be readable without the other.
- Severity must be justified with 2-4 concrete signals.
- Escalation guidance must be action-oriented: decision needed, unblock needed, or no escalation needed.
- If no meaningful evidence exists, output a low-confidence report and say that escalation cannot be determined reliably.
