import Mathlib

namespace B33
open Finset

/-- The admissible red sets form an interval of finite sets. -/
theorem red_blue_count {α : Type*} [DecidableEq α] (P A B : Finset α)
    (ha : A ⊆ P) (hb : B ⊆ P) :
    (Icc A (P \ B)).card * (2 ^ A.card * 2 ^ B.card) =
    if Disjoint A B then 2 ^ P.card else 0 := by
  have hiff : A ⊆ P \ B ↔ Disjoint A B := by
    rw [disjoint_left]
    exact ⟨fun h _ hx => (mem_sdiff.mp (h hx)).2,
      fun h _ hx => mem_sdiff.mpr ⟨ha hx,h hx⟩⟩
  split_ifs with h
  · have hs := hiff.mpr h
    have hm := card_le_card hs
    rw [card_Icc_finset hs, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hm,
      ← pow_add, card_sdiff_of_subset hb, Nat.sub_add_cancel (card_le_card hb)]
  · have he : ¬ A ≤ P \ B := fun hs => h (hiff.mp hs)
    have hn : Icc A (P \ B) = ∅ := by
      refine eq_empty_of_forall_notMem fun C hc => ?_
      exact he (le_trans (mem_Icc.mp hc).1 (mem_Icc.mp hc).2)
    rw [hn,card_empty,zero_mul]

theorem delta_fiber {a b h k l : ℤ} (ha : 0 < a)
    (he : h*b - k*a = h*b - l*a) : k = l := by
  exact mul_right_cancel₀ ha.ne' (by linarith)

/-- Squared spectral costs relative to the square of the admissible energy. -/
theorem spectral_budget {p q d j g : ℝ}
    (hp : q ≤ p) (hq : 7/16 ≤ q) (hw : p+q ≤ 1)
    (hg : 0 ≤ g)
    (hd' : d+g ≤ 1/16) (hj' : j+g ≤ 1/16) :
    let θ : ℝ := 7/32
    let w := p+q
    let u := d+j
    let h := w+u+g-1
    let v := u+h
    let m := max v (2*u)
    let cost := 2*u+3*h-(4+4*h-2*w)
    cost + θ*(1-g+v) + max (q+2*j+m+(p+2*d)) (1-g+v+2*u) ≤ -13/128 ∧
    cost + q+2*j+2*θ*(w+d)+(1-θ)*m+(1-2*θ)*(p+2*d) ≤ -13/128 ∧
    cost + 2*p+v+2*d ≤ -3/8 := by
  dsimp
  rw [add_max, max_le_iff]
  rcases le_total (d+j+(p+q+(d+j)+g-1)) (2*(d+j)) with h|h
  · rw [max_eq_right h]
    exact ⟨⟨by linarith,by linarith⟩,by linarith,by linarith⟩
  · rw [max_eq_left h]
    exact ⟨⟨by linarith,by linarith⟩,by linarith,by linarith⟩

theorem singleton_short {p q d j g : ℝ}
    (hp : q ≤ p) (hw : p+q ≤ 1) (hg : 0 ≤ g)
    (hd : d+g ≤ 1/16) (hj : j+g ≤ 1/16) (hs : d = 0 ∨ j = 0) :
    p + 5/2*q + 2*d + 3*j - 2 ≤ -1/16 := by
  rcases hs with h|h <;> linarith

end B33

#print axioms B33.red_blue_count
#print axioms B33.delta_fiber
#print axioms B33.spectral_budget
#print axioms B33.singleton_short
