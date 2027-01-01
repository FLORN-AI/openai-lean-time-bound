# OpenAI가 제시하고 FLORN이 설명하며 Lean이 검증합니다.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

과거로 향하는 인과 곡선이 OpenAI가 제시한 시간 상한을 넘을 수 있을까요? FLORN은 2분 02초 만에 논증을 재구성했습니다. 이후 Lean이 도달 지점에 따라 달라지는 더 정밀한 상한을 검증했습니다.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

검증 범위는 OpenAI 원고 2.1절의 국소 상한입니다. 우주 검열 가설에 관한 일반 정리는 검증 범위에서 제외됩니다.

## X가 두 배가 되면 경과 시간은 상한의 절반 이하입니다

X = mX₀일 때 경과 시간은 상한 1/(c₂X₀)의 1 − 1/m 이하입니다. 곡선은 이론적 상한을 나타냅니다. 영역이 허용하면 N축 위의 광선이 이 상한에 도달합니다.

영역 전체에서 X ≤ R이면 상한을 더 낮출 수 있습니다.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## 실험 설계

H01부터 H10까지만 사용해 엄격한 부등식을 증명합니다. 모든 추론을 정당화하고 dT/ds = 0인 경우를 다루며 반례를 찾고 검증한 계산과 제안된 논증을 구별합니다.

질문에는 증명할 결론이 주어졌습니다. 프랑스어 CSV 파일은 11행 6열입니다. H11은 별도의 축 방향 변형으로 증명에서 제외했습니다. 원고에는 dT = 0인 경우까지 포함한 미분 부등식이 이미 나옵니다.

**H01**  T는 과거를 향해 증가하며 X는 바깥 경계로 갈수록 증가합니다.  t = −T.

**H02–H03**  단위 구면의 표준 계량은 h입니다. 두 상수는 양수입니다.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F는 N에서 최솟값을 갖는 높이 함수입니다. 벡터장 B와 매끄러운 축대칭 함수 k는 다음을 만족합니다.  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (N 주위의 작은 구면 덮개 밖).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  과거 원뿔은 u > 0인 인과적 접벡터 집합의 폐포에서 영벡터를 제외한 것입니다.  W = Y/u  (u > 0).

**H10**  X > 0인 영역에서 연속이고 구간별로 C¹인 경로입니다. 영역을 벗어난 뒤에는 결론을 내리지 않습니다.  X(0) = X₀ > 0, T(0) = T₀.

## 네 단계의 논증

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

u > 0이면 인과 조건에 따라 r ≥ Au ≥ c₂X²u입니다. 이 부등식과 u ≥ 0은 폐포에서도 성립합니다. 따라서 각 구간에서 퍼텐셜 Φ는 증가하지 않으며 연속성으로 구간을 연결합니다. 1/X > 0이므로 마지막 부등호는 엄격합니다.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

u = 0이면 계량에 의해 Y = 0입니다. 방향에 따라 r ≥ 0이고 영벡터를 제외하면 r > 0입니다. 역으로 0 < ε < r/A일 때 (ε,r,−εB)는 인과적입니다. 음의 반지름 방향은 빛꼴이지만 방향이 반대입니다.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

u > 0일 때 세 보정항은 모두 음이 아닙니다. k = 0, W = −B, g = 0이 동시에 성립할 때만 그리고 그때 항상 c₂X²와 같습니다.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

최솟점 N에서 F의 기울기는 0입니다. k(N) = 0이므로 축 위의 광선에서 등호가 성립합니다. 이 광선의 경과 시간이 상한에 임의로 가까워지려면 영역 안에서 X가 얼마든지 커질 수 있어야 합니다.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## 검증 재현하기

FLORN은 아래 세 대수 항등식을 인증했습니다. 나머지 다섯 명제는 검증기 언어로 표현할 수 없었습니다. 추가 조사는 기술적 특성 확인 단계에서 중단되어 보고서는 부분 결과로 남았습니다.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

분석 후 Codex로 Lean 4.19.0에서 증명을 형식화했습니다. 접평면은 실수 노름 공간으로 모델링하고 각 콤팩트 구간에 유한 개의 연결점을 허용합니다. 기술 문서에서 원문과의 대응 관계 및 기울기의 기하학적 정의를 설명합니다.

압축을 풀고 해당 폴더에서 Bash, Git, Lean 4.19.0으로 아래 명령을 실행합니다. Mathlib에 수 GB가 필요합니다. 스크립트가 파일 해시를 확인하고 증명과 예제를 다시 검증합니다. CSV를 재분석하면 문구가 달라질 수 있습니다.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/ko/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
