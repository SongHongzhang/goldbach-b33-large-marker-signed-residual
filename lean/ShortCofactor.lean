import Mathlib

namespace B33
open ArithmeticFunction Finset
open scoped ArithmeticFunction
noncomputable section

local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)

def belowCap (N : ℕ) (a : ArithmeticFunction ℝ) : ArithmeticFunction ℝ :=
  ⟨fun k => if k ≤ N then a k else 0, by simp⟩

/-- Keep the prime powers and subtract the small overlap. -/
def corrected (B X : ℕ) (c : ArithmeticFunction ℝ) : ArithmeticFunction ℝ :=
  (c - belowCap B c) * (Λ - belowCap X Λ) - belowCap B c * belowCap X Λ

theorem short_identity (B X : ℕ) (w : ArithmeticFunction ℝ) :
    let c := w * ζ₀
    belowCap B c * Λ = w * log - c * belowCap X Λ - corrected B X c := by
  dsimp only [corrected]
  have h : w * log = w * ζ₀ * Λ := by rw [mul_assoc, zeta_mul_vonMangoldt]
  rw [h]
  ring

def atIndex (n : ℕ) (a b : ArithmeticFunction ℝ) : ℝ :=
  ∑ i ∈ range (n+1), a i * b (n-i)

theorem index_symm (n : ℕ) (a b : ArithmeticFunction ℝ) :
    atIndex n a b = atIndex n b a := by
  unfold atIndex
  rw [← sum_range_reflect (fun i => a i * b (n-i))]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  simp only [show n+1-1-i=n-i by omega, show n-(n-i)=i by omega]
  exact mul_comm _ _

theorem short_square (n B X : ℕ) (w : ArithmeticFunction ℝ) :
    let c := w * ζ₀
    let d := belowCap B c * Λ
    let f := w * log
    let k := c * belowCap X Λ
    let p := corrected B X c
    atIndex n d d - atIndex n f f - atIndex n p p =
      atIndex n k k + 2 * atIndex n k p - 2 * atIndex n f k - 2 * atIndex n f p := by
  have hl (a b f : ArithmeticFunction ℝ) :
      atIndex n (a-b) f = atIndex n a f - atIndex n b f := by
    simp only [atIndex, sub_apply, sub_mul, sum_sub_distrib]
  have hr (a b f : ArithmeticFunction ℝ) :
      atIndex n f (a-b) = atIndex n f a - atIndex n f b := by
    simp only [atIndex, sub_apply, mul_sub, sum_sub_distrib]
  dsimp only
  have hi := short_identity B X w
  dsimp only at hi
  rw [hi]
  simp only [hl,hr]
  rw [index_symm n (w * ζ₀ * belowCap X Λ) (w * log),
    index_symm n (corrected B X (w * ζ₀)) (w * log),
    index_symm n (corrected B X (w * ζ₀)) (w * ζ₀ * belowCap X Λ)]
  ring

/-- Explicit error accounting before passage to a one-sided bound. -/
theorem short_error {d f p kk kp fk fp main value e : ℝ}
    (hid : d-f-p = kk+2*kp-2*fk-2*fp)
    (h₁ : |kk| ≤ e) (h₂ : |kp| ≤ e) (h₃ : |fk| ≤ e) (h₄ : |fp| ≤ e)
    (hm : |f-main| ≤ e) (hv : |p-value| ≤ e) :
    |d-main-value| ≤ 9*e := by
  simp only [abs_le] at *
  constructor <;> linarith

end
end B33

#print axioms B33.short_identity
#print axioms B33.index_symm
#print axioms B33.short_square
#print axioms B33.short_error
