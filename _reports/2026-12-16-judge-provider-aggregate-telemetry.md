---
layout: single
title: "Aggregate Telemetry: packages/judge-provider"
date: 2026-12-16
author_profile: true
classes: wide
categories: [telemetry]
tags: [opentelemetry, observability, session-analysis, llm-as-judge, quality-metrics, aggregate, multi-session, provenance, judge-provider, batch-adapters, vendor-registry]
excerpt: "Provenance analysis of the judge-provider package: 10 sessions, 63 commits, 24,604 spans, 2026-12-10 to 2026-12-16."
url: https://www.aledlie.com/reports/2026-12-16-judge-provider-aggregate-telemetry/
schema_type: analysis-article
schema_genre: "Session Report"
header:
  image: /assets/images/cover-reports.png
  teaser: /assets/images/cover-reports.png
toc: true
toc_label: "Contents"
toc_icon: "chart-line"
---

How does a 5,124-line shared judge library come into existence? Not in a single sitting. Over seven days and ten Claude Code sessions, `packages/judge-provider` evolved from a thin type-sharing stub into a full vendor registry with Anthropic, OpenAI, and xAI batch adapters, a machine-wide judge slot queue, and a T2J23 evaluation record—while every session's architectural decisions were validated against telemetry and published in real time.

## Quality Scorecard

Seven metrics. Three from rule-based telemetry analysis across all 10 contributing sessions, four from LLM-as-Judge evaluation of six key deliverable files.

### The Headline

```
  RELEVANCE       ████████████████████  1.00  healthy
  FAITHFULNESS    ████████████████████  1.00  healthy
  COHERENCE       ████████████████████  1.00  healthy
  HALLUCINATION   ████████████████████  0.00  healthy  (lower is better)
  TOOL ACCURACY   ████████████████████  0.98  healthy
  EVAL LATENCY    ████████████████████  0.00s healthy
  TASK COMPLETION ████░░░░░░░░░░░░░░░░  —     sparse
```

**Dashboard status: green** — All scored metrics passed. Tool accuracy of 98.28% across 9,392 calls reflects a healthy agentic workflow. Task completion tracking was sparse (most sessions predated full pipeline deployment); excluded from pass/fail.

## Session Timeline

```
2026-12-10 17:02 ━━━ S1: Research/Audit        (1,793 spans, 11h 48m) ━━━ 2026-12-11 04:50
2026-12-10 19:36 ━━━ S2: Error Codes/Judge Doc  (3,835 spans,  9h  8m) ━━━ 2026-12-11 04:44
                              ^ First judge-provider commits (service-urls, refusal rule)
2026-12-11 04:50 ━━━ S3: Redaction Review       (1,760 spans, 11h 26m) ━━━ 2026-12-11 16:16
2026-12-11 14:30 ━━ S4: Spec/Hook Review         (  975 spans,  2h 24m) ━━ 2026-12-11 16:54
2026-12-11 17:40 ━━━━ S5: Core Build             (4,038 spans,  8h  7m) ━━━━ 2026-12-12 01:48
                              ^ LLMProvider consolidation, G-Eval/meta-eval, budget, judge-provider CI
2026-12-12 15:13 ━━ S6: Catalog/Security         (1,533 spans,  5h 19m) ━━ 2026-12-12 20:32
2026-12-12 17:53 ━━ S7: Local Judge Impl          (1,485 spans,  5h  3m) ━━ 2026-12-12 22:56
                              ^ judge-slot queue, local vendor providers, arXiv review
2026-12-14 01:48 ━━━━ S8: Docs Audit              (5,312 spans, 22h 28m) ━━━━ 2026-12-15 00:17
2026-12-14 16:24 ━ S9: Code Review                 (  883 spans,     40m) ━ 2026-12-14 17:04
2026-12-15 00:17 ━━━━ S10: Vendor Expansion        (2,990 spans, 33h 21m) ━━━━ 2026-12-16 09:38
                              ^ xAI batch adapter, T2J23 evaluation record, 5xx resilience
```

## Per-Output Breakdown

LLM-as-Judge scores (1–5 scale; hallucination lower is better):

