import Mathlib

namespace B33

theorem bnhdz_box (δ x y t : ℚ) (hd : δ = 176 / 10^10)
    (hx : 85-16*δ ≤ x) (hX : x ≤ 85+6*δ) (hy : 11-146*δ ≤ y)
    (ht : 112-900*δ ≤ t) (hT : t ≤ 112+900*δ) :
    84.99999 ≤ x ∧ x ≤ 85.00001 ∧ 10.99999 ≤ y ∧
    111.9999 ≤ t ∧ t ≤ 112.0001 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bnhdz_spread (x y t : ℚ) (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y)
    (hu : y ≤ 11) (ht : 111.9999 ≤ t) (hv : t ≤ 112.0001) :
    1.5+2*53.3 < t ∧ 106.96+3 < t ∧ t+0.01+y < 2*x ∧
    106.96/2-x/2-y < -0.019 ∧ t-53.3-22 > 36 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bnhdz_trunc (s x y t c : ℚ) (hs : 47 ≤ s) (hS : s ≤ 53.3)
    (hx : 84.99999 ≤ x) (hX : x ≤ 85.00001) (hy : 10.99999 ≤ y)
    (hY : y ≤ 11) (ht : 111.9999 ≤ t) (hT : t ≤ 112.0001)
    (hc : c ≤ y) :
    30 < s+x+y-t ∧ s+x+y-t < 37.31 ∧ 36 ≤ s-c ∧
    1.5*37.4-x/2 < 13.61 ∧ 47-(x+y)/2 < -0.99 ∧
    53.3-(x+y)/2+1.5-22 < -15 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem bnhdz_cost (s x y t a c : ℚ) :
    t-s-(x+y)/2 + (s-c)+(y-a-c)+(s+x+y-t)
      -1.5*a-c/2-x-2*y+a+c = s-(x+y)/2-1.5*a-1.5*c := by ring

theorem bnhdz_margins (s x y t a c : ℚ) (hs : s ≤ 53.3)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y)
    (ht : t ≤ 112.0001) (ha : 0 ≤ a) (hc : 0 ≤ c) :
    let p := s-(x+y)/2-1.5*a-1.5*c
    p-(y-a-c)/2 < -0.19 ∧ p+(x/2-s+c)/2 < -0.09 ∧
    p+((x+11)/2-3*(s-c)/4-(s+x+y-t)/2)/2 < -0.0124 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bnhdz_box
#print axioms B33.bnhdz_spread
#print axioms B33.bnhdz_trunc
#print axioms B33.bnhdz_cost
#print axioms B33.bnhdz_margins
