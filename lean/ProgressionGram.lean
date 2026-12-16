import Mathlib

namespace B33

theorem bpgmz_center {ι : Type} (s : Finset ι) (f : ι → ℝ) (a b μ : ℝ)
    (h : ∑ i ∈ s, f i = (s.card : ℝ)*a)
    (g : ι → ℝ) (hg : ∑ i ∈ s, g i = (s.card : ℝ)*μ)
    (hb : b = a-μ) :
    ∑ i ∈ s, (f i-b-g i) = 0 := by
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, h, hg, Finset.sum_const, nsmul_eq_mul]
  rw [hb]
  ring

theorem bpgmz_expand (x a b μ : ℝ) :
    x = μ+(a-μ)+(b-μ)+(x-a-b+μ) := by ring

theorem bpgmz_single (k : ℕ) (hk : 2 ≤ k) :
    (11:ℝ) ≤ 5.5 * min (k:ℝ) 4 := by
  have h : (2:ℝ) ≤ k := by exact_mod_cast hk
  have : (2:ℝ) ≤ min (k:ℝ) 4 := le_min h (by norm_num)
  linarith

theorem bpgmz_graph (w : ℝ) (h : 2*w ≤ 8) :
    11*(w-8)-22 ≤ -66 := by linarith

theorem bpgmz_period :
    (8*11 : ℝ) = 88 ∧ (176-85 : ℝ) = 91 ∧
    (88+80*(88-91) : ℝ) ≤ -150 := by norm_num

theorem bpgmz_tail (δ : ℝ) (hd : δ < 0.5) :
    -88+8*(5+δ) < -46+4*δ ∧
    -66+4*(5+δ) = -46+4*δ ∧
    176-46+4*δ = 130+4*δ := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bpgmz_center
#print axioms B33.bpgmz_expand
#print axioms B33.bpgmz_single
#print axioms B33.bpgmz_graph
#print axioms B33.bpgmz_period
#print axioms B33.bpgmz_tail
