import Mathlib

namespace B33

/-- The contribution at a and ar when x is the only prime below the first cut. -/
theorem mixed_account (l b : ℝ) (i j k : ℝ) :
    (1-i-j+k)*l + (j-k)*(l-b) = (1-i)*l - (j-k)*b := by ring

theorem mixed_partner {m D a x r v : ℕ} (hd : D*D < m)
    (hm : m = a*x*r*v) (har : a*r ≤ D) (hxr : x ≤ r) :
    D < v*x ∧ D < v*r := by
  have hx : D < v*x := by
    by_contra! h
    have h' : m ≤ D*D := calc
      m = (a*r)*(v*x) := by rw [hm]; ring
      _ ≤ _ := Nat.mul_le_mul har h
    exact (not_le.mpr hd) h'
  exact ⟨hx,hx.trans_le (Nat.mul_le_mul_left _ hxr)⟩

theorem mixed_repeated {m D a X r v : ℕ} (hd : X*D*D < m)
    (hm : m = a*X*r*v) (har : a*r ≤ D) : D < v := by
  by_contra! h
  have h' : m ≤ X*D*D := calc
    m = X*(a*r)*v := by rw [hm]; ring
    _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left _ har) h
  exact (not_le.mpr hd) h'

theorem small_pair_net (a v m z i j : ℝ) :
    (m-a) - (z-1)*i*a - (m-v) - (z+1)*j*v =
    v-a+(1-z)*i*a-(1+z)*j*v := by ring

theorem low_partner (a v z i : ℝ) (ha : 0 < a) (hv : 0 < v)
    (hz : 0 ≤ z) (hi : 0 ≤ i) (hi' : i ≤ 1) :
    v-a+(1-z)*i*a-(1+z)*v ≤ 0 := by
  have h₁ := mul_nonneg (mul_nonneg hz hi) ha.le
  have h₂ := mul_nonneg hz hv.le
  nlinarith [mul_le_mul_of_nonneg_right hi' ha.le]

theorem short_values :
    (0.35 : ℝ)+0.02+0.13+0.25+0.25 = 1 ∧
    (0.05 : ℝ)+0.06+0.28+0.29+0.32 = 1 ∧
    (0.29 : ℝ)+0.32+(0.28+0.32)+(0.28+0.29) = 1.78 ∧
    (0.025 : ℝ)+0.03+0.465+0.239+0.241 = 1 := by norm_num

#print axioms mixed_account
#print axioms mixed_partner
#print axioms mixed_repeated
#print axioms small_pair_net
#print axioms low_partner
#print axioms short_values
end B33
