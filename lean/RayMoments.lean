import Mathlib

namespace B33

theorem rm_moments (u : ℕ → ℝ → ℝ) (a b : ℝ)
    (hc : ∀ i, Continuous (u i))
    (hd : ∀ i x, HasDerivAt (u i) (u (i+1) x) x)
    (ha : ∀ i, u i a = 0) (hb : ∀ i, u i b = 0)
    (K j : ℕ) (hj : j < K) :
    (∫ t in a..b, t^j*u K t) = 0 := by
  induction K generalizing j with
  | zero => omega
  | succ k ih =>
    cases j with
    | zero =>
      simp only [pow_zero, one_mul]
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd k x)
        ((hc (k+1)).intervalIntegrable a b), ha, hb, sub_self]
    | succ j =>
      have derivPow : ∀ x : ℝ, HasDerivAt (fun y : ℝ => y^(j+1))
          (((j+1 : ℕ) : ℝ)*x^j) x := by
        intro x
        simpa using hasDerivAt_pow (j+1) x
      have ct : Continuous (fun x : ℝ => ((j+1 : ℕ) : ℝ)*x^j) := by fun_prop
      rw [intervalIntegral.integral_mul_deriv_eq_deriv_mul (fun x _ => derivPow x)
        (fun x _ => hd k x) (ct.intervalIntegrable a b) ((hc (k+1)).intervalIntegrable a b)]
      simp only [hb, ha, mul_zero, mul_assoc]
      rw [intervalIntegral.integral_const_mul, ih j (by omega)]
      ring

theorem rm_normalize (x y u v : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    (x*y)*(v/y*(u/x))=u*v := by
  field_simp

theorem rm_swap (x y s t a : ℝ) :
    (s-(x+a),t-(y+a))=((s-a)-x,(t-a)-y) := by
  ext <;> ring

theorem rm_orders (k j : ℕ) (h : j < 2*k) :
    j < k ∨ j-k < k := by omega

theorem rm_budget :
    (11.0001:ℚ)+85.0001+74.7004-175.93+0.143+5.05 < -0.035 ∧
    (16.301:ℚ)<17 ∧ (-0.011:ℚ) > -0.02 := by norm_num

end B33

#print axioms B33.rm_moments
#print axioms B33.rm_normalize
#print axioms B33.rm_swap
#print axioms B33.rm_orders
#print axioms B33.rm_budget
