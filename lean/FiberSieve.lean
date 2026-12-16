import Mathlib
namespace B33

theorem fiber_pack {A j l : ℝ} (hj : 0 < j) (hl : 0 < l)
    (h₁ : j ≤ A*l) (h₂ : j*l ≤ 1) :
    (1+A*l/j)*(1+1/(j*l)) ≤ 4*A/j^2 := by
  have hA := lt_of_lt_of_le hj h₁
  calc
    _ ≤ (2*(A*l/j))*(2/(j*l)) := by
      apply mul_le_mul _ _ (by positivity) (by positivity)
      · have h : 1 ≤ A*l/j := (one_le_div hj).2 h₁
        linarith
      · field_simp
        linarith
    _ = _ := by field_simp; ring

theorem fiber_approx {u h k q d j v Q T : ℝ}
    (hh : |j*h/q-k-u| ≤ j/T) (hv : |v-u*d| ≤ j/Q)
    (hj : 0 < j) (hd : 0 < d) (hQ : 0 < Q) (hT : 0 < T)
    (hq : 0 < q) (ht : d*Q ≤ T) :
    |h/q-(k*d+v)/(j*d)| ≤ 2/(Q*d) := by
  have he : h/q-(k*d+v)/(j*d) = (j*h/q-k-u)/j - (v-u*d)/(j*d) := by
    field_simp
    ring
  rw [he]
  apply (abs_sub _ _).trans
  rw [abs_div, abs_div, abs_of_pos hj, abs_of_pos (mul_pos hj hd)]
  calc
    _ ≤ (j/T)/j+(j/Q)/(j*d) := by gcongr
    _ ≤ 2/(Q*d) := by
      field_simp
      linarith

theorem fiber_zero {a d s j : ℕ} (h : d ∣ a*s) (hc : d.Coprime a)
    (hu : s.Coprime j) : d ∣ s ∧ d.Coprime j := by
  have hd := hc.dvd_of_dvd_mul_left h
  exact ⟨hd, Nat.Coprime.of_dvd_left hd hu⟩

theorem fiber_mass {q y z : ℝ} (hq : 1 < q) (hz : 0 ≤ z) :
    q*y - (q-(q^2)⁻¹)/(q-1)*z ≤ q*y-z := by
  have hh : 1 ≤ (q-(q^2)⁻¹)/(q-1) := by
    rw [one_le_div (by linarith : 0 < q-1)]
    have h : (q^2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by nlinarith)
    linarith
  nlinarith

theorem fiber_budget {q j x y n : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (hx : |x-40| ≤ 0.0001)
    (hy : |y-40| ≤ 0.0001) (hn : |n-32| ≤ 0.0001) :
    let t := x+y+n
    let a := 2*q+j-t
    2*j+46.99 < a ∧ j+t-q-x < -1.99 ∧ 2*q-t > 57.99 ∧
    t-2*(q+j) < -79.999 ∧ 79.9+t-2*(q+j) < -0.099 ∧
    t-q-2*j < 5.001 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith
#print axioms fiber_pack
#print axioms fiber_approx
#print axioms fiber_zero
#print axioms fiber_mass
#print axioms fiber_budget
end B33
