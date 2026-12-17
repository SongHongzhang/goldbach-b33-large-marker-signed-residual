import Mathlib

namespace B33

theorem bsidewe_diag (x h k l p g : ℝ) :
    p+x-2*h-4*k-3*l+(h+3*k+l-g)=p+x-h-k-2*l-g := by ring

theorem bsidewe_nonzero (x h k l p : ℝ) :
    p+x-2*h-4*k-3*l+(k+(2*l+2*h+2*k-x)/2+
      (4*h+4*l-(x+l)+(x+l)+2*k)/4)=p+x/2-3*k/2-l := by ring

theorem bsidewe_exact (x h k l p : ℝ) :
    p+x-2*h-4*k-3*l+(2*k+3*(h+2*l)/4+l/4+(x+l+2*k)/4)=
    p+5*x/4-5*h/4-3*k/2-l := by ring

theorem bsidewe_scales (x y z s a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hX : x ≤ 8500001/100000)
    (hy : 1099999/100000 ≤ y) (hY : y ≤ 11)
    (hz : 1119999/10000 ≤ z) (hZ : z ≤ 1120001/10000)
    (hs : 533/10 ≤ s) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) (hG : g ≤ 53/10)
    (hl : 0 ≤ y-a-c-g) :
    let h := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let d := p+x/2-3*k/2-l
    g+28 < h ∧ h+l < x-20 ∧ 2*k < x-4 ∧
    p+x-h-k-2*l-g < -97/100 ∧ d < -149/100 ∧
    d+(x+l-2*h)/4 < -29/10 ∧ d+3*x/4-5*h/4 < -15/100 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem bsidewe_saving (p d t : ℝ) (h : p+d ≤ -15/100) (ht : t ≤ 1/10) :
    p/4+(d+t)/4 ≤ -1/80 := by linarith

end B33

#print axioms B33.bsidewe_diag
#print axioms B33.bsidewe_nonzero
#print axioms B33.bsidewe_exact
#print axioms B33.bsidewe_scales
#print axioms B33.bsidewe_saving
