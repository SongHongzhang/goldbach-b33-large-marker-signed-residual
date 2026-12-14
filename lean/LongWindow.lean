import Mathlib

namespace B33

/-- Along d = f - j*a, a congruence modulo a divisor of d fixes j. -/
theorem progression_spacing {f a d i j : ℕ} (ha : a.Coprime f)
    (hi : a*i ≡ f [MOD d]) (hj : a*j ≡ f [MOD d]) :
    i ≡ j [MOD d] := by
  have hu : Nat.Coprime d a := by
    refine Nat.coprime_of_dvd' ?_
    intro p _hp hpd hpa
    have h : a*i ≡ f [MOD p] := hi.of_dvd hpd
    have hpf : p ∣ f := Nat.modEq_zero_iff_dvd.mp
      (h.symm.trans (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left hpa i)))
    exact (ha ▸ Nat.dvd_gcd hpa hpf : p ∣ 1)
  exact Nat.ModEq.cancel_left_of_coprime hu (hi.trans hj.symm)

theorem long_budget {q j t : ℝ} (hq : 7/16 ≤ q) (hq' : q ≤ 0.518)
    (hj : j ≤ 1/16) (ht : t ≤ 0.126)
    (hd : 2*q + 1/16 < 1+t)
    (ha : 4*q+6*t < 85/32) (hb : 2*q+6*t < 53/32) :
    let θ : ℝ := 7/32
    let h := 2*q+j+t-1
    let r := 2*t
    let v := h+3*t-j
    let m := max v (2*r)
    let E := 2*(h+2*t)-2*(2*q+4*t)
    let F := E+θ+max 0 (θ*v-h)
    h < 2*t ∧ 0 < 2*q-r-m ∧ 1+v = 2*q+2*r ∧
    F+2*q+2*r+m < 0 ∧ F+1+v+2*r < 0 ∧
    E+q+r+2*θ*(2*q+r/2)+(1-θ)*m+(1-2*θ)*(q+r) < 0 ∧
    E+2*q+v+r < 0 := by
  dsimp
  rcases le_total (2*q+j+t-1+3*t-j) (2*(2*t)) with h|h
  · rw [max_eq_right h]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_lt_iff] <;> constructor <;> linarith
  · rw [max_eq_left h]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_lt_iff] <;> constructor <;> linarith

theorem smallest_pair {r e V Z : ℕ} (hr : r ≤ Z) (he : e ≤ V)
    (hmin : e = 1 ∨ r ≤ e) : r*e ≤ max Z (V^2) := by
  rcases hmin with h|h
  · rw [h,mul_one]
    exact le_max_of_le_left hr
  · rw [sq]
    exact le_max_of_le_right (Nat.mul_le_mul (h.trans he) he)

theorem long_examples {q t : ℝ}
    (h : (q ≤ 0.496 ∧ 0.0626 ≤ t ∧ t ≤ 0.1105) ∨
      (q ≤ 0.517 ∧ 0.097 ≤ t ∧ t ≤ 0.098)) :
    1/16 < t ∧ 2*q + 1/16 < 1+t ∧ 4*q+6*t < 85/32 ∧ 2*q+6*t < 53/32 := by
  rcases h with ⟨hq,ht,ht'⟩|⟨hq,ht,ht'⟩ <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem join_short {q t : ℝ} (hq : q ≤ 0.496)
    (ht : 0.055 ≤ t) (ht' : t ≤ 0.063) :
    2*q + 1/16 < 1+t ∧ 4*q+6*t < 77/32 ∧ 2*q+6*t < 47/32 ∧
    2*(0.055 : ℝ) < 0.1105 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.progression_spacing
#print axioms B33.long_budget
#print axioms B33.smallest_pair
#print axioms B33.long_examples
#print axioms B33.join_short
