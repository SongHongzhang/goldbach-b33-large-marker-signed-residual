import Mathlib

namespace B33

theorem lattice_residue {K : Type*} [Field K]
    {h k L t r : K} (hL : L ≠ 0) :
    h + r*k = -(L*t) ↔ ∃ u : K, h = L*(t-r*u) * (-1) ∧ k = -L*u := by
  constructor
  · intro e
    refine ⟨-k/L, ?_, ?_⟩
    · rw [eq_sub_of_add_eq e]
      field_simp
      ring
    · field_simp
  · rintro ⟨u,rfl,rfl⟩
    ring

theorem lattice_short {H A x y : ℤ} (hx : |x| ≤ 2*H) (hy : |y| ≤ 2*H)
    (h : 4*H^2 ≤ A) : |x*y| ≤ A := by
  rw [abs_mul]
  have hp : 0 ≤ 2*H := (abs_nonneg x).trans hx
  exact (mul_le_mul hx hy (abs_nonneg y) hp).trans (by nlinarith)

theorem lattice_unique {q : ℕ} {r t : ZMod q} {H A : ℤ}
    (hs : 4*H^2 ≤ A)
    (avoid : ∀ x y : ℤ, |x| ≤ 2*H → |y| ≤ 2*H → |x*y| ≤ A →
      (x : ZMod q) + r*y = 0 → x = 0 ∧ y = 0)
    {h k u v : ℤ} (hh : |h| ≤ H) (hk : |k| ≤ H)
    (hu : |u| ≤ H) (hv : |v| ≤ H)
    (e : (h : ZMod q) + r*k = t) (f : (u : ZMod q) + r*v = t) :
    h = u ∧ k = v := by
  have hx : |h-u| ≤ 2*H := by simp only [abs_le] at *; omega
  have hy : |k-v| ≤ 2*H := by simp only [abs_le] at *; omega
  have he : ((h-u : ℤ) : ZMod q) + r*(↑(k-v : ℤ)) = 0 := by
    push_cast
    linear_combination e - f
  obtain ⟨h1,h2⟩ := avoid _ _ hx hy (lattice_short hx hy hs) he
  exact ⟨sub_eq_zero.mp h1, sub_eq_zero.mp h2⟩

theorem lattice_slope {K : Type*} [Field K] {x y u v r s : K}
    (hne : x ≠ u ∨ y ≠ v)
    (e : x+r*y = u+r*v) (f : x+s*y = u+s*v) : r = s := by
  have hh : (r-s)*(y-v) = 0 := by linear_combination e - f
  rcases mul_eq_zero.mp hh with h|h
  · exact sub_eq_zero.mp h
  · have hy := sub_eq_zero.mp h
    rw [hy] at e
    exact False.elim (hne.elim (fun h' => h' (add_right_cancel e)) (fun h' => h' hy))

theorem lattice_scales {m q j : ℝ} (hm : |m-80| ≤ 0.002)
    (hq : |q-85| ≤ 0.002) (hj : |j-11| ≤ 0.002) :
    q+3*j+0.1-m < 38.2 ∧ 2*(q+2*j+0.1-m) < 54.3 ∧
    2*j+2*(q+2*j+0.1-m) < 76.3 ∧ 76.3-q < -8.6 ∧
    q+4*j+0.1-m < q ∧ 2*38.2 < (79.9 : ℝ) := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms lattice_residue
#print axioms lattice_short
#print axioms lattice_unique
#print axioms lattice_slope
#print axioms lattice_scales

end B33
