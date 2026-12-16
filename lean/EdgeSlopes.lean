import Mathlib

namespace B33

theorem avoided_small {x y : ℝ} (hx : x < 0.0202) (hy : y < 0.0202) :
    x+y < 0.06058 := by linarith

theorem avoided_pair {x y : ℝ} (hx : 0.06058 < x) (hy : 0.06058 < y)
    (h : ¬ (0.0827 ≤ x+y ∧ x+y ≤ 0.12308)) :
    1/16 < x+y ∧ 0.12308 < x+y := by
  constructor <;> by_contra hh <;> apply h <;> constructor <;> linarith

theorem slope_cut {x z : ℝ} (hz : x ≤ 1/16)
    (h : 4*x + 6*z > 0.61734) (hu : z ≤ 1/16) :
    0.06122 < z ∧ 0.06058 < x := by constructor <;> linarith

theorem slope_saving {q i t h y : ℝ} (hq : q ≤ 0.510) (hi : i ≤ 1/16)
    (hv : (0.06058 ≤ t ∧ t ≤ 1/16 ∧ 4*t+6*i ≤ 0.61734 ∧
      h = 2*q-1+2*i+t ∧ y = 2*t+2*i) ∨
      (0.12308 ≤ t ∧ t ≤ 1/8 ∧ 4*t+2*i ≤ 0.61734 ∧
      h = 2*q-1+i+t ∧ y = 2*t)) :
    let θ : ℝ := 7/32
    let v := 2*q-1+2*y
    let b : ℝ := if y < 0.244 then θ else 0.164
    h-y+0.02 ≤ -0.02058 ∧ 2*h-q ≤ -0.095 ∧
      2*(h+y-q)+θ/2 + (1/2-2*y)/2 + max 0 (v-0.02-2*y) +
      b*0.02+max 0 (θ*(v-0.02)-h) ≤ -0.000005 := by
  dsimp
  rw [max_eq_left (show 2*q-1+2*y-0.02-2*y ≤ 0 by linarith)]
  rcases hv with ⟨a,b,c,e,f⟩ | ⟨a,b,c,e,f⟩ <;> split_ifs <;>
    simp only [add_max, max_le_iff] <;> repeat' first | apply And.intro | linarith

theorem strip_join {ι : Type*} (s : Finset ι) (P : ι → Prop) [DecidablePred P]
    (w : ι → ℝ) :
    ∑ i ∈ s, w i = (∑ i ∈ s with P i, w i) + ∑ i ∈ s with ¬ P i, w i :=
  (Finset.sum_filter_add_sum_filter_not s P w).symm

#print axioms avoided_small
#print axioms avoided_pair
#print axioms slope_cut
#print axioms slope_saving
#print axioms strip_join
end B33
