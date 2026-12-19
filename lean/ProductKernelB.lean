import Mathlib

namespace B33

theorem bprodk_frob (a b x : ℝ) (hb : 0 ≤ b) (ha : 0 ≤ a)
    (_hx : 0 ≤ x) (h : x^2 ≤ a^2+b) :
    x ≤ a + Real.sqrt b := by
  nlinarith [Real.sq_sqrt hb, Real.sqrt_nonneg b,
    mul_nonneg ha (Real.sqrt_nonneg b)]

theorem bprodk_blocks (n p m s : ℝ) (hp : 0 ≤ p) (_hm : 0 ≤ m)
    (hs : s^2 ≤ m*n) (h : m*n ≤ p^2) : s ≤ p := by
  nlinarith

theorem bprodk_rank (t p l r e : ℝ)
    (a : t ≠ 0) (b : p ≠ 0) (c : l ≠ 0) :
    (r*p)*(t*p*l^4*e)/(t*p*l^2)^2 = r*e/t := by field_simp

theorem bprodk_sample (s x y z a c g : ℝ) (hs0 : 53.3 ≤ s)
    (hx : 84.99999 ≤ x) (hy : 10.99999 ≤ y) (hz : z ≤ 112.0001)
    (hs : s ≤ 56.01) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let k := s+x+y-z
    let l := y-a-c-g
    let d := x+2*y-2*a-c-g-s
    let p := 2*s-x-8*a-6*c-2*g
    let t := 10.25-6*a-4*c-g+max 0 (2*l+g+(x-d)/2-k)
    22+2*t+x-d-2*k < -0.09 ∧
      p+5.1-t-g-2*l < -0.12 ∧ p+5.1-t+(x-d)/2-k < -0.12 := by
  dsimp
  rw [max_def]
  split <;> (refine ⟨?_,?_,?_⟩ <;> linarith)

end B33

#print axioms B33.bprodk_frob
#print axioms B33.bprodk_blocks
#print axioms B33.bprodk_rank
#print axioms B33.bprodk_sample
