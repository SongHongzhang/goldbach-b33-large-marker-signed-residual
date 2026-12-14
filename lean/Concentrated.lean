import RamSquare

namespace B33
open Finset ArithmeticFunction
noncomputable section

theorem ram_mass_bound (m v : ℕ) :
    |ram m v| ≤ ∑ d ∈ v.divisors, mass m d := by
  unfold ram
  rw [← Nat.sum_divisorsAntidiagonal' (fun _ j => mass m j)]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum fun z _ => ?_)
  rw [abs_mul, abs_of_nonneg (show 0 ≤ mass m z.2 by unfold mass; split <;> positivity)]
  exact mul_le_of_le_one_left (by unfold mass; split <;> positivity)
    (by exact_mod_cast (abs_moebius_le_one (n := z.1)))

theorem harmonic_multiples (U d : ℕ) (hd : 0 < d) :
    (∑ v ∈ Icc 1 U, if d ∣ v then (d : ℝ)/v else 0) ≤
      ∑ k ∈ Icc 1 U, (1 : ℝ)/k := by
  have he : (Icc 1 U).filter (fun v => d ∣ v) =
      (Icc 1 (U/d)).image (fun k => d*k) := by
    ext v
    simp only [mem_filter,mem_Icc,mem_image]
    constructor
    · rintro ⟨⟨hv,hu⟩,k,rfl⟩
      exact ⟨k,⟨Nat.pos_of_dvd_of_pos (dvd_mul_left k d) hv,
        (Nat.le_div_iff_mul_le hd).mpr (by rwa [mul_comm])⟩,rfl⟩
    · rintro ⟨k,⟨hk,hu⟩,rfl⟩
      exact ⟨⟨Nat.mul_pos hd hk,by rw [mul_comm]; exact (Nat.le_div_iff_mul_le hd).mp hu⟩,
        dvd_mul_right d k⟩
  rw [← sum_filter,he,sum_image (fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_left hd h)]
  have h : (d : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  calc
    _ = ∑ k ∈ Icc 1 (U/d), (1 : ℝ)/k := by
      refine sum_congr rfl fun k _ => ?_
      rw [Nat.cast_mul,← div_div,div_self h]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg
      (Icc_subset_Icc le_rfl (Nat.div_le_self U d)) (fun _ _ _ => by positivity)

theorem ram_harmonic (m U : ℕ) (hm : 0 < m) :
    (∑ v ∈ Icc 1 U, |ram m v| / v) ≤
      (m.divisors.card : ℝ) * ∑ k ∈ Icc 1 U, (1 : ℝ) / k := by
  calc
    _ ≤ ∑ v ∈ Icc 1 U, ∑ d ∈ m.divisors, if d ∣ v then (d : ℝ)/v else 0 := by
      refine sum_le_sum fun v hv => ?_
      have hv' : 0 < v := (mem_Icc.mp hv).1
      apply (div_le_div_of_nonneg_right (ram_mass_bound m v) (Nat.cast_nonneg v)).trans
      have he : (v.divisors.filter fun d => d ∣ m) =
          (m.divisors.filter fun d => d ∣ v) := by
        ext d
        simp [Nat.mem_divisors, hm.ne', hv'.ne', and_comm]
      simp only [mass, ← sum_filter, he, sum_div]
      exact le_rfl
    _ ≤ _ := by
      rw [sum_comm]
      simpa using sum_le_sum (s := m.divisors) (fun d hd =>
        harmonic_multiples U d (Nat.pos_of_mem_divisors hd))

theorem weighted_low_part (m U : ℕ) (hm : 0 < m) (f : ℕ → ℝ)
    {B : ℝ} (hB : 0 ≤ B) (hf : ∀ v ∈ Icc 1 U, |f v| ≤ B/v) :
    |∑ v ∈ Icc 1 U, f v * ram m v| ≤
      B * ((m.divisors.card : ℝ) * ∑ k ∈ Icc 1 U, (1 : ℝ) / k) := by
  refine (abs_sum_le_sum_abs ..).trans (le_trans ?_ (mul_le_mul_of_nonneg_left
    (ram_harmonic m U hm) hB))
  rw [mul_sum]
  refine sum_le_sum fun v hv => ?_
  rw [abs_mul, mul_div_assoc', ← div_mul_eq_mul_div]
  exact mul_le_mul_of_nonneg_right (hf v hv) (abs_nonneg _)

end
end B33

#print axioms B33.ram_mass_bound
#print axioms B33.harmonic_multiples
#print axioms B33.ram_harmonic
#print axioms B33.weighted_low_part
