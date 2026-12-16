import Mathlib

namespace B33

theorem fw_layer {R : Type*} [CommRing R] (p u r t : R)
    (hu : u*r=1) (hp : p*t=1) :
    p+u*(-p*r)=0 ∧ u+p*(-u*t)=0 ∧ (-p*r)*(-u*t)=1 := by
  refine ⟨?_,?_,?_⟩
  · linear_combination -p*hu
  · linear_combination -u*hp
  · linear_combination p*t*hu + hp

theorem fw_unique {R : Type*} [CommRing R] (p u r y : R)
    (hu : u*r=1) (hy : p+u*y=0) : y = -p*r := by
  linear_combination r*hy-y*hu

theorem fw_lift (u p f y t : ℤ) (ht : f*t=p+u*y) :
    u ∣ f*t-p := ⟨y,by linarith⟩

theorem fw_inverse {R : Type*} [CommRing R] (f r p t a : R)
    (hf : f*r=1) (ht : f*t=p) : a*t=a*p*r := by
  linear_combination a*r*ht - a*t*hf

theorem fw_change {R : Type*} [CommRing R] (a x r t : R)
    (ha : a*r=1) : a*x+(a*t)*(r*x) = a*x+t*x := by
  linear_combination t*x*ha

theorem fw_merge {u p f q d N T z : ℝ} (h : z^2=u*p)
    (hd : f=N*d) (hu : 0 < u) (hp : 0 < p) (hn : 0 < N)
    (hq : 0 < q) (hx : 0 < d) :
    T/(q*z) = N/q*(d*T)*(f*z)/((f*u)*(f*p)) := by
  have hz : z ≠ 0 := by intro ht; rw [ht, zero_pow (by decide : (2:ℕ) ≠ 0)] at h; exact (mul_pos hu hp).ne h
  rw [hd]
  field_simp
  rw [h, mul_assoc]

theorem fw_kernel {u p N d T : ℝ} (hu : 0 < u) (hp : 0 < p) (hn : 0 < N)
    (hd : 0 < d) :
    d*T/(u*p) = (N*d)^3*T/(N*((N*d)*u)*((N*d)*p)) := by field_simp

theorem fw_cost : (74 : ℚ)-3*11=41 ∧ 41-5.05=(35.95:ℚ) ∧
    (74:ℚ)-3*11-58= -17 := by norm_num

#print axioms fw_layer
#print axioms fw_unique
#print axioms fw_lift
#print axioms fw_inverse
#print axioms fw_change
#print axioms fw_merge
#print axioms fw_kernel
#print axioms fw_cost
end B33
