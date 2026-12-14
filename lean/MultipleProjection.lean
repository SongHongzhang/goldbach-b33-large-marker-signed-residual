import Mathlib

namespace B33
open Finset ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

/-- Inverting over multiples instead of divisors. -/
theorem upper_kernel {q r D : ℕ} (hq : 0 < q) (hr : r ∈ Icc 1 D) :
    ∑ e ∈ Icc 1 D, (if q ∣ e ∧ e ∣ r then moebius (r/e) else 0) =
      if r = q then (1 : ℤ) else 0 := by
  obtain ⟨hr₁,hr₂⟩ := mem_Icc.mp hr
  by_cases h : q ∣ r
  · obtain ⟨k,rfl⟩ := h
    have hk : 0 < k := Nat.pos_of_dvd_of_pos (dvd_mul_left k q) hr₁
    have he : (Icc 1 D).filter (fun e => q ∣ e ∧ e ∣ q*k) =
        k.divisors.image (fun j => q*j) := by
      ext e
      rw [mem_filter,mem_image]
      constructor
      · rintro ⟨_,⟨j,rfl⟩,hd⟩
        exact ⟨j,Nat.mem_divisors.mpr ⟨Nat.dvd_of_mul_dvd_mul_left hq hd,hk.ne'⟩,rfl⟩
      · rintro ⟨j,hj,rfl⟩
        have hd := (Nat.mem_divisors.mp hj).1
        exact ⟨mem_Icc.mpr ⟨Nat.mul_pos hq (Nat.pos_of_dvd_of_pos hd hk),
          (Nat.mul_le_mul_left q (Nat.le_of_dvd hk hd)).trans hr₂⟩,
          dvd_mul_right q j,mul_dvd_mul_left q hd⟩
    rw [← sum_filter, he, sum_image (fun _ _ _ _ h' => Nat.eq_of_mul_eq_mul_left hq h')]
    simp only [Nat.mul_div_mul_left _ _ hq]
    rw [← Nat.sum_divisorsAntidiagonal (fun _ j => moebius j),
        Nat.sum_divisorsAntidiagonal' (fun _ j => moebius j),
        ← coe_mul_zeta_apply, moebius_mul_coe_zeta, ArithmeticFunction.one_apply]
    simp [hq.ne']
  · have hne : r ≠ q := fun e => h (e ▸ dvd_refl _)
    rw [ite_eq_right hne]
    exact sum_eq_zero fun _ _ => ite_eq_right fun he => h (he.1.trans he.2)

def upperInverse (D : ℕ) (s : ℕ → ℝ) (e : ℕ) : ℝ :=
  ∑ r ∈ Icc 1 D, if e ∣ r then (moebius (r/e) : ℝ) * s r else 0

theorem upper_projection {q D : ℕ} (hq : 0 < q) (s : ℕ → ℝ) :
    (∑ e ∈ Icc 1 D, if q ∣ e then upperInverse D s e else 0) =
      if q ≤ D then s q else 0 := by
  calc
    _ = ∑ e ∈ Icc 1 D, ∑ r ∈ Icc 1 D,
        ((if q ∣ e ∧ e ∣ r then moebius (r/e) else 0 : ℤ) : ℝ) * s r := by
      refine sum_congr rfl fun e _ => ?_
      by_cases h : q ∣ e <;> simp [upperInverse, h, ite_mul]
    _ = ∑ r ∈ Icc 1 D, if r = q then s r else 0 := by
      rw [sum_comm]
      refine sum_congr rfl fun r hr => ?_
      rw [← sum_mul, ← Int.cast_sum, upper_kernel hq hr]
      split <;> simp
    _ = _ := by simp [show 1 ≤ q from hq]

theorem exponent_gain {ρ : ℝ} (h₁ : 7/16 ≤ ρ) (h₂ : ρ ≤ 2/3) :
    let k := ρ+1/16
    1/2 ≤ k ∧ 2*k-1 = 2*ρ-7/8 ∧ 2*ρ-7/8 ≤ 11/24 ∧
      2*(0.455 : ℝ)-7/8 = 0.035 ∧ 2*(59/128 : ℝ)-7/8 = 3/64 := by
  dsimp
  exact ⟨by linarith,by ring,by linarith,by norm_num,by norm_num⟩

end
end B33

#print axioms B33.upper_kernel
#print axioms B33.upper_projection
#print axioms B33.exponent_gain
