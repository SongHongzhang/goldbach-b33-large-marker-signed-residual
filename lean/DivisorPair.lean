import Mathlib

namespace B33

open ArithmeticFunction

theorem dp_factor {p r : ℕ} (hp : p.Prime) :
    moebius (p*r) = if p ∣ r then 0 else -moebius r := by
  by_cases h : p ∣ r
  · rw [ite_eq_left h, moebius_eq_zero_of_not_squarefree]
    intro hs
    exact hp.not_isUnit (hs p (Nat.mul_dvd_mul_left p h))
  · rw [ite_eq_right h, isMultiplicative_moebius.map_mul_of_coprime
      (hp.coprime_iff_not_dvd.mpr h), moebius_apply_prime hp, neg_one_mul]

theorem dp_pair {p m : ℕ} (hp : p.Prime) (hm : p ∣ m) (b : ℕ) :
    (∑ d ∈ m.divisors, if d ≤ b then moebius d else 0) =
      ∑ r ∈ m.divisors, if ¬ p ∣ r ∧ r ≤ b ∧ b < p*r then moebius r else 0 := by
  let f := fun d => if d ≤ b then moebius d else 0
  have hsum : (∑ d ∈ m.divisors.filter (fun d => p ∣ d), f d) =
      ∑ r ∈ m.divisors.filter (fun r => p*r ∣ m), f (p*r) := by
    symm
    refine Finset.sum_bij (fun r _ => p*r) ?_ ?_ ?_ (by intros; rfl)
    · intro r hr
      obtain ⟨hr,hpr⟩ := Finset.mem_filter.mp hr
      exact Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr
        ⟨hpr,(Nat.mem_divisors.mp hr).2⟩, dvd_mul_right p r⟩
    · exact fun _ _ _ _ he => Nat.eq_of_mul_eq_mul_left hp.pos he
    · intro d hd
      obtain ⟨hd,rfl'⟩ := Finset.mem_filter.mp hd
      obtain ⟨r,rfl⟩ := rfl'
      obtain ⟨hpr,hn⟩ := Nat.mem_divisors.mp hd
      exact ⟨r,Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr
        ⟨dvd_trans (dvd_mul_left r p) hpr,hn⟩,hpr⟩,rfl⟩
  change (∑ d ∈ m.divisors, f d) = _
  rw [← Finset.sum_filter_add_sum_filter_not m.divisors (fun d => p ∣ d) f, hsum,
    Finset.sum_filter, Finset.sum_filter, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun r hr => ?_
  dsimp only [f]
  rw [dp_factor hp]
  by_cases h : p ∣ r
  · simp [h]
  · have h' := (hp.coprime_iff_not_dvd.mpr h).mul_dvd_of_dvd_of_dvd
        hm (Nat.mem_divisors.mp hr).1
    have hle : r ≤ p*r := by simpa using Nat.mul_le_mul_right r hp.one_le
    simp only [h,h',ite_true,ite_false,not_false_eq_true,true_and]
    split_ifs <;> omega

theorem dp_window {u v h x y : ℝ} (hu : 0.08555 < u)
    (hu' : u ≤ 0.12495) (hv : v ≤ 1.0855) (hh : h = v+x+y-1)
    (hx : x ≤ 0.0625) (hy : y ≤ 0.0625) :
    h+0.00005 < u+x+y ∧ u+x+y ≤ 0.24995 := by constructor <;> linarith

theorem dp_edge {r t : ℝ} (hr : 0.12495 < r+t) (ht : t ≤ 0.0394) :
    0.08555 < r := by linarith

theorem dp_mixed (a b x y : ℝ) :
    a*b-(a-x)*(b-y) = x*b+a*y-x*y := by ring

theorem dp_external {x y r s : ℝ} (hx : x ≤ 0.0625) (hy : y ≤ 0.0625)
    (hr : r ≤ 0.12495) (hs : s ≤ 0.12495) :
    r+s+x+y ≤ 0.3749 := by linarith

end B33

#print axioms B33.dp_factor
#print axioms B33.dp_pair
#print axioms B33.dp_window
#print axioms B33.dp_edge
#print axioms B33.dp_mixed
#print axioms B33.dp_external
