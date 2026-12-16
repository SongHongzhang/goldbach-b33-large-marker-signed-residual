import Mathlib

namespace B33

theorem gc_project (a b q : ℂ) (hq : q ≠ 1) :
    q/(q-1)*((q-1)/2*(a+b)+1)= q*(a+b)/2+q/(q-1) := by
  have h : q-1 ≠ 0 := sub_ne_zero.mpr hq
  field_simp

theorem gc_inverse (u a b c n m : ℂ) (h : u*a*b*c = n*m) (hu : u ≠ 0) :
    a*b*c = n*m/u := by
  apply (eq_div_iff hu).2
  linear_combination h

theorem gc_local (q x y a b : ℂ) (hq : q ≠ 1) (h : q*x*y = 1) :
    q/(q-1)*(1-a*x+b*x^2-x^3)-1 +
    q*x^3/(q-1)*(1-b*y+a*y^2-y^3) -
    q*x^3*(b*y-a*y^2+y^3) = x*y-a*x := by
  have h1 : q-1 ≠ 0 := sub_ne_zero.mpr hq
  have h2 : q ≠ 0 := by intro e; simp [e] at h
  have h3 : x ≠ 0 := by intro e; simp [e] at h
  have hy : y = 1/(q*x) := (eq_div_iff (mul_ne_zero h2 h3)).2 (by linear_combination h)
  rw [hy]
  field_simp
  ring

theorem gc_hecke (x y a d e : ℂ) :
    (x*y-a*x)*d = -x*(a*d-e) + x*(y*d-e) := by ring

theorem gc_shift (m q : ℕ) (h : 0 < m) (hq : 0 < q) :
    q ∣ q*m ∧ 0 < q*m := ⟨dvd_mul_right q m, Nat.mul_pos hq h⟩

end B33

#print axioms B33.gc_project
#print axioms B33.gc_inverse
#print axioms B33.gc_local
#print axioms B33.gc_hecke
#print axioms B33.gc_shift
