# OpenAI formułuje tezę. FLORN ją wyjaśnia. Lean sprawdza dowód.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Czy krzywa przyczynowa skierowana w przeszłość może przekroczyć granicę czasu podaną przez OpenAI? FLORN odtworzył rozumowanie w 2 min 02 s. Następnie Lean sprawdził dokładniejsze oszacowanie zależne od osiągniętego punktu.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

Kontrola obejmuje lokalne oszacowanie z § 2.1 pracy OpenAI. Ogólne twierdzenia o cenzurze kosmicznej pozostają poza jej zakresem.

## Gdy X się podwaja, upływa najwyżej połowa granicznego czasu

Przy X = mX₀ upływa najwyżej część 1 − 1/m granicznego czasu 1/(c₂X₀). Krzywa pokazuje teoretyczne ograniczenie. Promień światła na osi N osiąga je, jeśli pozwala na to dziedzina.

Jeśli w całym obszarze X ≤ R, oszacowanie jest jeszcze dokładniejsze.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## Eksperyment

Udowodnić ostrą nierówność wyłącznie na podstawie H01–H10. Uzasadnić każde przejście, uwzględnić dT/ds = 0, poszukać kontrprzykładów i odróżnić sprawdzone obliczenia od proponowanego rozumowania.

Pytanie zawierało tezę do udowodnienia. Francuski plik CSV ma 11 wierszy i 6 kolumn. H11 opisuje wariant osiowy wyłączony z dowodu. Artykuł podaje już nierówność różniczkową, również dla dT = 0.

**H01**  T rośnie ku przeszłości, X ku zewnętrznemu brzegowi.  t = −T.

**H02–H03**  Sfera jednostkowa ze standardową metryką h. Obie stałe są dodatnie.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F jest funkcją wysokości o minimum w N. Pole B i gładka funkcja osiowosymetryczna k spełniają  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (poza małą czaszą wokół N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  Stożek przeszłości to domknięcie zbioru przyczynowych wektorów stycznych z u > 0, z wyłączeniem wektora zerowego.  W = Y/u  (u > 0).

**H10**  Krzywa ciągła, kawałkami C¹, w obszarze X > 0. Brak wniosków po wyjściu.  X(0) = X₀ > 0, T(0) = T₀.

## Cztery kroki rozumowania

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Dla u > 0 z przyczynowości wynika r ≥ Au ≥ c₂X²u. Ta nierówność oraz u ≥ 0 zachodzą też w domknięciu. Potencjał Φ nie rośnie na żadnym odcinku. Ciągłość pozwala połączyć odcinki. Nierówność jest ostra, bo 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Dla u = 0 metryka wymusza Y = 0. Orientacja daje r ≥ 0, a wykluczenie wektora zerowego daje r > 0. Odwrotnie, (ε,r,−εB) jest przyczynowy dla 0 < ε < r/A. Ujemny kierunek radialny jest świetlny, lecz ma przeciwny zwrot.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Dla u > 0 wszystkie trzy poprawki są nieujemne. Równość z c₂X² zachodzi dokładnie wtedy, gdy k = 0, W = −B i g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

W minimum N gradient F znika. Ponieważ k(N) = 0, promień osiowy osiąga równość. Aby czas mógł dowolnie zbliżyć się do granicy na tym promieniu, obszar musi dopuszczać dowolnie duże X.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Powtórz weryfikację

FLORN potwierdził trzy poniższe tożsamości algebraiczne. Pozostałe pięć stwierdzeń wykraczało poza język weryfikatora. Badanie uzupełniające zakończono po kontroli opisowej. Raport pozostaje częściowy.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Po analizie sformalizowano dowód przy użyciu Codex w Lean 4.19.0. Płaszczyzny styczne są modelowane jako rzeczywiste przestrzenie unormowane. Na każdym przedziale zwartym jest skończenie wiele połączeń. Nota wyjaśnia związek z tekstem i geometryczną definicję gradientu.

Rozpakuj archiwum i uruchom polecenia w rozpakowanym folderze, używając Bash, Git i Lean 4.19.0. Zarezerwuj kilka GB na Mathlib. Skrypt sprawdza sumy kontrolne, dowód i przykład. Ponowna analiza CSV może dać inne sformułowanie.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/pl/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
