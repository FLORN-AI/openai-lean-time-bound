# A local time bound for past-directed causal curves

[FLORN experiment](https://florn.ai/openai-lean) · [OpenAI source, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [PDF](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/paper.pdf)

[English](docs/en.md) · [Français](docs/fr.md) · [Español](docs/es.md) · [Português](docs/pt.md) · [Italiano](docs/it.md) · [Deutsch](docs/de.md) · [Polski](docs/pl.md) · [日本語](docs/ja.md) · [简体中文](docs/zh.md) · [한국어](docs/ko.md)

**Scope.** We checked a local estimate in *Vacuum gravitational collapse I*. The argument does not establish the manuscript's global claims about cosmic censorship. OpenAI already gives the differential inequality, including the case dT = 0. The calculation here retains the endpoint term.

> 0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

FLORN was given the target bound and asked to derive it using H01–H10, check each implication and seek counterexamples. The original French file includes an unused axial variant H11. See [the question](question-fr.txt), [input](FLORN-OpenAI-01-2.1.csv), [the four findings](rapport-fr.txt), [the eight assertion decisions](experience.json) and [the mapping to Lean](NOTE-FR.md).

On 2027-01-01 the FLORN analysis with GPT-6.3 Astra ran from 07:33:43 to 07:35:45 UTC. Its internal verifier certified three standalone algebraic identities out of eight assertions. The other five were outside its supported language. The supplemental investigation stopped after a descriptive check. The original report remains partial. The 122 seconds exclude preparing the CSV and the subsequent Lean formalization with Codex.

## Run the verification

From this directory on Linux with Bash, coreutils, diffutils, Git, Lean 4.19.0 and Lake installed, run the following commands. The first download requires several GB. The Mathlib revision is pinned by verifier.sh. If that checkout and its cache are already available, just run bash replay.sh /path/to/mathlib4.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

The expected last line is `OK  Florn324.time_bound  Florn324.no_counterexample  Florn324.double_X`. The script checks the payload hashes, the Lean file and the recorded dependencies of 17 statements, then appends the illustrative corollary from [Exemple.lean](Exemple.lean) in memory and checks it too. Both outputs are included. The only axioms listed are propext, Classical.choice and Quot.sound. This reproduces the mathematical check without a FLORN account. A fresh model response may differ.

## What Lean checks

[The proof](Borne324.lean) uses real normed tangent spaces, pointwise witnesses for the angular terms and a continuous path differentiable away from finitely many joins on each compact interval. The local cone and closure are explicit. The main bound holds for every B and every nonnegative k. Mapping the French input and sphere geometry to these assumptions involves human-readable mathematics, not automated parsing. The axial example uses k(N) = 0 and B(N) = 0 at a minimum. The directional derivative at the minimum equals the squared gradient norm by the definition of the gradient. This last geometric identification is explained in the note. Approaching the global ceiling along the axis requires access to arbitrarily large X.

The source is credited to OpenAI. FLORN performed this separate analysis. No endorsement is implied.
