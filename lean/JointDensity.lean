import Mathlib

namespace B33

open Finset

theorem jd_center (p q a b c d : ℝ) :
    p*q*c = (p-a)*(q-b)*c - a*b*d + a*q*c + p*b*c - a*b*(c-d) := by ring

theorem jd_two {r t d i : ℝ} (hr : r ≤ 0.12495) (ht : t ≤ 0.12495)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) : r+t+d+i ≤ 0.3749 := by linarith

theorem jd_window {s m q d i : ℝ} (hs : s ≤ 0.12495)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (hm : m+q ≤ 1.0855)
    (h : m-q+d ≥ 0.00005) :
    s+d+i ≤ 0.24995 ∧ (s+d+i ≥ m+q+d+i-1+0.00005 ∨
      (s+d+i < 0.21055 ∧ s+d+i-(q+i-m+s) ≥ 0.00005)) := by
  constructor
  · linarith
  by_cases e : s+d+i ≥ m+q+d+i-1+0.00005
  · exact Or.inl e
  · exact Or.inr ⟨by linarith, by linarith⟩

theorem jd_join {s m q d i H T v : ℝ} (hs : s ≤ 0.06655)
    (hm : 0.507 < m) (hq : q < 0.5785) (hi : i ≤ 0.0625)
    (hb : m-q+d < 0.00005) (hv : q+i-m-d ≤ v)
    (hH : H ≤ q-m+s+i+0.00005) (ht : T = min 0.2631 (0.24995+v/4)) :
    H+i ≤ T ∧ (1+(q-m+s+i))/2+0.21055 < 0.8203125 := by
  rw [ht]
  constructor
  · apply le_min <;> linarith
  · linarith

theorem jd_short {s m q d x : ℝ} (hs : s ≤ 0.06655)
    (hm : 0.507 < m) (hq : q < 0.5785) (hd : d ≤ 0.0625)
    (hx : 0.24995 < x+s+d) (hu : x < q-m+s+0.00005) :
    0.1209 < x ∧ x < 0.13810 ∧ 0.0534 < s ∧ 0.5613 < q := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

theorem jd_lengths :
    4*(0.13810:ℝ) < 0.5613 ∧ (0.5785:ℝ) < 5*0.1209 ∧
    (0.5785:ℝ) < 0.24995+3*0.1209 ∧
    (0.5785:ℝ) < 2*0.24995+0.1209 ∧
    (0.06655:ℝ)+0.125+2*0.13810 < 0.4998 ∧
    (0.08555:ℝ)+0.125+0.5785/2 ≤ 0.4998 := by norm_num

theorem jd_miss (k : ℕ) (hk : k ≤ 4) (a b : ℕ) (ha : a ≤ 1) (hb : b ≤ 1) :
    14455*k+14760*a+6240*b < 21015 ∨ 26310 < 14455*k+14760*a+6240*b := by
  interval_cases k <;> interval_cases a <;> interval_cases b <;> decide

theorem jd_box :
    (0.5071:ℝ)+0.5782+2*0.0624-1 = 0.2101 ∧
    (0.5782:ℝ)+0.0624-0.4219 = 0.2187 ∧
    (1.2101:ℝ)-0.4219-0.14455 > 0.5 ∧
    (0.21015:ℝ) ≤ 0.14455+0.0852 ∧ (0.14455:ℝ)+0.0852 ≤ 0.2631 := by norm_num

theorem jd_tail (k : ℕ) : ((k:ℝ)+3)^2 ≤ 9*2^k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [pow_succ (2:ℝ) k]
    push_cast
    nlinarith [Nat.cast_nonneg (α := ℝ) k]

end B33

#print axioms B33.jd_center
#print axioms B33.jd_two
#print axioms B33.jd_window
#print axioms B33.jd_join
#print axioms B33.jd_short
#print axioms B33.jd_lengths
#print axioms B33.jd_miss
#print axioms B33.jd_box
#print axioms B33.jd_tail
