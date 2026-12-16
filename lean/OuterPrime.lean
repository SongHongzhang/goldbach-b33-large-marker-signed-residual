import Mathlib

namespace B33

theorem blft_product (r x y z : ℕ) (hp : r.Prime)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h₁ : x < r) (h₂ : y < r) (h₃ : z < r) :
    ¬ r ∣ x*y*z := by
  simp only [hp.dvd_mul]
  exact fun h => h.elim
    (fun u => u.elim (fun a => (not_le.mpr h₁) (Nat.le_of_dvd hx a))
      (fun b => (not_le.mpr h₂) (Nat.le_of_dvd hy b)))
    (fun c => (not_le.mpr h₃) (Nat.le_of_dvd hz c))

theorem blft_persist (x p v : ℂ) (hp : p=0) (hx : x = -v) :
    x-p = -v := by rw [hp,hx,sub_zero]

theorem blft_ortho (x y z : ℝ) (h : z=x+y) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x ≤ z ∧ y ≤ z := by constructor <;> linarith

theorem blft_test (s t m a : ℝ) (ht : 0 < t) (hm : 0 < m)
    (h : a ≤ m*s*t) : a/(m*t) ≤ s := by
  rw [div_le_iff₀ (by positivity)]
  convert h using 1
  ring

theorem blft_scale :
    (40 : ℚ) < 50.5 ∧ (2*50.5+11 : ℚ) = 112 ∧
    (112.01 + 11 : ℚ)/2-85 < -23.49 ∧
    (112.01+11-2*85 : ℚ) < -46.98 ∧
    (4-20/2 : ℚ) < -5 ∧ (-5-20 : ℚ) = -25 ∧
    (112-50.5 : ℚ) = 61.5 ∧ (85+11+50.5-112 : ℚ) = 34.5 := by norm_num

end B33

#print axioms B33.blft_product
#print axioms B33.blft_persist
#print axioms B33.blft_ortho
#print axioms B33.blft_test
#print axioms B33.blft_scale
