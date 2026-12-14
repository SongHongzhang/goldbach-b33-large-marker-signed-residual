import Mathlib

namespace B33
open Finset ArithmeticFunction
open scoped ArithmeticFunction
noncomputable section

/-- The omitted divisors avoid any harmonic endpoint approximation. -/
theorem coefficient_tail (a U : ℕ) :
    (∑ d ∈ a.divisors.filter (fun d => d ≤ U), moebius d) =
    (if a = 1 then 1 else 0) - ∑ d ∈ a.divisors.filter (fun d => U < d), moebius d := by
  rw [eq_sub_iff_add_eq]
  have h := sum_filter_add_sum_filter_not a.divisors (fun d => d ≤ U) moebius
  simp only [not_le] at h
  rw [h, ← coe_mul_zeta_apply, moebius_mul_coe_zeta, ArithmeticFunction.one_apply]

def numerator (r a : ℕ) : ℝ :=
  ∑ e ∈ r.divisors, if e ∣ a then (e : ℝ) * (moebius (r/e) : ℝ) else 0

theorem divisor_projection (I : Finset ℕ) (w : ℕ → ℝ) (r : ℕ) :
    ∑ a ∈ I, w a * numerator r a =
      ∑ e ∈ r.divisors, (e : ℝ) * (moebius (r/e) : ℝ) *
        ∑ a ∈ I, if e ∣ a then w a else 0 := by
  simp only [numerator, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun e _ => sum_congr rfl fun a _ => ?_
  split <;> simp [mul_comm]

theorem projection_one (r : ℕ) (hr : r ≠ 0) :
    numerator r 1 = (moebius r : ℝ) := by
  simp [numerator, Nat.mem_divisors, hr]

/-- Keep both cofactor intervals and all finite denominators. -/
theorem model_bilinear (I J R : Finset ℕ) (f g c : ℕ → ℝ) (h : ℕ → ℕ → ℝ) :
    (∑ a ∈ I, ∑ b ∈ J, f a * g b * ∑ r ∈ R, c r * h r a * h r b) =
    ∑ r ∈ R, c r * (∑ a ∈ I, f a * h r a) * ∑ b ∈ J, g b * h r b := by
  simp only [mul_sum]
  simp only [sum_mul]
  simp only [sum_comm (s := J) (t := I)]
  rw [sum_comm (s := R)]
  simp only [sum_comm (s := R) (t := J)]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun r _ => ?_
  ring

/-- Split off the ordinary pair and the two identical boundary sums. -/
theorem three_parts (S : Finset ℕ) (w : ℕ → ℝ) (E : ℕ → ℕ → ℝ)
    (hs : 1 ∉ S) (hw : w 1 = 1) (he : ∀ a b, E a b = E b a) :
    (∑ a ∈ insert 1 S, ∑ b ∈ insert 1 S, w a * w b * E a b) =
      E 1 1 + 2 * (∑ b ∈ S, w b * E 1 b) +
      ∑ a ∈ S, ∑ b ∈ S, w a * w b * E a b := by
  simp only [sum_insert hs, hw, one_mul, mul_one, sum_add_distrib]
  rw [show (∑ a ∈ S, w a * E a 1) = ∑ a ∈ S, w a * E 1 a from
    sum_congr rfl fun a _ => by rw [he a 1]]
  ring

end
end B33

#print axioms B33.coefficient_tail
#print axioms B33.divisor_projection
#print axioms B33.projection_one
#print axioms B33.model_bilinear
#print axioms B33.three_parts
