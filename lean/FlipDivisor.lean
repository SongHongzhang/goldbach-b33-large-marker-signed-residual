import Mathlib

namespace B33
open Finset ArithmeticFunction
open scoped ArithmeticFunction

def partialMu (x a : ℕ) : ℤ :=
  ∑ d ∈ a.divisors.filter (fun d => d ≤ x), moebius d

/-- For de = a, d > x is exactly e ≤ (a-1)/x. -/
theorem flip_cut {a d e x : ℕ} (hx : 0 < x) (ha : 0 < a) (h : d * e = a) :
    x < d ↔ e ≤ (a-1)/x := by
  have he : 0 < e := Nat.pos_of_dvd_of_pos (show e ∣ a from ⟨d, by rw [← h, mul_comm]⟩) ha
  rw [Nat.le_div_iff_mul_le hx, mul_comm e x, ← Nat.mul_lt_mul_right he, h]
  omega

theorem flip_sum {a x : ℕ} (ha : 1 < a) (hs : Squarefree a) (hx : 0 < x) :
    partialMu x a = -moebius a * partialMu ((a-1)/x) a := by
  have ht : partialMu x a +
      (∑ d ∈ a.divisors, if x < d then moebius d else 0) = 0 := by
    have h := sum_filter_add_sum_filter_not a.divisors (fun d => d ≤ x) moebius
    simp only [not_le] at h
    rw [partialMu, ← sum_filter, h, ← coe_mul_zeta_apply, moebius_mul_coe_zeta,
      ArithmeticFunction.one_apply_ne ha.ne']
  rw [eq_neg_of_add_eq_zero_left ht, neg_mul, neg_inj, partialMu, sum_filter, mul_sum]
  rw [← Nat.sum_divisorsAntidiagonal (fun i _ => if x < i then moebius i else 0),
    ← Nat.sum_divisorsAntidiagonal' (fun _ j =>
      moebius a * (if j ≤ (a-1)/x then moebius j else 0))]
  apply sum_congr rfl
  intro ij hmem
  have h := (Nat.mem_divisorsAntidiagonal.mp hmem).1
  simp only [flip_cut hx (by omega : 0 < a) h]
  split
  · obtain ⟨hc,_,hsj⟩ := Nat.squarefree_mul_iff.mp (h.symm ▸ hs : Squarefree (ij.1 * ij.2))
    rw [← h, isMultiplicative_moebius.2 hc, mul_assoc, ← sq, moebius_sq_eq_one_of_squarefree hsj,
      mul_one]
  · rw [mul_zero]

theorem drop_factor {a h y : ℕ} (ha : 0 < a) (hh : 0 < h)
    (hr : ∀ p : ℕ, p.Prime → p ∣ h → y < p) :
    partialMu y (a*h) = partialMu y a := by
  have he : (a*h).divisors.filter (fun d => d ≤ y) =
      a.divisors.filter (fun d => d ≤ y) := by
    ext d
    simp only [mem_filter, Nat.mem_divisors]
    constructor
    · rintro ⟨⟨hd,_⟩,hdy⟩
      have hp := Nat.pos_of_dvd_of_pos hd (Nat.mul_pos ha hh)
      have hc : d.Coprime h := Nat.coprime_of_dvd fun p pp pd ph =>
        (hr p pp ph).not_ge ((Nat.le_of_dvd hp pd).trans hdy)
      exact ⟨⟨hc.dvd_mul_right.mp hd,ha.ne'⟩,hdy⟩
    · exact fun ⟨⟨hd,_⟩,hdy⟩ => ⟨⟨dvd_mul_of_dvd_left hd h,(Nat.mul_pos ha hh).ne'⟩,hdy⟩
  rw [partialMu, partialMu, he]

theorem flip_step {a h x : ℕ} (ha : 0 < a) (hh : 0 < h) (hm : 1 < a*h)
    (hs : Squarefree (a*h)) (hx : 0 < x)
    (hr : ∀ p : ℕ, p.Prime → p ∣ h → (a*h-1)/x < p) :
    partialMu x (a*h) = -moebius (a*h) * partialMu ((a*h-1)/x) a := by
  rw [flip_sum hm hs hx, drop_factor ha hh hr]

end B33

#print axioms B33.flip_cut
#print axioms B33.flip_sum
#print axioms B33.drop_factor
#print axioms B33.flip_step