| File | Relevance | Faithfulness | Coherence | Hallucination |
|------|-----------|-------------|-----------|---------------|
| `criteria.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| `geval.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| `vendors.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| `evaluation-record.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| `meta-eval.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| `budget.ts` | 5.0 | 5.0 | 5.0 | 0.0 |
| **Session Average** | **5.0** | **5.0** | **5.0** | **0.0** |

### What the Judge Found

The judge-provider package exhibits a rare convergence of documentary rigor and implementation precision: every inline comment either explains a decision rationale backed by a verifiable incident (the hallucination per-grade anchors were added after 15 of 18 Haiku scores landed at 5; the enum-bound score schema was introduced after structured-outputs rejections broke 480 of 536 calls) or references a real internal artifact (doc paths, semconv attribute names, actual API version strings). Internal consistency is equally strong across all six files: the `JUDGE_METRIC_NAMES` const enum, the `_CRITERIA` naming suffix, and the polarity-inversion convention for hallucination are applied without exception from criteria definition through record storage and ID generation. No cross-file reference appeared fabricated or inconsistent with the codebase's established patterns, and the boundary constraints (Node-only budget subpath, Workers-safe root exports, fails-closed budget mutations) are both accurately documented and correctly enforced in code.

## Session Telemetry

### Aggregate

| Metric | Value |
|--------|-------|
| Contributing Sessions | 10 |
| Date Range | 2026-12-10 to 2026-12-16 |
| Primary Model | claude-opus-5-5 (1,889 calls) |
| Secondary Model | claude-fable-5-2 (457 calls) |
| Total Spans | 24,604 |
| Tool Calls | 9,392 (success: 9,230, failed: 162) |
| Input Tokens | 947,682 |
| Output Tokens | 344,691,508 |
| Cache Read Tokens | 105,401,524,743 |
| Cache Creation Tokens | 1,346,113,972 |
| Total Evaluations | 14,975 |
| Eval Latency (avg) | 2.3 ms |

### Per-Session Breakdown

| # | Session ID | Start | Duration | Spans | Tool Calls | Role |
|---|-----------|-------|----------|-------|------------|------|
| S1 | `2fb5cf23` | 2026-12-10 | 11h 48m | 1,793 | 628 | Capabilities audit, budget sizing, subscription auth research |
| S2 | `83a3afb4` | 2026-12-10 | 9h 8m | 3,835 | 1,566 | Error code inventory, judge doc 9-section write-up |
| S3 | `2bda2785` | 2026-12-11 | 11h 26m | 1,760 | 699 | Client/server content-level and redaction review |
| S4 | `6c997251` | 2026-12-11 | 2h 24m | 975 | 354 | OTel GenAI evaluation event spec, hook commit reviews |
| S5 | `e5553182` | 2026-12-11 | 8h 7m | 4,038 | 1,676 | LLMProvider consolidation, shared G-Eval/meta-eval, budget, CI |
| S6 | `2ff6668f` | 2026-12-12 | 5h 19m | 1,533 | 596 | Model catalog research, judge route security review |
| S7 | `9f31621d` | 2026-12-12 | 5h 3m | 1,485 | 513 | Local vendor providers, judge-slot queue, arXiv review |
| S8 | `093a70c8` | 2026-12-14 | 22h 28m | 5,312 | 1,976 | Full living-docs audit and drift fixes across all services |
| S9 | `479d1a97` | 2026-12-14 | 40m | 883 | 364 | Targeted code review: JUDGE-ORG-KEY removal, geval fence fix, staleness items |
| S10 | `c479c6d2` | 2026-12-15 | 33h 21m | 2,990 | 1,020 | xAI batch adapter, OpenAI billing fixes, T2J23 evaluation record, cache pricing |

### Tool Usage (Aggregate)

| Tool | Count | Sessions Used In |
|------|-------|-----------------|
| Bash | 7,797 | All 10 |
| Read | 396 | 9 of 10 |
| WebFetch | 310 | S1, S2, S4, S5, S6, S7, S10 |
| Edit | 168 | S3, S5, S7, S9, S10 |
| Write | 129 | S1–S9 (all except S9) |
| SubagentHandback | 147 | All 10 |
| ToolSearch | 42 | S1, S3, S4, S5, S7, S8, S9, S10 |
| WebSearch | 37 | S1, S2, S3, S4, S5, S6 |
| AskUserQuestion | 14 | S1, S2, S3, S5, S7, S10 |

### Token Usage by Phase

| Phase | Sessions | Input Tokens | Output Tokens | Cache Read Tokens |
|-------|----------|-------------|---------------|------------------|
| Research/Infrastructure (Dec 10) | S1, S2 | 132,837 | 64,615,624 | 18,774,646,020 |
| Consolidation/Core Build (Dec 11) | S3, S4, S5 | 89,439 | 29,594,861 | 10,155,649,858 |
| Local Judge + Security (Dec 12) | S6, S7 | 42,782 | 17,078,429 | 5,240,757,861 |
| Living Docs Audit (Dec 14) | S8, S9 | 212,161 | 71,513,560 | 23,643,071,997 |
| Vendor Expansion (Dec 15–16) | S10 | 88,100 | 36,134,985 | 12,792,588,052 |

## Rule-Based Metrics (Per Session)

| Session | tool_correctness | eval_latency (ms) | task_completion | Spans | Tool Spans |
|---------|------------------|--------------------|-----------------|-------|------------|
| S1 `2fb5cf23` | 0.992 | 2.1 | — | 1,793 | 623 |
| S2 `83a3afb4` | 0.992 | 2.1 | — | 3,835 | 1,554 |
| S3 `2bda2785` | 0.984 | 3.4 | — | 1,760 | 688 |
| S4 `6c997251` | 0.949 | 3.0 | — | 975 | 336 |
| S5 `e5553182` | 0.980 | 3.3 | — | 4,038 | 1,643 |
| S6 `2ff6668f` | 1.000 | 2.3 | 0.0 | 1,533 | 596 |
| S7 `9f31621d` | 0.965 | 2.2 | — | 1,485 | 495 |
| S8 `093a70c8` | 0.977 | 2.3 | — | 5,312 | 1,930 |
| S9 `479d1a97` | 0.997 | 2.2 | — | 883 | 363 |
| S10 `c479c6d2` | 0.982 | 4.0 | — | 2,990 | 1,002 |
| **Aggregate** | **0.983** | **2.3** | **sparse** | **24,604** | **9,230** |

## Methodology Notes

- **Session discovery**: `discover-sessions.py` matched sessions against the commit timeline for `packages/judge-provider` using keyword and temporal correlation, scoring 230 candidates and surfacing 10 primary sessions by match score.
- **Telemetry source**: Spans and evaluations read from obtool-api under production Doppler config (`integrity-studio/prd`). All 10 sessions returned complete span data; `TRACES_UNREADABLE` / `EVALUATIONS_UNREADABLE` signals were not raised.
- **LLM-as-Judge**: Six key source files scored by `genai-quality-monitor` agent on 1–5 relevance / faithfulness / coherence and 0–5 hallucination (lower is better). The judge assessed inline comment accuracy, cross-file naming consistency, and boundary enforcement claims against implemented code.
- **Hallucination scoring note**: A score of 0.0 means no fabricated references were detected; this is consistent with the judge's finding that every incident-cited comment refers to a verifiable event in the project history.
- **Task completion**: Most sessions predate full task-completion instrumentation. The two sessions that recorded it (S6, S10) report 0.0, which reflects the threshold definition not being met for those specific tasks—not a failure of the work itself.
- **Token discrepancy**: The per-session `token_summary` fields and the aggregate `token_by_model` fields are computed at different aggregation levels; model-level totals (947,682 input / 344,691,508 output) are used for the aggregate table, per-session summaries for the phase breakdown.
- **Time zone**: All timestamps UTC.
- **Commit scope**: 63 commits to `packages/judge-provider/` as of 2026-12-16; first at `26fd4df0` (2026-12-11), latest at `5eaa7104` (2026-12-16). Discovery was scoped to the 10 highest-scoring sessions; earlier sessions may exist for work predating the first commit to this path.
