import Mathlib

namespace B33

theorem rough_windows {l h i j t : ℝ} (hs : h ≤ 0.0778+i+j)
    (hi' : i ≤ 1/16) (hj' : j ≤ 1/16)
    (hl : (0.0781 ≤ l ∧ l ≤ t-0.125) ∨
      (0.14035 ≤ l ∧ l ≤ t-0.0625) ∨ (0.20285 ≤ l ∧ l ≤ t)) :
    ∃ w ∈ ({0,i,i+j} : Set ℝ), h+0.00005 ≤ l+w ∧ l+w ≤ t := by
  rcases hl with h1|h2|h3
  · exact ⟨i+j,by simp,by linarith,by linarith⟩
  · exact ⟨i,by simp,by linarith,by linarith⟩
  · exact ⟨0,by simp,by linarith,by linarith⟩

theorem rough_high {a y u : ℝ} (ha : 0.6145 < a)
    (hy : a+y ≤ 1.2028) (hu : u ≤ 0.2564) :
    0.0262 < a-y ∧ 2*u-0.5-(a-y)/2+max 0 (0.25-u) < -0.0003 := by
  rw [max_def]
  split <;> constructor <;> linarith

theorem rough_prefix {a s t : ℝ} (ht : 0.24995 ≤ t)
    (ha : a ≤ 0.046) (hs : s < 0.0781) :
    a+s < t-0.125 ∧ 0.14035+a < t-0.0625 ∧ 0.20285+a < t := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem rough_short {a l i : ℝ} (ha : a ≤ 0.6145)
    (hi : i ≤ 0.0625) (hl : l < 0.0154) :
    1.5*a+i+l < 0.99965 := by
  linarith

theorem rough_lift {x r : ℝ} (hu : x < 0.14035)
    (hr' : r < 0.0781)
    (h1 : x+r < 0.14035 ∨ 0.1939 < x+r)
    (h2 : x+r < 0.20285 ∨ 0.2564 < x+r) :
    x+r < 0.14035 ∨ (0.1939 < x+r ∧ x+r < 0.20285) := by
  rcases h1 with h|h
  · exact Or.inl h
  · exact Or.inr ⟨h, by rcases h2 with h2|h2 <;> linarith⟩

theorem rough_four {m : ℝ} {x y : ℕ}
    (hm : 0.552 < m) (hu : m < 0.57975)
    (hl : x*0.1314+y*0.1939 ≤ m)
    (hr : m ≤ x*0.14035+y*0.20285) :
    x = 4 ∧ y = 0 ∧ m ≤ 0.5614 := by
  have hy : y < 3 := by
    by_contra! h
    have he : (3 : ℝ) ≤ y := by exact_mod_cast h
    linarith [Nat.cast_nonneg (α := ℝ) x]
  interval_cases y <;> norm_num at *
  · have h : x = 4 := by
      by_contra hh
      have hx : x ≤ 3 ∨ 5 ≤ x := by omega
      rcases hx with hx|hx
      · have : (x : ℝ) ≤ 3 := by exact_mod_cast hx
        linarith
      · have : (5 : ℝ) ≤ x := by exact_mod_cast hx
        linarith
    exact ⟨h, by rw [h] at hr; norm_num at hr; linarith⟩
  · have hx : x ≤ 2 ∨ 3 ≤ x := by omega
    rcases hx with hx|hx
    · have : (x : ℝ) ≤ 2 := by exact_mod_cast hx
      linarith
    · have : (3 : ℝ) ≤ x := by exact_mod_cast hx
      linarith
  · have hx : x ≤ 1 ∨ 2 ≤ x := by omega
    rcases hx with hx|hx
    · have : (x : ℝ) ≤ 1 := by exact_mod_cast hx
      linarith
    · have : (2 : ℝ) ≤ x := by exact_mod_cast hx
      linarith

theorem rough_typeI {m i j l : ℝ} (hu : m+l ≤ 0.5614)
    (hi : i ≤ 0.0625) (hj : j ≤ 0.0625) (hl : 0 ≤ l) :
    1.5*(m+i)+j+l ≤ 0.99835 := by linarith

theorem rough_long {m i j l w : ℝ} (hm : m < 0.5708)
    (hi : i ≤ 0.0625) (hj : j ≤ 0.0625)
    (hl : l < 0.00895) (hw : 0.2564 < w) :
    m+i+j+l-w < 0.44835 ∧ 2*(m+i)+l+j-1 < 0.3381 := by
  constructor <;> linarith

end B33

#print axioms B33.rough_windows
#print axioms B33.rough_high
#print axioms B33.rough_prefix
#print axioms B33.rough_short
#print axioms B33.rough_lift
#print axioms B33.rough_four
#print axioms B33.rough_typeI
#print axioms B33.rough_long
