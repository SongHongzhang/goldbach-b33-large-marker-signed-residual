import Mathlib
namespace B33

theorem upper_witness {m x b d : ℕ} (h : b*d ∣ m) (hx : x.Prime)
    (hm : x ∣ m) (hb : ¬ x ∣ b) (hd : ¬ x ∣ d) :
    x*(b*d) ∣ m ∧ ¬ x ∣ b*d := by
  have hn : ¬ x ∣ b*d := fun e => (hx.dvd_mul.mp e).elim hb hd
  exact ⟨(hx.coprime_iff_not_dvd.mpr hn).mul_dvd_of_dvd_of_dvd hm h, hn⟩

theorem lower_witness {x b d : ℕ} (hx : x.Prime) (hb : x ∣ b)
    (hd : d ∣ b) (hxd : ¬ x ∣ d) : ∃ j : ℕ, b = x*d*j :=
  (hx.coprime_iff_not_dvd.mpr hxd).mul_dvd_of_dvd_of_dvd hb hd

theorem edge_reindex (s : Finset ℕ) (W : ℕ → ℕ → ℝ) (h : ℕ → ℝ) :
    (∑ b ∈ s, ∑ v ∈ s, if b ∣ v then h v * W b v else 0) =
      ∑ v ∈ s, h v * (∑ b ∈ s, if b ∣ v then W b v else 0) := by
  rw [Finset.sum_comm]
  simp [Finset.mul_sum]

theorem triple_divisor (e : ℕ) : (e+2)*(e+3) ≤ 6*(e+1)^2 := by
  calc
    _ ≤ (2*(e+1))*(3*(e+1)) := by gcongr <;> omega
    _ = _ := by ring

theorem tilted_cost {p t : ℝ} (hp : 0 < p) :
    (1-1/p)*(1-2/p) + 3*t/p + t*(1/p-1/p^2) =
      1-(3-4*t)/p + (2-t)/p^2 := by
  field_simp
  ring

theorem tilted_log : Real.log (4 / 0.0034) < 7.2 := by
  apply (Real.log_lt_iff_lt_exp (by norm_num : (0 : ℝ) < 4 / 0.0034)).mpr
  calc
    _ < (2.7 : ℝ)^7 * (1+0.2) := by norm_num
    _ ≤ (Real.exp 1)^7 * Real.exp 0.2 := by
      gcongr
      · linarith [Real.exp_one_gt_d9]
      · linarith [Real.add_one_le_exp 0.2]
    _ = Real.exp 7.2 := by rw [← Real.exp_nat_mul, ← Real.exp_add]; norm_num

theorem tilted_budget :
    (0.015:ℝ)+0.0034*(1+7.2) < 0.043 ∧
    (0.015:ℝ)+2*0.0034*(1+8) < 1 := by norm_num

#print axioms upper_witness
#print axioms lower_witness
#print axioms edge_reindex
#print axioms triple_divisor
#print axioms tilted_cost
#print axioms tilted_log
#print axioms tilted_budget
end B33
