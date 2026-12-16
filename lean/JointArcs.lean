import Mathlib

namespace B33
open Finset

theorem ja_translate (Z t k b n K h : ℝ) :
    (Z*t-n)*k/b + h*(K*k/b) = (Z*t-(n-K*h))*k/b := by ring

theorem ja_orth {ι : Type*} [DecidableEq ι] (I : Finset ι)
    (e f : ι → ι → ℂ) (a : ι → ℂ) (x : ι) (hx : x ∈ I)
    (h : ∀ y ∈ I, ∑ j ∈ I, f j y * e j x = if y=x then 1 else 0) :
    ∑ j ∈ I, (∑ y ∈ I, a y * f j y) * e j x = a x := by
  simp only [sum_mul, mul_assoc]
  rw [sum_comm]
  trans ∑ y ∈ I, a y * (if y=x then 1 else 0)
  · exact sum_congr rfl fun y hy => by rw [← mul_sum, h y hy]
  simp [hx]

theorem ja_segment (z : ℂ) (m l : ℕ) :
    (∑ j ∈ range m, z^(l+j))*(z-1) = z^(l+m) - z^l := by
  simp_rw [pow_add]
  rw [← mul_sum, mul_assoc, geom_sum_mul]
  ring

theorem ja_dvd {Z n h K t : ℤ} (hz : ¬ Z ∣ n-K*h) : n-K*h-Z*t ≠ 0 := by
  intro he
  exact hz ⟨t, sub_eq_zero.mp he⟩

theorem ja_special {K n h : ℤ} (hk : 0 < K) (hn : 0 < n) (he : n-K*h = 0) :
    K ∣ n ∧ 0 < h ∧ ∀ j : ℤ, n-K*j = 0 → j=h := by
  have hh : n = K*h := sub_eq_zero.mp he
  refine ⟨⟨h, hh⟩, ?_, fun j hj => mul_left_cancel₀ hk.ne' ((sub_eq_zero.mp hj).symm.trans hh)⟩
  by_contra! h
  nlinarith

theorem ja_grid {B H : ℝ} (hb : 0 < B) (hh : 0 < H) :
    H/B*(1+B/H) = H/B+1 := by field_simp

theorem ja_cost {b k t z : ℝ} (hb : b ≤ 0.573976) (hk : k ≤ 0.77)
    (ht : 0.35 ≤ t) (hz : 0.627 ≤ z) :
    b+1-z ≤ 0.946976 ∧ b+k-1-t ≤ -0.006024 := by
  constructor <;> linarith

theorem ja_union (a b c d : ℂ) :
    (a+b+c) + (c+d) - c = a+b+c+d := by ring

end B33
#print axioms B33.ja_translate
#print axioms B33.ja_orth
#print axioms B33.ja_segment
#print axioms B33.ja_dvd
#print axioms B33.ja_special
#print axioms B33.ja_grid
#print axioms B33.ja_cost
#print axioms B33.ja_union
