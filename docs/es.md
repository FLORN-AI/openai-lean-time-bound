# OpenAI lo enuncia. FLORN lo explica. Lean lo verifica.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

¿Puede una trayectoria causal hacia el pasado superar el límite de tiempo indicado por OpenAI? FLORN reconstruyó el argumento en 2 min 02 s. Después, Lean verificó una cota más precisa que depende del punto alcanzado.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

La verificación abarca la cota local del § 2.1 del manuscrito de OpenAI. Los teoremas generales sobre la censura cósmica quedan fuera de su alcance.

## Cuando X se duplica, ha transcurrido como máximo la mitad del tiempo límite

En X = mX₀, el tiempo transcurrido es como máximo la fracción 1 − 1/m del límite 1/(c₂X₀). La curva muestra la cota teórica. Un rayo de luz sobre el eje N la alcanza si el dominio lo permite.

Si X ≤ R en toda la región, la cota se ajusta aún más.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## El experimento

Demostrar la cota estricta solo con H01–H10. Justificar cada implicación, tratar dT/ds = 0, buscar contraejemplos y distinguir los cálculos verificados del razonamiento propuesto.

La pregunta incluía la conclusión que debía demostrarse. El CSV en francés contiene 11 filas y 6 columnas. H11 es una variante axial excluida de la prueba. El artículo ya enuncia la desigualdad diferencial, incluso para dT = 0.

**H01**  T crece hacia el pasado y X hacia el borde exterior.  t = −T.

**H02–H03**  Esfera unidad con métrica redonda h. Ambas constantes son positivas.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F es una función altura con mínimo en N. El campo B y la función suave axisimétrica k cumplen  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (fuera de un pequeño casquete en torno a N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  El cono pasado es la clausura de las tangentes causales con u > 0, excluido el vector nulo.  W = Y/u  (u > 0).

**H10**  Trayectoria continua, C¹ a trozos, en la zona X > 0. No se afirma nada tras salir.  X(0) = X₀ > 0, T(0) = T₀.

## Cuatro pasos del razonamiento

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Para u > 0, la causalidad implica r ≥ Au ≥ c₂X²u. Esta desigualdad y u ≥ 0 se conservan en la clausura. El potencial Φ no crece en ningún tramo. La continuidad permite unirlos. La cota es estricta porque 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Si u = 0, la métrica exige Y = 0. La orientación da r ≥ 0 y, al excluir el vector nulo, r > 0. Recíprocamente, (ε,r,−εB) es causal para 0 < ε < r/A. Una dirección radial negativa es de tipo luz pero tiene sentido opuesto.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Para u > 0, las tres correcciones son no negativas. La igualdad con c₂X² se da exactamente cuando k = 0, W = −B y g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

En el mínimo N se anula el gradiente de F. Como k(N) = 0, el rayo axial alcanza la igualdad. Aproximarse al límite por ese rayo requiere que la región admita valores de X arbitrariamente grandes.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Reproducir la verificación

FLORN certificó las tres identidades algebraicas siguientes. Las otras cinco afirmaciones excedían el lenguaje del verificador. La investigación complementaria se detuvo tras un control descriptivo. El informe sigue siendo parcial.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Tras el análisis se formalizó el argumento en Lean 4.19.0 con Codex. Los planos tangentes se modelan como espacios normados reales, con un número finito de uniones en cada intervalo compacto. La nota explica la correspondencia con el texto y la definición geométrica del gradiente.

Descomprima el archivo y ejecute estos comandos dentro de la carpeta extraída con Bash, Git y Lean 4.19.0. Reserve varios GB para Mathlib. El script comprueba las huellas y repite la prueba y el ejemplo. Un nuevo análisis del CSV puede producir otro texto.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/es/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
