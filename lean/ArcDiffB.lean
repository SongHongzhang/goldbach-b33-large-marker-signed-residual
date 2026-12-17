import Mathlib

namespace B33

theorem btshift_square {F : Type*} [Field F] (h j w v x y : F)
    (ha : h^2*w = j^2*v) (hb : j*x = h*y) (hn : h ≠ 0) :
    w*x^2 = v*y^2 := by
  apply mul_left_cancel₀ (pow_ne_zero 2 hn)
  calc
    h^2*(w*x^2) = h^2*w*x^2 := by ring
    _ = v*(j*x)^2 := by rw [ha]; ring
    _ = h^2*(v*y^2) := by rw [hb]; ring

theorem btshift_det (x y u v a b c d : ℚ)
    (hx : x*a-u*b=c) (hy : y*a-v*b=d) :
    (x*v-y*u)*a=c*v-d*u ∧ (x*v-y*u)*b=c*y-d*x := by
  rw [← hx, ← hy]
  constructor <;> ring

theorem btshift_div (k l a b s : ℤ) (h : a*k*l=b*(k+s*l)) :
    (a*l-b)*(a*k-s*b)=s*b^2 := by
  linear_combination a*h

theorem btshift_factor (k l d e m q : ℤ)
    (h : d*k*l + e*(l-k) = m*q) :
    (d*k+e)*(d*l-e)=d*m*q-e^2 := by
  linear_combination d*h

theorem btshift_mass {ι : Type*} [Fintype ι] (f : ι → ℝ) (e : Equiv.Perm ι) :
    ∑ i, f i * f (e i) ≤ ∑ i, (f i)^2 := by
  have h : ∑ i, f i * f (e i) ≤ ∑ i, ((f i)^2 + (f (e i))^2)/2 :=
    Finset.sum_le_sum fun i _ => by nlinarith [sq_nonneg (f i - f (e i))]
  rw [← Finset.sum_div,Finset.sum_add_distrib,Equiv.sum_comp e (fun i => (f i)^2)] at h
  linarith

theorem btshift_budget :
    (2*40-85 : ℝ) = -5 ∧ (180-5+47/10+1/4 : ℝ) = 180-1/20 ∧
    (2*40-8*11 : ℝ) < -5 ∧ (-4*11 : ℝ) < -5 := by norm_num

end B33

#print axioms B33.btshift_square
#print axioms B33.btshift_det
#print axioms B33.btshift_div
#print axioms B33.btshift_factor
#print axioms B33.btshift_mass
#print axioms B33.btshift_budget
