import Mathlib

namespace B33

theorem bstqz_corr {G : Type*} [Fintype G] [AddGroup G] (f : G → ℝ) (d : G) :
    ∑ x, f (x+d)*f x ≤ ∑ x, (f x)^2 := by
  have he : ∑ x, f (x+d)^2 = ∑ x, (f x)^2 :=
    Equiv.sum_comp (Equiv.addRight d) (fun x => f x ^ 2)
  have h : ∑ x, 2*(f (x+d)*f x) ≤ ∑ x, (f (x+d)^2 + f x^2) :=
    Finset.sum_le_sum fun x _ => by nlinarith [sq_nonneg (f (x+d)-f x)]
  rw [← Finset.mul_sum, Finset.sum_add_distrib, he] at h
  linarith

theorem bstqz_phase (x d : ℂ) (h : x * star x = 1) :
    d*x*star x=d := by rw [mul_assoc, h, mul_one]

theorem bstqz_diag (q m D J H : ℝ) (hq : 0 < q) :
    q^2*(q/H)*J*(D^2/q)/m^4=(q*D/m^2)^2*(J/H) := by
  field_simp

theorem bstqz_pair (q P J H : ℝ) (hq : 0 < q) (hp : 0 < P) :
    q^2*(q/H)*J*(P/q)^2*P/P^4=q*J/(H*P) := by
  field_simp

theorem bstqz_ranges (s j : ℝ) (hs : 5599/100 ≤ s) (ht : s ≤ 56) :
    let p := 4*s-149
    let t := 4*(2*s-107)
    85-p+(3-64)/2 ≤ -2046/100 ∧
    (85-p+13-64)/2 ≤ -2048/100 ∧
    85-p+(j-64)/2 + t ≤ (j-4)/2 ∧
    (85-p+j-64)/2 + t ≤ (j-14)/2 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.bstqz_corr
#print axioms B33.bstqz_phase
#print axioms B33.bstqz_diag
#print axioms B33.bstqz_pair
#print axioms B33.bstqz_ranges
