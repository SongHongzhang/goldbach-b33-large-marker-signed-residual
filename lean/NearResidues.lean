import Mathlib

namespace B33

theorem nr_same (d : ℂ) (j l : ℕ) :
    (Complex.Gamma (((-d-2*j)+(d-2*l))/2))⁻¹ = 0 := by
  rw [show ((-d-2*j)+(d-2*l))/2 = -((↑(j+l : ℕ)) : ℂ) by push_cast; ring,
    Complex.Gamma_neg_nat_eq_zero, inv_zero]

theorem nr_diff (a b c : ℂ) (j l : ℕ) :
    (c-a)/2+(b-c)/2=(b-a)/2 ∧
    ((-a-2*j)+(b-2*l))/2=(b-a)/2-j-l := by
  constructor <;> ring

theorem nr_exponent (x y a b c : ℝ) (ha : a ≤ b) (hb : b ≤ c) :
    |a-b| + |b-c| + |a-c| + |x-y| ≤
    |x-a| + |x-b| + |x-c| + |y-a| + |y-b| + |y-c| := by
  rw [abs_of_nonpos (sub_nonpos.mpr ha), abs_of_nonpos (sub_nonpos.mpr hb),
    abs_of_nonpos (sub_nonpos.mpr (ha.trans hb))]
  have h : |x-y| ≤ |x-b|+|y-b| := by
    simpa only [abs_sub_comm b y] using abs_sub_le x b y
  linarith [le_abs_self (x-a), neg_le_abs (x-c), le_abs_self (y-a), neg_le_abs (y-c)]

theorem nr_shift (lam u v n r s t : ℂ) :
    lam*(n+r)+lam*(u-v-r)-(s+lam)*u-(t-lam)*(v+r) =
    lam*(n+r)-s*u-t*(v+r) := by ring

theorem nr_phase (lam m h n r u v j l : ℂ) :
    lam*(n+r)+(h+lam+2*j)*u+(-m-lam+2*l)*(v+r) =
    lam*(n+u-v)+(h+2*j)*u+(-m+2*l)*v+(-m+2*l)*r := by ring

theorem nr_ratio (z w x j l : ℂ) :
    (1-z+j+l)/((1-z+j)*(1-w+j)) * (1-z+(j+1)+l)/((1-z+l)*(1-x+l)) =
    (1-z+j+l)/((1-z+l)*(1-x+l)) * (1-z+j+(l+1))/((1-z+j)*(1-w+j)) := by
  simp only [div_eq_mul_inv]
  ring

theorem nr_tail (J : ℚ) (h : 1 ≤ J) :
    (13.51:ℚ)/2 + 1/2 - 3.1*(2*J-1) ≤ 11-6.2*J ∧
    (13.51:ℚ)/2 + 1/2 - 5*(2*J-1) ≤ 11-6.2*J := by
  constructor <;> linarith

end B33

#print axioms B33.nr_same
#print axioms B33.nr_diff
#print axioms B33.nr_exponent
#print axioms B33.nr_shift
#print axioms B33.nr_phase
#print axioms B33.nr_ratio
#print axioms B33.nr_tail
