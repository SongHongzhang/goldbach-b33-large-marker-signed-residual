import Mathlib

namespace B33

theorem bpphz_pole {F : Type*} [Field F] (a c x t : F)
    (ht : t ≠ 0) (hu : a+t*x ≠ 0) :
    x-c*x/(a+t*x) = ((a+t*x)-a-c+c*a/(a+t*x))/t := by
  apply (eq_div_iff ht).2
  simp only [div_eq_mul_inv]
  linear_combination -c * (mul_inv_cancel₀ hu)

theorem bpphz_cancel {F : Type*} [Field F] (b j l h k v : F)
    (hj : j ≠ 0) (hl : l ≠ 0) (hh : h ≠ 0) (hk : k ≠ 0) (hv : v ≠ 0) :
    (b/(j^2*k))*(b/(l^2*v))/(h/(j*l))^2 = b^2/(h^2*k*v) ∧
    (b/(j^2*k))/(h/(j*l)) = b*l/(j*h*k) := by
  constructor <;> field_simp

theorem bpphz_delta (j l i r h k : ℤ) :
    l*i*h*k-r*j*h*k = (l*i-r*j)*h*k := by ring

theorem bpphz_hyperbola (a d x y : ℤ) (h : a*x*y=d*(x+y)) :
    (a*x-d)*(a*y-d) = d^2 := by
  linear_combination a*h

theorem bpphz_lift (x y m : ℤ) (h : m ∣ x-y) (hu : |x-y| < m) :
    x=y := by
  by_contra hn
  have hd : m ∣ |x-y| := by
    rcases le_total 0 (x-y) with a|a
    · rwa [abs_of_nonneg a]
    · rwa [abs_of_nonpos a, dvd_neg]
  exact (not_le.mpr hu) (Int.le_of_dvd (abs_pos.mpr (sub_ne_zero.mpr hn)) hd)

theorem bpphz_fourth (a c d e : ℝ) (h : a^2 ≤ c*d) (g : d^2 ≤ e) :
    a^4 ≤ c^2*e := calc
  a^4 = (a^2)^2 := by ring
  _ ≤ (c*d)^2 := pow_le_pow_left₀ (by positivity) h 2
  _ = c^2*d^2 := by ring
  _ ≤ _ := mul_le_mul_of_nonneg_left g (sq_nonneg c)

theorem bpphz_budget :
    (3*34.5 : ℚ) < 107 ∧ (56.5+22 : ℚ) < 107 ∧
    (107-56.5-22 : ℚ)/2-34.5 = -20.25 ∧
    (96+3.75-56.5-11 : ℚ)/2-34.5-11 < -20.25 ∧
    ((42.5+11-50.5-20.25/2 : ℚ)/2) = -3.5625 ∧
    (50.5+48-96 : ℚ) - 3.5625 < -1 := by norm_num

end B33

#print axioms B33.bpphz_pole
#print axioms B33.bpphz_cancel
#print axioms B33.bpphz_delta
#print axioms B33.bpphz_hyperbola
#print axioms B33.bpphz_lift
#print axioms B33.bpphz_fourth
#print axioms B33.bpphz_budget
