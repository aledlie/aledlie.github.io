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

How does a 5,124-line shared judge library (3,223 lines without its tests) come into existence? Not in a single sitting. This report traces ten Claude Code sessions over seven days. The first four were research and review work; `packages/judge-provider` itself starts in the fifth, as a 67-line type stub, and by the tenth it held a vendor registry with OpenAI and xAI batch adapters, a machine-wide judge slot queue, and a shared evaluation record (T2J23).

## Quality Scorecard

Seven metrics. Three come from rule-based telemetry analysis across all 10 sessions. Four come from one LLM judge reading six source files, so they rate the code and its comments, not the sessions, and a perfect score from a single judge is weak evidence.

### The Headline

```
  RELEVANCE       ████████████████████  1.00  healthy
  FAITHFULNESS    ████████████████████  1.00  healthy
  COHERENCE       ████████████████████  1.00  healthy
  HALLUCINATION   ████████████████████  0.00  healthy  (lower is better)
  TOOL ACCURACY   ████████████████████  0.98  healthy
  SPAN DURATION   ████████████████████  2.3ms healthy  (median, mostly hooks)
  TASK COMPLETION ░░░░░░░░░░░░░░░░░░░░  —     not scored
```

**Dashboard status: green** — All scored metrics passed. Tool accuracy was 98.28% across 9,392 calls. Task completion is excluded: only S6 used the task tools, and its spans carry no completion status.

## Session Timeline

Times are US Eastern Standard (UTC−5).

