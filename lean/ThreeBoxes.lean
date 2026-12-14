import Mathlib

namespace B33

section Kernel
variable {G : Type*} [CommGroup G] [Fintype G]

/-- Vanishing of one local frequency frees the other two variables. -/
theorem box_free (a : G) (f g : G → ℂ) :
    (∑ x : G, ∑ y : G, f x * g (a / (x*y))) = (∑ x, f x)*(∑ y, g y) := by
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.mul_sum]
  congr 1
  refine Fintype.sum_equiv (Equiv.divLeft (a/x)) _ _ fun y => ?_
  rw [Equiv.divLeft_apply, div_mul_eq_div_div]

/-- Independent rescaling on the two units gives the product of three twists. -/
theorem box_units (a i j k : G) (e : G → ℂ) :
    (∑ x : G, ∑ y : G, e (i*x)*e (j*y)*e (k*(a/(x*y)))) =
      ∑ x : G, ∑ y : G, e x*e y*e (a*i*j*k/(x*y)) := by
  refine Fintype.sum_equiv (Equiv.mulLeft i) _ _ fun x => ?_
  refine Fintype.sum_equiv (Equiv.mulLeft j) _ _ fun y => ?_
  simp only [Equiv.coe_mulLeft]
  congr 2
  rw [← mul_div_assoc]
  rw [show i*x*(j*y) = (i*j)*(x*y) by ac_rfl,
    show a*i*j*k = k*a*(i*j) by ac_rfl]
  conv_rhs => rw [div_mul_eq_div_div, mul_div_cancel_right]

end Kernel

/-- Each Boolean says that a local frequency vanishes. -/
theorem box_local (p : ℂ) (a b c : Bool) :
    let i : ℂ := if a then 1 else 0
    let j : ℂ := if b then 1 else 0
    let k : ℂ := if c then 1 else 0
    let value : ℂ := if a && b && c then (p-1)^2
      else if (a && b) || (b && c) || (a && c) then 1-p else 1
    value = 1-p*(i*j+j*k+i*k)+p*(p+1)*i*j*k := by
  cases a <;> cases b <;> cases c <;> norm_num
  ring

theorem box_crt {R : Type*} [CommMonoid R] (u v a h₁ h₂ h₃ : R) :
    a*(u*v*h₁)*(u*v*h₂)*(u*v*h₃) = a*u^3*(h₁*h₂*h₃)*v^3 := by
  simp only [pow_succ, pow_zero, one_mul]
  ac_rfl

theorem box_factors {r l v x : ℝ} (hr : 0 < r) (hl : 0 < l)
    (hv : 0 < v) (hx : 0 < x) :
    let D := r*l*v
    D^3/(x*(l^2*v^3)) = r^3*l/x ∧ D*v/D^2 = 1/(r*l) := by
  dsimp
  constructor <;> field_simp

/-- All variables here are logarithms to the base of the box volume. -/
theorem box_dual {r l v y δ : ℝ} (hl : 0 ≤ l) (hv : 0 ≤ v)
    (hd : r+l+v ≤ 8/15-δ) (hp : 0 < δ)
    (hy : y ≤ 3*r+l-1+δ/2) :
    y ≤ 9*r/8-δ := by
  linarith

theorem box_short {r y n δ : ℝ} (hn : 0 ≤ n)
    (hy : y ≤ 9*r/8-δ) (hp : 0 < δ) (hs : n ≤ r/4-δ/2) :
    let w := max 0 (y-n-r)
    n+2*w ≤ r/4 ∧
    3*r/8+y/2+n/4+w/2 ≤ r-δ/2 ∧
    y+n/2-r/4+w ≤ r-δ/2 ∧
    n+3*r/4+w/2 ≤ r-δ/2 := by
  dsimp
  simp only [max_def]
  split_ifs <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem box_balanced {r y n δ : ℝ} (hr : 0 ≤ r) (hp : 0 < δ)
    (hy : y ≤ 9*r/8-δ) (hl : r/4-δ/2 ≤ n) (hs : 3*n ≤ y) :
    y-n/2 ≤ r-δ/2 ∧ (y+n)/2+r/4 ≤ r-δ/2 ∧ y-r/4 ≤ r-δ/2 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.box_free
#print axioms B33.box_units
#print axioms B33.box_local
#print axioms B33.box_crt
#print axioms B33.box_factors
#print axioms B33.box_dual
#print axioms B33.box_short
#print axioms B33.box_balanced
