import Mathlib

namespace B33

open ArithmeticFunction

theorem sp_one (m : ℕ) : moebius m = liouville m * |moebius m| := by
  by_cases h : Squarefree m
  · rw [abs_moebius_eq_one_of_squarefree h, mul_one, moebius_apply_of_squarefree h,
      liouville_apply h.ne_zero]
  · rw [moebius_eq_zero_of_not_squarefree h, abs_zero, mul_zero]

theorem sp_prod {ι : Type*} (s : Finset ι) (e : ι → ℕ) :
    (∏ i ∈ s, moebius (e i)) =
      liouville (∏ i ∈ s, e i) * ∏ i ∈ s, |moebius (e i)| := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [liouville_apply_one]
  | @insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha, Finset.prod_insert ha,
      ih, liouville_apply_mul]
    nth_rw 1 [sp_one (e a)]
    ring

theorem sp_fixed {ι : Type*} (s : Finset ι) (M : ℕ)
    (e : ι → ℕ) (w : ι → ℝ) (h : ∀ i ∈ s, e i = M) :
    (∑ i ∈ s, (liouville (e i) : ℝ) * w i) =
    (liouville M : ℝ) * ∑ i ∈ s, w i := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => by rw [h i hi]

theorem sp_mean {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (w : ι → ℝ) (l : ι → κ → ℝ) (L M : ℝ)
    (hl : ∀ i ∈ s, ∑ j ∈ t, l i j = L)
    (hm : ∀ j ∈ t, ∑ i ∈ s, w i * l i j = M) :
    (t.card : ℝ) * M = L * ∑ i ∈ s, w i := by
  calc
    _ = ∑ _j ∈ t, M := by simp
    _ = ∑ j ∈ t, ∑ i ∈ s, w i * l i j := Finset.sum_congr rfl fun j hj => (hm j hj).symm
    _ = _ := by
      rw [Finset.sum_comm, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i hi => ?_
      rw [← Finset.mul_sum, hl i hi, mul_comm]

theorem sp_degree (g x y z : ℝ) :
    ((-z)^2/2 - (-z)*(2*(-g)*(-y)+(-x)^2) + 3*(-z)*(-g)^2*(-x)
      - (-z)*(-g)^4 + (-x)^4/4 =
      z^2/2+z*(2*g*y+x^2)+3*z*g^2*x+z*g^4+x^4/4) ∧
    ((-z)*(-x+(-y)-(-g)^2-2*(-g)*(-x)+(-g)^3) =
      z*(x+y+g^2+2*g*x+g^3)) := by constructor <;> ring

theorem sp_two {x y : ℝ} (hx : 0.05255 < x) (hy : 0.05255 < y)
    (ux : x ≤ 0.0625) (uy : y ≤ 0.0625) :
    0.08555 < x+y ∧ x+y < 0.1381 := by constructor <;> linarith

theorem sp_swap {u v : ℝ} (h : (u = 0.0624 ∧ v = 0.0623) ∨
    (u = 0.0623 ∧ v = 0.0624)) :
    0.507 < 0.3036+u+0.1425 ∧ 0.577+(0.3036+u+0.1425) ≤ 1.0855 ∧
    0.06255 ≤ 0.577-(0.3036+u+0.1425) ∧
    0.577+0.0624+(0.3036+u+0.1425)+v = 1.2102 ∧
    0.05255+4*(0.2105-0.2102)/3 < v ∧
    0.1425+max u (max v 0.0624) < 0.21025 ∧
    0.265625 < 0.1425+u+v := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num [max_def]

end B33

#print axioms B33.sp_one
#print axioms B33.sp_prod
#print axioms B33.sp_fixed
#print axioms B33.sp_mean
#print axioms B33.sp_degree
#print axioms B33.sp_two
#print axioms B33.sp_swap
