import Mathlib

namespace B33

theorem gate_short {q i t : ℝ} (hq : q ≤ 133/288) (hi : i ≤ 1/16)
    (hl : 0.06442 ≤ t) (ht : t ≤ 0.1401) :
    let θ : ℝ := 7/32
    let h := 2*q+i+t-1
    let y := 2*t
    let v := h+3*t-i
    h-y ≤ -0.078 ∧ 2*h-q ≤ -0.209 ∧
      2*(h+y-q)+θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
        max 0 (θ*v-h) ≤ -0.0014 := by
  dsimp
  refine ⟨by linarith, by linarith, ?_⟩
  simp only [max_def]
  split_ifs <;> linarith

theorem gate_small {a q κ c : ℝ} (ha : a ≤ 0.58) (hq : q ≤ 133/288)
    (hk : κ ≤ 0.0001) (hc : 1-7*κ ≤ c) :
    2.5*a+q ≤ 1.9374 ∧ a+2*q ≤ 1.578025 ∧
    1-0.58+κ+q+1/16 < 0.945 ∧ q+1/16 < (8/15 - 0.008)*c := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem gate_split {a q i l κ : ℝ}
    (ha : a ≤ 2/3+κ) (hq : q ≤ 133/288-4*κ)
    (hi : i ≤ 1/16) (hl : 0.14 < l) (hs : 3*l ≤ 2/3)
    (hk : 0 < κ) :
    let y := q+i
    let h := a+y-1
    let v := if l ≤ 55/288 then i else 0
    let u := l+v
    h-u ≤ -3*κ ∧ 2*h-y+v ≤ -0.079 ∧ u ≤ 73/288 := by
  dsimp
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem gate_spectrum {a y u κ : ℝ} (ha : a ≤ 2/3+κ)
    (hy : y ≤ 151/288-4*κ) (hu : u ≤ 73/288) (hk : 0 < κ)
    (hs : κ ≤ 0.0001) :
    a+y-1+u-(a+y-u)/2+max 0 (1/4-u)+max 0 (y-1/2) ≤ -5*κ := by
  simp only [max_def]
  split_ifs <;> linarith

theorem gate_edge :
    (133:ℝ)/288 - 59/128 = 1/1152 ∧
    (55:ℝ)/288*2+82/288+96/288 = 1 ∧
    (55:ℝ)/288+1/16 = 73/288 := by
  norm_num

/-- Units of 1/288. Even allowing any of the four free factors as quotient,
the indivisible lengths cannot fit the open interval (55,73). -/
theorem gate_gap (a b c d e f : ℕ) (he : e ≤ 1) :
    let u := 55*a+55*b+82*c+96*d+18*e+133*f
    u ≤ 55 ∨ 73 ≤ u := by
  dsimp
  by_cases h : 2 ≤ a+b
  · omega
  by_cases h' : c+d+f = 0
  · by_cases hz : a+b = 0 <;> interval_cases e <;> omega
  · omega

theorem gate_obstruction {a u : ℝ} (ha : 2/3 ≤ a)
    (hu : u ≤ 55/288 ∨ 73/288 ≤ u) :
    let y : ℝ := 151/288
    let h := a+y-1
    0 ≤ h-u ∨
      0 ≤ h+u-(a+y-u)/2+max 0 (1/4-u)+max 0 (y-1/2) := by
  dsimp
  rcases hu with hu | hu
  · left
    linarith
  · right
    linarith [le_max_left (0:ℝ) (1/4-u), le_max_right (0:ℝ) (151/288-1/2)]

end B33

#print axioms B33.gate_short
#print axioms B33.gate_small
#print axioms B33.gate_split
#print axioms B33.gate_spectrum
#print axioms B33.gate_edge
#print axioms B33.gate_gap
#print axioms B33.gate_obstruction
