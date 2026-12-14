import Mathlib

namespace B33
open ArithmeticFunction Finset
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)
local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)

theorem varying_cut {β : ℝ} (lo : 3/64 ≤ β) (hi : β ≤ 0.06025) :
    let τ := 1/16 - β
    0.00225 ≤ τ ∧ 2*τ ≤ 1/32 ∧ 0.03 < 0.061-τ ∧ 1/16-τ = β := by
  dsimp
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem varying_switch {β r e : ℝ} (hβ : β ≤ 0.06025)
    (h : 1/16-β < r) (hr : r ≤ 1/32)
    (hl : 0.061 < r+e) (hu : r+e ≤ 1/16) :
    let t := if 0.03 ≤ r then r else e
    0.03 ≤ t ∧ t ≤ 0.06025 := by
  dsimp
  split_ifs <;> constructor <;> linarith

theorem varying_mu :
    μ₀ * μ₀ * ζ₀ = μ₀ ∧ μ₀ * μ₀ * ζ₀ * ζ₀ = 1 := by
  rw [mul_assoc μ₀ μ₀ ζ₀, coe_moebius_mul_coe_zeta, mul_one, coe_moebius_mul_coe_zeta]
  exact ⟨rfl,rfl⟩

theorem varying_small_primes (S : Finset ℕ) (hp : ∀ p ∈ S, p.Prime)
    (ht : 2 ∉ S) :
    (∑ k ∈ insert 1 (insert 2 S), moebius k) = -(S.card : ℤ) := by
  have h1 : 1 ∉ insert 2 S := by
    simp only [mem_insert, not_or]
    exact ⟨by decide, fun h => Nat.not_prime_one (hp 1 h)⟩
  have he : (∑ k ∈ S, moebius k) = ∑ _k ∈ S, (-1 : ℤ) :=
    sum_congr rfl (fun k h => moebius_apply_prime (hp k h))
  rw [sum_insert h1, sum_insert ht, moebius_apply_one, moebius_apply_prime Nat.prime_two,
    he, sum_const, nsmul_eq_mul]
  ring

theorem varying_separation {b j : ℝ} (hb : b = 0 ∨ b = 0.0625)
    (hj : j = 0 ∨ j = 0.4295)
    {r : ℝ} (hr : r = 0 ∨ r = 0.254 ∨ r = 0.508)
    (lo : 0.507 ≤ r+b+j) (hi : r+b+j ≤ 0.51) :
    r = 0.508 ∧ b = 0 ∧ j = 0 := by
  rcases hr with h|h|h <;> rcases hb with h'|h' <;> rcases hj with h''|h'' <;>
    first | linarith | exact ⟨h,h',h''⟩

theorem varying_margin :
    (0.508+0.508+0.0625+0.0625 : ℝ)/2+0.254+(0.254-0.25)/2 = 0.8265 ∧
    (0.820305 : ℝ) < 0.8265 ∧ (0.4295 : ℝ) < 7/16 := by norm_num

theorem varying_average {ι : Type*} (I : Finset ι) (a f : ι → ℝ) (k : ℝ)
    (ha : ∑ i ∈ I, a i = 1) (hf : ∀ i ∈ I, f i = -k) :
    (∑ i ∈ I, a i * f i) = -k := by
  calc
    _ = ∑ i ∈ I, a i * (-k) := sum_congr rfl (fun i hi => by rw [hf i hi])
    _ = -k := by rw [← sum_mul, ha, one_mul]

end B33

#print axioms B33.varying_cut
#print axioms B33.varying_switch
#print axioms B33.varying_mu
#print axioms B33.varying_small_primes
#print axioms B33.varying_separation
#print axioms B33.varying_margin
#print axioms B33.varying_average
