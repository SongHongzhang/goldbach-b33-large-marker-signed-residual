import Mathlib

namespace B33

open Finset
open scoped ComplexConjugate

theorem steps_short {x y h d : ℕ} (hh : 0 < h) (hy : x ≤ y)
    (hd : y ∣ d*(y+h)) (hc : d*h < x) : d = 0 := by
  have h1 : y ∣ d*h := by
    rw [mul_add] at hd
    exact (Nat.dvd_add_right (dvd_mul_left y d)).mp hd
  by_contra e
  have hp : 0 < d*h := Nat.mul_pos (Nat.pos_of_ne_zero e) hh
  exact (not_le_of_gt (hc.trans_le hy)) (Nat.le_of_dvd hp h1)

theorem steps_cancel {a b y j h : ℕ} (hc : y.Coprime j)
    (e : a*y = b*(y+j*h)) : y ∣ b*h := by
  have h1 : y ∣ b*(j*h) := by
    rw [mul_add] at e
    exact (Nat.dvd_add_right (dvd_mul_left y b)).mp (by rw [← e]; exact dvd_mul_left y a)
  rw [mul_left_comm] at h1
  exact hc.dvd_of_dvd_mul_left h1

theorem steps_coprime {a b y j h : ℕ} (hb : 0 < b) (hc : y.Coprime j)
    (hy : 0 < y) (hh : 0 < h) (e : a*y = b*(y+j*h)) :
    y*y ≤ a*b*h^2 := by
  have h1 := steps_cancel hc e
  have h2 := Nat.le_of_dvd (Nat.mul_pos hb hh) h1
  have h3 : b ≤ a := by
    apply le_of_mul_le_mul_right _ hy
    rw [e]
    exact Nat.mul_le_mul_left b (Nat.le_add_right y (j*h))
  calc
    _ ≤ b*h*(b*h) := Nat.mul_le_mul h2 h2
    _ = b*b*h^2 := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h3)

theorem steps_expand {ι : Type*} (s : Finset ι) (v : ι → ℂ) :
    ‖∑ i ∈ s, v i‖^2 =
      ∑ i ∈ s, ∑ j ∈ s, (v i * conj (v j)).re := by
  have h (z : ℂ) : ‖z‖^2 = (z * conj z).re := by
    rw [Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq]
  rw [h, map_sum, sum_mul_sum]
  simp only [Complex.re_sum]

theorem steps_prefix {a b s : ℝ} :
    (if a ≤ s then (1 : ℝ) else 0) * (if b ≤ s then (1 : ℝ) else 0) =
      if max a b ≤ s then (1 : ℝ) else 0 := by
  by_cases ha : a ≤ s <;> by_cases hb : b ≤ s <;> simp [max_le_iff, ha, hb]

theorem steps_sign {a b c : ℝ} (ha : 0 ≤ a) (h : a ≤ b+c) :
    a ≤ b + max 0 c ∧ -c ≤ b := by
  constructor
  · exact h.trans (add_le_add le_rfl (le_max_right _ _))
  · linarith

theorem steps_ranges {u x y n r q : ℝ} (hu : u ≤ 0.03)
    (hx : |x-40| ≤ 0.0001) (hy : |y-40| ≤ 0.0001)
    (hn : |n-32| ≤ 0.0001) (hr : |r-96| ≤ 0.0001)
    (hq : |q-85| ≤ 0.0001) :
    79.9+2*u < 2*y ∧ n+7+u < y ∧ n+7+y < q ∧ x+y < q ∧
    2*(x+y)+n-2*r < 0.001 ∧ x+y+2*n-1.5*r < 0.001 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms steps_short
#print axioms steps_cancel
#print axioms steps_coprime
#print axioms steps_expand
#print axioms steps_prefix
#print axioms steps_sign
#print axioms steps_ranges

end B33
