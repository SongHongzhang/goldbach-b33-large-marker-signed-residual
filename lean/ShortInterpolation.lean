import Mathlib

namespace B33
open Finset ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

theorem lower_kernel {q r D : ℕ} (hq : 0 < q) (hr : r ∈ Icc 1 D) :
    ∑ e ∈ Icc 1 D, (if q ∣ e ∧ e ∣ r then moebius (e/q) else 0) =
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
    simp only [Nat.mul_div_cancel_left _ hq]
    rw [
        ← coe_mul_zeta_apply, moebius_mul_coe_zeta, ArithmeticFunction.one_apply]
    simp [hq.ne']
  · have hne : r ≠ q := fun e => h (e ▸ dvd_refl _)
    rw [ite_eq_right hne]
    exact sum_eq_zero fun _ _ => ite_eq_right fun he => h (he.1.trans he.2)

def lowerWeight (D : ℕ) (T : ℕ → ℝ) (d : ℕ) : ℝ :=
  ∑ b ∈ Icc 1 D, if b ∣ d then (moebius (d/b) : ℝ) * T b else 0

theorem short_interpolate {a D : ℕ} (ha : a ∈ Icc 1 D) (T : ℕ → ℝ) :
    (∑ d ∈ Icc 1 D, if d ∣ a then lowerWeight D T d else 0) = T a := by
  calc
    _ = ∑ d ∈ Icc 1 D, ∑ b ∈ Icc 1 D,
        ((if b ∣ d ∧ d ∣ a then moebius (d/b) else 0 : ℤ) : ℝ) * T b := by
      refine sum_congr rfl fun d _ => ?_
      by_cases h : d ∣ a <;> simp [lowerWeight, h, ite_mul]
    _ = T a := by
      rw [sum_comm]
      refine (sum_congr rfl (g := fun b => if b = a then T a else 0) ?_).trans
        (by simp [ha])
      intro b hb
      rw [← sum_mul, ← Int.cast_sum, lower_kernel (mem_Icc.mp hb).1 ha]
      by_cases h : b = a
      · simp [h]
      · simp [h,Ne.symm h]

theorem large_prime_interpolate {p a D : ℕ} (hp : p.Prime) (h : D < p)
    (ha : a ∈ Icc 1 D) (T : ℕ → ℝ) :
    (∑ d ∈ Icc 1 D, if d ∣ p*a then lowerWeight D T d else 0) = T a := by
  rw [← short_interpolate ha T]
  refine sum_congr rfl fun d hd => ?_
  have h₁ : ¬p ∣ d := fun hv =>
    (not_le.mpr h) ((Nat.le_of_dvd (mem_Icc.mp hd).1 hv).trans (mem_Icc.mp hd).2)
  have hc := (hp.coprime_iff_not_dvd.mpr h₁).symm
  have eq : d ∣ p*a ↔ d ∣ a :=
    ⟨hc.dvd_of_dvd_mul_left, fun ht => dvd_mul_of_dvd_right ht _⟩
  simp only [eq]

theorem bilateral_expansion {ι : Type*} (s : Finset ι) (P Q V W : ι → ℝ) :
    ∑ i ∈ s, (P i - V i) * (Q i - W i) =
    (∑ i ∈ s, P i * Q i) - (∑ i ∈ s, V i * Q i) -
      (∑ i ∈ s, P i * W i) + ∑ i ∈ s, V i * W i := by
  rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]
  exact sum_congr rfl fun _ _ => by ring

#print axioms lower_kernel
#print axioms short_interpolate
#print axioms large_prime_interpolate
#print axioms bilateral_expansion
end
end B33
