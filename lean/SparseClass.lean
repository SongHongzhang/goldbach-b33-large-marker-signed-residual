import Mathlib

namespace B33

theorem bflp_det (h k m q r a : ℤ) (hr : h*m*k-q*a=r) :
    (q+m*k)*h-q*(h+a)=r := by linarith

theorem bflp_congr (h m k q r a : ℤ) (hr : h*m*k-q*a=r) :
    q ∣ h*m*k-r := ⟨a, by linarith⟩

theorem bflp_pack (a x : ℝ) (hx : 0 < x) (ha : a*x^2 ≤ 1) :
    (1+a*x)*(1+1/x) ≤ 1+a+2*(1/x) := by
  have : a*x ≤ 1/x := by rw [le_div_iff₀ hx]; nlinarith
  have hid : (1+a*x)*(1+1/x) = 1+a*x+1/x+a := by field_simp; ring
  rw [hid]
  linarith

theorem bflp_amgm (s a d : ℝ) (hs : 0 ≤ s) (ha : 0 ≤ a) (h : d^2 ≤ s*a) :
    2*d ≤ s+a := by
  by_cases hd : d ≤ 0
  · linarith
  · by_contra! hn
    nlinarith [sq_nonneg (s-a), mul_pos (sub_pos.mpr hn) (show 0 < 2*d+(s+a) by linarith)]

theorem bflp_cost (l q j s : ℝ) (hl : 0 < l) (hq : 0 < q) (hj : 0 < j) :
    (l/q)*(s*(q/l)/j) = s/j := by
  field_simp

theorem bflp_budget :
    (112.0003 - 2*84.9999 + 11.0001 : ℚ) < -46.99 ∧
    (112.0003 - 84.9999 - 3*10.9999 + 6.1 - 0.20 : ℚ)/2 < -0.049 ∧
    (112.0003 - 84.9999 - 2*10.9999 - 5.2 : ℚ)/2 < -0.099 := by norm_num

end B33

#print axioms B33.bflp_det
#print axioms B33.bflp_congr
#print axioms B33.bflp_pack
#print axioms B33.bflp_amgm
#print axioms B33.bflp_cost
#print axioms B33.bflp_budget
