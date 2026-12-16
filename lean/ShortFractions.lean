import Mathlib

namespace B33

theorem sf_height {q x y z : ℤ} (h : q ∣ x-y)
    (hx : |x| ≤ z) (hy : |y| ≤ z) (hq : 2*z < q) : x = y := by
  obtain ⟨k,hk⟩ := h
  rw [abs_le] at hx hy
  rcases lt_trichotomy k 0 with hn|he|hp
  · nlinarith
  · rw [he,mul_zero] at hk
    omega
  · nlinarith

theorem sf_complete {p r s x : ℕ} (hp : p.Prime)
    (hr : 0 < r) (hr' : r < p) (hs : 0 < s) (hs' : s < p)
    (hx : 0 < x) (hx' : x < p) :
    ∃ y : ℕ, 0 < y ∧ y < p ∧ p ∣ r*x+s*y := by
  let : Fact p.Prime := ⟨hp⟩
  have nz (a : ℕ) (ha : 0 < a) (hb : a < p) : (a : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    exact Nat.not_dvd_of_pos_of_lt ha hb
  let v : ZMod p := -((r : ZMod p)*x)/s
  have hv : v ≠ 0 := div_ne_zero (neg_ne_zero.mpr (mul_ne_zero
    (nz r hr hr') (nz x hx hx'))) (nz s hs hs')
  refine ⟨v.val,Nat.pos_of_ne_zero (fun h => hv ?_),v.val_lt,?_⟩
  · exact (ZMod.val_eq_zero v).mp h
  · rw [← ZMod.natCast_eq_zero_iff]
    push_cast
    rw [ZMod.natCast_zmod_val]
    dsimp [v]
    field_simp [nz s hs hs']
    ring

theorem sf_quotient {p r s x y t M : ℕ} (hp : 0 < p)
    (hx : x < p) (hy : y < p) (hr : 0 < r*x)
    (ht : r*x+s*y=t*p) (hm : r+s ≤ M) :
    0 < t ∧ t ≤ M := by
  constructor
  · by_contra! h
    have : t=0 := by omega
    rw [this, zero_mul] at ht
    omega
  · apply Nat.le_of_mul_le_mul_right _ hp
    nlinarith [Nat.mul_le_mul_right p hm,Nat.mul_le_mul_left r hx.le,
      Nat.mul_le_mul_left s hy.le]

theorem sf_window {u v : ℝ} (hu : 7/5 ≤ u) (hu' : u ≤ 8/5)
    (hv : 9/10 ≤ v) (hv' : v ≤ 1) :
    6/5 ≤ u*v ∧ u*v ≤ 9/5 := by
  constructor <;> nlinarith

theorem sf_cost {m : ℝ} (hl : 2/13 < m) (hu : m < 5/26) :
    3*(4/13:ℝ) < 2*m+2*(4/13) ∧
    m+2*(4/13) < 2*m+2*(4/13) ∧
    3*m+3*(4/13)-1 < 2*m+2*(4/13) := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sf_moment :
    (2:ℝ)/3*(9/13)+(1+12/13)/3 = 43/39 ∧
    (43:ℝ)/39 < 2*(4/13)+7/13 := by norm_num

end B33
#print axioms B33.sf_height
#print axioms B33.sf_complete
#print axioms B33.sf_quotient
#print axioms B33.sf_window
#print axioms B33.sf_cost
#print axioms B33.sf_moment
