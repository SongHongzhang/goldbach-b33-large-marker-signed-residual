import Mathlib

namespace B33

theorem wsft_gap (m U x y v : ℝ) (hU : 0 < U) (hv : 0 < v)
    (h : U < m) (hxy : |x-y| ≤ 1/(m*v)) :
    |x-y| < 1/(U*v) := by
  exact hxy.trans_lt (one_div_lt_one_div_of_lt (by positivity)
    (mul_lt_mul_of_pos_right h hv))

theorem wsft_grid (x y d r : ℝ) (hg : r ≤ |x-y|)
    (hd : |d| ≤ r/2) : r/2 ≤ |x-d-y| := by
  have g := abs_add_le (x-d-y) d
  rw [show x-d-y+d=x-y by ring] at g
  linarith

theorem wsft_nonstat (p q : ℝ) (hp : 2*|q| ≤ |p|) :
    |p|/2 ≤ |p-q| ∧ |p|+|q| ≤ 3*|p-q| := by
  have g := abs_add_le (p-q) q
  rw [sub_add_cancel] at g
  constructor <;> linarith

theorem wsft_mod (u p M V W n : ℝ) (hu : 0 < u) (hp : 0 < p)
    (hM : 0 < M) (hW : 0 < W) (hn : 0 < n)
    (h : p*V=u*W) :
    (p/u)*(M*V)/(M*W)=1 ∧ n*(M*V)/(M*W)^2=n*u/(M*W*p) := by
  constructor <;> field_simp <;> nlinarith [congrArg (fun z : ℝ => n*z) h]

theorem wsft_window (t x y n k a : ℝ) :
    t*n*x+(a-1)*n*t*x+k*t*(x-y)-k*t*x=a*t*n*x-k*t*y := by ring

theorem wsft_exponents :
    (85.0001:ℚ)+0.1+0.01 < 74.6997+11 ∧
    (85.0001:ℚ)+101.3203+0.1 < 187 ∧
    (74.6997:ℚ)+11-0.01-85.0001 > 0.68 ∧
    (187:ℚ)-85.0001-101.3203 > 0.67 ∧
    (176:ℚ)-74.6997+0.02 < 101.321 := by norm_num

theorem wsft_variable :
    (74.6997:ℚ)+10.4-85.0001-0.04 > 0.059 ∧
    (176:ℚ)+10.4-85.0001-(176-74.6997)-0.01 > 0.089 ∧
    (10.4:ℚ)-17/2 > 1 ∧ (176:ℚ)-74.6997-84.9999+0.01 < 16.311 := by
  norm_num

end B33

#print axioms B33.wsft_gap
#print axioms B33.wsft_grid
#print axioms B33.wsft_nonstat
#print axioms B33.wsft_mod
#print axioms B33.wsft_window
#print axioms B33.wsft_exponents
#print axioms B33.wsft_variable
