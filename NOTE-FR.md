# Borne temporelle locale · génération 324

**Le théorème `Florn324.time_bound` est vérifié sous Lean 4.19.0.** Sur toute portion du trajet depuis son départ jusqu'à un point atteint dans la zone H10, il donne

$$
0 \le T-T_0 \le \frac{1}{c_2 X_0} - \frac{1}{c_2 X} < \frac{1}{c_2 X_0}.
$$

Ce contrôle effectué après l’analyse FLORN porte sur une traduction mathématique des hypothèses du CSV. Le rapport FLORN d'origine reste partiel. Son décompte de 3 affirmations certifiées sur 8 concerne son propre vérificateur. Les 5 autres étaient classées `NOT_EXPRESSIBLE`. Ces chiffres ne mesurent pas la fraction d'une démonstration.

## Périmètre et provenance

- [OpenAI, *Vacuum gravitational collapse I*, § 2.1, lignes 848 à 880](https://github.com/openai/math/blob/c2ab1aacf3956511db957253dc2a81f987ce529a/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L848-L880). L'édition du 30 décembre 2026 figure dans le [dépôt du 31 décembre](https://github.com/openai/math/commit/c2ab1aacf3956511db957253dc2a81f987ce529a). La section donne déjà l'inégalité différentielle, y compris à dT = 0, et le plafond temporel. La majoration dépendant du point atteint en est une conséquence.
- FLORN, génération 324, 1er janvier 2027. Le calcul a commencé à 07 h 33 min 43 s UTC et s'est terminé à 07 h 35 min 45 s UTC. Les 2 min 02 s correspondent aux horodatages du calcul. La préparation du CSV, le contrôle dans Lean et la rédaction du dossier ont eu lieu séparément.
- La question donnait à FLORN la borne stricte à démontrer. L’analyse a utilisé GPT-6.3 Astra. La formalisation Lean a été réalisée ensuite avec Codex. Le fichier Lean principal a été vérifié deux fois dans le même environnement, une fois avant archivage et une fois après extraction. Il s’agit d’un test de reproductibilité locale.
- Le fichier `H01-H10.csv` conserve les six champs de chacune des dix premières lignes du CSV original `FLORN-OpenAI-01-2.1.csv`. La variante H11 est exclue. Le SHA-256 du CSV original de 11 lignes est `daaa932081479370507c3e3dad47ce5c321a1f88abea0023f1dddaa7aebcbeab`.
- La correspondance entre le texte français et les hypothèses formelles fait l’objet de la note ci-dessous. Le fichier Lean ne lit aucun CSV. La convention de fermeture orientée et la régularité des trajets sont explicites dans H08 et H10. Le contrôle porte uniquement sur cette estimation locale. Il n’établit aucun des théorèmes globaux du manuscrit sur la censure cosmique.
- Le paramètre de parcours est orienté vers le passé. Sur chaque préfixe compact, « continu et C¹ par morceaux » est compris au sens usuel avec une subdivision finie. La preuve accepte même une simple dérivabilité sur l'intérieur des morceaux et ne demande aucune dérivée aux raccords. Elle ne s'étend pas sans justification à des courbes continues dont les dérivées satisfont seulement les conditions presque partout.

## Traduction des hypothèses

| Texte | Objet Lean et rôle du texte |
|---|---|
| H01, H03 | `T` croît dans le sens du passé. `c` est le coefficient unique c₂, strictement positif. Le signe de T′ est déduit de H08. |
| H02 | `Fiber s` représente le plan tangent en θ(s) avec la norme induite par h. La preuve s’applique à tout espace normé réel, même si la fibre varie avec s. |
| H04, H05 | La borne vaut pour tout champ B. L’identification de B(N) pour l’exemple axial est décrite ci-dessous. |
| H06 | La borne utilise seulement k ≥ 0. L’exemple axial utilise k(N) = 0. L’unicité du zéro de k n’est jamais supposée. |
| H07 | `g` reprend la forme quadratique sur (u,r,Y). `CausalAt` demande les dérivées de T et X et l'existence de témoins angulaires dans la fibre. La tangente géométrique fournit ces témoins par u = T′, r = X′, Y = θ′, B = B(θ), k = k(θ). |
| H08 | `positiveCone` impose u > 0 et g ≤ 0. `Past` prend sa fermeture dans la fibre et exclut le vecteur nul. À u > 0, l'inégalité décrit l'épigraphe r ≥ (c₂X² + kX)u + ‖Y+uB‖²/(2u). À point fixé cet ensemble est connexe, car il se paramètre par u > 0, Y libre et un excédent radial non négatif. |
| H09 | La quantité W est écrite `u⁻¹ • Y` uniquement lorsque u > 0. |
| H10 | `Icc a b` est un préfixe compact du trajet dans la zone du modèle. La fin b est arbitraire. On pose X₀ = X(a) et T₀ = T(a). L'ensemble fini `cuts` contient les raccords. |

La formalisation est volontairement plus générale que la géométrie sphérique pour F01 à F03. Elle permet des témoins angulaires ponctuels arbitraires. Elle démontre donc la borne pour une classe qui contient les trajets de H01–H10. Lean ne construit pas la sphère, son fibré tangent ou une interprétation automatique du français.

## Correspondance avec les cinq affirmations hors du langage de FLORN

| Affirmation | Résultat dans Borne324.lean |
|---|---|
| A02 · F01 | `cone_bounds`, `phi_deriv`, `patch`, `time_bound` et `no_counterexample` établissent la borne et excluent toute violation dans le modèle formalisé. |
| A04 · F02 | `time_zero` prouve les deux sens de la caractérisation. `phi_strict_at_zero` établit la décroissance stricte du potentiel à ces tangentes. |
| A06 · F03 | `angular_formula` et `angular_equality` prouvent l'identité et l'équivalence entre égalité radiale et annulation simultanée des trois corrections. |
| A07 · F04 | `field_at_min`, `axis_initial`, `axis_solution`, `axis_light` et `axis_path` traitent le minimum sous sa forme directionnelle, la trajectoire, sa dérivée et la nullité métrique. |
| A08 · F04 | `axis_fraction`, `limit_delay` et `conditional_supremum` traitent le facteur m, sa limite et la borne supérieure sous hypothèse d'accessibilité. `finite_cap` donne un plafond inférieur lorsque X est borné. |

## Démonstration lisible

Écrivons A = c₂X² + kX et Q = ‖Y + uB‖². Pour u > 0, la causalité impose 2u(r − Au) ≥ Q ≥ 0. Donc r ≥ Au ≥ c₂X²u. Les conditions u ≥ 0, r ≥ c₂X²u et g ≤ 0 sont fermées à point fixé. Elles valent encore sur le cône de H08.

Si u = 0, l'inégalité g ≤ 0 donne Y = 0. La fermeture impose r ≥ 0 et le vecteur nul est exclu. Réciproquement, pour r > 0, les vecteurs (ε,r,−εB) sont de carré métrique 2ε(Aε−r) < 0 pour 0 < ε < r/A et convergent vers (0,r,0). Une tangente (0,−1,0) vérifie g = 0 mais viole l'orientation. C'est l'erreur qu'introduirait la suppression de la fermeture orientée.

Pour u > 0, on a exactement

$$
\frac{r}{u} = c_2X^2 + kX + \frac12\lVert W+B\rVert_h^2-\frac{g(v,v)}{2u^2}.
$$

Les trois termes correctifs sont non négatifs. L'égalité avec c₂X² équivaut à k = 0, W = −B et g = 0 au point considéré.

Sur chaque morceau, Φ = 1/X + c₂T satisfait Φ′ = −r/X² + c₂u ≤ 0. Le théorème des accroissements finis donne la monotonie. La continuité permet le raccordement par induction sur les coupures. On en déduit la borne renforcée, dont la dernière inégalité est stricte car 1/(c₂X) > 0. Cette méthode accepte n'importe quelle alternance de dérivées temporelles nulles et positives à l'intérieur d'un même morceau.

### Cas axial et portée de l'optimalité

Au minimum N, soit G = gradₕ F(N). Choisir une courbe de vitesse G issue de N sur la sphère, par exemple la normalisation de N + tG près de 0. Comme G est tangent, la dérivée de cette courbe à 0 est G. La restriction f de F à la courbe a un minimum en 0 et f′(0) = ‖G‖² par définition du gradient. Ce passage de la géométrie à la dérivée directionnelle est le lien manuel avec H04–H05. À partir de ces deux propriétés, `field_at_min` vérifie que b₀G = 0.

Sur l'axe, pour d = T − T₀, la solution X = X₀/(1 − c₂X₀d) réalise l'égalité renforcée tant qu'elle reste admissible. À X = mX₀ avec m > 1, le délai est (1 − 1/m)/(c₂X₀). Si ces trajets sont accessibles pour des facteurs m arbitrairement grands, le supremum des durées accessibles est 1/(c₂X₀) et il n'est pas atteint. Sans cette hypothèse, H10 ne fixe pas ce supremum. Par exemple si X ≤ R, alors T − T₀ ≤ 1/(c₂X₀) − 1/(c₂R).

## Cas illustratif pour la publication

Si X = 2 X₀, le terme soustrait vaut la moitié du plafond. La durée écoulée est donc au plus 1/(2 c₂ X₀). L’égalité est réalisée sur le rayon axial si ce point est accessible dans la zone. Cela ne divise pas par deux la borne uniforme sur tout le domaine.

Le complément `Exemple.lean` déduit ce cas du théorème principal après la génération 324. La deuxième commande de vérification ci-dessous assemble ce complément avec le fichier principal sans modifier celui-ci. Le journal `controle-exemple.txt` contient la vérification de `Florn324.double_X`.

## Reproduire le contrôle

Avec Git, Bash, Lean 4.19.0 et Lake disponibles, depuis le répertoire extrait, les commandes suivantes récupèrent Mathlib à la révision du contrôle et ses modules précompilés. Le premier téléchargement peut être volumineux.

```bash
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git mathlib4
(cd mathlib4 && lake exe cache get Mathlib.Analysis.Calculus.Deriv.MeanValue Mathlib.Analysis.Calculus.Deriv.Inv Mathlib.Analysis.Calculus.Deriv.Mul Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.FunProp Mathlib.Analysis.SpecificLimits.Basic Mathlib.Analysis.Calculus.LocalExtr.Basic)
bash verifier.sh "$PWD/mathlib4"
{ cat Borne324.lean; echo; cat Exemple.lean; } | (cd mathlib4 && lake env lean -j2 -DwarningAsError=true --stdin)
sha256sum -c SHA256SUMS
```

Le script accepte aussi un répertoire Mathlib déjà préparé. Il contrôle sa révision puis exécute Lean avec les avertissements traités comme des erreurs. Le fichier `verification.txt` contient la version, la révision, l'empreinte du fichier Lean et les dépendances axiomatiques de 17 conclusions. Seuls les axiomes usuels `propext`, `Classical.choice` et `Quot.sound` figurent dans ce relevé. Aucun axiome propre au problème ni étape admise n'a été ajouté.
