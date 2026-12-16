import Mathlib

namespace B33
open Finset

theorem ud_band {e d G S : ℝ} (hd : 0 ≤ d) (hg : 0 ≤ G)
    (h : (0.1381+d+e+(G+d)/3+0.000004 < S ∧ S < 0.14805-G-max d e) ∨
      (0.2006+max d e+(G+d)/3+0.000004 < S ∧ S < 0.21055-G-d-e)) :
    e < 0.004973 := by
  have := le_max_right d e
  rcases h with ⟨_,_⟩|⟨_,_⟩ <;> linarith

theorem ud_pair {x y : ℝ} (h : 0.1381 < x+y) (hx : x ≤ 0.0625) :
    0.0756 < y := by linarith

theorem ud_triple {x y z : ℝ} (h : 0.1381 < x+y) (k : 0.1381 < x+z)
    (hu : y+z < 0.14805) : 0.0625 < x := by linarith

theorem ud_switch {q q' W W' D U a : ℝ} (h : q+W = D) (h' : q'+W' = D)
    (h₁ : U-a ≤ W) (h₂ : W ≤ U) (h₃ : U-a ≤ W') (h₄ : W' ≤ U) :
    |q-q'| ≤ a := by rw [abs_le]; constructor <;> linarith

theorem ud_lipschitz {x y a b : ℝ} (h : |x-y| ≤ a) (ha : 0 ≤ a) :
    |min (0.552975-x) (64/71*(b-x)) -
     min (0.552975-y) (64/71*(b-y))| ≤ a := by
  rcases abs_le.mp h with ⟨h₁,h₂⟩
  rw [abs_le]
  simp only [min_def]
  split_ifs <;> constructor <;> linarith

theorem ud_coeff {ι : Type*} (I : Finset ι) (f : ι → ℂ) (u v : ℂ) :
    (∑ i ∈ I, u * f i * v) = u * (∑ i ∈ I, f i) * v := by
  rw [mul_sum, sum_mul]

theorem ud_perturb {a b : ℂ} {c : ℝ} (h : 2*c ≤ ‖a‖) (k : ‖a-b‖ ≤ c) :
    c ≤ ‖b‖ := by linarith [norm_sub_norm_le a b]

theorem ud_scale {x a M : ℝ} (ha : 0 < a) (h : a^10*M ≤ x) :
    a*M ≤ (1/a^9)*x := by
  field_simp
  linarith

end B33
#print axioms B33.ud_band
#print axioms B33.ud_pair
#print axioms B33.ud_triple
#print axioms B33.ud_switch
#print axioms B33.ud_lipschitz
#print axioms B33.ud_coeff
#print axioms B33.ud_perturb
#print axioms B33.ud_scale
