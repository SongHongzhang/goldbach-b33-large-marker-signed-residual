import Mathlib

namespace B33

theorem bphdis_map {F : Type*} [Field F] (x y h j w z k r : F)
    (hx0 : x ≠ 0) (hy0 : y ≠ 0)
    (hh : h ≠ 0) (hj : j ≠ 0) (hw : w ≠ 0) (hz : z ≠ 0)
    (hk : k ≠ 0) (hr : r = h^2*w) (hr' : r = j^2*z) :
    (x/h-y/j)/k + (h*x⁻¹-j*y⁻¹)/r =
    (x+k/w*x⁻¹)/(h*k) - (y+k/z*y⁻¹)/(j*k) := by
  have hx : h/r = 1/(w*h) := by rw [hr]; field_simp
  have hy : j/r = 1/(z*j) := by rw [hr']; field_simp
  rw [sub_div, sub_div, mul_comm h x⁻¹, mul_comm j y⁻¹, mul_div_assoc, hx, mul_div_assoc y⁻¹, hy]
  simp only [div_eq_mul_inv, mul_inv_rev, one_mul]
  field_simp
  ring

theorem bphdis_same {F : Type*} [Field F] (x y z : F) (hx : x ≠ 0) (hy : y ≠ 0)
    (h : x-y+z*(x⁻¹-y⁻¹) = 0) : x = y ∨ z=x*y := by
  have eq : (x-y)*(x*y-z) = 0 := by
    field_simp at h
    linear_combination h
  rw [mul_eq_zero, sub_eq_zero, sub_eq_zero] at eq
  exact eq.imp_right Eq.symm

theorem bphdis_cut (k l u v r s : ℤ)
    (hr : IsCoprime r s)
    (hw : r ∣ k*l*u*s*(u*r-v*s)) :
    r ∣ k*l*u*v := by
  have h : r ∣ s^2*(k*l*u*v) := by
    obtain ⟨b,hb⟩ := hw
    refine ⟨k*l*u*s*u-b, ?_⟩
    linear_combination -hb
  exact (show IsCoprime r (s^2) from hr.pow_right).dvd_of_dvd_mul_left h

theorem bphdis_line (k l u v r s : ℤ) (hr : IsCoprime r s)
    (hw : k*u*r-l*v*s ∣ k*l*u*s*(u*r-v*s)) :
    k*u*r-l*v*s ∣ k*l*u*(l-k)*v*(k*u)^2 := by
  let m := k*u*r-l*v*s
  let c := k*l*u*(l-k)*v
  have ha : m ∣ c*s^2 := by
    obtain ⟨b,hb⟩ := hw
    refine ⟨k*b-k*l*u*s, ?_⟩
    dsimp [m,c]
    linear_combination k*hb
  obtain ⟨i,j,h⟩ := hr
  have ht : k*u = i*m+(i*l*v+j*k*u)*s := by
    dsimp [m]
    linear_combination -k*u*h
  let a := i*l*v+j*k*u
  change m ∣ c*(k*u)^2
  obtain ⟨b,hb⟩ := ha
  refine ⟨c*i*(k*u+a*s)+a^2*b, ?_⟩
  change k*u = i*m+a*s at ht
  linear_combination c*(k*u+a*s)*ht + a^2*hb

theorem bphdis_budget (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hu : x ≤ 8500001/100000)
    (hy : 1099999/100000 ≤ y) (hv : y ≤ 11)
    (hz : z ≤ 1120001/10000) (hw : 1119999/10000 ≤ z)
    (hs : s ≤ 5601/100) (hl : 533/10 ≤ s)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    p+18/10+4*l-d-30 < -8 ∧ p-k < -12 ∧
    3*k+4*l-x-d-30+18/10 < -1/10 ∧
    2*k-x < -4 ∧ 2*l+18/10 < k ∧
    8*l+18/10-d-30 < 10 ∧ 4*l-k < 7 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bphdis_map
#print axioms B33.bphdis_same
#print axioms B33.bphdis_cut
#print axioms B33.bphdis_line
#print axioms B33.bphdis_budget
