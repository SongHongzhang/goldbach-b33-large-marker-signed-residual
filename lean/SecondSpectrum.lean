import Mathlib

namespace B33

/-- After removing the shared factor, the other CRT component is independent
    of the original lifting choice modulo the shared factor. -/
theorem two_components {a g c f t d k l Z w v b : ℤ}
    (ht : t = c*f) (hd : a = c*d) (hk : a*Z = c*k + w*v*t*b)
    (hl : t*l = 1 + g*Z) (hc : c ≠ 0) :
    d*Z ≡ k [ZMOD w*v*f] ∧ g*Z ≡ -1 [ZMOD c] := by
  constructor
  · have he : d*Z = k+w*v*f*b := by
      apply mul_left_cancel₀ hc
      rw [ht,hd] at hk
      linear_combination hk
    apply Int.modEq_iff_dvd.mpr
    exact ⟨-b, by rw [he]; ring⟩
  · apply Int.modEq_iff_dvd.mpr
    rw [ht] at hl
    exact ⟨-f*l, by linear_combination hl⟩

/-- The two cofactor weights do not increase the common divisor by more
    than their own gcd, provided the two crossed pairs are coprime. -/
theorem cross_gcd {A B d e : ℕ} (hd : d.Coprime A) (he : e.Coprime B) :
    (A*e).gcd (B*d) ∣ A.gcd B * d.gcd e := by
  have h₁ : (A*e).gcd (B*d) ∣ (A.gcd (B*d)) * (e.gcd (B*d)) :=
    Nat.gcd_mul_left_dvd_mul_gcd _ _ _
  apply dvd_trans h₁
  apply Nat.mul_dvd_mul
  · refine Nat.dvd_gcd (Nat.gcd_dvd_left _ _) ?_
    exact (hd.symm.coprime_dvd_left (Nat.gcd_dvd_left _ _)).dvd_of_dvd_mul_right
      (Nat.gcd_dvd_right _ _)
  · refine Nat.dvd_gcd ?_ (Nat.gcd_dvd_left _ _)
    exact (he.coprime_dvd_left (Nat.gcd_dvd_left _ _)).dvd_of_dvd_mul_left
      (Nat.gcd_dvd_right _ _)

theorem second_spectral_cost {q j t z g c : ℝ}
    (hq : q ≤ 0.468) (hj : j ≤ 1/16) (ht : t ≤ 0.0626)
    (hz : 0.9999 ≤ z) (hg : 0 ≤ g) (hc : c ≤ 0.024) :
    let θ : ℝ := 7/32
    let p := q+j-g
    let w := q+p
    let h := 2*q+2*j+t-z-g
    let u := j+t-2*g
    let r := 2*t-c
    let s := t-c+2*(j-g)
    let v := h+u+t-2*c
    let m := r+s
    let E := 2*(h+u-c)+g+c+8*c-2*(w+2*u+2*g)
    v ≤ m ∧ h-u+c ≤ g+c ∧
    E+θ*(z+v)+q+s+m+p+r ≤ -0.027 ∧
    E+θ*(z+v)+z+v+r+s ≤ -0.027 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) ≤ -0.179 ∧
    E+2*p+v+r ≤ -0.406 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem shared_part_switch {q j t z g c : ℝ}
    (hq : q ≤ 0.468) (hj : j ≤ 1/16) (ht : t ≤ 0.0626)
    (hz : 0.9999 ≤ z) (hg : 0 ≤ g) (hc : 0 ≤ c) :
    let h := 2*q+2*j+t-z-g
    let u := j+t-2*g
    h-u-g ≤ -0.0014 ∧ 2*h-q ≤ -0.22 ∧
    (2*h+(t-q)/2-2*c-2*g ≤ -0.001 ∨
     (c+2*g < 0.024 ∧ 0.04 < t ∧ 0.05 < j)) := by
  dsimp
  refine ⟨by linarith,by linarith,?_⟩
  by_cases h : 2*(2*q+2*j+t-z-g)+(t-q)/2-2*c-2*g ≤ -0.001
  · exact Or.inl h
  · exact Or.inr ⟨by linarith,by linarith,by linarith⟩

end B33

#print axioms B33.two_components
#print axioms B33.cross_gcd
#print axioms B33.second_spectral_cost
#print axioms B33.shared_part_switch
