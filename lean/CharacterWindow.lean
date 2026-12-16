import Mathlib

namespace B33

theorem cw_ratio {R : Type*} [CommRing R] (v a b c d : R)
    (hv : a*b=1) (hc : c*d=1) (he : v = -(a*d)) :
    -v*c*b=1 := by
  rw [he,neg_neg]
  linear_combination c*d*hv+hc

theorem cw_mellin {v w p u : ℝ} (hv : 0 < v) (hw : 0 < w)
    (hp : 0 < p) (hu : 0 < u) :
    Real.log (p*v/(u*w))=Real.log (v/w)-Real.log u+Real.log p := by
  rw [Real.log_div (by positivity) (by positivity),Real.log_mul hp.ne' hv.ne',
    Real.log_mul hu.ne' hw.ne',Real.log_div hv.ne' hw.ne']
  ring

theorem cw_partition {R : Type*} [CommRing R] (s t : R)
    : (1+s)*(1-t)+(1-s)*(1+t)=2*(1-s*t) := by ring

theorem cw_ramanujan {R : Type*} [CommRing R] {s r : R} (h : 1+s=r) :
    s=r-1 := by linear_combination h

theorem cw_local {m v : ℝ} (hm : 0 < m) (hv : 0 < v) :
    m*v/(m*v)^2=1/m*(1/v) := by field_simp

theorem cw_merge {q h j x : ℝ}
    (hh : j*h=q) : j*(q*h/x)=q^2/x := by
  rw [← mul_div_assoc, show j*(q*h)=q*(j*h) by ring,hh,pow_two]

theorem cw_budget {q j w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hwb : w ≤ 0.0001) :
    let m := w+3*j+41.7
    2*q-175.93+0.15 < q-j-m-5.06 ∧
    175.98-m > 101.27 ∧ 175.98 < (176 : ℝ) := by
  simp only [abs_le] at *
  exact ⟨by linarith,by linarith,by linarith⟩

#print axioms cw_ratio
#print axioms cw_mellin
#print axioms cw_partition
#print axioms cw_ramanujan
#print axioms cw_local
#print axioms cw_merge
#print axioms cw_budget
end B33
