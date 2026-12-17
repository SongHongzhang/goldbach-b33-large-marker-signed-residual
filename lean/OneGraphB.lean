import Mathlib

namespace B33

theorem bogfz_shared {I : Type*} [Fintype I] (A : I → ℝ) :
    ∑ j, ∑ k, ∑ l, (A j*A k)*(A j*A l) =
      (∑ j, (A j)^2)*(∑ k, A k)^2 := by
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  rw [sq (∑ k, A k), ← mul_assoc, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intros
  ring

theorem bogfz_interp {F : Type*} [Field F] (x y u v : F) (h : y ≠ x) :
    ∃! z : F × F, z.1*x+z.2=u ∧ z.1*y+z.2=v := by
  let a := (v-u)/(y-x)
  have ha : a*(y-x)=v-u := div_mul_cancel₀ _ (sub_ne_zero.mpr h)
  refine ⟨(a,u-a*x), ?_, ?_⟩
  · change a*x+(u-a*x)=u ∧ a*y+(u-a*x)=v
    constructor
    · ring
    · linear_combination ha
  · rintro ⟨c,d⟩ ⟨h₁,h₂⟩
    change c*x+d=u at h₁
    change c*y+d=v at h₂
    have e : c=a := by
      apply mul_right_cancel₀ (sub_ne_zero.mpr h)
      linear_combination h₂-h₁-ha
    subst c
    exact Prod.ext rfl (by change d=u-a*x; linear_combination h₁)

theorem bogfz_graph (q R x : ℝ) (hq : 0 < q) :
    (q^2*R)^2*x/(q^2*R)=q^2*R*x := by
  by_cases hr : R=0
  · simp [hr]
  field_simp

theorem bogfz_root (s t v : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : |s^2-t^2| ≤ v) : (s-t)^2 ≤ v := by
  rcases le_total s t with hl|hl
  · nlinarith [(abs_le.mp h).1, mul_nonneg hs (sub_nonneg.mpr hl)]
  · nlinarith [(abs_le.mp h).2, mul_nonneg ht (sub_nonneg.mpr hl)]

theorem bogfz_range (s : ℝ) (h : 5599/100 ≤ s) :
    let p := 4*s-149
    let m := 129-2*s
    11/2+(170+26)/4-p ≤ -2046/100 ∧
    11/2-p/2 ≤ -3198/100 ∧ (11:ℝ)/2-85/2 = -37 ∧
    3*m+2*p-4*(2*s-107)=517-6*s := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bogfz_shared
#print axioms B33.bogfz_interp
#print axioms B33.bogfz_graph
#print axioms B33.bogfz_root
#print axioms B33.bogfz_range
