# OpenAI が提示し、FLORN が解説し、Lean が検証する。

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

過去向きの因果曲線は、OpenAI が示した時間の上限を超えられるでしょうか。FLORN は2分2秒で論証を再構成し、その後 Lean が到達点に応じたより精密な上界を検証しました。

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

検証の対象は OpenAI の原稿の第2.1節にある局所的な上界です。宇宙検閲に関する一般定理は対象外です。

## X が2倍になった時点で、経過時間は上限の半分以下

X = mX₀ では、経過時間は上限 1/(c₂X₀) の 1 − 1/m 以下です。曲線は理論上の上界を示します。領域が許せば N 軸上の光線がこの上界に達します。

領域全体で X ≤ R なら、さらに小さい上界を得ます。   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## 実験の設定

H01〜H10 だけから厳密な不等式を証明し、各推論を正当化する。dT/ds = 0 の場合を扱い、反例を探し、検証済みの計算と提案された論証を区別する。

証明すべき結論は質問に含まれていました。フランス語の CSV は11行6列です。H11 は別の軸上の問題であり、証明から除外しました。原稿には dT = 0 も含めた微分不等式が既に示されています。

**H01**  T は過去に向かって、X は外縁に向かって増加します。  t = −T.

**H02–H03**  標準計量 h を持つ単位球面を考えます。両定数は正です。  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F は N で最小となる高さ関数です。ベクトル場 B と滑らかな軸対称関数 k は次を満たします。  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (N の周りの小さな球冠の外).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  過去向きの錐は u > 0 の因果的接ベクトルの集合の閉包から零ベクトルを除いたものです。  W = Y/u  (u > 0).

**H10**  X > 0 の領域内で連続かつ区分的に C¹ の曲線を考えます。領域を出た後は扱いません。  X(0) = X₀ > 0, T(0) = T₀.

## 論証の4段階

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

u > 0 なら因果条件から r ≥ Au ≥ c₂X²u です。この不等式と u ≥ 0 は閉包でも成り立ちます。各区間でポテンシャル Φ は非増加で、連続性により区間をつなげられます。1/X > 0 なので最後の不等号は厳密です。

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

u = 0 なら計量から Y = 0、向きから r ≥ 0 となり、零ベクトルを除くので r > 0 です。逆に 0 < ε < r/A のとき (ε,r,−εB) は因果的です。負の動径方向は光的でも向きが逆です。

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

u > 0 のとき補正3項はすべて非負です。c₂X² と等しくなる必要十分条件は k = 0、W = −B、g = 0 です。

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

最小点 N で F の勾配はゼロです。k(N) = 0 なので軸上の光線で等号が成立します。この光線で時間の上限にいくらでも近づくには、領域が任意に大きな X を許す必要があります。

`field_at_min · axis_solution · axis_path · conditional_supremum`

## 検証を再現する

FLORN は以下の3つの代数的恒等式を認証しました。残り5件は検証器の言語では表現できませんでした。追加調査は記述的な確認の後で終了し、報告は部分的なものです。

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

分析後に Codex で証明を Lean 4.19.0 に形式化しました。接平面は実ノルム空間とし、各コンパクト区間の接続点は有限個とします。注記で原文との対応と勾配の幾何学的定義を説明します。

アーカイブを展開し、そのフォルダー内で Bash、Git、Lean 4.19.0 を使って次のコマンドを実行してください。Mathlib に数 GB 必要です。スクリプトがハッシュと証明と例を検証します。CSV を再分析すると表現が変わる場合があります。

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/ja/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
