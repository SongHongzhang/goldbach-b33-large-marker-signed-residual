import Mathlib

namespace B33

theorem sw_complement {m x y : ℝ} (hm : 0.507 < m) (hx : m-x < 0.0856)
    (hy : x+y ≤ m) : 0.24995 < x ∧ y < 0.0856 := by
  constructor <;> linarith

theorem sw_reverse {a s x : ℝ} (h : a ≤ x) (h' : x ≤ a+s)
    (hs : s < 0.0231) (hu : a+s < 0.0856 ∨ 0.12495 < a+s) :
    x < 0.0856 ↔ a < 0.0856 := by
  constructor
  · intro hx
    linarith
  · intro ha
    rcases hu with h1|h1 <;> linarith

theorem sw_removed (sing g r : ℤ) :
    sing-(1+g*(-1)+r*(-1+2)) = sing-1+g-r := by ring

theorem sw_one_block {a b : ℝ} (ha : a = 1) (hb : b = 1) :
    1-a*b = 0 := by rw [ha,hb]; norm_num

theorem sw_factor {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (l b : ι → ℝ) (r c : κ → ℝ) :
    (∑ i ∈ s, ∑ j ∈ t, l i*r j*(1-b i*c j)) =
      (∑ i ∈ s, l i)*(∑ j ∈ t, r j) -
      (∑ i ∈ s, l i*b i)*(∑ j ∈ t, r j*c j) := by
  simp only [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem sw_sign {a b : ℤ} (ha : -1 ≤ a) (ha' : a ≤ 7)
    (hb : -1 ≤ b) (hb' : b ≤ 7) : -7 ≤ a*b ∧ a*b ≤ 49 := by
  constructor
  · rcases le_total 0 a with h|h
    · nlinarith [mul_nonneg h (show 0 ≤ b+1 by omega)]
    · nlinarith [mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ 7-b by omega)]
  · rcases le_total 0 a with h|h
    · nlinarith [mul_nonneg h (show 0 ≤ 7-b by omega)]
    · nlinarith [mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ b+1 by omega)]

theorem sw_zz {w x y z : ℝ} :
    (w/2)*(x/2)*(y+y)*(z+z) = (-w)*(-x)*y*z := by ring

end B33

#print axioms B33.sw_complement
#print axioms B33.sw_reverse
#print axioms B33.sw_removed
#print axioms B33.sw_one_block
#print axioms B33.sw_factor
#print axioms B33.sw_sign
#print axioms B33.sw_zz
