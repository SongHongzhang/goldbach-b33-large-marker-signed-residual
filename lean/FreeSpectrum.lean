import FreeCofactor

namespace B33

theorem free_budget {q t i : ℝ} (hq : 0.5039 ≤ q)
    (ht : 0.0278 ≤ t) (ht' : t ≤ 1/16) (hi : 0.03 ≤ i) (hi' : i ≤ 1/16)
    (hp : (q ≤ 0.5138 ∧ (i ≤ 0.0556 ∨ t ≤ 0.0525)) ∨
          (q ≤ 0.5098 ∧ (i ≤ 0.0585 ∨ t ≤ 0.0565))) :
    let h := 2*q+2*i+t-1
    let y := 2*t+2*i
    let v := h+y+t
    h-y ≤ -0.0002 ∧ 2*h-q < -0.08 ∧ (7/32)*v < h-0.01 ∧
      2*(h+y-q)+7/64+(1/2-2*y)/2+(v-2*y) ≤ -0.0004 := by
  dsimp
  rcases hp with ⟨_, _|_⟩|⟨_, _|_⟩ <;>
    refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem select_free_factor {v τ r s : ℝ}
    (hp : (v = 0.0556 ∧ τ = 0.01) ∨ (v = 0.0585 ∧ τ = 0.006))
    (hd : v < r+s) (hu : r+s ≤ 1/16)
    (hr : τ < r) (hr' : r ≤ 0.03135) :
    2*τ < 0.03135 ∧ (0.0278 ≤ r ∧ r ≤ 1/16-τ ∨
      0.0278 ≤ s ∧ s ≤ 1/16-τ) := by
  rcases hp with ⟨rfl, rfl⟩|⟨rfl, rfl⟩ <;>
    constructor
  all_goals try (norm_num; done)
  all_goals
    rcases le_total 0.0278 r with h|h
    · left; constructor <;> linarith
    · right; constructor <;> linarith

theorem two_small_factors {r s : ℝ} (h : r+s ≤ 1/16) :
    r ≤ 0.03135 ∨ (0.03135 < r ∧ s ≤ 0.03135) := by
  rcases le_or_gt r 0.03135 with h'|h'
  · exact Or.inl h'
  exact Or.inr ⟨h', by linarith⟩

theorem two_way_shrink {x y t i : ℝ}
    (ht : t ≤ 1/16) (hi : i ≤ 1/16)
    (h₁ : 4*x+y ≤ 0.0236+6*(i-1/16)+4*(t-1/16))
    (h₂ : 4*y+x ≤ 0.0236+6*(t-1/16)+4*(i-1/16)) :
    x+y ≤ 0.00944 := by
  linarith

open ArithmeticFunction in
theorem free_difference {m T R : ℕ} (ht : T < m) (hr : m ≤ R*R) :
    let μ := (moebius : ArithmeticFunction ℝ)
    let Z := (zeta : ArithmeticFunction ℝ)
    let w := cut T μ
    let g := 1-w*Z
    let h := μ-w
    μ m + (cut T (μ*μ)*Z) m =
      (cut R g*h+(g-cut R g)*cut R h) m - ((w*w-cut T (μ*μ))*Z) m := by
  intro μ Z w g h
  rw [← no_two_long hr g h]
  have hw : w m = 0 := by
    change (if m ≤ T then μ m else 0) = 0
    exact ite_eq_right (not_le.mpr ht)
  have hmu : μ m = (w+w-w*w*Z+g*h) m :=
    congrArg (fun z : ArithmeticFunction ℝ => z m) (mu_free_split w)
  rw [add_apply, sub_apply, add_apply, hw] at hmu
  rw [sub_mul (w*w) (cut T (μ*μ)) Z, sub_apply (w*w*Z)]
  linarith

end B33

#print axioms B33.free_budget
#print axioms B33.select_free_factor
#print axioms B33.two_small_factors
#print axioms B33.two_way_shrink
#print axioms B33.free_difference
