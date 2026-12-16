import Mathlib

namespace B33

theorem blqrz_clear {F : Type*} [Field F] (a b c d : F)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0) :
    1/a+1/b=1/c+1/d ↔ (a+b)*c*d-(c+d)*a*b=0 := by
  rw [sub_eq_zero]
  field_simp
  constructor <;> intro e <;> linear_combination e

theorem blqrz_pole {F : Type*} [Field F] (b c d : F)
    (e : (0+b)*c*d-(c+d)*0*b=0) : b=0 ∨ c=0 ∨ d=0 := by
  simpa [mul_eq_zero, or_assoc] using e

theorem blqrz_pair {F : Type*} [Field F] (a b c d : F)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (h : 1/a+1/b = 1/c+1/d) (e : c+d=0) : a+b=0 := by
  have he := (blqrz_clear a b c d ha hb hc hd).mp h
  rw [e, zero_mul, zero_mul, sub_zero] at he
  exact (mul_eq_zero.mp ((mul_eq_zero.mp he).resolve_right hd)).resolve_right hc

theorem blqrz_unique {F : Type*} [Field F] (a b c d e : F)
    (h : 1/a+1/b=1/c+1/d) (k : 1/a+1/b=1/c+1/e) : d=e := by
  simpa using add_left_cancel (h.symm.trans k)

theorem blqrz_small (n t : ℝ) (ht : 0 ≤ t) :
    min (n^3) (t^3) ≤ t*n^2 := by
  rcases le_total n t with h|h
  · exact min_le_of_left_le (by nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg n)])
  · exact min_le_of_right_le (by nlinarith [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ht h 2) ht])

theorem blqrz_exponents (s : ℚ) (hs : 55.99 ≤ s) (ht : s ≤ 56) :
    let w : ℚ := 8.53
    let m := 129-2*s
    let p := 4*s-149
    107-s-42.49 < w ∧ 2*(42.49 : ℚ) < 85 ∧
    8*w-44 < 25.8 ∧ 5*w-22 < 25.8 ∧ 3*w < 25.8 ∧
    p+25.8/3 ≤ 83.6 ∧
    (p+1+44+2*m+25.8/3)/2 < 83.6 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.blqrz_clear
#print axioms B33.blqrz_pole
#print axioms B33.blqrz_pair
#print axioms B33.blqrz_unique
#print axioms B33.blqrz_small
#print axioms B33.blqrz_exponents
