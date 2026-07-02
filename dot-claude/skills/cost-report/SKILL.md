---
name: cost-report
description: Summarize token usage and cost for the current session against budget ("/cost-report").
---

# /cost-report — Session Cost Summary

1. Run `/cost` (built-in) or read OTel metrics if telemetry is enabled (`observability/telemetry.env`).
2. Report: total cost, tokens by model tier, and cost per lifecycle phase if distinguishable.
3. Compare against thresholds in `observability/cost-policy.md`:
   - Under alert threshold → note headroom, continue.
   - Over alert threshold → pause, report, wait for human go-ahead (Constitution Article V).
4. Flag routing waste: any Plan-tier usage on search/read/doc work is a routing violation — name the offending step so the workflow can be corrected.
5. Append one summary line to `observability/cost-log.md`: `date | feature | phase | cost | notes`.
