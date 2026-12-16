import Mathlib

namespace B33
open Finset

open scoped ComplexConjugate

variable {ι κ : Type*}

theorem cm_phase (e : ℤ → ℂ) (he : ∀ x y, e (x+y) = e x * e y)
    (n m h : ℤ) : e h * e (-(n-m)) = e (-(n-m-h)) := by
  rw [← he]
  congr 1
  omega

theorem cm_expand (I : Finset ι) (J : Finset κ) (V : ι → κ → ℂ) (a : ι → ℂ) :
    ∑ v ∈ J, (∑ i ∈ I, a i * V i v) * conj (∑ i ∈ I, a i * V i v) =
    ∑ i ∈ I, ∑ j ∈ I, a i * conj (a j) * (∑ v ∈ J, V i v * conj (V j v)) := by
  simp only [map_sum, map_mul]
  simp only [sum_mul]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun j _ => sum_congr rfl fun v _ => by ring

theorem cm_energy (J : Finset κ) (w : κ → ℂ) :
    ‖∑ v ∈ J, w v * conj (w v)‖ = ∑ v ∈ J, ‖w v‖^2 := by
  have e (v : κ) : w v * conj (w v) = ((‖w v‖^2 : ℝ) : ℂ) := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  simp_rw [e]
  rw [← Complex.ofReal_sum, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (sum_nonneg fun i _ => sq_nonneg _)]

theorem cm_gram [DecidableEq ι] (I : Finset ι) (J : Finset κ)
    (V : ι → κ → ℂ) (a : ι → ℂ) {D E : ℝ} (hE : 0 ≤ E)
    (hd : ∀ i ∈ I, ∑ v ∈ J, ‖V i v‖^2 ≤ D)
    (he : ∀ i ∈ I, ∀ j ∈ I, i ≠ j →
      ‖∑ v ∈ J, V i v * conj (V j v)‖ ≤ E) :
    ∑ v ∈ J, ‖∑ i ∈ I, a i * V i v‖^2 ≤
      D * (∑ i ∈ I, ‖a i‖^2) + E * (∑ i ∈ I, ‖a i‖)^2 := by
  rw [← cm_energy J (fun v => ∑ i ∈ I, a i * V i v), cm_expand]
  refine (norm_sum_le _ _).trans ?_
  rw [sq, mul_sum, sum_mul, mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i hi => (norm_sum_le _ _).trans ?_
  have hx : (∑ j ∈ I, if i = j then D * ‖a j‖^2 else 0) = D * ‖a i‖^2 := by simp [hi]
  rw [mul_sum, mul_sum, ← hx,
    ← sum_add_distrib]
  refine sum_le_sum fun j hj => ?_
  rw [norm_mul, norm_mul, Complex.norm_conj]
  by_cases h : i = j
  · subst j
    rw [ite_eq_left rfl, cm_energy]
    have hle := mul_le_mul_of_nonneg_left (hd i hi) (sq_nonneg ‖a i‖)
    nlinarith [show 0 ≤ E * (‖a i‖ * ‖a i‖) by positivity]
  rw [ite_eq_right h, zero_add, mul_comm E]
  exact mul_le_mul_of_nonneg_left (he i hi j hj h) (by positivity)

theorem cm_shift {h k v : ℤ} (h' : h ≠ k) :
    h-k ≠ 0 ∧ v-k = (v-h)+(h-k) := by omega

theorem cm_cutoff {M N D E t : ℝ} (hm : 0 ≤ M) (ht : 0 < t)
    (he : E ≤ t/2) (h : M*t ≤ D + M*E) (hn : D ≤ N) :
    M ≤ 2*N/t := by
  rw [le_div_iff₀ ht]
  nlinarith

theorem cm_unique {v h k : ℤ} (hv : v-h = 0) (hw : v-k = 0) : h = k := by omega

end B33
#print axioms B33.cm_phase
#print axioms B33.cm_expand
#print axioms B33.cm_energy
#print axioms B33.cm_gram
#print axioms B33.cm_shift
#print axioms B33.cm_cutoff
#print axioms B33.cm_unique
