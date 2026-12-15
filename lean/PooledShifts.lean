import Mathlib

namespace B33
open Finset

theorem ps_shift {g M r : ℕ} (hc : Nat.Coprime g M) :
    g ∣ r*M ↔ g ∣ r :=
  ⟨hc.dvd_of_dvd_mul_right, fun h => dvd_mul_of_dvd_left h _⟩

theorem ps_reduce {g M l : ℕ} (hg : 0 < g) :
    (g*l)*M/g = l*M := by
  rw [mul_assoc, Nat.mul_div_cancel_left _ hg]

theorem ps_fibres {T U : ℕ} (m : ℕ) (hm : 0 < m) :
    (((range T) ×ˢ (range U)).filter (fun p => p.1 * p.2 = m)).card ≤
      m.divisors.card := by
  apply card_le_card_of_injOn Prod.fst
  · intro p hp
    have he := (mem_filter.mp hp).2
    exact Nat.mem_divisors.mpr ⟨⟨p.2, he.symm⟩, hm.ne'⟩
  · intro p hp q hq h
    have ep := (mem_filter.mp hp).2
    have eq := (mem_filter.mp hq).2
    change p.1 = q.1 at h
    have hpos : 0 < p.1 := Nat.pos_of_ne_zero fun hz => by
      rw [hz,zero_mul] at ep
      exact hm.ne' ep.symm
    rw [← h] at eq
    exact Prod.ext h (Nat.eq_of_mul_eq_mul_left hpos (ep.trans eq.symm))

theorem ps_lengths (P A W B M L : ℝ) (hp : P ≠ 0) (hl : L ≠ 0)
    (hm : M ≠ 0) (r s : ℝ) (he : r*s = (A*B)^2/L) :
    (W*s/P)*(P*A*W*B/M*(A*B/L))*M = (W*s)^2*r := by
  rw [show (W*s)^2*r = W^2*s*(r*s) by ring, he]
  field_simp

theorem ps_exponent {a y u t : ℝ} (hu : u ≤ 1/8)
    (hh : 0 ≤ a+y-1+t-u) :
    (a+y-1)+u-(a+y-u)/2-t+max 0 ((y-a)/2)+7/128+
      max 0 (1/2-2*u)/4+3/2*max 0 (a+y-1+t-u) =
    (max a y+y)/2+u-0.8203125 + 3/2*(a+y-1-u)+t/2 := by
  rw [max_eq_right hh, max_eq_right (show (0:ℝ) ≤ 1/2-2*u by linarith)]
  simp only [max_def]
  split_ifs <;> linarith

theorem ps_cost {a y u v t : ℝ} (ha : a ≤ 0.573975)
    (hy : y ≤ 0.573975) (hv : v ≤ 1/16)
    (hh : a+y-1-u ≤ 0.02295) (ht : 0.02295 < t) (ht' : t ≤ 0.11) :
    a+y-1-u-t < 0 ∧ 2*(a+y-1)-y+v ≤ -0.215575 ∧
    (max a y+y)/2+u-0.8203125 + 3/2*(a+y-1-u)+t/2 ≤ -0.0319125 := by
  rw [max_def]
  split <;> refine ⟨?_,?_,?_⟩
  all_goals linarith

theorem ps_cover {c : ℝ} (hc : c < 0.97705) :
    c < 0.488525*42/23 ∨ (0.02295 < 1-c ∧ 1-c < 0.11) := by
  by_cases h : c < 0.488525*42/23
  · exact Or.inl h
  · exact Or.inr ⟨by linarith, by linarith⟩

end B33

#print axioms B33.ps_shift
#print axioms B33.ps_reduce
#print axioms B33.ps_fibres
#print axioms B33.ps_lengths
#print axioms B33.ps_exponent
#print axioms B33.ps_cost
#print axioms B33.ps_cover
