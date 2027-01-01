# OpenAI 提出，FLORN 解释，Lean 验证。

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

指向过去的因果曲线能否超过 OpenAI 给出的时间上限？FLORN 用 2 分 02 秒重建了论证。随后，Lean 验证了一个取决于终点的更精确上界。

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

验证范围仅限于 OpenAI 手稿第 2.1 节中的局部上界。关于宇宙监督假说的一般性定理不在本次验证范围内。

## 当 X 加倍时，经过的时间至多为上限的一半

当 X = mX₀ 时，经过的时间至多为上限 1/(c₂X₀) 的 1 − 1/m。曲线表示理论上界。如果区域允许，N 轴上的光线可以达到这一上界。

如果整个区域都满足 X ≤ R，上界可以进一步降低。   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## 实验设计

仅从 H01 至 H10 证明严格不等式。论证每一步推理，处理 dT/ds = 0 的情形，寻找反例，区分已验证的计算和提出的推理。

问题中已给出待证结论。法语 CSV 文件有 11 行、6 列。H11 是另一个轴向变体，不参与证明。手稿已给出包括 dT = 0 情形在内的微分不等式。

**H01**  T 向过去增大，X 向外边界增大。  t = −T.

**H02–H03**  单位球面具有标准圆度量 h。两个常数都为正。  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F 为在 N 处取最小值的高度函数。向量场 B 和光滑轴对称函数 k 满足以下条件。  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (N 附近小球冠之外).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  过去锥是所有 u > 0 的因果切向量构成的集合的闭包，再去掉零向量。  W = Y/u  (u > 0).

**H10**  曲线在 X > 0 的区域内连续且分段 C¹。离开该区域后不作结论。  X(0) = X₀ > 0, T(0) = T₀.

## 论证的四个步骤

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

当 u > 0 时，因果条件给出 r ≥ Au ≥ c₂X²u。这一不等式与 u ≥ 0 在闭包上仍然成立。因此势函数 Φ 在每段上都不增，连续性使各段可以衔接。由于 1/X > 0，最后的不等式严格成立。

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

若 u = 0，度量要求 Y = 0。由定向得 r ≥ 0，排除零向量后有 r > 0。反过来，若 0 < ε < r/A，则 (ε,r,−εB) 是因果向量。负径向向量虽为类光向量，但方向相反。

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

当 u > 0 时，三个修正项均非负。恰好在 k = 0、W = −B 且 g = 0 时，径向速度等于 c₂X²。

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

在最小点 N 处，F 的梯度为零。由于 k(N) = 0，轴上的光线可以达到等号。沿这条光线任意接近时间上限的前提是该区域允许 X 任意大。

`field_at_min · axis_solution · axis_path · conditional_supremum`

## 复现验证

FLORN 认证了下列三个代数恒等式。其余五项超出了验证器语言的表达范围。补充研究在描述性检查后停止，报告仍为部分结果。

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

分析结束后，使用 Codex 在 Lean 4.19.0 中形式化了证明。切平面建模为实赋范空间，每个紧区间内只允许有限个拼接点。技术说明解释了形式化与原文的对应关系以及梯度的几何定义。

解压后，在解压目录下使用 Bash、Git 和 Lean 4.19.0 运行以下命令。请为 Mathlib 预留数 GB 空间。脚本会核对文件哈希并重新验证证明和示例。重新分析 CSV 时，文字表述可能有所不同。

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/zh/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
