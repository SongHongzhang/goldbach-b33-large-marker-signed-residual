import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace B33

open Finset

theorem bquotcycle_term (v d x b e : ℝ) (hd : 0 ≤ d)
    (hv : v ≤ d*x) (h : x ≤ b*e) : v ≤ b*e*d :=
  hv.trans ((mul_le_mul_of_nonneg_left h hd).trans_eq (mul_comm _ _))

theorem bquotcycle_sample (x e b : ℝ) (he : 0 < e) (hb : 0 < b)
    (hx : x ≤ b*e) : x/e ≤ b ∧ x/b ≤ e := by
  exact ⟨(div_le_iff₀ he).mpr hx, (div_le_iff₀ hb).mpr (by linarith)⟩

theorem bquotcycle_cost {ι : Type*} (s : Finset ι) (d x y : ι → ℝ)
    (b e : ℝ) (hb : 0 < b) (he : 0 < e)
    (hd : ∀ i ∈ s, 0 ≤ d i) (hmax : ∀ i ∈ s, d i ≤ 1/b)
    (hx : ∀ i ∈ s, x i ≤ b*y i) (hy : ∀ i ∈ s, 0 ≤ y i)
    (hm : ∑ i ∈ s, d i*y i ≤ e) :
    (∑ i ∈ s, (d i)^2*x i)/e ≤ 1 := by
  rw [div_le_iff₀ he, one_mul]
  refine le_trans (sum_le_sum ?_) hm
  intro i hi
  have hd' := hd i hi
  have hy' := hy i hi
  have hh := (le_div_iff₀ hb).mp (hmax i hi)
  calc
    _ ≤ (d i)^2*(b*y i) := mul_le_mul_of_nonneg_left (hx i hi) (sq_nonneg _)
    _ = (d i*b)*(d i*y i) := by ring
    _ ≤ 1*(d i*y i) := mul_le_mul_of_nonneg_right hh (by positivity)
    _ = _ := one_mul _

theorem bquotcycle_rank (K e M : ℝ) (h : K*e=M) (t : ℝ)
    (ht : 1 ≤ t) (hM : 0 ≤ M) : K*e ≤ t*M := by
  rw [h]
  exact le_mul_of_one_le_left hM ht

theorem bquotcycle_budget (M T v w : ℝ) (k l a : ℕ)
    (hm : 0 ≤ M) (ht : 0 ≤ T) (hv : 0 ≤ v) (hw : 1 ≤ w) (h : v ≤ w) :
    v^k*M^l*(w*T)^a ≤ w^(l+k+a)*M^l*T^a := by
  calc
    _ ≤ w^k*M^l*(w*T)^a := by gcongr
    _ ≤ w^l*(w^k*M^l*(w*T)^a) := le_mul_of_one_le_left (by positivity) (one_le_pow₀ hw)
    _ = _ := by ring

theorem bquotcycle_power (m c d : ℕ) (h : c+d ≤ m) :
    m-(c+d)+c+d=m := by omega

end B33

#print axioms B33.bquotcycle_term
#print axioms B33.bquotcycle_sample
#print axioms B33.bquotcycle_cost
#print axioms B33.bquotcycle_rank
#print axioms B33.bquotcycle_budget
#print axioms B33.bquotcycle_power
