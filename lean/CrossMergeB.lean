import Mathlib

namespace B33

theorem bcrmer_dvd (a b c z : ℤ) (h : IsCoprime a b) (ha : a ∣ z)
    (hb : b ∣ c*z) (hc : IsCoprime c b) : a*b ∣ z := by
  obtain ⟨x,y,u⟩ := hc
  obtain ⟨i,j,v⟩ := h
  obtain ⟨w,hw⟩ := hb
  obtain ⟨t,ht⟩ := ha
  refine ⟨i*(x*w+y*z)+j*t, ?_⟩
  linear_combination -z*v + a*i*(x*hw-z*u) + b*j*ht

theorem bcrmer_step (a b e c d z w : ℤ)
    (hab : IsCoprime (a*e) b) (hcb : IsCoprime c b)
    (ha : a*e ∣ z) (hb : b ∣ d) (h : c*z = d*w) :
    a*e*b ∣ z := by
  exact bcrmer_dvd _ _ _ _ hab ha (h.symm ▸ dvd_mul_of_dvd_left hb w) hcb

theorem bcrmer_mass (l h q t m : ℝ) (hl : 0 < l) (hh : 0 < h) (hq : 0 < q)
    (ht : 0 < t) (hm : 0 < m) :
    (h^2*l^2/m*(1+l/m))/(h^4*l^2*t/(q*m^2)) = q*(m+l)/(h^2*t) := by
  field_simp

theorem bcrmer_cap (z u : ℝ) (hu : 1 ≤ u) (hc : z ≤ u) :
    Real.sqrt (1+z) ≤ 2*u^2 := by
  have h1 : u ≤ u^2 := by nlinarith
  have h2 : Real.sqrt (1+z) ≤ 2*u := by
    rw [Real.sqrt_le_iff]
    constructor <;> nlinarith
  linarith

theorem bcrmer_pow (s x y a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hs : s ≤ 5601/100) (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let d := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let z := 2*l-124/10
    4*l-2*z = 248/10 ∧ z ≤ 96/10 ∧ z+5 < 2*d-x ∧
    2*l < d ∧ x+l < 2*d := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bcrmer_dvd
#print axioms B33.bcrmer_step
#print axioms B33.bcrmer_mass
#print axioms B33.bcrmer_cap
#print axioms B33.bcrmer_pow
