import Mathlib

namespace B33

/-- First Cauchy with an extra block index. -/
theorem block_cs {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → ℝ) (s : ι → κ → ℝ) :
    (∑ i, a i * ∑ k, s i k)^2 ≤
      (Fintype.card κ : ℝ) * (∑ i, (a i)^2) * ∑ i, ∑ k, s i k ^ 2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset (ι × κ))
      (fun i => a i.1) (fun i => s i.1 i.2)
  simpa only [Fintype.sum_prod_type, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, ← Finset.mul_sum] using h

theorem block_count {T J W H : ℝ} (hw : 0 < W) (hc : H ≤ T^2*J^2/W)
    (ht : 0 ≤ T) (hj : 0 ≤ J) :
    let R := T/W
    let B := R*T*J
    let V := T^2*J^2/W
    B*J = V ∧ B^2*J^2 + H*B*J ≤ 2*V^2 := by
  dsimp
  have h : T/W*T*J*J = T^2*J^2/W := by ring
  refine ⟨h, ?_⟩
  rw [← h] at hc ⊢
  nlinarith [mul_le_mul_of_nonneg_right hc (show 0 ≤ T/W*T*J*J by positivity)]

theorem block_scale {Q H T Y W z : ℝ} (hq : 0 < Q) (hy : 0 < Y)
    (hw : 0 < W) (hz : 0 < z) (h : H*T*z = Q^2*Y) (m N : ℝ) :
    let V := Y/W
    let D := H*V*T
    D*z*W = Q^2*Y^2 ∧
    m*z*N/(Y^3*Q^2) * (W*Y*D) = m*N ∧
    (Q*Y*H*V*V)/(Q^2*V^2) = H*Y/Q := by
  dsimp
  have e : H*(Y/W)*T*z*W = Q^2*Y^2 := by
    calc
      _ = H*T*z*Y := by field_simp
      _ = _ := by rw [h]; ring
  refine ⟨e, ?_, by field_simp⟩
  rw [div_mul_eq_mul_div, div_eq_iff (by positivity)]
  calc
    _ = m*N*Y*(H*(Y/W)*T*z*W) := by ring
    _ = _ := by rw [e]; ring

theorem block_loss {v w h m y d θ : ℝ} (ht : 0 ≤ θ) (ht' : θ ≤ 1)
    (hm : m ≤ y) (hd : 0 ≤ d) (hv : d ≤ v-w) :
    m-y+θ*(y-m+w+d)+max (-d) (-h) ≤ θ*w+max 0 (θ*(v-w)-h) := by
  rw [add_max, add_max]
  exact max_le (le_trans (by nlinarith) (le_max_left _ _))
    (le_trans (by nlinarith) (le_max_right _ _))

theorem block_budget {q i t : ℝ} (hq : q ≤ 0.5064) (hi : i ≤ 1/16)
    (ht : t ≤ 1/16) (hl : 0.0128 < t) :
    let θ : ℝ := 7/32
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    let w : ℝ := if t ≤ 0.03 then 0 else 0.0128
    2*h-q ≤ -0.105 ∧ h-y+w < 0 ∧ w < t ∧
    2*(h+y-q) + θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-w-2*y) +
      θ*w+max 0 (θ*(v-w)-h) ≤ -0.000025 := by
  dsimp
  rw [show ∀ x : ℝ, max 0 x / 2 = max 0 (x/2) from by intro x; cases le_total 0 x with
      | inl h => rw [max_eq_right h, max_eq_right (by linarith)]
      | inr h => rw [max_eq_left h, max_eq_left (by linarith)]; norm_num]
  split_ifs <;> refine ⟨by linarith, by linarith, by linarith, ?_⟩
  all_goals simp only [max_add, add_max, max_le_iff]
  all_goals repeat' first | apply And.intro | linarith

theorem block_first {p q d i : ℝ} (hp : p ≤ 0.5492) (hq : q ≤ 0.5064)
    (hd : d ≤ 0.01281) (hi : i ≤ 1/16) :
    let δ := max 0.01 (p+q-1+0.00004)
    4*δ < 7/16 ∧ 1.5*(p+d)+δ+i-1 ≤ -0.038 ∧ q+i-1 < -0.43 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem block_split {p q d i l : ℝ} (hp : p ≤ 0.5492) (hq : q ≤ 0.5064)
    (hd : d ≤ 0.01281) (hi : i ≤ 1/16)
    (hl : max 0.01 (p+q-1+0.00004) ≤ l) (hu : l ≤ q/2) :
    let a := p+d
    let y := q+i
    let u := if l ≤ 0.1 then l+d+i else if l ≤ 0.168 then l+i else l
    a+y-1-u ≤ -0.00004 ∧
      2*(a+y-1)-min a y+u ≤ -0.04 ∧
      (a+y)/2+u+max 0 (u-0.25)/2-0.8203125 ≤ -0.0000575 := by
  have h := (le_max_right _ _).trans hl
  dsimp
  simp only [min_def, max_def]
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.block_cs
#print axioms B33.block_count
#print axioms B33.block_scale
#print axioms B33.block_loss
#print axioms B33.block_budget
#print axioms B33.block_first
#print axioms B33.block_split
