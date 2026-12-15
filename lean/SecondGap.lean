import Mathlib

namespace B33

open Finset

theorem ys_swap {a q i s : ℝ} (h : 0.06255 ≤ a-q) (hq : 0.507 < q)
    (hs : a+q ≤ 1.0855) (hi : i ≤ 0.0625) (hr : 0.18745 < s ∧ s < 0.21055) :
    q ≤ 0.511475 ∧ 0.56955 < a ∧ 0.359 < a-s ∧
    0.60895 < 1-a+s ∧ 1-a+s < 0.641 ∧
    q+i-a+s < 0.2105 ∧ q+i-a+s+0.00005 ≤ s := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem ys_split {a q d i v t : ℝ} (h : 0.06255 ≤ a-q)
    (hi : i ≤ 0.0625) (hv : a+d-q-i ≤ v)
    (ht : t = min 0.2631 (0.24995+v/4)) :
    (d ≤ 0.05 → 0.21055+d < t) ∧ (0.05 < d → 0.26245 < t) := by
  rw [ht]
  constructor <;> intro hd <;> apply lt_min <;> linarith

theorem ys_gap {x d i t : ℝ} (hx : x < 0.14805) (hd : d ≤ 0.0625)
    (hi : i ≤ 0.0625) (he : t < x+d+i) :
    t < 0.21055+d ∧ t < 0.21055+i ∧ t-0.125 < x := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ys_raise {d i v t : ℝ} (hv : 0.06255+d-i ≤ v)
    (hi : i ≤ 0.0625) (ht : t = min 0.2631 (0.24995+v/4))
    (hd : t < 0.21055+d) (hh : t < 0.21055+i) :
    t = 0.2631 ∧ 0.05255 < d ∧ 0.05255 < i := by
  rcases le_total (0.2631:ℝ) (0.24995+v/4) with h|h
  · rw [min_eq_left h] at ht
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rw [min_eq_right h] at ht
    refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem ys_hole {q u : ℝ} (hq : 0.507 < q)
    (hu : u ≤ 0.29610)
    (ht : 0.26245 < u) (hc : q ≤ 0.511475) :
    0.21055 < q-u ∧ q-u < 0.24995 := by
  constructor <;> linarith

theorem ys_no_pair {x y : ℝ}
    (hx : 0.13745 < x ∧ x < 0.14805) (hy : 0.13745 < y ∧ y < 0.14805) :
    0.26245 < x+y ∧ x+y ≤ 0.2961 := by constructor <;> linarith

theorem ys_no_triple {a b c : ℝ}
    (ha : 0.0394 < a) (hb : 0.0394 < b) (hc : 0.0394 < c)
    (hab : a+b < 0.08555) (hbc : b+c < 0.08555) :
    0.08555 < a+b+c ∧ a+b+c < 0.13745 := by constructor <;> linarith

theorem ys_combine {a b c : ℝ}
    (hb : 0.0394 < b ∧ b < 0.08555)
    (hc : 0.0394 < c ∧ c < 0.08555) (hab : a+b < 0.08555)
    (hac : 0.13745 < a+c) : 0.14805 < a+b+c ∧ a+b+c < 0.18745 := by
  constructor <;> linarith

theorem ys_sizes :
    (0.14805:ℝ)+3*0.08555 < 0.507 ∧ 2*(0.21055:ℝ) < 0.507 ∧
    2*(0.19995:ℝ)+0.13745 > 0.511475 ∧
    (0.511475:ℝ)-0.26245 < 0.24995 ∧ 3*(0.26245:ℝ) > 0.5785 ∧
    (0.21055:ℝ)+0.0394 = 0.24995 := by norm_num

theorem ys_values (g x y : ℕ) (h : g ≤ 3 ∧ x ≤ 1 ∧ y ≤ 1)
    (h1 : 1 ≤ g+x+y) (h2 : y = 0 ∨ (g = 0 ∧ x = 0))
    (h3 : x = 0 ∨ g ≤ 1) (hn : g ≠ 1) :
    (g = 0 ∧ x = 1 ∧ y = 0) ∨ (g = 0 ∧ x = 0 ∧ y = 1) ∨
    (g = 2 ∧ x = 0 ∧ y = 0) ∨ (g = 3 ∧ x = 0 ∧ y = 0) := by omega

theorem ys_low {d i v t q : ℝ} (hv : 0.06255+d-i ≤ v) (hd : 0 ≤ d)
    (hi : i ≤ 0.0625) (ht : t = min 0.2631 (0.24995+v/4))
    (hq : 2*t < q) (hu : q ≤ 0.511475) :
    v < 0.02315 ∧ d < 0.0231 ∧ 0.0394 < i := by
  rcases le_total (0.2631:ℝ) (0.24995+v/4) with h|h
  · rw [min_eq_left h] at ht
    linarith
  · rw [min_eq_right h] at ht
    refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.ys_swap
#print axioms B33.ys_split
#print axioms B33.ys_gap
#print axioms B33.ys_raise
#print axioms B33.ys_hole
#print axioms B33.ys_no_pair
#print axioms B33.ys_no_triple
#print axioms B33.ys_combine
#print axioms B33.ys_sizes
#print axioms B33.ys_values
#print axioms B33.ys_low