```
2026-12-10 17:02 ━━━ S1: Research/Audit        (1,793 spans, 11h 48m) ━━━ 2026-12-11 04:50
2026-12-10 19:36 ━━━ S2: Error Codes/Judge Doc  (3,835 spans,  9h  8m) ━━━ 2026-12-11 04:44
2026-12-11 04:50 ━━━ S3: Redaction Review       (1,760 spans, 11h 26m) ━━━ 2026-12-11 16:16
2026-12-11 14:30 ━━ S4: Spec/Hook Review         (  975 spans,  2h 24m) ━━ 2026-12-11 16:54
2026-12-11 17:40 ━━━━ S5: Core Build             (4,038 spans,  8h  7m) ━━━━ 2026-12-12 01:48
                              ^ First judge-provider commit (18:13), G-Eval/meta-eval, refusal rule, CI
2026-12-12 15:13 ━━ S6: Catalog/Security         (1,533 spans,  5h 19m) ━━ 2026-12-12 20:32
2026-12-12 17:53 ━━ S7: Local Judge Impl          (1,485 spans,  5h  3m) ━━ 2026-12-12 22:56
                              ^ judge-slot queue, shared judge budget, arXiv review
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
| **File Average** | **5.0** | **5.0** | **5.0** | **0.0** |

### What the Judge Found

The judge-provider package exhibits a rare convergence of documentary rigor and implementation precision: every inline comment either explains a decision rationale backed by a verifiable incident (the hallucination per-grade anchors were added after 15 of 18 Haiku scores landed at 5; the enum-bound score schema was introduced after structured-outputs rejections broke 480 of 536 calls) or references a real internal artifact (doc paths, semconv attribute names, actual API version strings). Internal consistency is equally strong across all six files: the `JUDGE_METRIC_NAMES` const enum, the `_CRITERIA` naming suffix, and the polarity-inversion convention for hallucination are applied without exception from criteria definition through record storage and ID generation. No cross-file reference appeared fabricated or inconsistent with the codebase's established patterns, and the boundary constraints (Node-only budget subpath, Workers-safe root exports, fails-closed budget mutations) are both accurately documented and correctly enforced in code.

## Session Telemetry

### Aggregate

| Metric | Value |
|--------|-------|
| Contributing Sessions | 10 |
| Date Range | 2026-12-10 to 2026-12-16 |
| Primary Model | claude-opus-5-5 (5,254 main-loop calls) |
| Secondary Model | claude-fable-5-2 (722 main-loop calls) |
| Total Spans | 24,604 |
| Tool Calls | 9,392 (success: 9,230, failed: 162) |
| Input Tokens (main loop) | 12,714 |
| Output Tokens (main loop) | 4,882,965 |
| Cache Read Tokens (main loop) | 1,990,814,315 |
| Cache Creation Tokens (main loop) | 18,937,946 |
| Total Evaluations | 14,975 |
| Span Duration (median of session medians) | 2.3 ms |

### Per-Session Breakdown

| # | Session ID | Start | Duration | Spans | Tool Calls | Role |
|---|-----------|-------|----------|-------|------------|------|
| S1 | `2fb5cf23` | 2026-12-10 | 11h 48m | 1,793 | 628 | Capabilities audit, budget sizing, subscription auth research |
| S2 | `83a3afb4` | 2026-12-10 | 9h 8m | 3,835 | 1,566 | Error code inventory, judge doc 9-section write-up |
| S3 | `2bda2785` | 2026-12-11 | 11h 26m | 1,760 | 699 | Client/server content-level and redaction review |
| S4 | `6c997251` | 2026-12-11 | 2h 24m | 975 | 354 | OTel GenAI evaluation event spec, hook commit reviews |
| S5 | `e5553182` | 2026-12-11 | 8h 7m | 4,038 | 1,676 | LLMProvider consolidation, shared G-Eval/meta-eval, CI |
| S6 | `2ff6668f` | 2026-12-12 | 5h 19m | 1,533 | 596 | Model catalog research, judge route security review |
| S7 | `9f31621d` | 2026-12-12 | 5h 3m | 1,485 | 513 | Local judge setup, judge-slot queue, shared judge budget, arXiv review |
| S8 | `093a70c8` | 2026-12-14 | 22h 28m | 5,312 | 1,976 | Full living-docs audit and drift fixes across all services |
| S9 | `479d1a97` | 2026-12-14 | 40m | 883 | 364 | Targeted code review: JUDGE-ORG-KEY removal, geval fence fix, staleness items |
| S10 | `c479c6d2` | 2026-12-15 | 33h 21m | 2,990 | 1,020 | xAI batch adapter, OpenAI billing fixes, T2J23 evaluation record, cache pricing |

### Tool Usage (Aggregate)

| Tool | Count | Sessions Used In |
|------|-------|-----------------|
| Bash | 7,797 | All 10 |
| Read | 396 | All 10 |
| WebFetch | 310 | S1, S2, S4, S5, S6, S7, S10 |
| Edit | 168 | All except S6 |
| Write | 129 | All except S9 |
| SubagentHandback | 147 | All 10 |
| ToolSearch | 42 | All 10 |
| WebSearch | 37 | S1, S2, S4, S5, S6, S8, S10 |
| AskUserQuestion | 14 | S2, S3, S4, S5, S6, S7, S8, S10 |

### Token Usage by Phase

Main loop only; subagent usage is in the methodology notes.

| Phase | Sessions | Model Calls | Input Tokens | Output Tokens | Cache Read Tokens |
|-------|----------|-------------|-------------|---------------|------------------|
| Research/Infrastructure (Dec 10) | S1, S2 | 1,431 | 3,078 | 1,419,653 | 627,683,607 |
| Consolidation/Core Build (Dec 11) | S3, S4, S5 | 1,634 | 3,585 | 1,254,417 | 478,023,602 |
| Local Judge + Security (Dec 12) | S6, S7 | 781 | 1,674 | 676,558 | 270,217,541 |
| Living Docs Audit (Dec 14) | S8, S9 | 1,341 | 2,769 | 942,625 | 388,327,972 |
| Vendor Expansion (Dec 15–16) | S10 | 789 | 1,608 | 589,712 | 226,561,593 |
| **Total** | **10** | **5,976** | **12,714** | **4,882,965** | **1,990,814,315** |

## Rule-Based Metrics (Per Session)

| Session | tool_correctness | median span duration (ms) | task_completion | Spans | Tool Spans |
|---------|------------------|--------------------|-----------------|-------|------------|
| S1 `2fb5cf23` | 0.992 | 2.1 | — | 1,793 | 623 |
| S2 `83a3afb4` | 0.992 | 2.1 | — | 3,835 | 1,554 |
| S3 `2bda2785` | 0.984 | 3.4 | — | 1,760 | 688 |
| S4 `6c997251` | 0.949 | 3.0 | — | 975 | 336 |
| S5 `e5553182` | 0.980 | 3.3 | — | 4,038 | 1,643 |
| S6 `2ff6668f` | 1.000 | 2.3 | — | 1,533 | 596 |
| S7 `9f31621d` | 0.965 | 2.2 | — | 1,485 | 495 |
| S8 `093a70c8` | 0.977 | 2.3 | — | 5,312 | 1,930 |
| S9 `479d1a97` | 0.997 | 2.2 | — | 883 | 363 |
| S10 `c479c6d2` | 0.982 | 4.0 | — | 2,990 | 1,002 |
| **Aggregate** | **0.983** | **2.3** | **—** | **24,604** | **9,230** |

## Methodology Notes

- **Session discovery**: `discover-sessions.py` matched sessions against the commit timeline for `packages/judge-provider` using keyword and temporal correlation, scoring 230 candidates and surfacing 10 primary sessions by match score.
- **Telemetry source**: Spans and evaluations read from obtool-api under production Doppler config (`integrity-studio/prd`). All 10 sessions returned complete span data; `TRACES_UNREADABLE` / `EVALUATIONS_UNREADABLE` signals were not raised.
- **LLM-as-Judge**: Six key source files scored by `genai-quality-monitor` agent on 1–5 relevance / faithfulness / coherence and 0–5 hallucination (lower is better). The judge assessed inline comment accuracy, cross-file naming consistency, and boundary enforcement claims against implemented code.
- **Hallucination scoring note**: A score of 0.0 means the judge flagged no fabricated references. The incidents cited in the comments were not checked independently.
- **Task completion**: Not scored. Only S6 used the task tools, and no completion status was recorded on its task spans, so the computed 0.0 reflects missing data, not unfinished work.
- **Token totals**: Each `hook:token-metrics-extraction` span carries the running total of its session, so a session's usage is its last span, not the sum of its spans. No session's counter reset, and the nine finished sessions match their local transcripts exactly. S10 was still running; its tokens are as of 2026-12-16 09:49 and its other figures as of 09:38.
- **Subagent tokens**: Not in the token tables. Local transcripts show a further 3,469 subagent calls, with 3,268,089 output and 392,695,838 cache read tokens.
- **Correction (2026-12-16)**: The first version of this report gave 344.7M output and 105.4B cache read tokens. Those figures summed running totals and, in the aggregate table, included every other session in the date range.
- **Session scope**: Totals cover whole sessions, several of which also did work outside this package. They are not the cost of building `judge-provider` alone.
- **Time zone**: All session times are US Eastern Standard (UTC−5). Commit dates are US Central (UTC−6).
- **Commit scope**: 63 commits to `packages/judge-provider/` as of 2026-12-16; first at `26fd4df0` (2026-12-11, during S5), latest at `5eaa7104` (2026-12-16). Discovery kept only the 10 highest-scoring sessions. No traced session was running between 2026-12-12 22:56 and 2026-12-14 01:48, so the commits in that gap, including the 0.4.0, 0.4.2 and 0.4.3 releases, came from sessions not covered here.
