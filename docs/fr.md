# OpenAI l’annonce. FLORN l’explique. Lean le vérifie.

FLORN 324 · 2027-01-01 · 07:33:43 – 07:35:45 UTC · GPT-6.3 Astra

Un trajet causal vers le passé peut-il dépasser la durée annoncée par OpenAI ? FLORN a reconstruit l’argument en 2 min 02 s. Lean a ensuite vérifié une borne plus précise, qui dépend du point atteint.

0 ≤ T − T₀ ≤ 1/(c₂X₀) − 1/(c₂X) < 1/(c₂X₀)

Le contrôle porte sur la borne locale du § 2.1 de l’article d’OpenAI. Les théorèmes généraux sur la censure cosmique restent hors de cette vérification.

## Quand X double, la durée atteint au plus la moitié du plafond

À X = mX₀, la durée écoulée vaut au plus la fraction 1 − 1/m du plafond 1/(c₂X₀). La courbe représente la limite théorique. Le rayon lumineux sur l’axe N l’atteint si le domaine le permet.

Si X ≤ R dans toute la zone, la borne se resserre encore.   T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## L’expérience

Démontrer la borne stricte à partir des seules hypothèses H01 à H10. Justifier chaque implication, traiter dT/ds = 0, chercher des contre-exemples et distinguer le calcul vérifié du raisonnement proposé.

La question donnait la conclusion à démontrer. Le CSV français contient 11 lignes et 6 colonnes. H11 décrit une variante axiale exclue de la preuve. L’article indique déjà l’inégalité différentielle, y compris à dT = 0.

**H01**  T augmente vers le passé et X vers le bord extérieur.  t = −T.

**H02–H03**  Sphère unité de métrique ronde h. Les deux constantes sont positives.  θ ∈ S², ‖V‖² = h(V,V), c₂ > 0, b₀ > 0.

**H04–H06**  F est une hauteur de minimum N. Le champ B et la fonction lisse axisymétrique k vérifient  F = a·θ, ‖a‖ = 1, F(N) = min F, F(S*) = max F, B = b₀ gradₕ F, 0 ≤ k ≤ 1, k(N) = 0, k = 1 (hors d’une petite calotte autour de N).

**H07**  v = (u,r,Y) = (T′,X′,θ′), A = c₂X² + kX, Q = ‖Y + uB‖², g(v,v) = −2ur + 2Au² + Q ≤ 0.

**H08–H09**  Le cône passé est la fermeture des tangentes causales avec u > 0, privée du vecteur nul.  W = Y/u  (u > 0).

**H10**  Trajet continu, C¹ par morceaux, dans la zone X > 0. Aucune conclusion après la sortie.  X(0) = X₀ > 0, T(0) = T₀.

## Les quatre étapes du raisonnement

### F01 · A01 · A02

Φ = 1/X + c₂T,   Φ′ = −r/X² + c₂u ≤ 0

Pour u > 0, la causalité impose r ≥ Au ≥ c₂X²u. Cette inégalité et u ≥ 0 passent à la fermeture. Le potentiel Φ ne croît donc sur aucun morceau. La continuité permet de raccorder les morceaux. La borne est stricte car 1/X > 0.

`cone_bounds · phi_deriv · patch · time_bound`

### F02 · A03 · A04

u = 0  ⇒  Y = 0,  r > 0,  Φ′ < 0

Si u = 0, la métrique impose Y = 0. L’orientation impose r ≥ 0, puis r > 0 car le vecteur nul est exclu. Réciproquement, (ε,r,−εB) est causal pour 0 < ε < r/A. Une direction radiale négative est lumineuse mais de sens opposé.

`time_zero · phi_strict_at_zero`

### F03 · A05 · A06

r/u = c₂X² + kX + ‖W + B‖²/2 − g(v,v)/(2u²)

Pour u > 0, les trois corrections sont non négatives. L’égalité avec c₂X² a lieu si et seulement si k = 0, W = −B et g = 0.

`angular_formula · angular_equality`

### F04 · A07 · A08

X(T) = X₀ / [1 − c₂X₀(T − T₀)]

Au minimum N, le gradient de F s’annule. Avec k(N) = 0, le rayon axial réalise l’égalité. On ne peut approcher le plafond par ce rayon que si la zone permet des valeurs de X arbitrairement grandes.

`field_at_min · axis_solution · axis_path · conditional_supremum`

## Reproduire la vérification

FLORN a certifié les trois identités algébriques ci-dessous. Les cinq autres assertions dépassaient le langage de son vérificateur. L’exploration complémentaire s’est arrêtée après un contrôle descriptif. Le rapport reste partiel.

- A01   2u(r − au) = −(−2ur + 2au² + z) + z
- A03   −2ur + 2au² = 2u(au − r)
- A05   (uw + ub)² = u²(w + b)²

A02, A04, A06, A07, A08 · NOT_EXPRESSIBLE

Après l’analyse, la preuve a été traduite avec Codex dans Lean 4.19.0. Les plans tangents sont modélisés par des espaces normés réels, avec un nombre fini de raccords sur chaque intervalle compact. La correspondance avec le texte et la définition géométrique du gradient est explicitée dans la note.

Décompressez l’archive, puis exécutez ces commandes dans son dossier avec Bash, Git et Lean 4.19.0. Prévoyez plusieurs Go pour Mathlib. Le script contrôle les empreintes et rejoue la preuve et l’exemple. Une nouvelle analyse du CSV peut produire une autre rédaction.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash replay.sh mathlib4
```

[OpenAI · Vacuum gravitational collapse I, § 2.1](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880) · [FLORN](https://florn.ai/fr/results/openai-lean) · [ZIP](https://florn.ai/results/openai-lean/replay.zip)
