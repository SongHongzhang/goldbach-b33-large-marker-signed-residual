import Mathlib

namespace B33

theorem bcrmx_interp {F : Type*} [Field F] (x a b c : F)
    (ha : x ≠ a) (hb : x ≠ b) (hc : x ≠ c) :
    let f := fun y : F => ((y-a)*(y-b)*(y-c))/((x-a)*(x-b)*(x-c))
    f x=1 ∧ f a=0 ∧ f b=0 ∧ f c=0 := by
  dsimp
  refine ⟨div_self (mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr ha) (sub_ne_zero.mpr hb)) (sub_ne_zero.mpr hc)),
    ?_, ?_, ?_⟩ <;> simp

theorem bcrmx_overlap {F : Type*} [AddCommGroup F] (x y d : F)
    (h : x=y ∨ x=y+d ∨ x+d=y ∨ x+d=y+d) :
    y=x ∨ y=x-d ∨ y=x+d := by
  rcases h with h|h|h|h
  · exact Or.inl h.symm
  · exact Or.inr (Or.inl (eq_sub_iff_add_eq.mpr h.symm))
  · exact Or.inr (Or.inr h.symm)
  · exact Or.inl (add_right_cancel h).symm

theorem bcrmx_variance (a b m : ℝ) (k : 0 ≤ a) :
    a*(b^2-m^4) ≤ a*b^2 := by
  exact mul_le_mul_of_nonneg_left (sub_le_self _ (by positivity)) k

theorem bcrmx_square (q P H J D : ℝ) (hq : 0 < q) :
    q^3/(H*P^4)*(J*D^2/q)=q^2*J*D^2/(H*P^4) := by field_simp

theorem bcrmx_ranges (s j : ℝ) (hs : 5599/100 ≤ s) (ht : s ≤ 56) :
    let p := 4*s-149
    let t := 4*(2*s-107)
    85-p-32+6/4 ≤ -2046/100 ∧
    85-p-32+j/4+t ≤ (j-8)/4 ∧
    (34-p)/2 ≤ -2048/100 ∧
    85-p-85/2+44/4 ≤ -2146/100 ∧
    (j-p)/2+t ≤ (j-35)/2 ∧
    (44-85)/2 ≤ -(2048:ℝ)/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bcrmx_interp
#print axioms B33.bcrmx_overlap
#print axioms B33.bcrmx_variance
#print axioms B33.bcrmx_square
#print axioms B33.bcrmx_ranges
