import Mathlib

namespace B33

theorem cl_factor (f s t : ℝ) (hs : 0 < s) (ht : 0 < t) (hf : 0 < f) :
    (f / (s*t^2)) * f = (f/(s*t))^2*s := by field_simp

theorem cl_lift (p m u v : ℤ) (h : p ∣ m) :
    p*m ∣ (1+m*u)*(1+m*v) - (1+m*(u+v)) := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a*u*v, by rw [ha]; ring⟩

theorem cl_single {R : Type*} [CommRing R] (a b c d : R)
    (ha : a = 0) (hb : b ≠ 0) (hc : c ≠ 0) [NoZeroDivisors R] :
    b*c - a*d ≠ 0 := by simpa [ha] using mul_ne_zero hb hc

theorem cl_cross {a b x y m : ℕ} (h : x*b ≡ y*a [MOD m])
    (hx : x*b < m) (hy : y*a < m) : x*b = y*a := by
  change x*b % m = y*a % m at h
  simpa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] using h

theorem cl_budget (l k f q t : ℝ) (hl : 0 < l) :
    let b := q/(2*l)
    let a := k-t-b
    ((a+k)*(1-1/(2*l))+(f+l*b)/(2*l)-a-b)-k =
      (f-q/2-2*k+t+q/(2*l))/(2*l) := by
  dsimp
  field_simp
  ring

theorem cl_gain {f q k t l d : ℝ}
    (hl : 0 < l) (h : f - q/2 ≤ 13/24 - d)
    (hk : 13/48 - d/8 ≤ k) (ht : t ≤ d/8) (hq : q/(2*l) ≤ d/8) :
    (f-q/2-2*k+t+q/(2*l))/(2*l) ≤ -d/(4*l) := by
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right (show f-q/2-2*k+t+q/(2*l) ≤ -d/2 by linarith) hl.le]

theorem cl_range {c g b : ℝ} (hc : c+3*b < 13/12) (hg : g ≤ b) (hb : 0 ≤ b) :
    (c+g)/2 < 13/24 := by linarith

theorem cl_endpoint :
    (6/7:ℝ)+19/84 = 13/12 ∧
    2*(2:ℝ)/7 < 13/16 ∧ (35:ℝ)/48 + 13/48 = 1 ∧
    (13:ℝ)/48 - (13/24)/2 = 0 := by norm_num

end B33
#print axioms B33.cl_factor
#print axioms B33.cl_lift
#print axioms B33.cl_single
#print axioms B33.cl_cross
#print axioms B33.cl_budget
#print axioms B33.cl_gain
#print axioms B33.cl_range
#print axioms B33.cl_endpoint
