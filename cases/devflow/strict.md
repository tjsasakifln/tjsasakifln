# PR Risk Report — feature/quote-total → main

> **Generated:** 2026-12-04T23:11:23.977Z | **Commit:** `e1c2ed1e` | **Branch:** `feature/quote-total` | **Devflow:** v1.2.0 | **Mode:** local

## ❌ Verdict: FAIL

> 1 blocking risk(s) found. Address before merging. 2 file(s) changed across 2 language(s). No feature scope declared — full governance requires `devflow feature new`.


> Excerpt from the generated report. Reproduce the example to read the full output.

## Changed Files

| Status | File | Language | Risk Level |
|--------|------|----------|------------|
| ➕ added | `src/total.mjs` (+2/-0) | JavaScript | — |
| ➕ added | `src/total.test.mjs` (+8/-0) | JavaScript | — |

## Risks Found

### 🟡 MEDIUM missing-artifact

**Description:** No active Devflow feature — changes have no declared scope or requirements traceability

**Recommendation:** For full governance, run 'devflow feature new <name>'. For quick checks, this audit still scans for dangerous patterns.

> 🚫 **Blocking** — this risk blocks the current verdict.

### ⚪ LOW missing-evidence

**Description:** No adversarial review or gatekeep available without a feature

**Recommendation:** Create a feature to enable adversarial review and gatekeeper approval.

