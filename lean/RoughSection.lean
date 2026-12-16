import Mathlib

namespace B33
open Finset

theorem rs_range {a v t x : ℝ} (ha : 0.56955 < a) (ha' : a < 0.5785)
    (hv : 0.0582357 < v) (hv' : v ≤ 0.0625) (ht : 0.03555 < t) (ht' : t < 0.04452)
    (hx : 1-a-v-0.002 ≤ x) (hx' : x ≤ 1-a-v) :
    8*t < x ∧ x < 11*t := by constructor <;> linarith

theorem rs_first {v I : ℝ} (h : 2 ≤ v) (hl : (v-2)/2 ≤ I)
    (hu : I ≤ 0.7+(v-3)/2) :
    0.5*v ≤ 1+I ∧ 1+I ≤ 0.6*v := by constructor <;> linarith

theorem rs_step {v a I : ℝ} (ha : 0.5*3 ≤ a) (ha' : a ≤ 0.6*3)
    (hl : 0.5*(v-3) ≤ I) (hu : I ≤ 0.6*(v-3)) :
    0.5*v ≤ a+I ∧ a+I ≤ 0.6*v := by constructor <;> linarith

theorem rs_ratio {t u x y X Y : ℝ} (ht : 0.03555 ≤ t) (ht' : t ≤ 0.04452)
    (hu : 0.03555 ≤ u) (hx : 0.5 ≤ t*x) (hy : u*y ≤ 0.6)
    (hX : x-0.05 ≤ X) (hY : Y ≤ y+0.05) :
    0 < X ∧ 0.65*Y ≤ X := by
  have ht0 : 0 < t := by linarith
  have hu0 : 0 < u := by linarith
  have hx' : 11.2 ≤ x := by
    apply le_of_mul_le_mul_left _ ht0
    linarith
  have hy' : y ≤ 16.9 := by
    apply le_of_mul_le_mul_left _ hu0
    linarith
  constructor <;> linarith

theorem rs_weight {D F U V t L : ℝ} (hL : 0 ≤ L) (ht : 0 ≤ t)
    (hd : 90*t*F ≤ D) (hu : U ≤ L*F) (hv : 0.65*L*D ≤ V) :
    58.5*t*U ≤ V := by
  linarith [mul_le_mul_of_nonneg_left hd hL, mul_le_mul_of_nonneg_left hu ht]

theorem rs_pair {p c : ℝ} (hp : 0.229 ≤ p) (hc : c ≤ 0.512) :
    18*(p+c) ≤ 58.5*p := by linarith

theorem rs_normalize {x t u v : ℝ} (hx : x ≤ 0.0051) (ht : 0 ≤ t)
    (ht' : x+t ≤ 0.0051) (hu : 0 ≤ u) (h : v ≤ (1-18*t)*u) :
    v/(0.0625-(x+t)) ≤ u/(0.0625-x) := by
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  have ha : 1 ≤ 18*(0.0625-x) := by linarith
  linarith [mul_le_mul_of_nonneg_right h (show 0 ≤ 0.0625-x by linarith),
    mul_le_mul_of_nonneg_right ha (mul_nonneg ht hu)]

theorem rs_balance {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : 0 < u+v) :
    let z := u/(u+v)
    z ∈ Set.Icc (0 : ℝ) 1 ∧ z*v=(1-z)*u := by
  dsimp
  refine ⟨⟨div_nonneg hu hs.le,(div_le_one hs).mpr (by linarith)⟩,?_⟩
  field_simp
  ring

end B33
#print axioms B33.rs_range
#print axioms B33.rs_first
#print axioms B33.rs_step
#print axioms B33.rs_ratio
#print axioms B33.rs_weight
#print axioms B33.rs_pair
#print axioms B33.rs_normalize
#print axioms B33.rs_balance
