import Mathlib

namespace B33

/-- The loss for a short interval is averaged over the first factor. -/
theorem close_weight {T a F D J Y : ℝ} (ha : 0 < a)
    (hF : 0 < F) (hD : 0 < D) (hJ : 0 < J) (hT : 0 < T)
    (hf : F ≤ T * J) (hd : T*J ≤ 2*D) (hf' : T*J ≤ 2*F) (hy : Y = (T*J)^2) :
    T / a ≤ (T*(T*J))/(a*F) ∧ Y/(a*F*D) ≤ 4/a := by
  constructor
  · rw [div_le_div_iff₀ ha (by positivity)]
    calc
      _ = T*a*F := by ring
      _ ≤ T*a*(T*J) := mul_le_mul_of_nonneg_left hf (by positivity)
      _ = _ := by ring
  · rw [div_le_div_iff₀ (by positivity) ha]
    have h : Y ≤ 4 * F * D := by
      rw [hy, sq]
      exact le_trans (mul_le_mul hd hf' (by positivity) (by positivity)) (by nlinarith)
    nlinarith [mul_le_mul_of_nonneg_right h ha.le]

theorem loss_absorption {v h m y d θ : ℝ} (ht : 0 ≤ θ) (ht' : θ ≤ 1)
    (hm : m ≤ y) (hd : 0 ≤ d) (hv : d ≤ v) :
    m-y+θ*(y-m+d)+max (-d) (-h) ≤ max 0 (θ*v-h) := by
  rw [add_max]
  refine max_le (le_trans ?_ (le_max_left _ _)) (le_trans ?_ (le_max_right _ _))
  · nlinarith
  · nlinarith

theorem close_budget {q i t σ b : ℝ}
    (hq : q ≤ σ) (hi : i ≤ 1/16) (ht : t ≤ b)
    (hb : 1/16 ≤ b) (hs : 1/2 ≤ σ)
    (hcut : 4*σ+6*b < 153/64) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    2*h-q < 0 ∧ h-y = 2*q-1-t ∧
      2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
        max 0 (θ*v-h) ≤ 4*σ+6*b-153/64 := by
  dsimp
  refine ⟨by linarith, by ring, ?_⟩
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  simp only [max_add, add_max, max_le_iff]
  repeat' first | apply And.intro | linarith

theorem crossing_wedge {q α : ℝ} (hq : 7/16 ≤ q) (hu : q ≤ 0.494)
    (hp : α+q ≤ 1.00005) :
    4*(1/2 : ℝ)+6*(1/16) < 153/64 ∧
    5*α/2+q < 31/16 ∧ 8*α+29*q < 147/8 ∧ 28*α+61*q < 355/8 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.close_weight
#print axioms B33.loss_absorption
#print axioms B33.close_budget
#print axioms B33.crossing_wedge
