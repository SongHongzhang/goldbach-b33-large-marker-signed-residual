import Mathlib

namespace B33

theorem dg_center (u : ℂ) (hu : u ≠ 0) (h : u ≠ 1) :
    (1+1/(u-1))/u = 1/(u-1) := by
  have he := sub_ne_zero.mpr h
  field_simp
  ring

theorem dg_crt (u p a b l : ℤ) (h : a*p+b*u = 1) :
    l*a*p+l*b*u=l := by linear_combination l*h

theorem dg_kl (m h p x n : ℂ) (hp : p ≠ 0) (h1 : m*h*x = n*p) :
    m*(h/p)*x=n := by
  field_simp
  linear_combination h1

theorem dg_sign (i j : ℕ) :
    (-1:ℂ)^i*(-1)^j = (-1)^(i+j) := (pow_add _ i j).symm

theorem dg_margin (a b : ℚ) (h : a ≥ 0.2894) (hb : b ≤ 0.14) :
    a-b > 0.149 := by linarith

theorem dg_odd (f g : ℤ → ℂ) (s t : ℂ)
    (hf : ∀ n, f (-n) = s*f n) (hg : ∀ n, g (-n) = t*g n) (n : ℤ) :
    f (-n)*g (-n) = s*t*(f n*g n) := by rw [hf, hg]; ring

end B33

#print axioms B33.dg_center
#print axioms B33.dg_crt
#print axioms B33.dg_kl
#print axioms B33.dg_sign
#print axioms B33.dg_margin
#print axioms B33.dg_odd
