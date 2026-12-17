import Mathlib

namespace B33

theorem bhmrg_dvd (a b c d e : ℤ)
    (hn : e ∣ a) (he : a*d = b*c) (hc : IsCoprime e c) :
    e ∣ b := by
  obtain ⟨x,y,h⟩ := hc
  obtain ⟨t,ht⟩ := hn
  refine ⟨x*b+y*t*d, ?_⟩
  linear_combination -b*h - y*he + y*d*ht

theorem bhmrg_rat {F : Type*} [Field F] (x y : F) (hx : x ≠ 0) (hy : y ≠ 0) :
    (x-y)*(x⁻¹-y⁻¹) = 2-x/y-y/x := by
  field_simp
  ring

theorem bhmrg_root {F : Type*} [Field F] (x y : F) (hx : x ≠ 0) (hy : y ≠ 0)
    (he : 2-x-x⁻¹ = 2-y-y⁻¹) : x = y ∨ x*y = 1 := by
  have h : (x-y)*(x*y-1) = 0 := by
    field_simp at he
    linear_combination -he
  simpa only [mul_eq_zero, sub_eq_zero] using h

theorem bhmrg_weight {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i)^2 ≤ s.card * ∑ i ∈ s, (x i)^2 := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) x

theorem bhmrg_scale (h l k q t e : ℝ)
    (hh : 0 < h) (hl : 0 < l) (hk : 0 < k)
    (hq : 0 < q) (ht : 0 < t) (he : 0 < e) :
    (t*e*l^2/(q*t))^2*(h^4*l^2*t/(q*e^2))*(q*l^2*k^2/t) = (h^2*l^4*k/q)^2 := by
  field_simp

theorem bhmrg_range (s x y a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hs : s ≤ 5601/100) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    3*l < d ∧ x+l < 2*d ∧ 4*l < x ∧
    467/10 + max 0 (8*l-x) < 498/10 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · rw [← lt_sub_iff_add_lt', max_lt_iff]
    constructor <;> linarith

end B33

#print axioms B33.bhmrg_dvd
#print axioms B33.bhmrg_rat
#print axioms B33.bhmrg_root
#print axioms B33.bhmrg_weight
#print axioms B33.bhmrg_scale
#print axioms B33.bhmrg_range
