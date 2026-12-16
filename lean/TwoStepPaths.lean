import Mathlib

namespace B33

theorem tp_elim {q r u t b c d r' v t' b' : ℤ}
    (h : q ∣ r*b+d*u*c+t) (k : q ∣ r'*b'+d*v*c+t') :
    q ∣ r*v*b-r'*u*b'+(t*v-t'*u) := by
  obtain ⟨i,hi⟩ := h
  obtain ⟨j,hj⟩ := k
  use i*v-j*u
  linear_combination v*hi-u*hj

theorem tp_inverse {q r s t b c a : ℤ} (h : q ∣ r*b+s*c+t) (e : q ∣ b*a-1) :
    q ∣ t*a+s*(c*a)+r := by
  obtain ⟨i,hi⟩ := h
  obtain ⟨j,hj⟩ := e
  use i*a-r*j
  linear_combination a*hi-r*hj

theorem tp_product {x y z w q b a : ℤ} (h : q ∣ b*z-x)
    (k : q ∣ a*w-y) (e : q ∣ b*a-1) : q ∣ x*y-z*w := by
  obtain ⟨i,hi⟩ := h
  obtain ⟨j,hj⟩ := k
  obtain ⟨l,hl⟩ := e
  use l*z*w-i*y-b*z*j
  linear_combination z*w*hl-y*hi-b*z*hj

theorem tp_fourier {j m r s : ℝ} (hr : r ≤ m) (hs : s ≤ m) :
    min m (1-j) + (r+s+max 0 (j+r-1)+max 0 (j+s-1))/2 ≤
      m+(r+s)/2 := by
  rcases le_total m (1-j) with h|h
  · rw [min_eq_left h, max_eq_left (by linarith), max_eq_left (by linarith)]
    linarith
  · rw [min_eq_right h]
    have h₁ : max 0 (j+r-1) ≤ j+m-1 := max_le (by linarith) (by linarith)
    have h₂ : max 0 (j+s-1) ≤ j+m-1 := max_le (by linarith) (by linarith)
    linarith

theorem tp_paths {m d : ℝ} (hm : m < 5/26) (hd : 0 ≤ d)
    (hs : d < 2*m-4/13) :
    4/13 < 2*m-d ∧ 2*m-d+8/13 < 1 ∧
    2*d+2*(2*m-d) = 4*m := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem tp_heights {t u e f : ℝ} (ht : t ≤ u) (hu : u ≤ 8/13)
    (he : 1-u ≤ e) (hf : 1-u ≤ f)
    (h : e+f ≤ 8/13+max 0 (t+u-1)) :
    7/13 ≤ t ∧ 31/52 ≤ u ∧ 31/13 ≤ t+3*u ∧ e ≤ 6/13 ∧ f ≤ 6/13 := by
  rcases le_total 0 (t+u-1) with h₀|h₀
  · rw [max_eq_right h₀] at h
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith
  · rw [max_eq_left h₀] at h
    exfalso
    linarith

end B33
#print axioms B33.tp_elim
#print axioms B33.tp_inverse
#print axioms B33.tp_product
#print axioms B33.tp_fourier
#print axioms B33.tp_paths
#print axioms B33.tp_heights
