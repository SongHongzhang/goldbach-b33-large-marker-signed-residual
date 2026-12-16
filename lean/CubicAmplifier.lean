import Mathlib

namespace B33

theorem ca_average {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (u : ι → ℂ) (v : κ → ℂ) (h : ∀ i ∈ s, star (u i) * u i = 1) :
    (∑ i ∈ s, ∑ j ∈ t, star (u i) * (u i * v j)) = (s.card : ℂ) * ∑ j ∈ t, v j := by
  calc
    _ = ∑ _i ∈ s, ∑ j ∈ t, v j := by
      refine Finset.sum_congr rfl ?_
      intro i hi
      simp only [← mul_assoc, h i hi, one_mul]
    _ = _ := by simp

theorem ca_lcm {a b c d x : ℕ} :
    (a ∣ x ∧ b ∣ x ∧ c ∣ x ∧ d ∣ x) ↔
    Nat.lcm a (Nat.lcm b (Nat.lcm c d)) ∣ x := by
  simp only [Nat.lcm_dvd_iff]

theorem ca_crt {d a b x y : ℤ} (hx : d ∣ x+a-b) (hy : d ∣ y+a-b) :
    d ∣ x-y := by
  convert dvd_sub hx hy using 1
  ring

theorem ca_phase (x p h k : ℤ) :
    x*(x+p*h+p*k)-(x+p*h)*(x+p*k) = -p^2*h*k := by ring

theorem ca_budget {p r k t : ℝ} (ht : 0 < t)
    (h₁ : p/2+r+t ≤ k) (h₂ : 7*p/8+r/4+t ≤ k) :
    let z := t/8 + max 0 (p-k)
    t/8 ≤ z ∧ p+t/16 ≤ k+z-t/16 ∧
    4*z+r+p/2-(k+z) ≤ -5*t/8 := by
  dsimp
  rcases le_total (p-k) 0 with h | h
  · rw [max_eq_left h]
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rw [max_eq_right h]
    refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ca_uniform {p r : ℝ} (hp : 1/4 < p) (hr : 0 ≤ r) (hf : 3*p+r ≤ 6/7) :
    p/2+r < 1/4 ∧ 7*p/8+r/4 ≤ 1/4 ∧ p ≤ 2/7 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem ca_first {p r : ℝ} (hp : 13/48 ≤ p) (hf : 3*p+r ≤ 6/7) :
    7*p/2 + 3*r ≤ 4*(13/48) - 1/672 := by linarith

theorem ca_transfer {x k : ℝ} (hx : x ≤ 35/48) (hk : k ≤ 27/100) :
    x+k ≤ 1-1/1200 ∧ (1:ℝ)/4+1/100 < 27/100 := by
  constructor <;> linarith

end B33
#print axioms B33.ca_average
#print axioms B33.ca_lcm
#print axioms B33.ca_crt
#print axioms B33.ca_phase
#print axioms B33.ca_budget
#print axioms B33.ca_uniform
#print axioms B33.ca_first
#print axioms B33.ca_transfer
