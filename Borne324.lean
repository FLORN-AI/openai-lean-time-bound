import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FunProp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-!
# FLORN 324 — borne temporelle locale
c désigne c₂. E est l'espace angulaire normé au point considéré.
Le théorème principal vaut pour tout espace normé réel, tout B et tout k ≥ 0.
Les témoins angulaires sont ponctuels. Aucun transport entre points n'est requis.
-/

open Set Filter Topology
noncomputable section
namespace Florn324

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {c x k u r : ℝ} {B Y : E}

/-- H07 au point fixé, dans l'ordre (u,r,Y). -/
def g (c x k : ℝ) (B : E) (v : ℝ × ℝ × E) : ℝ :=
  -2 * v.1 * v.2.1 + 2 * (c*x^2 + k*x) * v.1^2 + ‖v.2.2 + v.1 • B‖^2

def positiveCone (c x k : ℝ) (B : E) : Set (ℝ × ℝ × E) :=
  {v | 0 < v.1 ∧ g c x k B v ≤ 0}

/-- H08. On prend la fermeture dans la fibre, puis on retire le vecteur nul. -/
def Past (c x k : ℝ) (B : E) (v : ℝ × ℝ × E) : Prop :=
  v ∈ closure (positiveCone c x k B) ∧ v ≠ 0

/-- La croissance radiale survit au passage à la fermeture. -/
theorem cone_bounds (hx : 0 < x) (hk : 0 ≤ k) (hv : Past c x k B (u,r,Y)) :
    0 ≤ u ∧ c*x^2*u ≤ r ∧ g c x k B (u,r,Y) ≤ 0 := by
  let S : Set (ℝ × ℝ × E) :=
    {v | 0 ≤ v.1 ∧ c*x^2*v.1 ≤ v.2.1 ∧ g c x k B v ≤ 0}
  have closed : IsClosed S := by
    have hg : Continuous (g c x k B) := by unfold g; fun_prop
    exact (isClosed_le continuous_const continuous_fst).inter
      ((isClosed_le (continuous_const.mul continuous_fst) continuous_snd.fst).inter
        (isClosed_le hg continuous_const))
  have sub : positiveCone c x k B ⊆ S := by
    rintro ⟨t,z,V⟩ ⟨ht,hg⟩
    refine ⟨ht.le, ?_, hg⟩
    change 0 < t at ht
    change c*x^2*t ≤ z
    change -2*t*z + 2*(c*x^2+k*x)*t^2 + ‖V + t • B‖^2 ≤ 0 at hg
    apply le_of_mul_le_mul_left _ ht
    nlinarith only [hg, sq_nonneg ‖V + t • B‖,
      mul_nonneg (mul_nonneg hk hx.le) (sq_nonneg t)]
  exact closure_minimal sub closed hv.1

/-- F02, y compris le sens réciproque par approximation à u > 0. -/
theorem time_zero (hc : 0 < c) (hx : 0 < x) (hk : 0 ≤ k) :
    Past c x k B (0,r,Y) ↔ Y = 0 ∧ 0 < r := by
  constructor
  · intro hv
    obtain ⟨_,hr,hg⟩ := cone_bounds hx hk hv
    simp only [mul_zero] at hr
    simp [g] at hg
    have hz : Y = 0 := hg
    refine ⟨hz,lt_of_le_of_ne hr ?_⟩
    intro he
    exact hv.2 (by rw [← he,hz]; rfl)
  · rintro ⟨rfl,hr⟩
    refine ⟨?_,fun he => hr.ne' (congrArg (fun v : ℝ × ℝ × E => v.2.1) he)⟩
    let A := c*x^2 + k*x
    have hA : 0 < A := by unfold A; positivity
    let f : ℝ → ℝ × ℝ × E := fun t => (t,r,-(t • B))
    have hf : Continuous f := by unfold f; fun_prop
    have hm : (0 : ℝ) ∈ closure (Ioo 0 (r/A)) := by
      rw [closure_Ioo (div_pos hr hA).ne]
      exact ⟨le_rfl, (div_pos hr hA).le⟩
    have hs : f '' Ioo 0 (r/A) ⊆ positiveCone c x k B := by
      rintro _ ⟨t,⟨ht,ht'⟩,rfl⟩
      refine ⟨ht,?_⟩
      have h := (lt_div_iff₀ hA).mp ht'
      change g c x k B (t,r,-(t • B)) ≤ 0
      simp only [g, neg_add_cancel, norm_zero, zero_pow (by decide : 2 ≠ 0), add_zero]
      unfold A at h
      nlinarith only [mul_lt_mul_of_pos_left h ht]
    have h := closure_mono hs (mem_closure_image hf.continuousAt hm)
    simpa [f] using h

