import Mathlib

namespace B33

theorem bsgmz_distinct {F : Type} [Field F] (a b x y z w : F)
    (h : a ≠ b) (ha : a*x + y = a*z + w) (hb : b*x + y = b*z + w) :
    x = z ∧ y = w := by
  have key : (a-b)*(x-z) = 0 := by linear_combination ha - hb
  have e := sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_left (sub_ne_zero.mpr h))
  rw [e] at ha
  exact ⟨e, add_left_cancel ha⟩

theorem bsgmz_repeat (t : ℕ) :
    (max ((t:ℝ)-1) 0)^2 ≤ (t:ℝ)*(t-1) := by
  cases t with
  | zero => norm_num
  | succ n =>
    push_cast
    rw [max_eq_left (by linarith [Nat.cast_nonneg (α := ℝ) n] : (0:ℝ) ≤ ↑n+1-1)]
    nlinarith [Nat.cast_nonneg (α := ℝ) n]

theorem bsgmz_heavy (I m U r : ℝ) (hr : 0 ≤ r) (hu : 0 ≤ U)
    (h : (max (I-m) 0)^2 ≤ U^2*r^2) (hl : 2*U*r ≤ I) : I ≤ 2*m := by
  have : I-m ≤ U*r := by
    by_contra! hn
    have := mul_self_lt_mul_self (mul_nonneg hu hr) (lt_of_lt_of_le hn (le_max_left _ (0:ℝ)))
    nlinarith
  linarith

theorem bsgmz_light {ι : Type} (s : Finset ι) (f : ι → ℝ) (U : ℝ)
    (h : ∀ i ∈ s, 0 ≤ f i ∧ f i ≤ 2*U) :
    ∑ i ∈ s, (f i)^2 ≤ 2*U * ∑ i ∈ s, f i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => by
    rw [sq]
    exact mul_le_mul_of_nonneg_right (h i hi).2 (h i hi).1

theorem bsgmz_short (s : ℝ) :
    85 + (85-(107-s)) - (107-s) - 2*(s-16) = -12 ∧
    2*(85-(107-s))-2*(s-16) = -12 := by constructor <;> ring

theorem bsgmz_cost (s : ℝ) (h : 55.99 ≤ s) (g : s ≤ 56) :
    9.37 ≤ (4*s-149)/8 ∧ 8.5 ≤ (129-2*s)/2 ∧
    2*s-107 ≤ 5 ∧ (129-2*s)/2 < (4*s-149)/8 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bsgmz_distinct
#print axioms B33.bsgmz_repeat
#print axioms B33.bsgmz_heavy
#print axioms B33.bsgmz_light
#print axioms B33.bsgmz_short
#print axioms B33.bsgmz_cost
