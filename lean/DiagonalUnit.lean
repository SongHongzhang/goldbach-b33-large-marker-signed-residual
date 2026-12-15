import Mathlib

namespace B33
open Finset

theorem du_gap {a r v i u : ℝ} (h : 0.06255 ≤ a-r) (hv : 0.05255 < v)
    (hi : i ≤ 0.0625) (hu : u ≤ 5*0.0104) :
    0.0006 < a+v-u-(r+i) := by linarith

theorem du_tail {s : Finset ℕ} {y : ℕ} (hy : 0 < y)
    (hp : ∀ p ∈ s, Nat.Prime p) (hl : y < ∏ p ∈ s, p) :
    ∃ p ∈ s, Nat.Coprime p y := by
  by_contra! h
  have hs : s ⊆ y.primeFactors := by
    intro p he
    exact Nat.mem_primeFactors.mpr ⟨hp p he,
      by_contra fun hn => h p he ((hp p he).coprime_iff_not_dvd.mpr hn), hy.ne'⟩
  exact (not_le.mpr hl) (Nat.le_of_dvd hy
    ((Finset.prod_dvd_prod_of_subset s y.primeFactors (fun p => p) hs).trans
      (Nat.prod_primeFactors_dvd y)))

theorem du_split {w x e m : ℕ} (hx : Nat.Coprime w x) (he : Nat.Coprime w e) :
    w*x ∣ e*m ↔ w ∣ m ∧ x ∣ e*m := by
  constructor
  · intro h
    exact ⟨he.dvd_mul_left.mp ((dvd_mul_right w x).trans h), (dvd_mul_left x w).trans h⟩
  · rintro ⟨h, k⟩
    exact hx.mul_dvd_of_dvd_of_dvd (dvd_mul_of_dvd_right h e) k

theorem du_step {w u t : ℕ} (h : Nat.Coprime w u) :
    w ∣ t ∧ u ∣ t ↔ w*u ∣ t := by
  exact ⟨fun ⟨a,b⟩ => h.mul_dvd_of_dvd_of_dvd a b,
    fun k => ⟨(dvd_mul_right w u).trans k, (dvd_mul_left u w).trans k⟩⟩

theorem du_join {x y v a b e : ℕ} (hx : x ∣ e*a*v) (hy : y ∣ e*b*v) :
    Nat.lcm x y ∣ e*a*b*v := by
  apply Nat.lcm_dvd
  · rw [mul_right_comm]
    exact dvd_mul_of_dvd_left hx b
  · rw [mul_right_comm e a b, mul_right_comm _ a v]
    exact dvd_mul_of_dvd_left hy a

theorem du_sum (s t : Finset ℕ) (f : ℕ → ℂ) (T : ℕ)
    (W E U : ℝ) (he : 0 ≤ E) (hc : (t.card : ℝ)*W ≤ U)
    (h : ∀ k ∈ t, ‖∑ w ∈ s, if w*k ≤ T then f w else 0‖ ≤ W*E) :
    ‖∑ w ∈ s, ∑ k ∈ t, if w*k ≤ T then f w else 0‖ ≤ U*E := by
  rw [sum_comm]
  refine (norm_sum_le _ _).trans ((sum_le_sum h).trans ?_)
  rw [sum_const, nsmul_eq_mul, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right hc he

end B33

#print axioms B33.du_gap
#print axioms B33.du_tail
#print axioms B33.du_split
#print axioms B33.du_step
#print axioms B33.du_join
#print axioms B33.du_sum
