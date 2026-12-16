import Mathlib

namespace B33

open Finset

theorem fiber_loss {x y r : ℝ} {a b : ℕ} (hr : 0 < r)
    (h : x / r^(a+b) ≥ y / r^a) :
    y * r^b ≤ x := by
  rw [ge_iff_le, div_le_div_iff₀ (by positivity) (by positivity), pow_add] at h
  apply le_of_mul_le_mul_left _ (pow_pos hr a)
  linarith only [show r^a*(y*r^b) ≤ r^a*x by convert h using 1 <;> ring]

theorem fiber_avoid {ι : Type*} (S : Finset ι) (f : ι → ℝ)
    {Q B : ℝ} (hq : 0 ≤ Q) (hb : 0 < B) (hc : (S.card:ℝ)*2 ≤ B)
    (hf : ∀ i ∈ S, f i * B ≤ Q) :
    Q/2 ≤ Q - ∑ i ∈ S, f i := by
  have h : (∑ i ∈ S, f i) * B ≤ (S.card:ℝ)*Q := by
    rw [sum_mul]
    simpa using (sum_le_sum hf)
  apply le_of_mul_le_mul_right _ hb
  nlinarith [mul_le_mul_of_nonneg_right hc hq]

theorem pivot_separation {ι : Type*} (S : Finset ι) (a x y : ι → ℝ)
    (b : ℝ) (h : ∀ i ∈ S, |x i - y i| ≤ b) :
    |∑ i ∈ S, a i * x i - ∑ i ∈ S, a i * y i| ≤ (∑ i ∈ S, |a i|)*b := by
  rw [← sum_sub_distrib, sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro i hi
  rw [← mul_sub, abs_mul]
  exact mul_le_mul_of_nonneg_left (h i hi) (abs_nonneg _)

theorem local_labels (s t k : ℕ) (ht : t ≤ s) :
    (2:ℝ)^(s*k) / 2^((s-t)*k) = (2^t)^k := by
  rw [← pow_mul, div_eq_mul_inv, ← pow_sub₀ _ (by norm_num : (2:ℝ) ≠ 0), ← Nat.sub_mul,
    Nat.sub_sub_self ht]
  exact Nat.mul_le_mul_right k (Nat.sub_le _ _)

theorem holder_cost {s t x y : ℝ} (hs : 0 < s) :
    t/s*(x-(s-1)*y)+(1-t/s)*x = x-t*y+t*y/s := by
  field_simp
  ring

theorem cube_threshold {v : ℝ} :
    (2^3-1)*v ≤ 3 ↔ v ≤ 3/7 := by norm_num; constructor <;> intro <;> linarith

#print axioms fiber_loss
#print axioms fiber_avoid
#print axioms pivot_separation
#print axioms local_labels
#print axioms holder_cost
#print axioms cube_threshold
end B33
