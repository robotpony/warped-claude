---
name: strategy
description: Write or refresh a product strategy built on Rumelt's kernel (diagnosis, guiding policy, coherent actions), with a short product vision above it and the strategic intents below it that briefs and the roadmap trace to, calling out bad strategy. About two pages, one per product. Use when invoked via /product:strategy, or when asked to "write our product strategy", "what's our strategy for…", "why are we doing this", or set direction above the roadmap.
---

# Product strategy

What we're betting on and why, above the roadmap. The roadmap and the briefs answer to it. Follow `/product:lead` and `product-writing`. The template is `template.md` beside this file.

## The layers

```
Vision (Cagan): where the product is going, in a few sentences
  Kernel (Rumelt):
    Diagnosis: the challenge, named honestly
    Guiding policy: the approach that deals with it, and what we won't do
    Coherent actions: the few moves that follow, and reinforce each other
  Strategic intents (Perri): the few business outcomes we're going after now
    -> briefs and roadmap items trace to these
```

## Steps

1. **Find the folder**: the `Product docs:` line in the project's `CLAUDE.md`, or `docs/product/` (`/product:lead` › Where artifacts live). Save as `strategy.md`, one per product. If it exists, start from it.
2. **Diagnosis first.** Ask what's actually hard: the obstacle, the competitor, the constraint, the thing customers won't do. Use research and metrics reviews for evidence, with ranks. A diagnosis that names no difficulty isn't one.
3. **Guiding policy**: the approach that deals with the diagnosis, and what it rules out. A policy that rules nothing out isn't choosing.
4. **Coherent actions**: three to five moves that follow from the policy and support each other. Each says what it needs (people, time, money).
5. **Vision**: a few sentences on where the product is going for its users, above the kernel. Write or check it after the diagnosis, so it isn't wishful.
6. **Strategic intents**: two to four business outcomes we're going after now, each tied to the coherent actions and measured as real value. List the briefs and roadmap items that serve each; anything that serves none is a question.
7. **Check for bad strategy** and call it out: fluff (big words in place of a diagnosis), goals posing as strategy ("grow 30%" is a goal, not a way to get there), not facing the challenge (a plan that skips the hard part), and a long list of priorities with no choice among them.
8. **Refresh when the diagnosis changes**, not on a calendar. Note the date and what changed at the top.

## About two pages

The target is two pages, about 1,000 words. Slightly over is fine when the product needs it, with a line saying why. Review scores it down past that, like a brief.

## Done when

1. The diagnosis names the hard part honestly, with evidence and ranks.
2. The guiding policy deals with the diagnosis and says what we won't do.
3. Coherent actions are few, follow from the policy, and reinforce each other.
4. The vision is a few sentences and fits the diagnosis.
5. Strategic intents are two to four real-value outcomes, each with the briefs and roadmap items that trace to it.
6. No sign of bad strategy: fluff, goals posing as strategy, or a plan that skips the challenge.
7. It shows when it was last refreshed and what changed.
8. It's about two pages; if over, it says why.
