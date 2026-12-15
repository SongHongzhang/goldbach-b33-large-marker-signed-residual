import Mathlib

namespace B33
open Finset DirichletCharacter
open scoped ComplexConjugate

theorem layer_period {r e Q : ℕ} (hr : 0 < r) (h : r ∣ e*Q) :
    r / r.gcd e ∣ Q := by
  have hg := Nat.gcd_pos_of_pos_left e hr
  have hd := (Nat.div_dvd_div_iff_right (Nat.gcd_dvd_left r e)
    ((Nat.gcd_dvd_left r e).trans h)).mpr h
  rw [mul_comm e Q, Nat.mul_div_assoc _ (Nat.gcd_dvd_right r e)] at hd
  exact (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_right hd

theorem layer_cancel {Q d : ℕ} [NeZero Q] (hd : d ∣ Q)
    (χ : DirichletCharacter ℂ Q) (hχ : ¬ χ.conductor ∣ d)
    (V : (ZMod d)ˣ → ℂ) :
    ∑ x : (ZMod Q)ˣ, V (ZMod.unitsMap hd x) * χ x = 0 := by
  let A := ZMod.unitsMap hd
  have h : ¬ A.ker ≤ χ.toUnitHom.ker := by
    intro hk
    apply hχ
    exact χ.conductor_dvd_of_mem_conductorSet
      ((factorsThrough_iff_ker_unitsMap hd).mpr hk)
  obtain ⟨u, hu, hne⟩ := Set.not_subset.mp
    (show ¬ (A.ker : Set (ZMod Q)ˣ) ⊆ χ.toUnitHom.ker from h)
  have hu' : ZMod.unitsMap hd u = 1 := MonoidHom.mem_ker.mp hu
  have hv : χ u ≠ 1 := by
    intro h1
    apply hne
    apply MonoidHom.mem_ker.mpr
    apply Units.ext
    simpa only [MulChar.coe_toUnitHom, Units.val_one] using h1
  refine eq_zero_of_mul_eq_self_left hv ?_
  rw [mul_sum, ← Equiv.sum_comp (Equiv.mulLeft u)
    (fun x : (ZMod Q)ˣ => V (ZMod.unitsMap hd x) * χ x)]
  refine sum_congr rfl fun x _ => ?_
  simp only [Equiv.coe_mulLeft, map_mul, hu', one_mul, Units.val_mul]
  ring

theorem energy_transfer {ι : Type*} [Fintype ι] (s : Finset ι) (a b : ι → ℂ)
    (hz : ∀ i, i ∉ s → b i = 0)
    (hp : (∑ i, (a i * conj (b i)).re) = ∑ i, ‖b i‖^2) :
    ∑ i, ‖b i‖^2 ≤ ∑ i ∈ s, ‖a i‖^2 := by
  classical
  have h (x y : ℂ) : 2*(x*conj y).re ≤ ‖x‖^2 + ‖y‖^2 := by
    simp only [Complex.sq_norm, Complex.normSq_apply, Complex.mul_re,
      Complex.conj_re, Complex.conj_im]
    nlinarith [sq_nonneg (x.re-y.re), sq_nonneg (x.im-y.im)]
  have hsum : 2 * (∑ i, (a i * conj (b i)).re) ≤
      (∑ i, if i ∈ s then ‖a i‖^2 else 0) + ∑ i, ‖b i‖^2 := by
    rw [mul_sum, ← sum_add_distrib]
    refine sum_le_sum fun i _ => ?_
    split_ifs with hi
    · exact h _ _
    · simp [hz i hi]
  have hu : univ.filter (fun i => i ∈ s) = s := by ext; simp
  rw [hp, ← sum_filter, hu] at hsum
  linarith

theorem signed_frequency_cost {ι : Type*} (s : Finset ι) (a : ι → ℂ) :
    ‖∑ i ∈ s, (a i)^2‖ ≤ ∑ i ∈ s, ‖a i‖^2 := by
  refine (norm_sum_le s (fun i => a i ^ 2)).trans_eq ?_
  exact sum_congr rfl fun i _ => Complex.norm_pow (a i) 2

end B33

#print axioms B33.layer_period
#print axioms B33.layer_cancel
#print axioms B33.energy_transfer
#print axioms B33.signed_frequency_cost