/-- F03. W est la vitesse en paramètre T quand u > 0. -/
theorem angular_formula (hu : 0 < u) (c x k r : ℝ) (B Y : E) :
    r/u = c*x^2 + k*x + ‖u⁻¹ • Y + B‖^2 / 2 - g c x k B (u,r,Y) / (2*u^2) := by
  have hn : ‖Y + u • B‖ = u * ‖u⁻¹ • Y + B‖ := by
    calc
      _ = ‖u • (u⁻¹ • Y + B)‖ := by rw [smul_add, smul_inv_smul₀ hu.ne']
      _ = _ := by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hu]
  simp only [g,hn]
  field_simp
  ring

theorem angular_equality (hu : 0 < u) (hx : 0 < x) (hk : 0 ≤ k)
    (hv : Past c x k B (u,r,Y)) :
    c*x^2 ≤ r/u ∧
    (r/u = c*x^2 ↔ k = 0 ∧ u⁻¹ • Y = -B ∧ g c x k B (u,r,Y) = 0) := by
  obtain ⟨_,hr,hg⟩ := cone_bounds hx hk hv
  refine ⟨(le_div_iff₀ hu).mpr hr, ?_⟩
  rw [angular_formula hu c x k r B Y]
  constructor
  · intro he
    have d : 0 < 2*u^2 := by positivity
    have h₁ := mul_nonneg hk hx.le
    have h₂ := sq_nonneg ‖u⁻¹ • Y + B‖
    have h₃ := div_nonpos_of_nonpos_of_nonneg hg d.le
    have z₁ : k*x = 0 := by linarith only [he,h₁,h₂,h₃]
    have z₂ : ‖u⁻¹ • Y + B‖^2 = 0 := by linarith only [he,h₁,h₂,h₃]
    have z₃ : g c x k B (u,r,Y) / (2*u^2) = 0 := by linarith only [he,h₁,h₂,h₃]
    exact ⟨(mul_eq_zero.mp z₁).resolve_right hx.ne',
      eq_neg_of_add_eq_zero_left (norm_eq_zero.mp (sq_eq_zero_iff.mp z₂)),
      (div_eq_zero_iff.mp z₃).resolve_right d.ne'⟩
  · rintro ⟨hk',hy,hg'⟩
    rw [hg',hy,hk']
    simp

