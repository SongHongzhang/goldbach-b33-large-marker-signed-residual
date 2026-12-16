import Mathlib

namespace B33

theorem lg_fraction {R : Type*} [CommRing R] (u c v y : R) (e : R)
    (h : u*c-y*v=e) : u*c=y*v+e := by linear_combination h

theorem lg_small {u v c y : ℤ} (h : |u*c-y*v| < 1) :
    u*c=y*v := by
  rw [abs_lt] at h
  omega

theorem lg_shift {F : Type*} [Field F] (u c v y e : F)
    (h : u*c-y*v=e) (hu : u ≠ 0) (hv : v ≠ 0) :
    c/v=y/u+e/(u*v) := by
  field_simp
  linear_combination h

theorem lg_unit {R : Type*} [CommRing R] {e c u i b : R}
    (h : u*c=e) (hi : e*i=1) : b*(u*i)*c=b := by
  calc
    _ = b*((u*c)*i) := by ring
    _ = b := by rw [h,hi,mul_one]

theorem lg_lift {R : Type*} [CommRing R] (p s y b f k : R)
    (h : p+s*y=f*b) : p+s*(y+k*f)=f*(b+k*s) := by
  linear_combination h

theorem lg_phase {F : Type*} [Field F] (b k s d r : F)
    (hs : s ≠ 0) (hd : d ≠ 0) (hr : r ≠ 0) :
    (r/d*(b+k*s))/(r*s)=b/(d*s)+k/d := by field_simp

theorem lg_orth {q l e r : ℝ} (hq : q ≤ r) (hl : 1 ≤ l)
    (he : 0 ≤ e) (hr : 0 ≤ r) :
    (r/l+q)*(e/l) ≤ 2*r*e/l := by
  have h : r/l ≤ r := (div_le_self hr hl)
  rw [← mul_div_assoc]
  exact div_le_div_of_nonneg_right (by nlinarith) (by linarith)

theorem lg_total {q h m r s x t : ℝ} (hx : x ≠ 0) (hm : m ≠ 0)
    (hr : r ≠ 0) (hs : s ≠ 0) (ht : t ≠ 0) :
    h^2*(r/s)*(q*r/x)/(m*t*r^2)=(q*h/x)*(h/m)/(s*t) := by
  field_simp

theorem lg_budget {q j w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hw : 0 ≤ w) :
    2*q+0.6 < 175.93 ∧
    q-j-(w+3*j+41.7)+2*(176-175.93)+0.6 < 0.05 := by
  simp only [abs_le] at *
  exact ⟨by linarith,by linarith⟩

#print axioms lg_fraction
#print axioms lg_small
#print axioms lg_shift
#print axioms lg_unit
#print axioms lg_lift
#print axioms lg_phase
#print axioms lg_orth
#print axioms lg_total
#print axioms lg_budget
end B33
