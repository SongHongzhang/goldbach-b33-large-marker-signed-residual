import Mathlib

namespace B33

theorem swap_gap {a b v i h : ℝ} (hv : b-a ≤ v)
    (hr : 0.7496 < 4*h-v) (hh : h ≤ 0.1403+i) (hi : i ≤ 0.0625) :
    0.0009 < a-b+i := by linarith

theorem swap_length {a b i r d p w : ℝ}
    (ha : a = p+d) (hp : p = r+w) (hl : 0.507 < p)
    (hu : p ≤ 0.5708) (hr : 0 ≤ r) (hs : r < 0.07786)
    (hi : i ≤ 0.0625) (hd : d ≤ 0.0625) (hg : 0.0009 < a-b+i) :
    0.42914 < w ∧ w ≤ 0.5708 ∧ r+d+i < 0.20286 ∧
      b-w+0.0009 < r+d+i := by
  constructor <;> [linarith; constructor <;> [linarith; constructor <;> linarith]]

theorem swap_balance {w b t a u : ℝ}
    (hw : 0.42914 < w) (hw' : w ≤ 0.5708)
    (hb : 0.5541 < b) (ht : -0.0001 ≤ t) (ht' : t ≤ 0)
    (ha : a = 1-w+t) (hu : b-w+0.0009 < u) :
    0.4291 ≤ min a b ∧ a < 0.57086 ∧ a+b-1+0.0009 < u := by
  exact ⟨le_min (by linarith) (by linarith),by linarith,by linarith⟩

theorem swap_spectrum {h y u : ℝ}
    (hu : u < 0.20286) (hy : 0.4291 ≤ y) (hh : h+0.0009 < u) :
    h-u < -0.0009 ∧ 2*h-y < -0.025 ∧
    (1+h)/2+u-0.8203125 < -0.0164 := by
  exact ⟨by linarith,by linarith,by linarith⟩

theorem swap_modulus (d s x : ℕ) (hd : 0 < d) :
    d ∣ s*x ↔ d / Nat.gcd d s ∣ x := by
  have hg := Nat.gcd_pos_of_pos_left s hd
  have hc := Nat.coprime_div_gcd_div_gcd hg
  have h1 := Nat.mul_div_cancel' (Nat.gcd_dvd_left d s)
  have h2 := Nat.mul_div_cancel' (Nat.gcd_dvd_right d s)
  constructor
  · intro h
    apply hc.dvd_of_dvd_mul_left
    apply (Nat.mul_dvd_mul_iff_left hg).mp
    rw [h1, ← mul_assoc, h2]
    exact h
  · intro h
    have hh := Nat.mul_dvd_mul_left (Nat.gcd d s) (dvd_mul_of_dvd_right h (s / Nat.gcd d s))
    rw [h1, ← mul_assoc, h2] at hh
    exact hh

theorem swap_log_error {x y c : ℝ} (hx : 0 < x) (hy : 0 < y) (hc : 0 < c) :
    Real.log (c/x) - Real.log (c/y) = Real.log y - Real.log x := by
  rw [Real.log_div hc.ne' hx.ne', Real.log_div hc.ne' hy.ne']
  ring

theorem swap_boundary {u a b e : ℝ} (he : |a-b| ≤ e)
    (h : (a ≤ u ∧ u ≤ b) ∨ (b ≤ u ∧ u ≤ a)) : |a-u| ≤ e := by
  rw [abs_le] at he ⊢
  rcases h with h|h <;> constructor <;> linarith

theorem swap_integral {c x : ℝ} (hc : 0 < c) (hx : 0 < x) :
    (-(c/x^2)) / (c/x) = -(1/x) := by
  field_simp

end B33

#print axioms B33.swap_gap
#print axioms B33.swap_length
#print axioms B33.swap_balance
#print axioms B33.swap_spectrum
#print axioms B33.swap_modulus
#print axioms B33.swap_log_error
#print axioms B33.swap_boundary
#print axioms B33.swap_integral
