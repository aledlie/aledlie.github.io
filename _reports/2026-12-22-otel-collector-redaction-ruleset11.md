---
layout: single
title: "Session Telemetry: otel-collector Redaction Ruleset 11 (c64cad76)"
date: 2026-12-22
author_profile: true
classes: wide
categories: [telemetry]
tags: [opentelemetry, observability, session-analysis, llm-as-judge, quality-metrics, otel-collector, redaction-rules, security, ottl, re2]
excerpt: "Quality dashboard for session c64cad76: ruleset 11 bug fixes across otel-collector and redaction-rules. 691 spans · 5 traces · 23 files · HEALTHY."
url: https://www.aledlie.com/reports/2026-12-22-otel-collector-redaction-ruleset11/
schema_type: analysis-article
schema_genre: "Session Report"
header:
  image: /assets/images/cover-reports.png
  teaser: /assets/images/cover-reports.png
toc: true
toc_label: "Contents"
toc_icon: "chart-line"
---

Session **c64cad76-da2d-407e-b2b2-779d0224d7b4** · 2026-12-22 21:55–23:07 UTC · branch `otel-collector-followups`

## Quality Scorecard

| Metric | Score | Status |
|--------|-------|--------|
| tool_correctness | 0.97 | ✅ healthy |
| eval_latency | 0.007s | ✅ healthy |
| task_completion | n/a | — |
| relevance | 0.95 | ✅ healthy |
| faithfulness | 1.00 | ✅ healthy |
| coherence | 1.00 | ✅ healthy |
| hallucination | 0.00 | ✅ healthy |

**Dashboard: HEALTHY**

## What the Judge Found

All 15 files are outputs of a focused, well-executed bug-fix session for OTTL-based secret redaction (ruleset 11). Every file is internally consistent and cross-references correctly with the others: pattern constants, corpus entries, test fixtures, documentation, and the README's measurement data are all mutually corroborating. No fabricated content was found anywhere; every quantitative claim (corpus sizes, matched pair counts, request counts, check counts) is specific and consistent across the documentation and code. The only files scoring below 1.0 on relevance are YAML rendering infrastructure (`collector-yaml.ts`) and two files that test previously established config behavior rather than the specific ruleset 11 changes, all of which are still directly in the redaction pipeline being fixed.

## Per-File Scores

| File | rel | fai | coh | hal |
|------|-----|-----|-----|-----|
| packages/redaction-rules/src/redaction-patterns.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| packages/redaction-rules/src/redaction-patterns.test.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| packages/redaction-rules/src/corpus.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| packages/turn-content/src/redaction.ts | 0.90 | 1.00 | 1.00 | 0.00 |
| packages/turn-content/src/redaction.test.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/redaction-steps.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/__tests__/redaction-steps.test.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/collector-config.ts | 0.90 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/collector-yaml.ts | 0.70 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/__tests__/redaction-fixtures.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/__tests__/collector-config.test.ts | 0.90 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/src/__tests__/re2.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/scripts/verify-collector.ts | 1.00 | 1.00 | 1.00 | 0.00 |
| services/otel-collector/README.md | 1.00 | 1.00 | 1.00 | 0.00 |
| docs/otel-v3/content-redaction.md | 1.00 | 1.00 | 1.00 | 0.00 |

## Session Telemetry

| Field | Value |
|-------|-------|
| Session | c64cad76-da2d-407e-b2b2-779d0224d7b4 |
| Range | 2026-12-22 21:55 → 23:07 UTC |
| Spans | 691 · Traces: 5 |
| spans/trace | min=1 max=685 mean=138.2 σ=273.4 |
| Hooks unique | 21 |
| Input tokens | 126 |
| Output tokens | 119.9K |
| Cache read | 15.4M |
| Cache create | 449.2K |
| Total tokens | 120.0K |

### Hook Breakdown

| Hook | Count |
|------|-------|
| builtin-pre-tool | 294 |
| builtin-post-tool | 285 |
| subagent-stop | 16 |
| skill-activation-prompt | 15 |
| error-handling-reminder | 10 |
| token-metrics-extraction | 10 |
| invoke_agent | 10 |
| post-tool-failure | 8 |
| post-commit-review | 7 |
| subagent-start | 6 |
| agent.operation.finalize | 4 |
| invoke_agent general-purpose | 4 |
| agent.operation.prepare | 4 |
| notification | 3 |
| plugin-post-tool | 3 |
| plugin-pre-tool | 3 |
| create_agent general-purpose | 2 |
| session-start | 2 |
| pre-compact | 2 |
| human.verification.result | 2 |
| post-compact | 1 |

### Files Touched (23)

```
docs/otel-v3/content-redaction.md
package-lock.json
package.json
packages/redaction-rules/package.json
packages/redaction-rules/src/corpus.ts
packages/redaction-rules/src/redaction-patterns.test.ts
packages/redaction-rules/src/redaction-patterns.ts
packages/turn-content/package.json
packages/turn-content/src/__snapshots__/record.test.ts.snap
packages/turn-content/src/redaction.test.ts
packages/turn-content/src/redaction.ts
services/otel-collector/README.md
services/otel-collector/collector/config.yaml
services/otel-collector/package-lock.json
services/otel-collector/package.json
services/otel-collector/scripts/verify-collector.ts
services/otel-collector/src/__tests__/collector-config.test.ts
services/otel-collector/src/__tests__/re2.ts
services/otel-collector/src/__tests__/redaction-fixtures.ts
services/otel-collector/src/__tests__/redaction-steps.test.ts
services/otel-collector/src/collector-config.ts
services/otel-collector/src/collector-yaml.ts
services/otel-collector/src/redaction-steps.ts
```

## Methodology

- **Rule-based**: `tool_correctness`, `eval_latency`, `task_completion` — from OTel trace span attributes
- **LLM-as-Judge**: `relevance`, `faithfulness`, `coherence`, `hallucination` — via `genai-quality-monitor` agent (G-Eval pattern)
- **Dashboard status**: worst status across all 7 metrics

## Run Cost

```
--------------------------------------------------------
  Run Cost (/otel-session-summary in this session)
--------------------------------------------------------
                                 tokens      USD
  Run 1  af992d3974fa3dda5  (in progress, measured so far)
    model judgment (so far)      758.5K    $1.01   script: 0 tokens, 1 run(s); fork read 5.6 KB of its output
      skill fork                 254.8K    $0.41   claude-sonnet-4-6
        in 9 · out 9.2K · cache read 188.3K · cache write 57.4K
      genai-quality-monitor      503.7K    $0.61   claude-sonnet-4-6
        in 10 · out 7.4K · cache read 396.0K · cache write 100.3K
--------------------------------------------------------
```

The current run is listed as `in progress, measured so far` — it covers every turn of this fork up to the cost command, not the final dashboard-printing turn.
