import DivisorPair
namespace B33
open Finset ArithmeticFunction
open scoped Classical

def WindowBound (m J : ℕ) : Prop := ∀ p B : ℕ, p.Prime →
  (m.divisors.filter fun d => Squarefree d ∧ d ≤ B ∧ B < p*d ∧
    ∀ q : ℕ, q.Prime → q ∣ d → p ≤ q).card ≤ J

theorem bound_prefix {m a J : ℕ} (hm : 0 < m) (ha : a ∣ m) (ha1 : a ≠ 1)
    (h : WindowBound m J) (B : ℕ) :
    |∑ d ∈ a.divisors, if d ≤ B then moebius d else 0| ≤ (J : ℤ) := by
  let p := a.minFac
  have hp : p.Prime := Nat.minFac_prime ha1
  rw [dp_pair hp (Nat.minFac_dvd a)]
  let s := a.divisors.filter (fun d => ¬ p ∣ d ∧ d ≤ B ∧ B < p*d)
  rw [← sum_filter]
  calc
    _ ≤ ∑ d ∈ s, |moebius d| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ d ∈ s, if Squarefree d then (1:ℤ) else 0 := by
      refine sum_le_sum fun d _ => ?_
      by_cases hd : Squarefree d
      · simp [hd, moebius_apply_of_squarefree hd]
      · simp [hd, moebius_eq_zero_of_not_squarefree hd]
    _ = ((s.filter Squarefree).card : ℤ) := by simp
    _ ≤ _ := by
      apply Int.ofNat_le.mpr
      refine le_trans (card_le_card ?_) (h p B hp)
      intro d hd
      obtain ⟨hd,hs⟩ := mem_filter.mp hd
      obtain ⟨hd,_,h1,h2⟩ := mem_filter.mp hd
      have hd' := (Nat.mem_divisors.mp hd).1
      exact mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨hd'.trans ha,hm.ne'⟩,hs,h1,h2,
        fun q hq hqd => Nat.minFac_le_of_dvd hq.two_le (hqd.trans hd')⟩

theorem two_windows {x p d H : ℕ} (hx : x ≤ p) (hp : 0 < p)
    (h : d ≤ H ∧ H < x*p*d) :
    (d ≤ H ∧ H < p*d) ∨ (d ≤ H/p ∧ H/p < p*d) := by
  by_cases hb : H < p*d
  · exact Or.inl ⟨h.1,hb⟩
  right
  constructor
  · rw [Nat.le_div_iff_mul_le hp, mul_comm]
    exact le_of_not_gt hb
  · apply lt_of_not_ge
    intro he
    have h' := (Nat.le_div_iff_mul_le hp).mp he
    apply h.2.not_ge
    calc
      _ ≤ p*p*d := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hx)
      _ = p*d*p := by ring
      _ ≤ H := h'

theorem divisors_join {a l j d j' d' : ℕ} (hc : Nat.Coprime a l)
    (hj : j ∣ a) (hd : d ∣ l) (hj' : j' ∣ a) (hd' : d' ∣ l)
    (hp : 0 < j) (he : j*d = j'*d') : j = j' ∧ d = d' := by
  have h1 : j ∣ j' := ((hc.coprime_dvd_left hj).coprime_dvd_right hd').dvd_of_dvd_mul_right
    (he ▸ dvd_mul_right j d)
  have h2 : j' ∣ j := ((hc.coprime_dvd_left hj').coprime_dvd_right hd).dvd_of_dvd_mul_right
    (he.symm ▸ dvd_mul_right j' d')
  have eq := Nat.dvd_antisymm h1 h2
  exact ⟨eq,Nat.eq_of_mul_eq_mul_left hp (by rw [he,eq])⟩

#print axioms bound_prefix
#print axioms two_windows
#print axioms divisors_join
end B33
