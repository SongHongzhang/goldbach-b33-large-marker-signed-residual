import Mathlib

namespace B33

open ArithmeticFunction

theorem gw_complement (s B : ℕ) (hs : s ≠ 1) :
    (∑ a ∈ s.divisorsAntidiagonal, if a.1 ≤ B then
      (moebius : ArithmeticFunction ℝ) a.1 else 0) =
    -(∑ a ∈ s.divisorsAntidiagonal, if B < a.1 then
      (moebius : ArithmeticFunction ℝ) a.1 else 0) := by
  have h : (moebius : ArithmeticFunction ℝ) * (zeta : ArithmeticFunction ℝ) = 1 := by
    rw [mul_comm, coe_zeta_mul_coe_moebius]
  have e := DFunLike.congr_fun h s
  rw [ArithmeticFunction.mul_apply, ArithmeticFunction.one_apply, ite_eq_right hs] at e
  rw [eq_neg_iff_add_eq_zero, ← Finset.sum_add_distrib]
  refine Eq.trans ?_ e
  refine Finset.sum_congr rfl fun a ha => ?_
  have hn : a.2 ≠ 0 := by
    obtain ⟨he, hm⟩ := Nat.mem_divisorsAntidiagonal.mp ha
    intro hh
    simp [hh] at he
    exact hm he.symm
  by_cases hle : a.1 ≤ B
  · simp [hle, hn]
  · simp [hle, hn, lt_of_not_ge hle]

theorem gw_windows {x h d i : ℝ} (hh : h ≤ 0.08555+d+i)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) :
    (0.08555 ≤ x ∧ x ≤ 0.1381 → h ≤ x+d+i ∧ x+d+i ≤ 0.2631) ∧
    (0.14805 ≤ x ∧ x ≤ 0.2006 → h ≤ x+d ∧ x+d ≤ 0.2631) := by
  constructor <;> intro hx <;> constructor <;> linarith

theorem gw_prefix {x y : ℝ} (hy : y-x ≤ 0.0394) :
    (x < 0.08555 → y < 0.1381) ∧ (x < 0.14805 → y < 0.2006) := by
  constructor <;> intro hx <;> linarith

theorem gw_big {x s : ℝ} (ha : 0.12495 < x)
    (hs : s < 0.14805 ∨ (0.2006 < s ∧ s < 0.21055))
    (h : x < 0.08555 ∨ 0.1381 < x) (k : x < 0.14805 ∨ 0.2006 < x) :
    s-x < 0.00995 ∨
    (0.1381 < x ∧ x < 0.14805 ∧ 0.05255 < s-x ∧ s-x < 0.07245) := by
  rcases h with h|h
  · linarith
  rcases hs with hs|hs
  · left; linarith
  rcases k with k|k
  · right; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · left; linarith

theorem gw_direct_x {e w : ℝ} (he : e < 0.08555) (hw : w < 0.08555 ∨ 0.1381 < w)
    (hs : 0.1381 < e+w ∧ e+w < 0.14805) :
    (e < 0.00995 ∧ 0.1381 < w) ∨ (0.05255 < e ∧ 0.05255 < w ∧ w < 0.08555) := by
  rcases hw with h|h
  · right; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · left; constructor <;> linarith

theorem gw_direct_y {e w : ℝ} (he : e < 0.08555) (hw : w < 0.08555 ∨ 0.1381 < w)
    (hk : w < 0.14805 ∨ 0.2006 < w) (hs : 0.2006 < e+w ∧ e+w < 0.21055) :
    (e < 0.00995 ∧ 0.2006 < w) ∨
    (0.05255 < e ∧ e < 0.07245 ∧ 0.1381 < w ∧ w < 0.14805) := by
  rcases hk with h|h
  · right
    rcases hw with h'|h' <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · left; constructor <;> linarith

theorem gw_width {a b c u v m : ℝ} (ha : u < a) (hb : a+b < v)
    (hc : u+m < a+c) (hd : a+b+c < v+m) :
    b < v-u ∧ |c-m| < v-u-b := by
  rw [abs_lt]; refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem gw_multiplicity :
    (0.07245:ℝ) < 2*0.0394 ∧ (0.00995:ℝ) < 0.0394 ∧
    (-(1:ℤ) - (-1)) = 0 ∧ (-(-1:ℤ) - 3*1) = -2 := by norm_num

end B33

#print axioms B33.gw_complement
#print axioms B33.gw_windows
#print axioms B33.gw_prefix
#print axioms B33.gw_big
#print axioms B33.gw_direct_x
#print axioms B33.gw_direct_y
#print axioms B33.gw_width
#print axioms B33.gw_multiplicity
