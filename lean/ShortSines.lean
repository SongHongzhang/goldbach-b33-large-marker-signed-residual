import Mathlib

namespace B33

theorem ss_inv {x y d e a k n : ℤ} (h : d*x*a ≡ 1 [ZMOD e*y]) :
    x*(d*a) ≡ 1 [ZMOD y] ∧ n*(d*e*k)*a = e*(n*k*(d*a)) := by
  constructor
  · rw [show x*(d*a) = d*x*a by ring]
    exact h.of_dvd (dvd_mul_left y e)
  · ring

theorem ss_recip {x y a b : ℤ} (h : IsCoprime x y)
    (ha : y*a ≡ 1 [ZMOD x]) (hb : x*b ≡ 1 [ZMOD y]) :
    y*a+x*b ≡ 1 [ZMOD x*y] := by
  simp only [Int.modEq_iff_dvd] at *
  apply IsCoprime.mul_dvd h
  · convert Int.dvd_sub ha (dvd_mul_right x b) using 1
    ring
  · convert Int.dvd_sub hb (dvd_mul_right y a) using 1
    ring

theorem ss_merge {z v w H k : ℂ} (h : z = v*w) (a : H ≠ 0) :
    (z-v)/k = v/H*((w-1)/(k/H)) := by
  rw [h]
  by_cases b : k = 0
  · simp [b]
  field_simp

theorem ss_norm {x y d e n k : ℝ} (a : d ≠ 0) (b : e ≠ 0) :
    d*e*k*n/(d*x*(e*y)) = k*n/(x*y) ∧
    n/(d*x*(e*y)) = 1/(d*e)*(n/(x*y)) := by
  rw [show d*x*(e*y)=d*e*(x*y) by ring]
  constructor
  · rw [mul_assoc (d*e),mul_div_mul_left _ _ (mul_ne_zero a b)]
  · ring

theorem ss_scales {P W A B c d K n : ℝ}
    (p : 0 < P) (w : 0 < W) (a : 0 < A) (b : 0 < B)
    (hc : 0 < c) (hd : 0 < d) (hn : 0 < n) :
    let r := A^2/c
    let s := B^2/d
    let M := W*s/P
    let N := K*(A*B/(c*d))
    M*N*n/((W*s)^2*r) = K/(P*A*W*B/n) ∧
    M^2/(r*s) = (W*B/(P*A))^2*c/d ∧ N/(r*s) = K/(A*B) := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

theorem ss_budget {h u k t z y δ : ℝ} (hh : h ≤ 0.2105)
    (hu : u ≤ 0.21055) (hk : k ≤ h) (hy : 0.5695-t ≤ y)
    (hz : 0 ≤ z) (ht : z ≤ t) (hd : k ≤ u-δ) :
    k-t-(u-z) ≤ -δ ∧ 2*(k-t)-y ≤ -0.1485 ∧
    (k-t)+(u-z)-(1+(h-t)-(u-z))/2+7/128+(0.5-2*(u-z))/4+
       7/64*((h-t)-(k-t)) ≤ -0.0045125-57/64*(h-k) := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ss_cut {S : ℝ} (h : 0.1381 < S ∧ S < 0.14805) :
    0.2005 < S + 1/16 - 0.00005 ∧ S+1/16 < 0.21055 := by
  constructor <;> linarith

end B33
#print axioms B33.ss_inv
#print axioms B33.ss_recip
#print axioms B33.ss_merge
#print axioms B33.ss_norm
#print axioms B33.ss_scales
#print axioms B33.ss_budget
#print axioms B33.ss_cut
