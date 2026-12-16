import Mathlib

namespace B33

theorem shcy_phase (a b c d x y z t : ℤ) :
    (a-b)*x+(b-c)*y+(c-d)*z+(d-a)*t =
    a*(x-t)+b*(y-x)+c*(z-y)+d*(t-z) := by ring

theorem shcy_flow {P : ℕ} (a b c d : ZMod P) :
    a-b=0 ∧ b-c=0 ∧ c-d=0 ∧ d-a=0 ↔ a=b ∧ b=c ∧ c=d := by
  simp only [sub_eq_zero]
  constructor
  · rintro ⟨x,y,z,_⟩
    exact ⟨x,y,z⟩
  · rintro ⟨rfl,rfl,rfl⟩
    exact ⟨rfl,rfl,rfl,rfl⟩

theorem shcy_overlap {ι : Type*} (s : Finset ι) (x y : ι → ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i) :
    ∑ i ∈ s, x i*y i ≤ (∑ i ∈ s, x i)*(∑ i ∈ s, y i) := by
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i hi
  exact mul_le_mul_of_nonneg_left (Finset.single_le_sum hy hi) (hx i hi)

theorem shcy_fourth {ι : Type*} (s : Finset ι) (x : ι → ℝ) (m : ℝ)
    (hm : ∑ i ∈ s, x i = s.card * m) :
    (s.card : ℝ) * m^2 ≤ ∑ i ∈ s, (x i)^2 := by
  have h := Finset.sum_nonneg (s := s) (fun i _ => sq_nonneg (x i-m))
  simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.sum_mul, ← Finset.mul_sum, hm, Finset.sum_const, nsmul_eq_mul] at h
  nlinarith

theorem shcy_var {ι : Type*} (s : Finset ι) (x : ι → ℂ) (m : ℂ)
    (h : ∑ i ∈ s, x i = s.card * m) :
    ∑ i ∈ s, (x i-m)*star (x i-m) =
    (∑ i ∈ s, x i*star (x i)) - s.card * (m*star m) := by
  simp only [star_sub, sub_mul, mul_sub, Finset.sum_sub_distrib,
    ← Finset.mul_sum, ← Finset.sum_mul, ← star_sum, h, star_mul,
    star_natCast, Finset.sum_const, nsmul_eq_mul]
  ring

theorem shcy_cost :
    (41.9-73.9998 : ℚ) < -32 ∧
    (41.9+27.0004-73.9998 : ℚ) < -5.09 ∧
    (4*5.07 : ℚ) < 32 := by norm_num

end B33

#print axioms B33.shcy_phase
#print axioms B33.shcy_flow
#print axioms B33.shcy_overlap
#print axioms B33.shcy_fourth
#print axioms B33.shcy_var
#print axioms B33.shcy_cost
