import Mathlib

namespace B33

theorem cu_log (a b p : ℤ) :
    p^2 ∣ (2*(a+b+p*a*b)-p*(a+b+p*a*b)^2) -
      ((2*a-p*a^2)+(2*b-p*b^2)) :=
  ⟨-2*a*b*(a+b)-p*a^2*b^2, by ring⟩

theorem cu_shift (a z p : ℤ) :
    p^2 ∣ (a-p*z*a^2)*(1+p*z*a)-a :=
  ⟨-z^2*a^3, by ring⟩

theorem cu_second (a u v p : ℤ) :
    p^2 ∣ (2*a*(u+p*v)-p*(a*(u+p*v))^2) -
      (2*a*u+2*p*a*v-p*a^2*u^2) :=
  ⟨-a^2*v*(2*u+p*v), by ring⟩

theorem cu_gauss {K : Type*} [CommRing K] (a b u h : K) :
    a*(u+h)^2+b*(u+h)-(a*u^2+b*u) = 2*a*h*u+a*h^2+b*h := by ring

theorem cu_pair {K : Type*} [Field K] (a b f g : K)
    (hf : f ≠ 0) (h : f+a-b = 0) (hd : g-a^2+b^2 = 0) :
    a-b = -f ∧ a+b = -g/f := by
  constructor
  · linear_combination h
  · apply (eq_div_iff hf).mpr
    linear_combination (a+b)*h + hd

theorem cu_budget (l b k t u : ℝ) :
    (3 + l*b - ((2*l-1)*b+2*k) + t = 3-(l-1)*b-2*k+t) ∧
    (3/2 + 2*l*b - ((2*l-1)*b+2*k) + t = 3/2+b-2*k+t) ∧
    (2 + (2*l-1-u)*b - ((2*l-1)*b+2*k) + t = 2-u*b-2*k+t) := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem cu_edge (b : ℝ) (hb : 0 < b) :
    ((3:ℝ) * (13/48) / (13/16) = 1) ∧
    ((3:ℝ) * (13/48) / (6/7) = 91/96) ∧
    (3/2+b < 2*(91/96) ↔ b < 19/48) ∧
    (∀ u : ℝ, 2-u*b < 2*(91/96) ↔ u > (5/48)/b) := by
  refine ⟨by norm_num, by norm_num, by constructor <;> intro <;> linarith, ?_⟩
  intro u
  rw [gt_iff_lt, div_lt_iff₀ hb]
  constructor <;> intro <;> linarith

end B33
#print axioms B33.cu_log
#print axioms B33.cu_shift
#print axioms B33.cu_second
#print axioms B33.cu_gauss
#print axioms B33.cu_pair
#print axioms B33.cu_budget
#print axioms B33.cu_edge
