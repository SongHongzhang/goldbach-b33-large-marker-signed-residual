import Complement

namespace B33
open ArithmeticFunction Finset
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

theorem mu_free_split (w : ArithmeticFunction ℝ) :
    μ₀ = w + w - w*w*ζ₀ + (1 - w*ζ₀)*(μ₀ - w) := by
  have h : w*ζ₀*μ₀ = w := by rw [mul_assoc, coe_zeta_mul_coe_moebius, mul_one]
  rw [sub_mul, one_mul, mul_sub (w*ζ₀), h]
  ring

theorem cut_initial {m T : ℕ} (hm : m ≤ T)
    (f g : ArithmeticFunction ℝ) :
    (cut T f * g) m = (f*g) m := by
  rw [ArithmeticFunction.mul_apply, ArithmeticFunction.mul_apply]
  refine sum_congr rfl fun x hx => ?_
  obtain ⟨he,hp⟩ := Nat.mem_divisorsAntidiagonal.mp hx
  have hd : x.1 ∣ m := ⟨x.2,he.symm⟩
  have h := (Nat.le_of_dvd (Nat.pos_of_ne_zero hp) hd).trans hm
  change (if x.1 ≤ T then f x.1 else 0) * g x.2 = f x.1 * g x.2
  rw [ite_eq_left h]

theorem short_mu_pair {m T : ℕ} (hm : m ≤ T) :
    (cut T μ₀ * cut T μ₀) m = (μ₀*μ₀) m ∧
    (1 - cut T μ₀ * ζ₀ : ArithmeticFunction ℝ) m = 0 ∧
    (μ₀ - cut T μ₀) m = 0 := by
  refine ⟨?_,?_,?_⟩
  · rw [cut_initial hm,mul_comm,cut_initial hm]
  · rw [sub_apply,cut_initial hm,coe_moebius_mul_coe_zeta,sub_self]
  · rw [sub_apply]
    change μ₀ m - (if m ≤ T then μ₀ m else 0) = 0
    rw [ite_eq_left hm,sub_self]

theorem no_two_long {m R : ℕ} (hm : m ≤ R*R)
    (f g : ArithmeticFunction ℝ) :
    (f*g) m = (cut R f * g + (f-cut R f) * cut R g) m := by
  rw [add_apply, ← sub_eq_iff_eq_add', ← sub_apply, ← sub_mul,
    ← sub_eq_zero, ← sub_apply, ← mul_sub, ArithmeticFunction.mul_apply]
  refine sum_eq_zero fun x hx => ?_
  have he := (Nat.mem_divisorsAntidiagonal.mp hx).1
  rw [sub_apply,sub_apply]
  change (f x.1 - (if x.1 ≤ R then f x.1 else 0)) *
    (g x.2 - (if x.2 ≤ R then g x.2 else 0)) = 0
  by_cases h : x.1 ≤ R
  · simp [h]
  have h' : x.2 ≤ R := by
    by_contra! hs
    exact (he ▸ Nat.mul_lt_mul_of_lt_of_lt (lt_of_not_ge h) hs : R*R < m).not_ge hm
  simp [h']

end
end B33

#print axioms B33.mu_free_split
#print axioms B33.cut_initial
#print axioms B33.short_mu_pair
#print axioms B33.no_two_long
