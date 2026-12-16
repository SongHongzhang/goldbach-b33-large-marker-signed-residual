import Mathlib

namespace B33
open Finset

theorem rp_cost {n F Q B : ℝ} (hf : 0 < F) (hq : 0 < Q) (hb : 0 < B) :
    (n / (Q*B)) / F = n / (F*Q*B) := by field_simp

theorem rp_length {x y l r : ℝ} (hx : x ≤ 0.521426) (hy : y ≤ 0.521426)
    (hl : l ≤ 0.04452) (hr : r ≤ 0.373375) (h : -0.001 ≤ x+y+l-1) :
    0.433054 ≤ y ∧ 0.059679 ≤ y-r ∧
    x+y+l-1-(y-r)+l ≤ -0.016159 ∧ 2*(x+y+l-1)-y ≤ -0.346682 := by
  constructor <;> first | linarith | constructor <;> first | linarith | constructor <;> linarith

theorem rp_spectral {x y u l β : ℝ} (hx : x ≤ 0.521426) (hy : y ≤ 0.521426)
    (hu : u ≤ 0.220501) (hl : l ≤ 0.04452) (hβ : 1 ≤ β) (hb : β ≤ 1+l) :
    (max x y+y)/2+1.5*u-1+7*β/128+max (β/2-2*u) 0/4+7*(1+l-β)/64+l
    ≤ -0.0258658 := by
  rw [max_eq_left (show 0 ≤ β/2-2*u by linarith)]
  linarith [max_le hx hy]

theorem rp_split {x y a r u : ℝ} (hx : x ≤ 0.641) (hy : y ≤ 0.521426)
    (ha : a ≤ 0.5785) (hr : r ≤ 0.373375) (hd : x-a ≤ 0.0625)
    (hi : y-r ≤ 0.220501)
    (he : u = if 0.17 ≤ y-r then y-r else y-r+(x-a)) :
    u ≤ 0.2325 ∧ x+y-1-u ≤ -0.007574 := by
  split at he <;> constructor <;> linarith

theorem rp_final {x y u : ℝ} (hx : x ≤ 0.641) (hy : y ≤ 0.521426)
    (hu : u ≤ 0.2325) :
    2*(x+y-1)-y ≤ -0.196574 ∧ (x+y)/2+u-0.8203125 ≤ -0.0065995 := by
  constructor <;> linarith

theorem rp_density {n g Z F Q B : ℝ} (hz : Z ≠ 0) (hf : F ≠ 0)
    (hq : Q ≠ 0) (hb : B ≠ 0) :
    n*g/(Z*Q*B)/F = n*g/(Z*B)/(F*Q) := by field_simp

theorem rp_center {ι : Type*} [DecidableEq ι] (I : Finset ι) (x y : ι → ℂ) :
    (∏ i ∈ I, (x i - y i)) = ∑ s ∈ I.powerset,
      (∏ i ∈ s, x i) * (∏ i ∈ I \ s, -y i) := by
  simp only [sub_eq_add_neg, Finset.prod_add]

theorem rp_delete {ι : Type*} (I : Finset ι) (x : Finset ι → ℂ) (a : ℝ)
    (ha : 0 ≤ a) (h : ∀ s ∈ I.powerset, s ≠ I → ‖x s‖ ≤ a) :
    ‖(∑ s ∈ I.powerset, x s) - x I‖ ≤ (I.powerset.card : ℝ)*a := by
  classical
  rw [← sum_erase_eq_sub (mem_powerset.mpr (Subset.refl I))]
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ _s ∈ I.powerset.erase I, a :=
      sum_le_sum fun s hs => h s (mem_erase.mp hs).2 (mem_erase.mp hs).1
    _ ≤ _ := by
      simp only [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast card_le_card (erase_subset I _)) ha

end B33
#print axioms B33.rp_cost
#print axioms B33.rp_length
#print axioms B33.rp_spectral
#print axioms B33.rp_split
#print axioms B33.rp_final
#print axioms B33.rp_density
#print axioms B33.rp_center
#print axioms B33.rp_delete
