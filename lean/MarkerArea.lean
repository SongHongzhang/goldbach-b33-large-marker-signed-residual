import Mathlib

namespace B33

theorem area_bound {s t A B v n : ℝ}
    (hs : 0 < s) (hst : s ≤ t) (hv : 0 < v) (hA : 0 ≤ A)
    (hB : A ≤ B) (hn : A*v ≤ n) :
    (t-s) * ((n-A*v)/s - max (n-B*v) 0/t) / v ≤
    (t-s)/s * ((B-A) + (t-s)/s * (n/v)) := by
  have ht := hs.trans_le hst
  have h : (n-A*v)/s - max (n-B*v) 0/t ≤
      (B-A)*v/s + (t-s)/s*(n/s) := by
    have h1 : (n-B*v)/t ≤ max (n-B*v) 0/t :=
      div_le_div_of_nonneg_right (le_max_left _ _) ht.le
    have h2 : 0 ≤ (t-s)*(n*(t-s) + s*B*v) := by
      have h3 := sub_nonneg.mpr hst
      have h4 : 0 ≤ B := hA.trans hB
      have h5 : 0 ≤ n := (mul_nonneg hA hv.le).trans hn
      positivity
    apply le_trans (sub_le_sub_left h1 _)
    field_simp
    linarith
  apply le_trans (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hst)) hv.le)
  exact le_of_eq (by field_simp)

theorem short_weight_gcd {X Y p q a b n : ℕ}
    (h : X*(p*a) + q*(Y*b) = n)
    (hx : Nat.Coprime (Nat.gcd n (Y*b)) (p*a))
    (hy : Nat.Coprime (Nat.gcd n (Y*b)) b) :
    Nat.gcd n (Y*b) ∣ Nat.gcd X Y := by
  have hd : Nat.gcd n (Y*b) ∣ X*(p*a) + q*(Y*b) := by
    rw [h]; exact Nat.gcd_dvd_left _ _
  refine Nat.dvd_gcd (hx.dvd_of_dvd_mul_right ?_) (hy.dvd_of_dvd_mul_right (Nat.gcd_dvd_right _ _))
  exact (Nat.dvd_add_iff_left (dvd_mul_of_dvd_right (Nat.gcd_dvd_right n (Y*b)) q)).mpr hd

theorem area_error {x y : ℝ} (hx : x ≤ 1/16) (hy : y ≤ 9/16) :
    x + 3*y/2 + 0.03 < 0.94 ∧ x + 2/3 + 0.01 + 0.03 < 0.78 ∧
    y + 1/16 + 0.01 < 0.64 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem area_exponents (e : ℝ) :
    2-3-1+2*(1-e) = -2*e ∧ 2-3-1+(1-e) = -1-e := by
  constructor <;> ring

#print axioms area_bound
#print axioms short_weight_gcd
#print axioms area_error
#print axioms area_exponents
end B33
