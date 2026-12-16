import Mathlib

namespace B33
open Finset

/-- Finite rearrangement after grouping characters by conductor. -/
theorem conductor_reassembly (f : ℕ) (s t : Finset ℕ) (a c : ℕ → ℝ) :
    (∑ r ∈ s, if f ∣ r then a r * (∑ h ∈ t, if h ∣ r then c h else 0) else 0) =
    ∑ h ∈ t, c h * ∑ r ∈ s, if Nat.lcm f h ∣ r then a r else 0 := by
  calc
    _ = ∑ r ∈ s, ∑ h ∈ t, c h * (if Nat.lcm f h ∣ r then a r else 0) := by
      refine sum_congr rfl fun r _ => ?_
      by_cases hf : f ∣ r
      · rw [ite_eq_left hf, mul_sum]
        refine sum_congr rfl fun h _ => ?_
        by_cases hh : h ∣ r <;> simp [Nat.lcm_dvd_iff, hf, hh, mul_comm]
      · simp [Nat.lcm_dvd_iff, hf]
    _ = _ := by rw [sum_comm]; simp only [mul_sum]

theorem small_local_factor (p : ℝ) (hp : 1 < p) :
    1 + 1/(p-1) = p/(p-1) := by
  field_simp
  ring

theorem factor_modulus {g s t : ℕ} (hg : 0 < g) (h : g ∣ s*t) :
    ∃ a b u v : ℕ, g = a*b ∧ s = a*u ∧ t = b*v ∧ Nat.Coprime u b := by
  let a := Nat.gcd s g
  have ha : 0 < a := Nat.gcd_pos_of_pos_right s hg
  have has : a ∣ s := Nat.gcd_dvd_left s g
  have hag : a ∣ g := Nat.gcd_dvd_right s g
  have hc : Nat.Coprime (s/a) (g/a) := Nat.coprime_div_gcd_div_gcd ha
  have ht : g/a ∣ (s/a)*t := by
    apply Nat.dvd_of_mul_dvd_mul_left ha
    rw [Nat.mul_div_cancel' hag, ← mul_assoc, Nat.mul_div_cancel' has]
    exact h
  obtain ⟨v,hv⟩ := hc.symm.dvd_of_dvd_mul_left ht
  exact ⟨a,g/a,s/a,v,(Nat.mul_div_cancel' hag).symm,(Nat.mul_div_cancel' has).symm,hv,hc⟩

theorem unequal_box_bound :
    (31/32 : ℝ)+1/200+1/200 < 1 ∧
    (1/2 : ℝ)+3/200+1/200 < 1 := by norm_num

theorem subtract_majorant {ι : Type*} (s : Finset ι) (x y u v : ι → ℝ) :
    (∑ i ∈ s, (x i-u i)*(y i-v i)) - (∑ i ∈ s, x i*y i) =
      (∑ i ∈ s, u i*v i) - (∑ i ∈ s, x i*v i) - ∑ i ∈ s, u i*y i := by
  simp only [← sum_sub_distrib]
  exact sum_congr rfl fun _ _ => by ring

#print axioms conductor_reassembly
#print axioms small_local_factor
#print axioms factor_modulus
#print axioms unequal_box_bound
#print axioms subtract_majorant
end B33
