# OpenAI formuliert die Aussage. FLORN erklärt sie. Lean prüft sie.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Kann eine in die Vergangenheit gerichtete kausale Kurve die von OpenAI genannte Zeitgrenze überschreiten? FLORN rekonstruierte die Begründung in 2 Min. 02 Sek. Anschließend prüfte Lean eine genauere Schranke, die vom erreichten Punkt abhängt.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

Geprüft wurde die lokale Schranke aus § 2.1 des OpenAI-Manuskripts. Die allgemeinen Sätze zur kosmischen Zensur liegen außerhalb dieser Prüfung.

## Wenn sich X verdoppelt, ist höchstens die Hälfte der Zeitgrenze erreicht

Bei X = mX₀ beträgt die verstrichene Zeit höchstens den Anteil 1 − 1/m der Grenze 1/(c₂X₀). Die Kurve zeigt die theoretische Schranke. Ein Lichtstrahl auf der N-Achse erreicht sie, soweit das Gebiet dies zulässt.

Gilt überall X ≤ R, ergibt sich eine noch engere Schranke.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## Das Experiment

Die strikte Schranke nur aus H01–H10 beweisen. Jeden Schluss begründen, dT/ds = 0 behandeln, nach Gegenbeispielen suchen und geprüfte Rechnungen von vorgeschlagenen Argumenten trennen.

Die Fragestellung gab die zu beweisende Aussage vor. Die französische CSV-Datei enthält 11 Zeilen und 6 Spalten. Die axiale Variante H11 bleibt ausgeschlossen. Das Manuskript nennt bereits die Differentialungleichung einschließlich dT = 0.

**H01**  T wächst zur Vergangenheit hin, X zum äußeren Rand.  t = −T.

**H02–H03**  Einheitssphäre mit runder Metrik h. Beide Konstanten sind positiv.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F ist eine Höhenfunktion mit Minimum in N. Für das Feld B und die glatte achsensymmetrische Funktion k gilt  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (außerhalb einer kleinen Kappe um N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  Der Vergangenheitskegel ist der Abschluss der kausalen Tangentialvektoren mit u > 0 ohne den Nullvektor.  W = Y/u  (u > 0).

**H10**  Stetige, stückweise C¹-Kurve im Gebiet X > 0. Keine Aussage nach dem Austritt.  X(0) = X₀ > 0, T(0) = T₀.

## Vier Schritte zum Ergebnis

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Für u > 0 folgt aus der Kausalität r ≥ Au ≥ c₂X²u. Diese Ungleichung und u ≥ 0 gelten auch im Abschluss. Das Potenzial Φ nimmt auf keinem Teilstück zu. Stetigkeit verbindet die Teilstücke. Wegen 1/X > 0 ist die Schranke strikt.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Für u = 0 erzwingt die Metrik Y = 0. Die Orientierung liefert r ≥ 0 und der Ausschluss des Nullvektors r > 0. Umgekehrt ist (ε,r,−εB) für 0 < ε < r/A kausal. Eine negative radiale Richtung ist lichtartig, zeigt aber in die Gegenrichtung.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Für u > 0 sind die drei Korrekturen nichtnegativ. Gleichheit mit c₂X² gilt genau für k = 0, W = −B und g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

Am Minimum N verschwindet der Gradient von F. Wegen k(N) = 0 erreicht der axiale Strahl die Gleichheit. Er kann sich der Zeitgrenze nur dann beliebig nähern, wenn das Gebiet beliebig große X zulässt.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Prüfung wiederholen

FLORN bestätigte die drei folgenden algebraischen Identitäten. Die übrigen fünf Aussagen ließen sich in der Prüfsprache nicht ausdrücken. Die ergänzende Untersuchung endete nach einer deskriptiven Prüfung. Der Bericht ist unvollständig.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Nach der Analyse wurde der Beweis mit Codex in Lean 4.19.0 formalisiert. Die Tangentialebenen werden als reelle normierte Räume modelliert. Auf jedem kompakten Intervall gibt es endlich viele Übergänge. Die Notiz erläutert die Zuordnung zum Text und die geometrische Definition des Gradienten.

Archiv entpacken und im entpackten Ordner die Befehle mit Bash, Git und Lean 4.19.0 ausführen. Für Mathlib werden mehrere GB benötigt. Das Skript prüft die Prüfsummen, den Beweis und das Beispiel. Eine erneute CSV-Analyse kann einen anderen Wortlaut liefern.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/de/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
