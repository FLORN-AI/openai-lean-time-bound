# OpenAI lo enuncia. FLORN lo spiega. Lean lo verifica.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Una traiettoria causale diretta verso il passato può superare il limite di tempo indicato da OpenAI? FLORN ha ricostruito il ragionamento in 2 min 02 s. Lean ha poi verificato una stima più precisa che dipende dal punto raggiunto.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

La verifica riguarda la stima locale del § 2.1 del manoscritto di OpenAI. I teoremi generali sulla censura cosmica restano fuori dal suo ambito.

## Quando X raddoppia, è trascorsa al massimo metà del tempo limite

In X = mX₀ il tempo trascorso è al massimo la frazione 1 − 1/m del limite 1/(c₂X₀). La curva mostra il limite teorico. Un raggio di luce sull’asse N lo raggiunge se il dominio lo consente.

Se X ≤ R in tutta la regione, la stima si restringe ulteriormente.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## L’esperimento

Dimostrare il limite stretto usando solo H01–H10. Giustificare ogni implicazione, trattare dT/ds = 0, cercare controesempi e distinguere i calcoli verificati dal ragionamento proposto.

La domanda indicava la conclusione da dimostrare. Il CSV francese ha 11 righe e 6 colonne. H11 descrive una variante assiale esclusa dalla prova. Il manoscritto enuncia già la disuguaglianza differenziale anche per dT = 0.

**H01**  T cresce verso il passato e X verso il bordo esterno.  t = −T.

**H02–H03**  Sfera unitaria con metrica rotonda h. Entrambe le costanti sono positive.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F è una funzione altezza con minimo in N. Il campo B e la funzione liscia assialsimmetrica k soddisfano  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (fuori da una piccola calotta attorno a N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  Il cono passato è la chiusura delle tangenti causali con u > 0, escluso il vettore nullo.  W = Y/u  (u > 0).

**H10**  Traiettoria continua, C¹ a tratti, nella zona X > 0. Nessuna conclusione dopo l’uscita.  X(0) = X₀ > 0, T(0) = T₀.

## I quattro passaggi del ragionamento

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Per u > 0 la causalità implica r ≥ Au ≥ c₂X²u. Questa disuguaglianza e u ≥ 0 valgono sulla chiusura. Il potenziale Φ non cresce su alcun tratto. La continuità raccorda i tratti. La disuguaglianza è stretta perché 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Se u = 0 la metrica impone Y = 0. L’orientamento dà r ≥ 0, quindi r > 0 escluso il vettore nullo. Viceversa (ε,r,−εB) è causale per 0 < ε < r/A. Una direzione radiale negativa è di tipo luce ma ha verso opposto.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Per u > 0 le tre correzioni sono non negative. Si ha uguaglianza con c₂X² se e solo se k = 0, W = −B e g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

Nel minimo N il gradiente di F si annulla. Poiché k(N) = 0, il raggio assiale realizza l’uguaglianza. Avvicinarsi al limite lungo quel raggio richiede che la zona ammetta valori di X arbitrariamente grandi.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Riproduci la verifica

FLORN ha certificato le tre identità algebriche sotto riportate. Le altre cinque affermazioni eccedevano il linguaggio del verificatore. L’indagine aggiuntiva si è fermata dopo un controllo descrittivo. Il rapporto resta parziale.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Dopo l’analisi, il ragionamento è stato formalizzato in Lean 4.19.0 con Codex. I piani tangenti sono modellati come spazi normati reali, con un numero finito di raccordi su ogni intervallo compatto. La nota spiega il legame con il testo e la definizione geometrica del gradiente.

Estrai l’archivio ed esegui questi comandi nella cartella estratta con Bash, Git e Lean 4.19.0. Servono diversi GB per Mathlib. Lo script controlla le impronte e ripete la prova e l’esempio. Una nuova analisi del CSV può generare un testo diverso.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/it/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
