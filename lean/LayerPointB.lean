import Mathlib

namespace B33

theorem bylpz_window (q h d : ℝ) (_hq : 0 < q) (hh : 0 < h)
    (a : h*d ≤ q) (b : q ≤ 2*h*d) :
    d ≤ q/h ∧ q/h ≤ 2*d := by
  constructor
  · rw [le_div_iff₀ hh]
    nlinarith
  · rw [div_le_iff₀ hh]
    nlinarith

theorem bylpz_second (q h d : ℝ) (hh : h ≠ 0) (hq : q ≠ 0) :
    (h/q^2)*(q^2/h*d)^2=q^2/h*d^2 := by field_simp

theorem bylpz_mean (q h : ℝ) (hh : h ≠ 0) (hq : q ≠ 0) :
    h/q^2*(q^2/h)=1 := by field_simp

theorem bylpz_join (x y z w : ℝ) (h : x ≤ y+z) (g : z ≤ w) :
    x ≤ y+w := by linarith

theorem bylpz_budget (s : ℝ) (h : 5599/100 ≤ s) (g : s ≤ 56) :
    let p := 4*s-149
    (85+22)/2-p ≤ -2146/100 ∧ 2*p-107 ≤ 43 ∧ 22 > (4:ℝ)*(2*s-107) := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bylpz_window
#print axioms B33.bylpz_second
#print axioms B33.bylpz_mean
#print axioms B33.bylpz_join
#print axioms B33.bylpz_budget
