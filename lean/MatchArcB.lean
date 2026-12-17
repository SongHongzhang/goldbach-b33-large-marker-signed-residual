import Mathlib

namespace B33

theorem bpairrig_orientation {A : Type*} [AddCommGroup A] (x y : A) :
    -x - -y = y - x ∧ x - y = -(y-x) := by
  constructor <;> abel

theorem bpairrig_indices {α : Type*} (u i v j k l a b : α)
    (h : ({(u,k), (i,l)} : Set (α × α)) = {(u,a),(i,b)})
    (g : ({(v,k),(j,l)} : Set (α × α)) = {(v,a),(j,b)})
    (hu : u ≠ i ∨ v ≠ j) : k = a ∧ l = b := by
  have aux (x y : α) (e : ({(x,k),(y,l)} : Set (α × α)) = {(x,a),(y,b)})
      (ne : x ≠ y) : k = a ∧ l = b := by
    have e₁ : (x,k) ∈ ({(x,a),(y,b)} : Set (α × α)) := by rw [← e]; simp
    have e₂ : (y,l) ∈ ({(x,a),(y,b)} : Set (α × α)) := by rw [← e]; simp
    simp [ne, Ne.symm ne] at e₁ e₂
    exact ⟨e₁,e₂⟩
  exact hu.elim (aux u i h) (aux v j g)

theorem bpairrig_overlap (q n r d : ℝ) (hq : 0 < q) (hr : 0 < r)
    (h : 3*r ≤ n) (hu : n ≤ 4*r) (he : d ≤ r) :
    q*(r-d)/r^2 / 16 ≤ q*(n-2*d)/n^2 := by
  have hn : 0 < n := by linarith
  have H : n^2 ≤ 16*r^2 := by nlinarith
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left H (show 0 ≤ r-d by linarith),
    mul_le_mul_of_nonneg_right (show r-d ≤ n-2*d by linarith) (sq_nonneg r)]

theorem bpairrig_sizes :
    (2*6+2*40+8*11 : ℝ) = 180 ∧
    (2*6+2*40+7*11+1/4 : ℝ) = 169+1/4 ∧
    (2*6+40+8*11+1/4 : ℝ) < 169 ∧
    (180-2*27 : ℝ) = 126 := by norm_num

end B33

#print axioms B33.bpairrig_orientation
#print axioms B33.bpairrig_indices
#print axioms B33.bpairrig_overlap
#print axioms B33.bpairrig_sizes
