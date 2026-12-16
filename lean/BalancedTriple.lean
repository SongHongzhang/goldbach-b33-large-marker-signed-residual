import Mathlib

namespace B33

open ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

theorem bt_support (E F : ArithmeticFunction ℝ) (T : ℕ)
    (hE : ∀ n ≤ T, E n = 0) (k n : ℕ) (hn : n < (T+1)^k) :
    (F * E^k) n = 0 := by
  induction k generalizing n with
  | zero =>
    have : n = 0 := by simpa using hn
    simp [this]
  | succ k ih =>
    rw [pow_succ, ← mul_assoc, ArithmeticFunction.mul_apply]
    apply Finset.sum_eq_zero
    intro x hx
    have h := (Nat.mem_divisorsAntidiagonal.mp hx).1
    by_cases hb : x.2 ≤ T
    · rw [hE _ hb, mul_zero]
    have ha : x.1 < (T+1)^k := by
      by_contra! h'
      apply hn.not_ge
      rw [pow_succ, ← h]
      exact Nat.mul_le_mul h' (by omega)
    rw [ih _ ha, zero_mul]

theorem bt_decompose (D : ArithmeticFunction ℝ) (T : ℕ)
    (hd : ∀ n ≤ T, D n = μ₀ n) (j n : ℕ) (hn : n < (T+1)^j) :
    Λ n = (log * D * ∑ i ∈ Finset.range j, (1 - ζ₀ * D)^i) n := by
  let E := 1 - ζ₀ * D
  have he : ∀ m ≤ T, E m = 0 := by
    intro m hm
    have eq : (ζ₀ * D) m = (ζ₀ * μ₀) m := by
      rw [coe_zeta_mul_apply, coe_zeta_mul_apply]
      refine Finset.sum_congr rfl ?_
      intro d h
      exact hd _ ((Nat.le_of_dvd (Nat.pos_of_ne_zero (Nat.mem_divisors.mp h).2)
        (Nat.mem_divisors.mp h).1).trans hm)
    rw [coe_zeta_mul_coe_moebius] at eq
    change (1 : ArithmeticFunction ℝ) m - (ζ₀ * D) m = 0
    exact sub_eq_zero.mpr eq.symm
  have hgeom := geom_sum_mul E j
  have h : log * D * (∑ i ∈ Finset.range j, E^i) = Λ - Λ * E^j := by
    rw [← zeta_mul_vonMangoldt]
    linear_combination -Λ * hgeom
  change Λ n = (log * D * (∑ i ∈ Finset.range j, E^i)) n
  rw [h]
  change Λ n = Λ n - (Λ * E^j) n
  rw [bt_support E Λ T he j n hn, sub_zero]

end

theorem bt_tiny {s u y d v : ℝ} (he : 7/6 ≤ s+u+v)
    (hu : u < d) (hd : d ≤ 1/6) (hy : y+d ≤ 7/6)
    (hv : s+v ≤ max 1 y) : False := by
  rcases le_max_iff.mp hv with h | h <;> linarith

theorem bt_medium {s u d : ℝ} (hs : s ≤ 2/3)
    (hc : 2/3-s ≤ 2*u-d)
    (h : (s+4*u ≤ 1 ∧ s+6*u ≤ 6*d) ∨ (s+3*u ≤ 1 ∧ s+4*u ≤ 4*d)) :
    False := by
  rcases h with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩ <;> linarith

theorem bt_complement {s u v d y : ℝ} (he : 7/6 ≤ s+u+v)
    (hu : u < d) (hy : y+d ≤ 7/6)
    (h : s+v ≤ y ∨ s+2*v ≤ max (4/3) (1/2+y)) :
    (y ≤ 5/6 → 1-s ≤ 2*u) ∧ (d ≤ 1/3 → 2/3-s ≤ 2*u-d) := by
  rcases h with h | h
  · exfalso
    linarith
  rcases le_max_iff.mp h with h | h <;> constructor <;> intro ht <;> linarith

theorem bt_two {s w u v : ℝ} (he : s+2*w = 1) (hw : 1/6 ≤ w)
    (hu : 1-s ≤ 2*u) (hv : 1-s ≤ 2*v)
    (ha : s+2*(u+v) ≤ 4/3) :
    s = 2/3 ∧ w = 1/6 ∧ u = 1/6 ∧ v = 1/6 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem bt_lengths {x y z : ℝ} (hx : 7/6 ≤ 3*x) (hy : 7/6 ≤ 3*y)
    (hz : 7/6 ≤ 3*z) (h : x+y+z ≤ 7/6) :
    x = 7/18 ∧ y = 7/18 ∧ z = 7/18 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem bt_moments (j : ℕ) :
    (2:ℝ)/3 + j/6 ≤ max 1 (7*j/18 : ℝ) := by
  by_cases h : j ≤ 2
  · have h' : (j : ℝ) ≤ 2 := by exact_mod_cast h
    exact le_max_of_le_left (by linarith)
  · have h' : (3 : ℝ) ≤ j := by exact_mod_cast (show 3 ≤ j by omega)
    exact le_max_of_le_right (by linarith)

end B33
#print axioms B33.bt_support
#print axioms B33.bt_decompose
#print axioms B33.bt_tiny
#print axioms B33.bt_medium
#print axioms B33.bt_complement
#print axioms B33.bt_two
#print axioms B33.bt_lengths
#print axioms B33.bt_moments
