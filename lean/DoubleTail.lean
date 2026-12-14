import Mathlib

namespace B33

theorem first_above (l : List ℝ) {x y : ℝ} (hl : x ≤ y)
    (hp : ∀ p ∈ l, p ≤ y) (h : y < x + l.sum) :
    ∃ u v : List ℝ, l = u ++ v ∧ y < x+u.sum ∧ x+u.sum ≤ 2*y := by
  induction l generalizing x with
  | nil => simp at h; exact (not_lt_of_ge hl h).elim
  | cons a l ih =>
    have ha := hp a (by simp)
    rcases lt_or_ge y (x+a) with hc|hc
    · refine ⟨[a], l, rfl, ?_⟩
      simp only [List.sum_cons, List.sum_nil, add_zero]
      exact ⟨hc, by linarith⟩
    · rw [List.sum_cons, ← add_assoc] at h
      obtain ⟨u,v,e,h₁,h₂⟩ := ih hc
        (fun p hp' => hp p (List.mem_cons_of_mem _ hp')) h
      exact ⟨a::u,v,by rw [e]; rfl,by simpa only [List.sum_cons,add_assoc] using h₁,
        by simpa only [List.sum_cons,add_assoc] using h₂⟩

theorem tail_complement {u k : ℝ} (hu : 0.05849 ≤ u) (hu' : u ≤ 1/16)
    (hk : 0.02084 < k) (hk' : k < 0.0237) :
    0.0237 ≤ u-k ∧ u-k ≤ 0.0417 := by
  constructor <;> linarith

theorem tail_spectrum {q t i l : ℝ}
    (hq : 0.5039 ≤ q) (hu : q ≤ 0.5098)
    (ht : 0.0255 ≤ t) (ht' : t ≤ 1/16) (hi : 0.0255 ≤ i) (hi' : i ≤ 1/16)
    (hs : (i ≤ 0.0585 ∧ l = 0) ∨
      (0.0585 ≤ t ∧ t ≤ 0.0614 ∧ 0.0193 ≤ l ∧ l ≤ 0.0387) ∨
      (0.0614 ≤ t ∧ 0.0237 ≤ l ∧ l ≤ 0.0417)) :
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i-l
    let v := h+y+t
    h-y ≤ -0.00009 ∧ 2*h-q ≤ -0.09 ∧ (7/32)*v ≤ h-0.005 ∧
      2*(h+y-q)-l+7/64+(1/2-2*y)/2+(v-2*y) ≤ -0.00012 := by
  dsimp
  rcases hs with ⟨_,_⟩|⟨_,_,_,_⟩|⟨_,_,_⟩ <;>
    refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem split_scales {T J L Q H n : ℝ} (ht : 0 < T) (hj : 0 < J)
    (hl : 0 < L) (hq : 0 < Q) (hn : 0 < n) (hh : H = Q^2*J^2*T/n) :
    let R := (T*J/L)^2
    let S := (T*J)^2
    let Y := T^2*J^2/L
    let M := S/L
    let N := H*Y*T
    M^2 = R*S ∧ R*S = Y^2 ∧ M*N*n = S^2*Q^2*R ∧ N*n = Q^2*L*Y^2 := by
  dsimp
  rw [hh]
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp

theorem tail_cofactor {a r : ℝ} (hr : 0.0387 < r) (h : a+r ≤ 1/16) :
    a < 0.0238 ∧ a < r ∧ (0.0417 < r → a < 0.0208) := by
  refine ⟨by linarith, by linarith, fun _ => by linarith⟩

end B33

#print axioms B33.first_above
#print axioms B33.tail_complement
#print axioms B33.tail_spectrum
#print axioms B33.split_scales
#print axioms B33.tail_cofactor
