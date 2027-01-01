namespace Florn324
open Set
variable {Fiber : ℝ → Type*} [∀ s, NormedAddCommGroup (Fiber s)] [∀ s, NormedSpace ℝ (Fiber s)]

/-- Corollaire pour la présentation, vérifié séparément après la génération 324. -/
theorem double_X {T X : ℝ → ℝ} {a b c : ℝ} (hc : 0 < c)
    (hab : a ≤ b) (hT : ContinuousOn T (Icc a b)) (hX : ContinuousOn X (Icc a b))
    (hpos : ∀ s ∈ Icc a b, 0 < X s) (cuts : Finset ℝ)
    (h : ∀ s ∈ Ioo a b, s ∉ cuts → CausalAt (Fiber s) c T X s)
    (hd : X b = 2 * X a) :
    T b - T a ≤ (1 / (c * X a)) / 2 := by
  have ha := hpos a (left_mem_Icc.mpr hab)
  apply (time_bound hc hab hT hX hpos cuts h).2.1.trans
  rw [hd]
  apply le_of_eq
  field_simp
  ring

#print axioms double_X
end Florn324
