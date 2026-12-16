import Mathlib

namespace B33

theorem bpprz_pair {F : Type*} [Field F] (x y u v : F)
    (hs : x+y = u+v) (hp : x*y = u*v) :
    (x = u ∧ y = v) ∨ (x = v ∧ y = u) := by
  have h : (x-u)*(x-v) = 0 := by
    linear_combination x * hs - hp
  rcases mul_eq_zero.mp h with h|h
  · have e := sub_eq_zero.mp h
    exact Or.inl ⟨e, by linear_combination hs - e⟩
  · have e := sub_eq_zero.mp h
    exact Or.inr ⟨e, by linear_combination hs - e⟩

theorem bpprz_phase {F : Type*} [Field F] (u v h k w : F)
    (hu : u ≠ 0) (hv : v ≠ 0) (hh : h ≠ 0) (hk : k ≠ 0) (hw : w ≠ 0) :
    (v/(u*h*k))*(u/(v*h*w)) = 1/(h^2*k*w) := by
  field_simp

theorem bpprz_cost (q H K L R : ℝ) (hq : q ≠ 0) (hH : H ≠ 0) (hK : K ≠ 0) (hL : L ≠ 0) :
    q*(H*R+H^2*R^2/q)*K^2*L^4/(H*K^2*L^2)^2 =
      q*R/(H*K^2)+R^2/K^2 := by
  field_simp

theorem bpprz_range (x y s t a c g : ℚ) (hx : 84.99999 ≤ x) (hX : x ≤ 85.00001)
    (hy : 10.99999 ≤ y) (hY : y ≤ 11) (hs : s ≤ 56.01) (hS : 53.3 ≤ s)
    (ht : 111.9999 ≤ t) (hT : t ≤ 112.0001)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) (hl : a+c+g ≤ y) :
    let H := x+2*y-2*a-c-g-s
    let K := s+x+y-t
    let L := y-a-c-g
    26+L < H ∧ H < x ∧ 2*K < x ∧ 37 < K ∧ K < 40.1 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem bpprz_budget (x y s t a c g : ℚ) (hx : 84.99999 ≤ x)
    (hy : 10.99999 ≤ y) (hs : s ≤ 56.01) (ht : t ≤ 112.0001)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let H := x+2*y-2*a-c-g-s
    let K := s+x+y-t
    let L := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    p+12-K < -0.98 ∧ p+x+18-H-2*K < -0.98 ∧
    p+36-2*K < -0.98 ∧ p+x+26-L-H-2*K < -0.98 ∧
    p+52-2*K < -0.98 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bpprz_pair
#print axioms B33.bpprz_phase
#print axioms B33.bpprz_cost
#print axioms B33.bpprz_range
#print axioms B33.bpprz_budget
