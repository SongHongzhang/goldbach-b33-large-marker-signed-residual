import Mathlib

namespace B33

theorem density_branch (b z : ℝ) :
    z < 2*b+max 0 (b-0.25)+0.25 ↔
    (if z ≤ 0.75 then (z-0.25)/2 else z/3) < b := by
  rw [max_def]
  split_ifs <;> constructor <;> intro hh <;> linarith

theorem density_transform (l m h k T : ℝ) :
    let w := (T-l-m-h-k)/3
    let t := l-2*w
    let u := m-2*w
    l = (5*t-2*u+2*T-2*h-2*k)/7 ∧
    m = (5*u-2*t+2*T-2*h-2*k)/7 ∧ l-m = t-u := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> ring

theorem density_jacobian :
    (5/7 : ℝ)*(5/7)-(-2/7)*(-2/7) = 3/7 ∧
    (3/7 : ℝ)*(8/49)/2/4 = 3/343 := by norm_num

theorem density_interior {t u h k : ℝ}
    (ht : 0 ≤ t) (hu : 0 ≤ u) (hh : 0 ≤ h) (hk : 0 ≤ k)
    (h1 : t ≤ 0.0001) (h2 : u ≤ 0.0001) (h3 : h ≤ 0.0001) (h4 : k ≤ 0.0001) :
    let T : ℝ := 1.89061-2*0.055
    let l := (5*t-2*u+2*T-2*h-2*k)/7
    let m := (5*u-2*t+2*T-2*h-2*k)/7
    0.507 < l ∧ l < 0.51 ∧ 0.507 < m ∧ m < 0.51 ∧
    0.75 < T-l-m-h-k ∧ h+0.055 < 1/16 ∧ k+0.055 < 1/16 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem density_mixed (x y h k : ℝ) :
    let f := fun v : ℝ => ((x-2*v)/7)*((y-2*v)/7)
    f (h+k) - f h - f k + f 0 = (8/49)*h*k := by
  dsimp
  ring

theorem density_moment {ι : Type*} (I : Finset ι) (f u : ι → ℝ)
    (hz : ∑ i ∈ I, f i = 0) (x y : ℝ) :
    (∑ i ∈ I, ∑ j ∈ I, f i * f j *
      (((x-2*(u i+u j))/7)*((y-2*(u i+u j))/7))) =
    (8/49)*(∑ i ∈ I, f i * u i)^2 := by
  let g := fun v : ℝ => ((x-2*v)/7)*((y-2*v)/7)
  have aux (i j : ι) : f i * f j * g (u i+u j) =
      ((8/49)*(f i*u i))*(f j*u j) + (f i*g (u i))*f j +
       f i*(f j*g (u j)) - (f i*g 0)*f j := by
    dsimp [g]
    ring
  change (∑ i ∈ I, ∑ j ∈ I, f i * f j * g (u i+u j)) = _
  simp only [aux, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, ← Finset.sum_mul, hz, zero_mul, mul_zero, add_zero, sub_zero]
  ring

theorem density_local (p z : ℝ) (hp : p ≠ 0) (h1 : p ≠ 1) (hz : z ≠ p) :
    ((1-z/p)/(1-1/p))^4 * ((1-1/p)/(1-z/p))^3 = (p-z)/(p-1) := by
  have he : 1-z/p ≠ 0 := by
    rw [ne_eq, sub_eq_zero, eq_div_iff hp]
    simpa using Ne.symm hz
  have hf : 1-1/p ≠ 0 := by
    rw [ne_eq, sub_eq_zero, eq_div_iff hp]
    simpa using h1
  field_simp

end B33

#print axioms B33.density_branch
#print axioms B33.density_transform
#print axioms B33.density_jacobian
#print axioms B33.density_interior
#print axioms B33.density_mixed
#print axioms B33.density_moment
#print axioms B33.density_local
