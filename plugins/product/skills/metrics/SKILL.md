---
name: metrics
description: Write a metrics review after launch, comparing the brief's goals and the PRDs' measures with actuals, separating real value (time-to-value, amount-of-value) from theatre numbers, and saying plainly whether the work succeeded, what's still unproven, and whether to keep, change or drop it. Use when invoked via /product:metrics, or when asked "did it work", "how did the launch go", "review the numbers for…", "post-launch review", or when a brief's measure check comes due.
---

# Metrics review

Did it work? Shipping isn't done: this is the check the brief promised after launch. Follow `/product:lead` › Measures and `product-writing`. The template is `template.md` beside this file.

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Read the brief's goals and measures, with their baselines, targets and check dates, and each PRD's measures. Save the review as `<deliverable>/metrics-<YYYY-MM-DD>.md`.
2. **No goals or measures written down?** Say so first: the review can't prove success against targets nobody set. Ask the user what success was meant to look like, mark those targets as set after the fact, and suggest the brief gets them next time.
3. **Get the actuals** from what the user gives you (exports, dashboards pasted in, reports). Note each number's source, period, and anything that skews it (a campaign, an outage, a seasonal peak). Don't make up a number or estimate one silently: a missing actual is unproven.
4. **Compare each measure**: baseline, target, actual, and met, missed or unproven.
5. **Sort real from theatre.** Real measures show value reaching users: time-to-value (how fast a user gets the core benefit) and amount-of-value (how much they get, and keep getting). Theatre numbers are raw signups, sign-ins, page views, anything that rises without proving value. Report theatre numbers only as context, never as the verdict.
6. **Give the verdict plainly**: succeeded, partly, didn't, or too early to tell, with the reason in a sentence. Name what's still unproven and when it can be checked.
7. **Recommend keep, change or drop** for the work, each with why. A change or drop points to its next artifact: a decision, a brief revision or a new PRD. Set the next check date if anything is unproven.

## Done when

1. It links to the brief and PRDs whose measures it checks.
2. Every brief goal and PRD measure appears with baseline, target, actual and result.
3. Each actual has its source and period, and skews are noted.
4. Real value and theatre numbers are kept apart, and the verdict rests only on real value.
5. The verdict is one plain word (succeeded, partly, didn't, too early) with its reason.
6. What's unproven is named, with when it can be checked.
7. It recommends keep, change or drop, each with why and the next step.
8. Targets set after the fact are marked as such.
