import Mathlib

namespace B33

theorem pd_cross {x y h : ℝ} (hh : h ≤ 0.21055)
    (hx : x < h) (hy : h ≤ y) (hs : y-x ≤ 0.05255) :
    h ≤ y ∧ y ≤ 0.2631 := by constructor <;> linarith

theorem pd_x {s d i h : ℝ} (hs : 0.1381 < s ∧ s < 0.14805)
    (hd : 0.05255 < d ∧ d ≤ 0.0625) (hi : 0.05255 < i ∧ i ≤ 0.0625)
    (hh : h ≤ 0.21055) :
    s+d < 0.2631 ∧ s+i < 0.2631 ∧ h < s+d+i := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem pd_y {s d h : ℝ} (hs : 0.2006 < s ∧ s < 0.21055)
    (hd : 0.05255 < d) (hh : h ≤ 0.21055) :
    s < 0.2631 ∧ h < s+d := by constructor <;> linarith

theorem pd_pass {x z h : ℝ} (hh : h ≤ 0.21055)
    (hz : z < 0.05255) (hs : x < h) (hu : x+z < h ∨ 0.2631 < x+z) :
    x+z < h := by rcases hu with hu|hu <;> linarith

theorem pd_back {x z h : ℝ} (hh : h ≤ 0.21055)
    (hz : z < 0.05255) (hs : 0.2631 < x+z) (hu : x < h ∨ 0.2631 < x) :
    0.2631 < x := by rcases hu with hu|hu <;> linarith

theorem pd_jump {l v a h : ℝ} (hh : h ≤ 0.21055)
    (h₁ : l+a < h) (h₂ : 0.2631 < l+v) : 0.05255+a < v := by linarith

theorem pd_cap {a b v w : ℝ}
    (hv : 0.05255+(a+b) < v) (hw : 0.05255+(a+b) < w)
    (hd : v+a ≤ 0.0625) (hi : w+b ≤ 0.0625) :
    2*a+b < 0.00995 ∧ a+2*b < 0.00995 ∧ 3*(a+b) < 0.0199 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem pd_density {s r : ℝ} (hs : 0.1381 < s) (hr : r ≤ 0.12495) :
    0.01315 < s-r ∧ (0.00000001:ℝ)*2 < 0.013 ∧
    (0.12495:ℝ)-0.00000001 > 0.12 := by refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem pd_prime {v a : ℕ} (hp : v.Prime) (ha : 0 < a) (h : a < v) :
    ArithmeticFunction.moebius (a*v) = -ArithmeticFunction.moebius a := by
  have hc := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt ha h)
  rw [mul_comm, ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hc,
    ArithmeticFunction.moebius_apply_prime hp, neg_one_mul]

end B33

#print axioms B33.pd_cross
#print axioms B33.pd_x
#print axioms B33.pd_y
#print axioms B33.pd_pass
#print axioms B33.pd_back
#print axioms B33.pd_jump
#print axioms B33.pd_cap
#print axioms B33.pd_density
#print axioms B33.pd_prime
