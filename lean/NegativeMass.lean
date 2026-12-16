import Mathlib

namespace B33

theorem nm_box {p r x : ℝ} (hp : 0.5739 ≤ p ∧ p ≤ 0.5741)
    (hr : 0.36695 ≤ r ∧ r ≤ 0.36705) (hx : 0.14295 ≤ x ∧ x ≤ 0.14305) :
    0.507 < r+x ∧ 0.06255 ≤ p-(r+x) ∧ p+(r+x) ≤ 1.0855 ∧
    0.1381 < x ∧ x < 0.14805 ∧ 0.2631 < r := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem nm_left {X p t V n : ℝ} (hV : 0 < V) (ht : 0 < t)
    (hp : X ≤ p ∧ p ≤ 2*X) (h : n/4 ≤ X*V*t ∧ X*V*t ≤ n/3) :
    n/4 ≤ p*V*t ∧ p*V*t ≤ 2*n/3 := by
  have ha := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hp.1 hV.le) ht.le
  have hb := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hp.2 hV.le) ht.le
  constructor <;> linarith

theorem nm_exact {s j m : ℕ} (hs : s ∣ m) :
    j ∣ m/s ↔ s*j ∣ m := Nat.dvd_div_iff_mul_dvd hs

theorem nm_local {p : ℝ} (hp : 3 ≤ p) :
    1-1/(p-1) = (1-1/p)*(1-1/(p-1)^2) ∧
    1-1/(p-1) ≤ 1-1/p ∧ 0 < 1-1/(p-1) := by
  have h : 0 < p-1 := by linarith
  have h' : 0 < p := by linarith
  refine ⟨?_, ?_, ?_⟩
  · field_simp
    ring
  · exact sub_le_sub_left (one_div_le_one_div_of_le h (by linarith)) _
  · exact sub_pos.mpr ((div_lt_one h).mpr (by linarith))

theorem nm_scale {u : ℝ} (h : 1000 ≤ u) :
    2/u^2 + (60*u+2)/u^3 < 0.00995 := by
  have h0 : 0 < u := by linarith
  field_simp
  nlinarith [mul_nonneg (show 0 ≤ u-1000 by linarith) (sq_nonneg u),
    mul_nonneg h0.le (show 0 ≤ u-1000 by linarith)]

theorem nm_mass {X V n L : ℝ} (hX : 0 < X) (hV : 0 < V) (hL : 0 < L) :
    X / L * (n / (X*V*L)) * L * L = n / V := by
  field_simp

theorem nm_pass {N M R E : ℝ} (hm : R ≤ M) (he : |N-M| ≤ E)
    (hs : E ≤ R/2) : R/2 ≤ N := by
  rw [abs_le] at he
  linarith

theorem nm_nonneg_only {N U n : ℝ} (hn : n < N) (hu : 0 ≤ U) :
    -n > -N ∧ -N ≤ U-N := by
  constructor <;> linarith

end B33

#print axioms B33.nm_box
#print axioms B33.nm_left
#print axioms B33.nm_exact
#print axioms B33.nm_local
#print axioms B33.nm_scale
#print axioms B33.nm_mass
#print axioms B33.nm_pass
#print axioms B33.nm_nonneg_only
