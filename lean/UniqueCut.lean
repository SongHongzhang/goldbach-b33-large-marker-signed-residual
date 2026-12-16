import Mathlib

namespace B33
open Finset

theorem uc_same {s y a W U : ℕ} (hs : s < y) (ha : y < a)
    (hw : 0 < W) (hl : U < s*W) (hu : a*W ≤ U) : False := by
  exact (not_lt_of_ge (hu.trans hl.le)) (Nat.mul_lt_mul_of_pos_right (hs.trans ha) hw)

theorem uc_range {x a b w v : ℝ}
    (h₁ : b < x+w+a) (h₂ : w+a ≤ b) (h₄ : v+a ≤ b) :
    b-a-x < w ∧ w ≤ b-a ∧ v-w < x := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem uc_length {r R W s a v : ℝ} (hr : r ≤ 0.36705)
    (hR : R ≤ 0.14805) (hw : W ≤ 1/16)
    (hs : s ≤ 0.0001) (ha : a+v ≤ 1/16) :
    0.35 < 1-(r+R+W+s+a+v) := by linarith

theorem uc_product {m q W s a v : ℕ} (h : q*W*s ∣ m)
    (hc : Nat.Coprime (q*W*s) (a*v)) (hg : a*v ∣ m) :
    q*W*s*(a*v) ∣ m := hc.mul_dvd_of_dvd_of_dvd h hg

theorem uc_single {ι : Type*} (I : Finset ι) (i : ι) (hi : i ∈ I) (w : ι → ℝ)
    (h : ∀ j ∈ I, j ≠ i → w j = 0) (e : ℝ) :
    max (e*(∑ j ∈ I, w j)) 0 = max (e*w i) 0 := by
  rw [sum_eq_single_of_mem i hi h]

theorem uc_cost {L t : ℝ} (hl : L ≠ 0) (ht : t ≠ 0) :
    L^2 * (t^8/L^2) * (t^3/L) * L * t^3 * (1/t^19) = 1/t^5 := by
  field_simp

theorem uc_loss {m b r y c : ℝ} (hb : c*y ≤ b) (hr : r ≤ c*y/2)
    (hm : b-r ≤ m) : c*y/2 ≤ m := by linarith

end B33

#print axioms B33.uc_same
#print axioms B33.uc_range
#print axioms B33.uc_length
#print axioms B33.uc_product
#print axioms B33.uc_single
#print axioms B33.uc_cost
#print axioms B33.uc_loss
