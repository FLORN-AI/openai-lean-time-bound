# A OpenAI enuncia. O FLORN explica. O Lean verifica.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Uma trajetória causal orientada para o passado pode ultrapassar o limite de tempo indicado pela OpenAI? O FLORN reconstruiu o argumento em 2 min 02 s. Em seguida, o Lean verificou uma cota mais precisa que depende do ponto atingido.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

A verificação trata da cota local do § 2.1 do manuscrito da OpenAI. Os teoremas gerais sobre a censura cósmica ficam fora do escopo.

## Quando X dobra, o tempo decorrido é de no máximo metade do limite

Em X = mX₀, o tempo decorrido corresponde a no máximo uma fração 1 − 1/m do limite 1/(c₂X₀). A curva mostra a cota teórica. Um raio de luz no eixo N a atinge se o domínio permitir.

Se X ≤ R em toda a região, a cota fica ainda menor.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## O experimento

Demonstrar a cota estrita usando apenas H01–H10. Justificar cada implicação, tratar dT/ds = 0, buscar contraexemplos e distinguir os cálculos verificados do raciocínio proposto.

A pergunta fornecia a conclusão a demonstrar. O CSV em francês tem 11 linhas e 6 colunas. H11 descreve uma variante axial excluída da prova. O artigo já apresenta a desigualdade diferencial, inclusive para dT = 0.

**H01**  T cresce em direção ao passado e X em direção à borda externa.  t = −T.

**H02–H03**  Esfera unitária com métrica redonda h. As duas constantes são positivas.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F é uma função altura com mínimo em N. O campo B e a função suave k com simetria axial satisfazem  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (fora de uma pequena calota em torno de N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  O cone passado é o fecho das tangentes causais com u > 0, excluindo o vetor nulo.  W = Y/u  (u > 0).

**H10**  Trajetória contínua, C¹ por partes, na região X > 0. Nada se afirma após a saída.  X(0) = X₀ > 0, T(0) = T₀.

## Quatro passos do raciocínio

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Para u > 0, a causalidade implica r ≥ Au ≥ c₂X²u. Essa desigualdade e u ≥ 0 valem no fecho. O potencial Φ é não crescente em cada trecho. A continuidade permite unir os trechos. A cota é estrita pois 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Se u = 0, a métrica exige Y = 0. A orientação dá r ≥ 0 e a exclusão do vetor nulo dá r > 0. Reciprocamente, (ε,r,−εB) é causal para 0 < ε < r/A. Uma direção radial negativa é de tipo luz, mas tem sentido oposto.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Para u > 0, as três correções são não negativas. A igualdade com c₂X² vale se e somente se k = 0, W = −B e g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

No mínimo N, o gradiente de F se anula. Como k(N) = 0, o raio axial realiza a igualdade. Para se aproximar do limite por esse raio, a região deve permitir valores de X arbitrariamente grandes.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Reproduzir a verificação

O FLORN certificou as três identidades algébricas abaixo. As outras cinco afirmações excediam a linguagem do verificador. A investigação adicional parou após uma verificação descritiva. O relatório permanece parcial.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Após a análise, o argumento foi formalizado em Lean 4.19.0 com o Codex. Os planos tangentes são modelados como espaços normados reais, com um número finito de junções em cada intervalo compacto. A nota explica a correspondência com o texto e a definição geométrica do gradiente.

Descompacte o arquivo e execute estes comandos na pasta extraída com Bash, Git e Lean 4.19.0. Reserve vários GB para a Mathlib. O script confere os hashes e repete a prova e o exemplo. Uma nova análise do CSV pode gerar outro texto.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/pt/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
