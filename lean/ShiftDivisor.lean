import Mathlib

namespace B33

/-- Length exponents before allocating the common divisor. -/
theorem put_divisor {q u v j : ℝ} (hq : q ≤ 455/1000)
    (h : u+v = q) (hu : v ≤ u) (hv : 484/10000 ≤ v)
    (hj : j ≤ 1/16) :
    let w := if u+j ≤ 407/1000 then u+j else u
    q/2+j ≤ w ∧ w ≤ 407/1000 := by
  dsimp only
  split <;> constructor <;> linarith

theorem high_rectangle {p q u v j f : ℝ} (hp : p ≤ 592/1000)
    (hq : q ≤ 455/1000) (h : u+v=q) (hu : v ≤ u) (hv : 484/10000 ≤ v)
    (hj : j ≤ 1/16) (hf : f ≤ 484/10000) :
    let w := if u+j ≤ 407/1000 then u+j else u
    let a := p+q+j-1
    3*p/2+j+f-1 ≤ -11/10000 ∧ p+w-1 ≤ -1/1000 ∧
    2*a-w ≤ -71/1000 ∧ 2*a+q+j-w/2-p ≤ -5/10000 := by
  obtain ⟨hl,hr⟩ := put_divisor hq h hu hv hj
  dsimp only
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

open Finset
noncomputable def atSum (n : ℕ) (a b : ℕ → ℝ) : ℝ :=
  ∑ i ∈ range (n+1), a i * b (n-i)

theorem atSum_swap (n : ℕ) (a b : ℕ → ℝ) : atSum n a b = atSum n b a := by
  unfold atSum
  rw [← sum_range_reflect (fun i => a i * b (n-i))]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  simp only [show n+1-1-i=n-i by omega, show n-(n-i)=i by omega]
  exact mul_comm _ _

theorem high_split (n : ℕ) (d c t : ℕ → ℝ) :
    atSum n (d+c+t) (d+c+t) =
      atSum n (c+t) (c+t) + 2*atSum n d t + atSum n d d + 2*atSum n d c := by
  have hl (a b f : ℕ → ℝ) :
      atSum n (a+b) f = atSum n a f + atSum n b f := by
    simp only [atSum, Pi.add_apply, add_mul, sum_add_distrib]
  have hr (a b f : ℕ → ℝ) :
      atSum n f (a+b) = atSum n f a + atSum n f b := by
    simp only [atSum, Pi.add_apply, mul_add, sum_add_distrib]
  simp only [hl,hr]
  rw [atSum_swap n c d, atSum_swap n t d]
  ring

end B33

#print axioms B33.put_divisor
#print axioms B33.high_rectangle
#print axioms B33.atSum_swap
#print axioms B33.high_split
