import ShortInterpolation

namespace B33
open Finset ArithmeticFunction
noncomputable section

def upperWeight (D : ℕ) (F : ℕ → ℝ) (t : ℕ) : ℝ :=
  ∑ r ∈ Icc 1 D, if t ∣ r then (moebius (r/t) : ℝ) * F r else 0

theorem upper_interpolate {q D : ℕ} (hq : 0 < q) (F : ℕ → ℝ) :
    (∑ t ∈ Icc 1 D, if q ∣ t then upperWeight D F t else 0) =
      if q ≤ D then F q else 0 := by
  calc
    _ = ∑ t ∈ Icc 1 D, ∑ r ∈ Icc 1 D,
          ((if q ∣ t ∧ t ∣ r then moebius (r/t) else 0 : ℤ) : ℝ) * F r := by
      refine sum_congr rfl fun t _ => ?_
      by_cases h : q ∣ t <;> simp [upperWeight,h,ite_mul]
    _ = _ := by
      rw [sum_comm]
      have he : ∀ r ∈ Icc 1 D, (∑ t ∈ Icc 1 D,
          ((if q ∣ t ∧ t ∣ r then moebius (r/t) else 0 : ℤ) : ℝ) * F r) =
            if r = q then F r else 0 := by
        intro r hr
        rw [← sum_mul, ← Int.cast_sum]
        have hswap : (∑ t ∈ Icc 1 D, if q ∣ t ∧ t ∣ r then moebius (r/t) else 0) =
            ∑ t ∈ Icc 1 D, if q ∣ t ∧ t ∣ r then moebius (t/q) else 0 := by
          by_cases h : q ∣ r
          · obtain ⟨k,rfl⟩ := h
            have hk : 0 < k := Nat.pos_of_dvd_of_pos (dvd_mul_left k q) (mem_Icc.mp hr).1
            rw [← sum_filter, ← sum_filter]
            apply sum_nbij' (fun t => q*(q*k/t)) (fun t => q*(q*k/t))
            all_goals
              intro t ht
              obtain ⟨ht0,⟨j,rfl⟩,hd⟩ := mem_filter.mp ht
              have hj : j ∣ k := Nat.dvd_of_mul_dvd_mul_left hq hd
              have hj0 := Nat.pos_of_dvd_of_pos hj hk
              have heq : q*k/(q*j) = k/j := Nat.mul_div_mul_left _ _ hq
              have hdiv : q*(k/j) ∣ q*k := Nat.mul_dvd_mul_left q (Nat.div_dvd_of_dvd hj)
              have hi : q*(k/j) ∈ Icc 1 D := mem_Icc.mpr
                ⟨Nat.mul_pos hq (Nat.div_pos (Nat.le_of_dvd hk hj) hj0),
                (Nat.le_of_dvd (Nat.mul_pos hq hk) hdiv).trans (mem_Icc.mp hr).2⟩
              simp only [heq, Nat.mul_div_mul_left _ _ hq, Nat.mul_div_cancel_left _ hq,
                Nat.div_div_self hj hk.ne']
            all_goals exact mem_filter.mpr ⟨hi,dvd_mul_right _ _,hdiv⟩
          · have he : ∀ t : ℕ, ¬(q ∣ t ∧ t ∣ r) := fun t ht => h (ht.1.trans ht.2)
            simp [he]
        rw [hswap,lower_kernel hq hr]
        by_cases h : r = q <;> simp [h]
      rw [sum_congr rfl he]
      simp [show 1 ≤ q from hq]

theorem lcm_cut {a D : ℕ} (ha : 0 < a) (T F : ℕ → ℝ) :
    (∑ v ∈ Icc 1 D, (if Nat.lcm a v ≤ D then F (Nat.lcm a v) else 0) *
      lowerWeight D T v) =
    ∑ t ∈ Icc 1 D, if a ∣ t then upperWeight D F t * T t else 0 := by
  calc
    _ = ∑ v ∈ Icc 1 D, ∑ t ∈ Icc 1 D,
        if a ∣ t then upperWeight D F t * (if v ∣ t then lowerWeight D T v else 0)
        else 0 := by
      refine sum_congr rfl fun v hv => ?_
      rw [← upper_interpolate (Nat.lcm_pos ha (mem_Icc.mp hv).1), sum_mul]
      refine sum_congr rfl fun t _ => ?_
      simp only [Nat.lcm_dvd_iff]
      by_cases h : a ∣ t <;> by_cases h' : v ∣ t <;> simp [h,h']
    _ = _ := by
      rw [sum_comm]
      refine sum_congr rfl fun t ht => ?_
      by_cases h : a ∣ t
      · simp only [h,ite_true,← mul_sum,short_interpolate ht T]
      · simp [h]

#print axioms upper_interpolate
#print axioms lcm_cut
end
end B33
