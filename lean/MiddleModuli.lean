import Mathlib

namespace B33

/-- After removing the part of (n,W) supplied by x, only a unit condition
    modulo W/(n,W) remains in the solvability test. -/
theorem comparison_unit {g x r m z : ℕ} (hg : 0 < g)
    (hr : x.Coprime r) (hz : m.Coprime z) :
    Nat.gcd (g*x) (g*(r*m)) ∣ g*(r*z) ↔ x.Coprime m := by
  have hv : Nat.gcd (g*x) (g*(r*m)) = g * x.gcd m := by
    rw [Nat.gcd_mul_left, Nat.gcd_comm x (r*m), hr.symm.gcd_mul_left_cancel,
      Nat.gcd_comm]
  rw [hv, Nat.mul_dvd_mul_iff_left hg]
  have h₁ := hr.of_dvd_left (Nat.gcd_dvd_left x m)
  have h₂ := hz.of_dvd_left (Nat.gcd_dvd_right x m)
  constructor
  · intro h
    exact Nat.dvd_one.mp (by
      simpa [show Nat.gcd (x.gcd m) (r*z) = 1 from h₁.mul_right h₂] using
        Nat.dvd_gcd (dvd_refl (x.gcd m)) h)
  · intro h
    rw [show x.gcd m = 1 from h]
    exact one_dvd _

theorem scaled_residue {g r x k m z : ℕ} (hg : 0 < g) (hr : 0 < r)
    (hc : x.Coprime r) :
    (g*x)*k ≡ g*(r*z) [MOD g*(r*m)] ↔ ∃ u, k = r*u ∧ x*u ≡ z [MOD m] := by
  rw [mul_assoc]
  constructor
  · intro h
    have h₁ := Nat.ModEq.mul_left_cancel' hg.ne' h
    have hd : r ∣ x*k :=
      (h₁.dvd_iff (dvd_mul_right r m)).mpr (dvd_mul_right r z)
    obtain ⟨u, hu⟩ := hc.symm.dvd_of_dvd_mul_left hd
    rw [hu, mul_left_comm x r] at h₁
    exact ⟨u, hu, Nat.ModEq.mul_left_cancel' hr.ne' h₁⟩
  · rintro ⟨u, rfl, hu⟩
    rw [mul_left_comm x r]
    exact (hu.mul_left' r).mul_left' g

theorem three_moduli {a b j c w : ℝ}
    (ha : a ≤ 4026/10000) (hb : b ≤ 558/10000)
    (hj : j ≤ 1/16) (hq : a+b ≤ 4381/10000)
    (hc : 9994/10000 ≤ c)
    (hw : 406/1000 ≤ w) (hw' : w ≤ 4411/10000) :
    let d := a+b+j-c/2
    b+6*d+1/1000 ≤ j ∧ j+3*b/5+3*d+1/1000 ≤ c/10 ∧
    a+2*d+1/1000 ≤ w ∧ b+j+c/4+13*d/2+1/1000 ≤ w ∧
    w+b+3*d+1/10000 ≤ c/2 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem reduced_small_budget {p s d y : ℝ}
    (hp : p ≤ 6175/10000) (hs : s ≤ 98/1000)
    (hd : d ≤ 207/1000) (hy : y ≤ 442/1000) (hy' : 38/100 ≤ y) :
    let e := 3*p/2 + s - 1
    let m := 2*p + s - 1
    e - s/2 ≤ -24/1000 ∧ e + (d-m)/4 ≤ -7/1000 ∧
    e + (y/2-m)/4 ≤ -3/1000 ∧ e - y/8 ≤ -23/1000 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem reduced_large_budget {p q j u v : ℝ} (hp : p ≤ 6175/10000)
    (hq : q ≤ 438/1000) (hj : j ≤ 1/16) (hv : 558/10000 ≤ v)
    (hvu : v ≤ u) (huv : u+v = q) :
    let w := max u (v+j)
    let h := p+q+j-1
    p+w-1 ≤ -3/10000 ∧ 2*h-w ≤ -14/1000 ∧
    2*h+q+j-w/2-p ≤ -6/1000 := by
  have h₁ := le_max_left u (v+j)
  have h₂ := le_max_right u (v+j)
  have h₃ : max u (v+j) ≤ 3822/10000 := max_le (by linarith) (by linarith)
  dsimp only
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.comparison_unit
#print axioms B33.scaled_residue
#print axioms B33.three_moduli
#print axioms B33.reduced_small_budget
#print axioms B33.reduced_large_budget
