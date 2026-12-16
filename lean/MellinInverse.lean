import Mathlib

namespace B33

theorem mi_shift (q h l j : ℕ) (x : ℂ) :
    (j:ℂ) - (x + q + h + l) = -(x + ((q:ℂ)+h+l-j)) := by ring

theorem mi_poles (q h l j : ℕ) (hj : 1 ≤ j) (hh : j ≤ h) (hl : j ≤ l) :
    q < q+h+l-j ∧ q+h+l-j < q+h+l := by omega

theorem mi_distinct (q h l i j : ℕ) (hj : j ≤ h) (hi : i ≤ h) :
    q+h+l-i = q+h+l-j ↔ i=j := by omega

theorem mi_disjoint (q h l j q' h' l' j' : ℕ)
    (hj : 1 ≤ j) (hh : j ≤ h) (hl : j ≤ l) (hp : q+h+l ≤ q')
    (hj' : 1 ≤ j') (hh' : j' ≤ h') (hl' : j' ≤ l') :
    q+h+l-j < q'+h'+l'-j' := by
  exact lt_of_lt_of_le (mi_poles q h l j hj hh hl).2
    (hp.trans (mi_poles q' h' l' j' hj' hh' hl').1.le)

theorem mi_far (a b t j : ℂ) :
    (j-(t-a-b-a)/2 = -t/2 + (j+a+b/2)) ∧
    (j-(b-(t-a-b))/2 = t/2 + (j-b-a/2)) := by
  constructor <;> ring

theorem mi_symbol (a b g h l : ℂ) :
    ((-a + b)/2 + h + l)*g = (h+l-(a-b)/2)*g := by ring

theorem mi_cancel (V : Type*) [AddCommGroup V] (n : ℕ) (C : ℕ → V)
    (h : ∀ j < n, C (j+1) = -C j) :
    (∑ j ∈ Finset.range n, (C j + C (j+1))) = 0 := by
  apply Finset.sum_eq_zero
  intro j hj
  rw [h j (Finset.mem_range.mp hj), add_neg_cancel]

theorem mi_scale (R m : ℚ) (hr : 1.9 ≤ R) (hm : 0 ≤ m) (ht : m ≤ 2) :
    27+(27-R)*m-R-0.07-21*6.2 < -50 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hr) hm]

end B33

#print axioms B33.mi_shift
#print axioms B33.mi_poles
#print axioms B33.mi_distinct
#print axioms B33.mi_disjoint
#print axioms B33.mi_far
#print axioms B33.mi_symbol
#print axioms B33.mi_cancel
#print axioms B33.mi_scale
