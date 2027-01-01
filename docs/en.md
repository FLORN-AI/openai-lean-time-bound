# OpenAI states it. FLORN explains it. Lean checks it.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Can a past-directed causal path exceed the time limit stated by OpenAI? FLORN reconstructed the argument in 2 minutes and 2 seconds. Lean then checked a sharper bound that depends on the endpoint.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

The check covers the local bound in § 2.1 of the OpenAI manuscript. The general theorems on cosmic censorship are outside its scope.

## When X doubles, at most half the time limit has elapsed

At X = mX₀, elapsed time is at most the fraction 1 − 1/m of the limit 1/(c₂X₀). The curve shows the theoretical bound. A light ray along the N axis attains it wherever the domain allows.

If X ≤ R throughout the region, the bound tightens further.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## The experiment

Prove the strict bound from H01–H10 alone. Justify every implication, handle dT/ds = 0, look for counterexamples and separate verified calculations from proposed reasoning.

The question supplied the target conclusion. The French CSV has 11 rows and 6 columns. H11 describes an axial variant excluded from the proof. The paper already states the differential inequality, including dT = 0.

**H01**  T increases towards the past and X towards the outer rim.  t = −T.

**H02–H03**  The unit sphere has the round metric h. Both constants are positive.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F is a height function with minimum N. The field B and the smooth axisymmetric function k satisfy  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (outside a small cap around N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  The past cone is the closure of causal tangents with u > 0, excluding the zero vector.  W = Y/u  (u > 0).

**H10**  Continuous, piecewise C¹ path in the region X > 0. No claim is made after exit.  X(0) = X₀ > 0, T(0) = T₀.

## Four steps of the argument

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

For u > 0, causality gives r ≥ Au ≥ c₂X²u. This inequality and u ≥ 0 extend to the closure. The potential Φ is nonincreasing on each piece. Continuity joins the pieces. Strictness follows from 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

If u = 0, the metric forces Y = 0. Orientation gives r ≥ 0, hence r > 0 since the zero vector is excluded. Conversely, (ε,r,−εB) is causal for 0 < ε < r/A. A negative radial direction is null but points the other way.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

For u > 0, all three corrections are nonnegative. Equality with c₂X² holds exactly when k = 0, W = −B and g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

At the minimum N, the gradient of F vanishes. Since k(N) = 0, the axial ray attains equality. Approaching the time limit along it requires the region to allow arbitrarily large X.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Reproduce the check

FLORN certified the three algebraic identities below. The other five assertions fell outside its verifier’s language. The follow-up stopped after a descriptive check. The report remains partial.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

After the analysis, the argument was formalized in Lean 4.19.0 with Codex. The tangent planes are modeled as real normed spaces, with finitely many joins on each compact interval. The note explains the mapping to the text and the geometric definition of the gradient.

Unzip the archive and run these commands inside the extracted folder with Bash, Git and Lean 4.19.0. Allow several GB for Mathlib. The script checks file hashes and replays the proof and example. A fresh CSV analysis may produce different text.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
