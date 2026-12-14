import Mathlib

namespace B33

/-- Remove the common main term without requiring coprimality with the target. -/
theorem compare_means {p q u v z : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hu : |u - q*z| ≤ 1) (hv : |v - p*z| ≤ 1) :
    |u/q - v/p| ≤ 1/q + 1/p := by
  have a : |u/q - z| ≤ 1/q := by
    rw [show u/q - z = (u-q*z)/q by field_simp, abs_div, abs_of_pos hq]
    exact div_le_div_of_nonneg_right hu hq.le
  have b : |v/p - z| ≤ 1/p := by
    rw [show v/p - z = (v-p*z)/p by field_simp, abs_div, abs_of_pos hp]
    exact div_le_div_of_nonneg_right hv hp.le
  simpa only [sub_sub_sub_cancel_right] using
    (abs_sub (u/q - z) (v/p - z)).trans (add_le_add a b)

theorem common_modulus {p d j : ℕ} (hp : p.Prime) (hj : 0 < j) (hl : j < p) :
    (p*d).gcd j = d.gcd j := by
  have h := hp.coprime_iff_not_dvd.mpr (fun h => hl.not_ge (Nat.le_of_dvd hj h))
  exact h.gcd_mul_left_cancel d

theorem symmetric_window {p q l a r k ε : ℝ}
    (h₁ : 1-ε ≤ 2*q+r-(l+a)) (h₂ : 1+r+k-l ≤ 2*p+ε)
    (ha : 0 ≤ a) (hk : 0 ≤ k) :
    let τ := p+q-1
    let u := p+l+a-(q+r+k)
    a+k ≤ 2*(τ+ε) ∧ a-(τ+ε) ≤ u ∧ u ≤ τ+ε-k ∧
    |u| ≤ τ+ε ∧ |u-a/2+k/2| ≤ τ+ε-(a+k)/2 := by
  dsimp
  refine ⟨?_,?_,?_,abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩⟩ <;> linarith

theorem reverse_spectrum {q l i j t : ℝ}
    (hq : 0.4933 ≤ q) (hq' : q ≤ 0.50675) (hj : j ≤ 1/16)
    (ht' : t ≤ 1/16)
    (hi' : l+i ≤ 1/16)
    (hi : i ≤ 0.00175) :
    let θ : ℝ := 7/32
    let p := q+l
    let w := 2*q+l
    let h := w+i+j+t-1
    let y := i+j+2*t
    let r := 2*t+2*i
    let s := 2*t+2*j
    let v := h+y+t
    let m := max v (r+s)
    let E := 2*(h+y)-2*(w+2*y)
    let F := E+θ+max 0 (θ*v-h)
    h-y = 2*q+l-1-t ∧ 0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r ≤ -0.0001 ∧ F+1+v+r+s ≤ -0.0001 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) ≤ -0.0001 ∧
    E+2*p+v+r ≤ -0.0001 := by
  dsimp
  rcases le_total (2*q+l+i+j+t-1+(i+j+2*t)+t) (2*t+2*i+(2*t+2*j)) with hm|hm
  · rw [max_eq_right hm]
    refine ⟨by ring,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      linarith
  · rw [max_eq_left hm]
    refine ⟨by ring,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      linarith

end B33

#print axioms B33.compare_means
#print axioms B33.common_modulus
#print axioms B33.symmetric_window
#print axioms B33.reverse_spectrum
