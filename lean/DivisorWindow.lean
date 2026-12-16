import Mathlib

namespace B33

def FirstCut (a lo : ℝ) (u : List ℝ) : Prop :=
  lo ≤ a + u.sum ∧
    ∀ w t : List ℝ, u = w ++ t → t ≠ [] → a + w.sum < lo

theorem window_prefix {lo hi a : ℝ} (xs : List ℝ)
    (hstep : ∀ x ∈ xs, x ≤ hi - lo) (ha : a ≤ hi)
    (hs : lo ≤ a + xs.sum) :
    ∃ u v : List ℝ, xs = u ++ v ∧ FirstCut a lo u ∧ a + u.sum ≤ hi := by
  induction xs generalizing a with
  | nil =>
    refine ⟨[], [], rfl, ⟨hs, ?_⟩, by simpa⟩
    intro w t h ht
    exact (ht (List.append_eq_nil_iff.mp h.symm).2).elim
  | cons x xs ih =>
    by_cases h : lo ≤ a
    · refine ⟨[], x :: xs, rfl, ⟨by simpa, ?_⟩, by simpa⟩
      intro w t he ht
      exact (ht (List.append_eq_nil_iff.mp he.symm).2).elim
    have hx := hstep x (by simp)
    rw [List.sum_cons, ← add_assoc] at hs
    obtain ⟨u, v, heq, ⟨hl, hmin⟩, hu⟩ :=
      ih (a := a+x) (fun y hy => hstep y (by simp [hy])) (by linarith) hs
    refine ⟨x :: u, v, by simp [heq], ⟨by simpa [add_assoc] using hl, ?_⟩,
      by simpa [add_assoc] using hu⟩
    intro w t he ht
    cases w with
    | nil => simpa using (lt_of_not_ge h)
    | cons y w =>
      simp only [List.cons_append, List.cons.injEq] at he
      obtain ⟨rfl, he⟩ := he
      simpa [add_assoc] using hmin w t he ht

theorem window_unique {lo a : ℝ} {u v w t : List ℝ} (he : u ++ v = w ++ t)
    (hu : FirstCut a lo u) (hw : FirstCut a lo w) : u = w ∧ v = t := by
  rcases List.append_eq_append_iff.mp he with ⟨s, e, f⟩ | ⟨s, e, f⟩
  · have hs : s = [] := by
      by_contra h
      exact (not_lt.mpr hu.1) (hw.2 u s e h)
    simp [e, f, hs]
  · have hs : s = [] := by
      by_contra h
      exact (not_lt.mpr hw.1) (hu.2 w s e h)
    simp [e, f, hs]

theorem window_possible {a lo hi z s : ℝ} (hz : 0 ≤ z) (hs : z ≤ s)
    (h1 : lo ≤ a+z) (h2 : a+z ≤ hi) : a ≤ hi ∧ lo ≤ a+s := by
  constructor <;> linarith

theorem window_reach {a z : ℝ} (ha : a < 22) (hz : z ≤ 4) : a+z < 26 := by
  linarith

theorem window_large {k : ℕ} {x : ℝ} (h : 4*(k:ℝ) ≤ x) (hx : x < 113) :
    k ≤ 28 := by
  by_contra hn
  have hn' : (29:ℝ) ≤ (k:ℝ) := by exact_mod_cast (show 29 ≤ k by omega)
  linarith

#print axioms window_prefix
#print axioms window_unique
#print axioms window_possible
#print axioms window_reach
#print axioms window_large
end B33
