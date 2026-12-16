import Mathlib

namespace B33

theorem zbfr_lattice (a b s t u z x y : ℤ)
    (hu : a*s+b*t = u) (h : u ≠ 0) (ha : u ∣ a-z*t) (hb : u ∣ -b-z*s) :
    u ∣ x-z*y ↔ ∃ m n : ℤ, x = a*m-b*n ∧ y = t*m+s*n := by
  obtain ⟨c,hc⟩ := ha
  obtain ⟨d,hd⟩ := hb
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨s*k-d*y,c*y-t*k,?_,?_⟩ <;> apply mul_left_cancel₀ h
    · linear_combination -x*hu - b*y*hc - a*y*hd + (a*s+b*t)*hk
    · linear_combination -y*hu - t*y*hd + s*y*hc
  · rintro ⟨m,n,rfl,rfl⟩
    exact ⟨c*m+d*n, by linear_combination m*hc+n*hd⟩

theorem zbfr_transition (a b s t A B C D : ℤ) :
    (a*A-b*C)*(t*B+s*D)-(a*B-b*D)*(t*A+s*C) =
    (a*s+b*t)*(A*D-B*C) := by ring

theorem zbfr_inverse (a b s t A C : ℤ) :
    s*(a*A-b*C)+b*(t*A+s*C)=(a*s+b*t)*A ∧
    -t*(a*A-b*C)+a*(t*A+s*C)=(a*s+b*t)*C := by
  constructor <;> ring

theorem zbfr_trace (A B C D s t : ℤ) (h : A*D-B*C=1) :
    (t*A+s*C-t)*(D-1)-(t*B+s*D-s)*C = t*(2-A-D) ∧
    (t*B+s*D-s)*(A-1)-(t*A+s*C-t)*B = s*(2-A-D) := by
  constructor
  · linear_combination t*h
  · linear_combination s*h

theorem zbfr_shear (A B C D : ℤ) (h : A*D-B*C=1) (ht : A+D=2) (hc : C=0) :
    A=1 ∧ D=1 := by
  subst C
  have hsq : (A-1)^2 = 0 := by linear_combination A*ht-h
  have := eq_zero_of_pow_eq_zero hsq
  omega

theorem zbfr_cost (Q N m j E : ℝ) (hm : m ≠ 0) :
    Q*(Q*m/j + Q/m*E*m)*N = Q^2*N*(m/j + E) := by
  rw [mul_assoc (Q/m), mul_comm E m, ← mul_assoc (Q/m), div_mul_cancel₀ Q hm]
  ring

theorem zbfr_tail : (2*2.56-(11-0.0001) : ℚ) < -5.87 := by norm_num

end B33

#print axioms B33.zbfr_lattice
#print axioms B33.zbfr_transition
#print axioms B33.zbfr_inverse
#print axioms B33.zbfr_trace
#print axioms B33.zbfr_shear
#print axioms B33.zbfr_cost
#print axioms B33.zbfr_tail
