import Mathlib

namespace B33

theorem rank_ceil {h v : ℝ} (hh : h ≤ 0.2028)
    (hv : 0 ≤ v) (hd : 0.7496 < 4*h-v) :
    0.24995 ≤ 0.24995+v/4 ∧ 0.24995+v/4 < 0.26535 := by
  constructor <;> linarith

theorem rank_three {a b c d : ℝ} (hs : d ≤ 0.02568)
    (hc : a ≤ 0.0781) (hb : b ≤ 0.0781) (ha : c ≤ 0.0781) :
    a+b+c ≤ 0.2343 ∧ (a+b+c < 0.20286 → a+b+c+d < 0.24994) := by
  constructor <;> intros <;> linarith

theorem rank_below {h v l w : ℝ}
    (hh : h ≤ 0.2028) (hv : 0 ≤ v)
    (hl : l ≤ 0.2343) (hw : w ≤ 0.02568)
    (h1 : l < h+0.00005 ∨ 0.24995+v/4 < l)
    (h2 : l+w < h+0.00005 ∨ 0.24995+v/4 < l+w) :
    l+w < h+0.00005 := by
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> linarith

theorem rank_four {h v l : ℝ} (hh : h ≤ 0.2028)
    (hl : 0.21855 < l)
    (he : l < h+0.00005 ∨ 0.24995+v/4 < l) :
    0.24995+v/4 < l := by
  rcases he with he|he <;> linarith

theorem rank_guards {h v l c s t : ℝ}
    (hc : 0 ≤ c) (hc' : c ≤ s) (hs : s ≤ 0.0000004) :
    (l+c+t < h+0.00005 → l+s+t < h+0.00006) ∧
    (0.24995+v/4 < l+c → 0.24994+v/4 < l) := by
  constructor <;> intro <;> linarith

theorem rank_unit {h v l a s t : ℝ}
    (hl : l+t+s < h+0.00006) (hu : 0.24994+v/4 < l+a) :
    0.24988+v/4-h+t+s < a := by linarith

theorem rank_budget {p q a b i j s t h v : ℝ}
    (he : h = p+q+i+j-1) (hi : i ≤ 0.0625) (hj : j ≤ 0.0625)
    (hv : p+i-q-j ≤ v) (hg : h ≤ 0.2028)
    (hc : i+j = a+b+s)
    (ha : 0.24988+v/4-h+t+s < a) (hb : 0.24988+v/4-h+t+s < b) :
    2*t+3*s+v/2 < 0.03084 ∧ 4*t+6*s < 3*p+5*q-4.24952 := by
  constructor <;> linarith

theorem rank_marker {h p q s t w a b : ℝ}
    (he : h = p+q+a+b+s-1)
    (hu : w+a+b+s+t < h+0.00006) :
    w+t < p+q-1+0.00006 := by linarith

theorem rank_complement {h l z s t : ℝ}
    (he : h = l+z+s+t-1) :
    l+s+t < h+0.00006 ↔ 0.99994 < z := by
  constructor <;> intro <;> linarith

end B33

#print axioms B33.rank_ceil
#print axioms B33.rank_three
#print axioms B33.rank_below
#print axioms B33.rank_four
#print axioms B33.rank_guards
#print axioms B33.rank_unit
#print axioms B33.rank_budget
#print axioms B33.rank_marker
#print axioms B33.rank_complement
