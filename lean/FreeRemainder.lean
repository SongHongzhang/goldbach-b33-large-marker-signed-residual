import Mathlib

namespace B33

theorem fr_split {x : ℝ} (hx : 0.05255 < x ∧ x < 0.08555) :
    0.042775 < x ∧ x < 2*0.042775 := by constructor <;> linarith

theorem fr_step {x y l : ℝ} (hx : l < x) (hs : x-y ≤ 0.042775)
    (hy : y < l-0.05255 ∨ l < y) : l < y := by
  rcases hy with h|h <;> linarith

theorem fr_strip {x y a b l : ℝ} (hx : l < x ∧ x < l+0.00995)
    (ha : a ≤ 0.042775) (hb : b ≤ 0.042775) (hy : y = x-a-b)
    (h₁ : x-a < l-0.05255 ∨ l < x-a) (h₂ : y < l-0.05255 ∨ l < y) :
    l < y ∧ a+b < 0.00995 := by
  have h := fr_step hx.1 (by linarith : x-(x-a) ≤ 0.042775) h₁
  have h' := fr_step h (by linarith : x-a-y ≤ 0.042775) h₂
  exact ⟨h', by linarith⟩

theorem fr_sizes {v w : ℝ} (hl : 0.1381 < v+w) (hw : w < 0.08555) :
    0.05255 < v := by linarith

theorem fr_y {v w c : ℝ} (hl : 0.2006 < v+w) (hw : 0.1381 < w ∧ w < 0.14805)
    (hu : c+v+w < 0.21055) :
    0.05255 < v ∧ c+v < 0.07245 := by constructor <;> linarith

theorem fr_restore {v c : ℝ} (hv : v < 0.08555) (hc : c < 0.00995)
    (h : 0.08555 ≤ v+c) : 0.08555 ≤ v+c ∧ v+c ≤ 0.1381 := by
  constructor <;> linarith

theorem fr_all {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a+b < 0.00995) :
    a ≤ 0.042775 ∧ b ≤ 0.042775 := by constructor <;> linarith

theorem fr_center {u v m a b c : ℝ} (h₁ : u < a) (h₂ : a+c < v)
    (h₃ : u+m < a+b) (h₄ : a+b+c < v+m) :
    |b-m| < v-u-c := by rw [abs_lt]; constructor <;> linarith

theorem fr_test :
    (0.577:ℝ)+0.5085+2*0.0624-1 = 0.2103 ∧
    (0.1425:ℝ)+0.0624 < 0.21035 ∧ 0.2631 < (0.1425:ℝ)+2*0.0624 ∧
    (0.205:ℝ) < 0.21035 ∧ 0.2631 < (0.205:ℝ)+0.0624 ∧
    (0.0715:ℝ)+2*0.0624 < 0.21035 ∧
    (1.2103:ℝ)-0.289-0.366 = 0.5553 ∧
    (0.6394:ℝ)-0.366 = 0.2734 ∧ (0.5709:ℝ)-0.289 = 0.2819 := by norm_num

end B33

#print axioms B33.fr_split
#print axioms B33.fr_step
#print axioms B33.fr_strip
#print axioms B33.fr_sizes
#print axioms B33.fr_y
#print axioms B33.fr_restore
#print axioms B33.fr_all
#print axioms B33.fr_center
#print axioms B33.fr_test
