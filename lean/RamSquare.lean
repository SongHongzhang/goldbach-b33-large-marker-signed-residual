import Mathlib

/-! The arithmetic factor in the product of two resonant sums. -/
namespace B33
open Finset
open scoped ArithmeticFunction.Moebius
noncomputable section

def mass (n g : ℕ) : ℝ := if g ∣ n then g else 0

def ram (n r : ℕ) : ℝ :=
  ∑ z ∈ r.divisorsAntidiagonal, (μ z.1 : ℝ) * mass n z.2

theorem ram_divisors (n g : ℕ) (hg : 0 < g) :
    ∑ r ∈ g.divisors, ram n r = mass n g :=
  (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq (f := ram n) (g := mass n)).mpr
    (fun _ _ => rfl) g hg

theorem ram_pair (n U d e : ℕ) (hd : d ∈ Icc 1 U) (x y : ℝ) :
    (∑ r ∈ Icc 1 U, ram n r * ((if r ∣ d then x else 0) *
        (if r ∣ e then y else 0))) = mass n (d.gcd e) * (x*y) := by
  have hpos : 0 < d := (mem_Icc.mp hd).1
  have hg : 0 < d.gcd e := Nat.gcd_pos_of_pos_left _ hpos
  have hf : (Icc 1 U).filter (fun r => r ∣ d ∧ r ∣ e) = (d.gcd e).divisors := by
    ext r
    rw [mem_filter, Nat.mem_divisors, Nat.dvd_gcd_iff, and_iff_left hg.ne']
    refine and_iff_right_of_imp fun h => mem_Icc.mpr ⟨?_, ?_⟩
    · exact Nat.pos_of_dvd_of_pos h.1 hpos
    · exact (Nat.le_of_dvd hpos h.1).trans (mem_Icc.mp hd).2
  rw [← ram_divisors n _ hg, ← hf, sum_mul, sum_filter]
  refine sum_congr rfl fun r _ => ?_
  by_cases ha : r ∣ d <;> by_cases hb : r ∣ e <;> simp [ha, hb]

theorem ram_square (n U : ℕ) (w : ℕ → ℝ) :
    (∑ r ∈ Icc 1 U, ram n r * (∑ d ∈ Icc 1 U, if r ∣ d then w d else 0)^2) =
      ∑ d ∈ Icc 1 U, ∑ e ∈ Icc 1 U, mass n (d.gcd e) * (w d * w e) := by
  simp only [sq, sum_mul_sum]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun d hd => ?_
  rw [sum_comm]
  exact sum_congr rfl fun e _ => ram_pair n U d e hd _ _

end
end B33

#print axioms B33.ram_divisors
#print axioms B33.ram_pair
#print axioms B33.ram_square
