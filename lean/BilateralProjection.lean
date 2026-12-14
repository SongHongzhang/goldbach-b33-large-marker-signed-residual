import Balance
import MultipleProjection
import CofactorAverage

namespace B33
open Finset ArithmeticFunction
noncomputable section

theorem projected_crt (n D : ℕ) (s t : ℕ → ℝ) :
    (∑ d ∈ Icc 1 D, ∑ e ∈ Icc 1 D, mass n (d.gcd e) *
        (upperInverse D s d * upperInverse D t e)) =
      ∑ r ∈ Icc 1 D, ram n r * (s r * t r) := by
  rw [← ram_bilinear]
  refine sum_congr rfl fun r hr => ?_
  obtain ⟨hr₁,hr₂⟩ := mem_Icc.mp hr
  rw [upper_projection hr₁, upper_projection hr₁, ite_eq_left hr₂, ite_eq_left hr₂]

def massFn (m : ℕ) : ArithmeticFunction ℝ := ⟨mass m, by simp [mass]⟩

theorem ram_coprime (m : ℕ) {p v : ℕ} (h : p.Coprime v) :
    ram m (p*v) = ram m p * ram m v := by
  have hf : (massFn m).IsMultiplicative := by
    refine ⟨by simp [massFn,mass], ?_⟩
    intro x y hxy
    change mass m (x*y) = mass m x * mass m y
    have h' : x*y ∣ m ↔ x ∣ m ∧ y ∣ m :=
      ⟨fun a => ⟨(dvd_mul_right _ _).trans a,(dvd_mul_left _ _).trans a⟩,
       fun a => hxy.mul_dvd_of_dvd_of_dvd a.1 a.2⟩
    by_cases hx : x ∣ m <;> by_cases hy : y ∣ m <;> simp [mass,h',hx,hy]
  exact (isMultiplicative_moebius.intCast.mul hf).2 h

theorem ram_marker (m : ℕ) {p : ℕ} (hp : p.Prime) :
    ram m p / p = (if p ∣ m then 1 else 0 : ℝ) - 1/p := by
  have h := ram_divisors m p hp.pos
  have h1 := ram_divisors m 1 one_pos
  simp [mass] at h1
  rw [Nat.Prime.divisors hp, sum_insert (by simp [hp.ne_one.symm]), sum_singleton, h1] at h
  rw [show ram m p = mass m p - 1 by linarith,sub_div]
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne_zero
  by_cases hpm : p ∣ m <;> simp [mass,hpm,hp']

/-- Includes the nonmultiples of p. -/
theorem marker_split (m U p : ℕ) (hp : p.Prime) (hu : U < p)
    (s θ : ℕ → ℝ) :
    (if p ∣ m then 1 else 0 : ℝ) * (∑ v ∈ Icc 1 U, s v * ram m v) -
      ((∑ v ∈ Icc 1 U, s v * ram m v) / p +
       ∑ v ∈ Icc 1 U, θ v * s v * ram m (p*v) / p) =
    ((if p ∣ m then 1 else 0 : ℝ) - 1/p) *
      ∑ v ∈ Icc 1 U, (1 - θ v) * s v * ram m v := by
  simp only [mul_sum, sum_div, ← sum_add_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun v hv => ?_
  obtain ⟨hv₁,hv₂⟩ := mem_Icc.mp hv
  have hc := hp.coprime_iff_not_dvd.mpr (show ¬p ∣ v from
    fun hd => (hv₂.trans_lt hu).not_ge (Nat.le_of_dvd hv₁ hd))
  rw [ram_coprime m hc]
  have h := ram_marker m hp
  linear_combination -θ v * s v * ram m v * h

theorem ram_cofactor (m U : ℕ) (w : ℕ → ℝ) :
    (∑ v ∈ Icc 1 U, ram m v * ∑ d ∈ Icc 1 U, if v ∣ d then w d / d else 0) =
      ∑ d ∈ Icc 1 U, if d ∣ m then w d else 0 := by
  rw [← average_projection]
  refine sum_congr rfl fun d hd => ?_
  have hd' : 0 < d := (mem_Icc.mp hd).1
  rw [ram_divisors m d hd']
  have h : (d : ℝ) ≠ 0 := by exact_mod_cast hd'.ne'
  by_cases hm : d ∣ m <;> simp [mass,hm,h]

end
end B33

#print axioms B33.projected_crt
#print axioms B33.ram_coprime
#print axioms B33.ram_marker
#print axioms B33.marker_split
#print axioms B33.ram_cofactor
