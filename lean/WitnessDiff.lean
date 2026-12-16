import Mathlib

namespace B33

open Set

def shiftedDiff : List ℝ → (ℝ → ℝ) → ℝ → ℝ
  | [], f => f
  | a :: l, f => fun x => shiftedDiff l f (x+a) - shiftedDiff l f x

theorem shifted_deriv (l : List ℝ) (f g : ℝ → ℝ) (x : ℝ)
    (hl : ∀ t ∈ l, 0 < t)
    (h : ∀ y ∈ Icc x (x+l.sum), HasDerivAt f (g y) y) :
    HasDerivAt (shiftedDiff l f) (shiftedDiff l g x) x := by
  induction l generalizing x with
  | nil => exact h x (by simp)
  | cons a l ih =>
    simp only [List.forall_mem_cons] at hl
    simp only [List.sum_cons] at h
    have ha := ih (x+a) hl.2 (by
      intro y hy
      apply h
      exact ⟨by linarith [hy.1,hl.1],by linarith [hy.2]⟩)
    have hb := ih x hl.2 (by
      intro y hy
      exact h y ⟨hy.1,by linarith [hy.2,hl.1]⟩)
    have hd : HasDerivAt (fun y => shiftedDiff l f (y+a)) (shiftedDiff l g (x+a)) x := by
      simpa [Function.comp_def] using ha.comp x ((hasDerivAt_id' x).add_const a)
    exact hd.sub hb

theorem shifted_mvt (l : List ℝ) (F : ℕ → ℝ → ℝ) (x : ℝ)
    (hl : ∀ t ∈ l, 0 < t)
    (h : ∀ k : ℕ, ∀ y ∈ Icc x (x+l.sum), HasDerivAt (F k) (F (k+1) y) y) :
    ∃ c ∈ Icc x (x+l.sum), shiftedDiff l (F 0) x = l.prod * F l.length c := by
  induction l generalizing F x with
  | nil => exact ⟨x, by simp, by simp [shiftedDiff]⟩
  | cons a l ih =>
    simp only [List.forall_mem_cons] at hl
    simp only [List.sum_cons] at h ⊢
    have hd : ∀ y ∈ Icc x (x+a),
        HasDerivAt (shiftedDiff l (F 0)) (shiftedDiff l (F 1) y) y := by
      intro y hy
      apply shifted_deriv l _ _ y hl.2
      intro z hz
      exact h 0 z ⟨hy.1.trans hz.1, by linarith [hy.2,hz.2]⟩
    obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope (shiftedDiff l (F 0))
      (shiftedDiff l (F 1)) (lt_add_of_pos_right x hl.1)
      (fun y hy => (hd y hy).continuousAt.continuousWithinAt)
      (fun y hy => hd y (Ioo_subset_Icc_self hy))
    obtain ⟨c,hc,he'⟩ := ih (fun k => F (k+1)) t hl.2 (by
      intro k y hy
      exact h (k+1) y ⟨ht.1.le.trans hy.1, by linarith [hy.2,ht.2]⟩)
    refine ⟨c, ⟨ht.1.le.trans hc.1, by linarith [hc.2,ht.2]⟩, ?_⟩
    rw [add_sub_cancel_left, eq_div_iff hl.1.ne'] at he
    change shiftedDiff l (F 1) t = l.prod * F (l.length+1) c at he'
    simp only [shiftedDiff, List.prod_cons, List.length_cons]
    rw [← he, he']
    ring

theorem witness_partial {x A : ℝ} (hx : 0 < x) (ha : x < A) :
    1/(x*(A-x)) = (1/x+1/(A-x))/A := by
  have hp : 0 < A := hx.trans ha
  have hd : 0 < A-x := sub_pos.mpr ha
  field_simp
  ring

theorem witness_logs {v s w : ℝ} (hv : 1/3 ≤ v) (hs : s ≤ 0.001)
    (hw : 0.057525 ≤ w) (hu : w ≤ 0.063) :
    0.05 < w ∧ 0.25 < v-s-w := by constructor <;> linarith

#print axioms shifted_deriv
#print axioms shifted_mvt
#print axioms witness_partial
#print axioms witness_logs
end B33
