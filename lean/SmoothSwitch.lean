import Mathlib

namespace B33
open Finset ArithmeticFunction

def smoothInv (f : ℕ → ℝ) (j : ℕ) : ℝ :=
  ∑ x ∈ j.divisorsAntidiagonal, (moebius x.1 : ℝ) * f x.2

theorem ss_expand (f : ℕ → ℝ) {s D : ℕ} (hs : 0 < s) (hd : s ≤ D) :
    (∑ j ∈ s.divisors.filter (fun j => j ≤ D), smoothInv f j) = f s := by
  have h : s.divisors.filter (fun j => j ≤ D) = s.divisors :=
    filter_true_of_mem fun j hj => (Nat.le_of_dvd hs (Nat.mem_divisors.mp hj).1).trans hd
  rw [h]
  exact (sum_eq_iff_sum_mul_moebius_eq (f := smoothInv f) (g := f)).mpr
    (fun _ _ => rfl) s hs

theorem ss_unwind (f : ℕ → ℝ) {s k : ℕ} (hk : 0 < k) :
    (∑ a ∈ k.divisors, smoothInv f a * (moebius s : ℝ)) =
      (moebius s : ℝ) * f k := by
  rw [← sum_mul, mul_comm]
  congr 1
  exact (sum_eq_iff_sum_mul_moebius_eq (f := smoothInv f) (g := f)).mpr
    (fun _ _ => rfl) k hk

theorem ss_cancel (s k : ℕ) :
    (∑ a ∈ k.divisors, moebius a * moebius s) =
      if k = 1 then moebius s else 0 := by
  rw [← sum_mul, ← coe_mul_zeta_apply, moebius_mul_coe_zeta,
    ArithmeticFunction.one_apply]
  split <;> simp

theorem ss_shift {s a d h X : ℕ} (ha : 0 < a) (had : a*d ∣ h) (hx : a*d ≤ X)
    (hs : s ∣ d) : a ∣ h ∧ d ∣ h/a ∧ d ≤ X/a ∧ s ∣ h/a := by
  have hd := (Nat.dvd_div_iff_mul_dvd (dvd_of_mul_right_dvd had)).mpr
    had
  exact ⟨dvd_of_mul_right_dvd had,hd,(Nat.le_div_iff_mul_le ha).mpr
    (by rw [mul_comm]; exact hx),hs.trans hd⟩

theorem ss_point {w p c : ℝ} (hp : 0 ≤ p) (hc : 0 ≤ c) :
    let z := |w| * (if w < 0 then p else c)
    0 ≤ z ∧ z ≤ |w| * (p+c) ∧ w*c - z = min w 0 * (p+c) := by
  dsimp
  by_cases hw : w < 0
  · rw [ite_eq_left hw, min_eq_left hw.le, abs_of_neg hw]
    exact ⟨mul_nonneg (neg_nonneg.mpr hw.le) hp, mul_le_mul_of_nonneg_left (by linarith) (by linarith), by ring⟩
  · rw [ite_eq_right hw, min_eq_right (not_lt.mp hw), abs_of_nonneg (not_lt.mp hw)]
    exact ⟨mul_nonneg (not_lt.mp hw) hc,
      mul_le_mul_of_nonneg_left (by linarith) (not_lt.mp hw), by ring⟩

theorem ss_window {h u v e : ℝ} (he : 0 ≤ e) (he' : e ≤ 0.000001)
    (hh : h ≤ 0.2105+e) (hu : u ≤ 0.2631+e) (hv : v ≥ 0.05823-e)
    (hg : h+0.00005-e ≤ u) :
    h+0.00004 ≤ u ∧ 3*u+h ≤ 0.99985 ∧ u < 0.24995+v/4 ∧
    (0 ≤ e ∧ 0.06255-(0.0625+e) ≥ 0.000049) := by
  refine ⟨?_,?_,?_,he,?_⟩ <;> linarith

end B33

#print axioms B33.ss_expand
#print axioms B33.ss_unwind
#print axioms B33.ss_cancel
#print axioms B33.ss_shift
#print axioms B33.ss_point
#print axioms B33.ss_window
