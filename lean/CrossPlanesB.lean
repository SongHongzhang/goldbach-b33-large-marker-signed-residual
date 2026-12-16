import Mathlib

namespace B33

variable {F : Type*} [Field F]

theorem bcplz_ratio (a c d p z t : F) (ha : a^2*p=d) (hc : c^2*z=d)
    (h : a*t=c) : p=t^2*z ∨ d=0 := by
  by_cases hd : d = 0
  · exact Or.inr hd
  left
  have h0 : a ≠ 0 := by
    intro he
    simp [he] at ha
    exact hd ha.symm
  apply mul_left_cancel₀ (pow_ne_zero 2 h0)
  rw [ha, ← mul_assoc, ← mul_pow, h, hc]

theorem bcplz_cross (a b c e A B C E t : F)
    (hc : c ≠ 0) (hC : C ≠ 0) (h : a*t=c) (g : A*t=C) :
    a*C=A*c ∧ (a*e/c-b=A*E/C-B ↔ e*a-c*b-a*E = -c*B) := by
  have r : a*C=A*c := by rw [← g, ← h]; ring
  refine ⟨r, ?_⟩
  have eq : A*E/C=a*E/c := by
    rw [div_eq_div_iff hC hc]
    linear_combination -E*r
  rw [eq]
  have hh : a*e/c-b-(a*E/c-B) = (e*a-c*b-a*E+c*B)/c := by
    field_simp
    ring
  rw [← sub_eq_zero, hh, div_eq_zero_iff]
  simp only [hc, or_false]
  constructor <;> intro hg <;> linear_combination hg

theorem bcplz_fiber (k w K W R : F) (h : k*w=K*W)
    (g : R^2*w+k=R^2*W+K) : (k-K)*(k-R^2*W)=0 := by
  linear_combination k*g - R^2*h

theorem bcplz_norm (x y z : F) (h : x+y+z=0) :
    (z^2-x^2-y^2)^2=4*x^2*y^2 := by
  rw [show z = -(x+y) by linear_combination h]
  ring

theorem bcplz_spine (n L T : ℝ) (h : 4 ≤ L) (hn : L ≤ n)
    (ht : n*(n-1)*(n-2) ≤ T) : n*L^2 ≤ 4*T := by
  have g : L^2 ≤ 4*((n-1)*(n-2)) := by
    nlinarith [mul_self_le_mul_self (by linarith : 0 ≤ L) hn, sq_nonneg (n-4)]
  nlinarith [mul_le_mul_of_nonneg_left g (show 0 ≤ n by linarith)]

theorem bcplz_exp (s : ℝ) (lo : 55.99 ≤ s) (hi : s ≤ 56) :
    let m := 2*s-54
    let p := 4*s-149
    3*m-85-2*19-m ≤ -7 ∧ 14*2 ≤ 2*m-85 ∧
    44+3*m-3*85/2+19/2 = 3*p/2-12.5 ∧
    2*p-44-7 ≤ 3*p/2-12.5 ∧ 40+26-2*(s-16) ≤ -7 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bcplz_ratio
#print axioms B33.bcplz_cross
#print axioms B33.bcplz_fiber
#print axioms B33.bcplz_norm
#print axioms B33.bcplz_spine
#print axioms B33.bcplz_exp
