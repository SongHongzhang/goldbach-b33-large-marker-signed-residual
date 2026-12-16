import Mathlib

namespace B33

theorem mixed_crt {K : Type*} [Field K] {a b j k u v : K} (hj : j ≠ 0)
    (hk : k ≠ 0) :
    a*u/j^3 = b*v/k^3 ↔ a*u*k^3 = b*v*j^3 := by
  rw [div_eq_div_iff (pow_ne_zero 3 hj) (pow_ne_zero 3 hk)]

theorem mixed_gcd {q j k g : ℝ} (hq : 0 < q) (hj : 0 < j) (hk : 0 < k)
    (hg : 0 < g) :
    (q*g)/(q*j*k/g) = g^2/(j*k) ∧ g/(q*j*k/g) = g^2/(q*j*k) := by
  constructor <;> field_simp

theorem mixed_diag {J B M : ℝ} (hj : 0 < J) (hb : 0 < B) (hm : 0 < M) :
    M*(M*J*B) = (M*J*B)^2/(J*B) := by
  field_simp

theorem mixed_budget {q j l m y : ℝ}
    (hy : y = m+l) (hq : 84.99 ≤ q) (hj : 10.99 ≤ j)
    (h1 : 22 ≤ l) (h2 : l ≤ 26) (h3 : y ≤ 112.02) :
    2*y-2*(q+j)-(j+l) ≤ -0.9 ∧
    2*y-2*(q+j)-q/2 ≤ -10 ∧
    2*y-2*(q+j)+q/2+j-m ≤ -0.4 := by
  constructor
  · linarith
  constructor <;> linarith

theorem mixed_cut (l : ℝ) :
    2*112-2*(85+11)-(11+l) = 21-l ∧
    2*112-2*(85+11)+85/2+11-(112-l) = l-26.5 := by
  constructor <;> ring

theorem mixed_window {e q j a b c : ℝ} (he : e ≤ 1/10000000)
    (hq : 85-16*176*e ≤ q) (hj : 11-146*176*e ≤ j)
    (ha : a ≤ 40+300*176*e) (hb : b ≤ 40+300*176*e)
    (hc : c ≤ 32+300*176*e) :
    84.99 < q ∧ 10.99 < j ∧ a+b+c < 112.02 ∧ a < 44 ∧ b < 44 ∧ c < 44 := by
  repeat' constructor
  all_goals linarith

#print axioms mixed_crt
#print axioms mixed_gcd
#print axioms mixed_diag
#print axioms mixed_budget
#print axioms mixed_cut
#print axioms mixed_window
end B33
