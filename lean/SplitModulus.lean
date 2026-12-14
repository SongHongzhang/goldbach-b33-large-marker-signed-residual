import Mathlib

namespace B33

/-- Choosing a prefix among small prime factors cannot overshoot the square. -/
theorem prefix_crossing {x p y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hl : x ≤ y) (hp : p ≤ y) (hc : y < x*p) :
    y < x*p ∧ x*p ≤ y^2 := by
  exact ⟨hc, by rw [sq]; exact (mul_le_mul_of_nonneg_left hp hx).trans (mul_le_mul_of_nonneg_right hl hy)⟩

theorem small_prefix (l : List ℝ) {x y : ℝ} (hx : 0 ≤ x) (hl : x ≤ y)
    (hp : ∀ p ∈ l, 0 ≤ p ∧ p ≤ y) (h : y < x * l.prod) :
    ∃ u v : List ℝ, l = u ++ v ∧ y < x*u.prod ∧ x*u.prod ≤ y^2 := by
  induction l generalizing x with
  | nil => simp at h; exact (not_lt_of_ge hl h).elim
  | cons a l ih =>
    obtain ⟨ha,ha'⟩ := hp a (by simp)
    rcases lt_or_ge y (x*a) with hc|hc
    · refine ⟨[a], l, rfl, ?_⟩
      simpa using prefix_crossing hx (hx.trans hl) hl ha' hc
    · rw [List.prod_cons, ← mul_assoc] at h
      obtain ⟨u,v,e,h₁,h₂⟩ := ih (mul_nonneg hx ha) hc
        (fun p hp' => hp p (List.mem_cons_of_mem _ hp')) h
      exact ⟨a::u,v,by rw [e]; rfl,by simpa only [List.prod_cons,mul_assoc] using h₁,
        by simpa only [List.prod_cons,mul_assoc] using h₂⟩

theorem split_budget {q l i j t : ℝ}
    (hq : 7/16 ≤ q) (hq' : q ≤ 0.498) (hj : j ≤ 1/16)
    (ht' : t ≤ 0.05855)
    (hl : 0 ≤ l) (hl' : l ≤ t+0.0038)
    (hi' : l+i ≤ 1/16)
    (hsel : i = 0 ∨ t+0.0038 ≤ 2*l) :
    let θ : ℝ := 7/32
    let p := q+l
    let w := 2*q+l
    let h := w+i+j+t-1
    let y := i+j+2*t
    let r := 2*t+2*i
    let s := 2*t+2*j
    let v := h+y+t
    let m := max v (r+s)
    let E := 2*(h+y)-2*(w+2*y)
    let F := E+θ+max 0 (θ*v-h)
    h-y ≤ -0.0002 ∧ 0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r ≤ -0.0002 ∧ F+1+v+r+s ≤ -0.0002 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) ≤ -0.0002 ∧
    E+2*p+v+r ≤ -0.0002 := by
  dsimp
  rcases le_total (2*q+l+i+j+t-1+(i+j+2*t)+t) (2*t+2*i+(2*t+2*j)) with hm|hm
  · rw [max_eq_right hm]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      rcases hsel with hs|hs <;> linarith
  · rw [max_eq_left hm]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      rcases hsel with hs|hs <;> linarith

theorem split_join {q : ℝ} (hq : q ≤ 0.498) :
    2*q+6*0.047 < 41/32 ∧ 2*q+1/16 < 1+0.05855 ∧
    4*q+6*(1/16) < 77/32 ∧ 2*q+6*(1/16) < 47/32 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem split_remainder {r t i : ℝ}
    (ht : 0.047 ≤ t) (hr : t+0.0038 < r) (hi : r+i ≤ 1/16) :
    i < 0.0117 ∧ 1/16 < 2*r := by
  constructor <;> linarith

end B33

#print axioms B33.prefix_crossing
#print axioms B33.small_prefix
#print axioms B33.split_budget
#print axioms B33.split_join
#print axioms B33.split_remainder