/-- Raccordement. Sur un intervalle compact on autorise des points de coupure
en nombre fini, sans aucune hypothèse sur les dérivées aux coupures. -/
theorem patch {f : ℝ → ℝ} {a b : ℝ} (cuts : Finset ℝ)
    (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hd : ∀ s ∈ Ioo a b, s ∉ cuts → ∃ d, HasDerivAt f d s ∧ 0 ≤ d) :
    f a ≤ f b := by
  classical
  induction cuts using Finset.induction_on generalizing a b with
  | empty =>
    have hm : MonotoneOn f (Icc a b) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc a b) hf
      · rw [interior_Icc]
        intro s hs
        obtain ⟨_,h,_⟩ := hd s hs (by simp)
        exact h.differentiableAt.differentiableWithinAt
      · rw [interior_Icc]
        intro s hs
        obtain ⟨_,h,hn⟩ := hd s hs (by simp)
        rwa [h.deriv]
    exact hm (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab) hab
  | @insert p S _ ih =>
    by_cases hp : p ∈ Ioo a b
    · have hleft : f a ≤ f p := by
        apply ih hp.1.le (hf.mono (Icc_subset_Icc le_rfl hp.2.le))
        intro s hs hS
        exact hd s ⟨hs.1, hs.2.trans hp.2⟩ (by simp [hs.2.ne,hS])
      have hright : f p ≤ f b := by
        apply ih hp.2.le (hf.mono (Icc_subset_Icc hp.1.le le_rfl))
        intro s hs hS
        exact hd s ⟨hp.1.trans hs.1, hs.2⟩ (by simp [hs.1.ne',hS])
      exact hleft.trans hright
    · apply ih hab hf
      intro s hs hS
      have hne : s ≠ p := by intro h; exact hp (h ▸ hs)
      exact hd s hs (by simp [hne,hS])

/-- Projection des hypothèses locales sur T et X. L'existence de témoins angulaires
est suffisante, même sans régularité des témoins entre deux points. -/
def CausalAt (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (c : ℝ) (T X : ℝ → ℝ) (s : ℝ) : Prop :=
  ∃ (u r k : ℝ) (B Y : E), HasDerivAt T u s ∧ HasDerivAt X r s ∧
    0 ≤ k ∧ Past c (X s) k B (u,r,Y)

def phi (c : ℝ) (T X : ℝ → ℝ) (s : ℝ) := (X s)⁻¹ + c * T s

theorem phi_deriv {T X : ℝ → ℝ} {s : ℝ}
    (ht : HasDerivAt T u s) (hr : HasDerivAt X r s) (hx : 0 < X s) :
    HasDerivAt (phi c T X) (-r / (X s)^2 + c*u) s :=
  (hr.inv hx.ne').add (ht.const_mul c)

theorem phi_strict_at_zero {T X : ℝ → ℝ} {s : ℝ}
    (hc : 0 < c) (hx : 0 < X s) (hk : 0 ≤ k)
    (ht : HasDerivAt T 0 s) (hr : HasDerivAt X r s)
    (hv : Past c (X s) k B (0,r,Y)) : deriv (phi c T X) s < 0 := by
  have hp := ((time_zero hc hx hk).mp hv).2
  rw [(phi_deriv ht hr hx).deriv, mul_zero, add_zero]
  exact div_neg_of_neg_of_pos (neg_lt_zero.mpr hp) (by positivity)

section Path

-- Le plan tangent peut changer à chaque point.
variable {Fiber : ℝ → Type*} [∀ s, NormedAddCommGroup (Fiber s)] [∀ s, NormedSpace ℝ (Fiber s)]

/-- F01. [a,b] est n'importe quel préfixe compact situé dans le domaine H10.
Les coupures peuvent être arbitraires. Le signe de u n'est jamais postulé. -/
theorem time_bound {T X : ℝ → ℝ} {a b : ℝ} (hc : 0 < c)
    (hab : a ≤ b) (hT : ContinuousOn T (Icc a b)) (hX : ContinuousOn X (Icc a b))
    (hpos : ∀ s ∈ Icc a b, 0 < X s) (cuts : Finset ℝ)
    (h : ∀ s ∈ Ioo a b, s ∉ cuts → CausalAt (Fiber s) c T X s) :
    0 ≤ T b - T a ∧
    T b - T a ≤ 1/(c*X a) - 1/(c*X b) ∧
    1/(c*X a) - 1/(c*X b) < 1/(c*X a) := by
  have ha := hpos a (left_mem_Icc.mpr hab)
  have hb := hpos b (right_mem_Icc.mpr hab)
  have htime : T a ≤ T b := by
    apply patch cuts hab hT
    intro s hs hcut
    obtain ⟨u,r,k,B,Y,ht,_,hk,hv⟩ := h s hs hcut
    exact ⟨u,ht,(cone_bounds (hpos s (Ioo_subset_Icc_self hs)) hk hv).1⟩
  have hcont : ContinuousOn (phi c T X) (Icc a b) :=
    (hX.inv₀ (fun s hs => (hpos s hs).ne')).add (continuousOn_const.mul hT)
  have hm : -phi c T X a ≤ -phi c T X b := by
    apply patch cuts hab hcont.neg
    intro s hs hcut
    obtain ⟨u,r,k,B,Y,ht,hr,hk,hv⟩ := h s hs hcut
    have hx := hpos s (Ioo_subset_Icc_self hs)
    have hrad := (cone_bounds hx hk hv).2.1
    refine ⟨_,(phi_deriv ht hr hx (c := c)).neg,?_⟩
    have hu : c*u ≤ r/(X s)^2 := by
      apply (le_div_iff₀ (by positivity : 0 < (X s)^2)).mpr
      linarith only [hrad]
    rw [neg_div]
    linarith only [hu]
  refine ⟨sub_nonneg.mpr htime,?_,sub_lt_self _ (by positivity)⟩
  change -((X a)⁻¹ + c*T a) ≤ -((X b)⁻¹ + c*T b) at hm
  have hd : (T b - T a)*c ≤ (X a)⁻¹ - (X b)⁻¹ := by linarith only [hm]
  calc
    T b - T a ≤ ((X a)⁻¹ - (X b)⁻¹)/c := (le_div_iff₀ hc).mpr hd
    _ = _ := by field_simp; ring

/-- Une violation de la borne stricte est impossible sur un tel préfixe. -/
theorem no_counterexample {T X : ℝ → ℝ} {a b : ℝ} (hc : 0 < c)
    (hab : a ≤ b) (hT : ContinuousOn T (Icc a b)) (hX : ContinuousOn X (Icc a b))
    (hpos : ∀ s ∈ Icc a b, 0 < X s) (cuts : Finset ℝ)
    (h : ∀ s ∈ Ioo a b, s ∉ cuts → CausalAt (Fiber s) c T X s) :
    ¬ 1/(c*X a) ≤ T b - T a := by
  obtain ⟨_,h₁,h₂⟩ := time_bound hc hab hT hX hpos cuts h
  exact not_le.mpr (h₁.trans_lt h₂)

end Path

/-- Une restriction radiale supplémentaire donne un plafond uniforme plus bas. -/
theorem finite_cap {t x₀ R : ℝ} (hc : 0 < c) (hx : 0 < x) (hR : x ≤ R)
    (ht : t ≤ 1/(c*x₀) - 1/(c*x)) :
    t ≤ 1/(c*x₀) - 1/(c*R) ∧ 1/(c*x₀) - 1/(c*R) < 1/(c*x₀) := by
  have hcx := mul_pos hc hx
  have hle := mul_le_mul_of_nonneg_left hR hc.le
  exact ⟨ht.trans (sub_le_sub_left (one_div_le_one_div_of_le hcx hle) _),
    sub_lt_self _ (one_div_pos.mpr (hcx.trans_le hle))⟩

/-- H04–H05 sous forme directionnelle. f est la restriction de F à une
courbe issue de N de vitesse G = grad F(N). Alors f'(0) = ‖G‖². -/
theorem field_at_min {f : ℝ → ℝ} {G : E} (b₀ : ℝ)
    (hmin : IsLocalMin f 0) (hd : HasDerivAt f (‖G‖^2) 0) : b₀ • G = 0 := by
  have hz : G = 0 := norm_eq_zero.mp (sq_eq_zero_iff.mp (hmin.hasDerivAt_eq_zero hd))
  rw [hz, smul_zero]

/-- F04. Paramètre d = T − T₀. On n'utilise la fraction qu'avant le pôle. -/
def axis (c x d : ℝ) : ℝ := x / (1 - c*x*d)

theorem axis_initial (c x : ℝ) : axis c x 0 = x := by simp [axis]

theorem axis_solution {d : ℝ} (hc : 0 < c) (hx : 0 < x)
    (hd : d < 1/(c*x)) :
    0 < axis c x d ∧
    HasDerivAt (axis c x) (c * axis c x d ^ 2) d ∧
    d = 1/(c*x) - 1/(c*axis c x d) := by
  have hp : 0 < 1 - c*x*d := by
    have := (lt_div_iff₀ (mul_pos hc hx)).mp hd
    linarith
  refine ⟨div_pos hx hp,?_,?_⟩
  · have den := ((hasDerivAt_id' d).const_mul (c*x)).const_sub 1
    have num := hasDerivAt_const d x
    convert num.div den hp.ne' using 1
    unfold axis
    rw [div_pow]
    ring
  · unfold axis
    field_simp

/-- La tangente axiale est nulle au sens de la métrique, et orientée vers le passé.
k(N)=0 est incorporé directement et B(N)=0 est explicite. -/
theorem axis_light (c z : ℝ) (hB : B = 0) :
    g c z 0 B (1,c*z^2,0) = 0 ∧ Past c z 0 B (1,c*z^2,0) := by
  have h : g c z 0 B (1,c*z^2,0) = 0 := by
    simp [g,hB]
  refine ⟨h,subset_closure ?_,?_⟩
  · exact ⟨zero_lt_one,h.le⟩
  · intro hn
    exact one_ne_zero (congrArg (fun v : ℝ × ℝ × E => v.1) hn)

/-- Le trajet axial donne effectivement un exemple du prédicat projeté
sur tout intervalle [0,d] autorisé par le domaine. -/
theorem axis_path {d T₀ : ℝ} (hc : 0 < c) (hx : 0 < x)
    (hd : d < 1/(c*x)) (hB : B = 0) :
    ContinuousOn (axis c x) (Icc 0 d) ∧
    (∀ s ∈ Icc 0 d, 0 < axis c x s) ∧
    ∀ s ∈ Icc 0 d, CausalAt E c (fun t => t + T₀) (axis c x) s := by
  refine ⟨?_,?_,?_⟩
  · intro s hs
    exact (axis_solution hc hx (hs.2.trans_lt hd)).2.1.continuousAt.continuousWithinAt
  · intro s hs
    exact (axis_solution hc hx (hs.2.trans_lt hd)).1
  · intro s hs
    exact ⟨1,c * axis c x s ^ 2,0,B,0,(hasDerivAt_id' s).add_const T₀,
      (axis_solution hc hx (hs.2.trans_lt hd)).2.1, le_rfl,
      (axis_light c (axis c x s) hB).2⟩

def delay (c x m : ℝ) : ℝ := (1 - 1/m) / (c*x)

/-- F04. Fraction de la borne atteinte lorsque X = m X₀. -/
theorem axis_fraction {m : ℝ} (hc : 0 < c) (hx : 0 < x) (hm : 1 < m) :
    0 < delay c x m ∧ delay c x m < 1/(c*x) ∧
    axis c x (delay c x m) = m*x ∧ delay c x m / (1/(c*x)) = 1 - 1/m := by
  have hm' : 0 < m := zero_lt_one.trans hm
  have hcx := mul_pos hc hx
  have hlt : 1/m < 1 := (div_lt_iff₀ hm').mpr (by simpa using hm)
  refine ⟨div_pos (sub_pos.mpr hlt) hcx, ?_, ?_, ?_⟩
  · exact div_lt_div_of_pos_right (sub_lt_self _ (one_div_pos.mpr hm')) hcx
  · have he : 1 - c*x*delay c x m = 1/m := by
      unfold delay
      field_simp
      ring
    unfold axis
    rw [he]
    field_simp
    ring
  · unfold delay
    field_simp
    ring

theorem limit_delay (c x : ℝ) :
    Tendsto (delay c x) atTop (𝓝 (1/(c*x))) := by
  have h : Tendsto (fun m : ℝ => 1 - m⁻¹) atTop (𝓝 (1 - (0 : ℝ))) :=
    tendsto_const_nhds.sub tendsto_inv_atTop_zero
  unfold delay
  simpa [one_div] using h.div_const (c*x)

/-- D est l'ensemble des durées accessibles. L'hypothèse hreach est distincte
de H10. Elle exige seulement des facteurs accessibles arbitrairement grands. -/
theorem conditional_supremum {D : Set ℝ}
    (hbound : ∀ t ∈ D, t < 1/(c*x))
    (hreach : ∀ M : ℝ, ∃ m > M, 1 < m ∧ delay c x m ∈ D) :
    IsLUB D (1/(c*x)) ∧ 1/(c*x) ∉ D := by
  refine ⟨⟨fun t ht => (hbound t ht).le,?_⟩,fun ht => (lt_irrefl _ (hbound _ ht))⟩
  intro b hb
  by_contra! h
  have he := (limit_delay c x).eventually (lt_mem_nhds h)
  obtain ⟨M,hM⟩ := eventually_atTop.1 he
  obtain ⟨m,hm,_,hd⟩ := hreach M
  exact (not_lt.mpr (hb hd)) (hM m hm.le)

-- Contrôle des dépendances axiomatiques des conclusions.
#print axioms cone_bounds
#print axioms time_zero
#print axioms angular_formula
#print axioms angular_equality
#print axioms phi_strict_at_zero
#print axioms patch
#print axioms time_bound
#print axioms no_counterexample
#print axioms finite_cap
#print axioms field_at_min
#print axioms axis_initial
#print axioms axis_solution
#print axioms axis_light
#print axioms axis_path
#print axioms axis_fraction
#print axioms limit_delay
#print axioms conditional_supremum

end Florn324
end
