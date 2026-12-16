import Mathlib

namespace B33
open Finset

theorem mg_box {p r R V e : ℝ}
    (hp : 0.57554 ≤ p ∧ p ≤ 0.57556) (hr : 0.36199 ≤ r ∧ r ≤ 0.36201)
    (hR : 0.14502 ≤ R ∧ R ≤ 0.14790) (hv : 0.06245 ≤ V ∧ V ≤ 0.06246)
    (he : 0 ≤ e ∧ e ≤ 0.00001) :
    let d := 1/16 - V
    let G := 1.0855-p-r-R
    0.507 < r+R ∧ 0.06255 ≤ p-(r+R) ∧ 0 ≤ G ∧
    0.1381+d+e+(G+d)/3 < R ∧ R < 0.14805-G-max d e := by
  dsimp
  rw [max_eq_left (by linarith : e ≤ 1/16 - V)]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem mg_aux {p r R g : ℝ}
    (hp : p ≤ 0.57556) (hr : 0.36199 ≤ r ∧ r ≤ 0.36201)
    (hR : 0.14499 ≤ R ∧ R ≤ 0.14805) (hg : 0.079 ≤ g ∧ g ≤ 0.080) :
    r+R ≤ 0.51006 ∧ p+r+R+0.125001-1 ≤ 0.210621 ∧
    0.223 ≤ g+R ∧ g+R ≤ 0.229 ∧ 3*(g+R)+0.210621 ≤ 0.99985 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem mg_shared {x y : ℝ} (hx : 0.507 < x) (hy : 0.507 < y) :
    1 < x+y := by linarith

theorem mg_band {r t : ℝ} (hr : 0.36199 ≤ r ∧ r ≤ 0.36201)
    (hq : 0.507 < r+t ∧ r+t ≤ 0.511475) :
    0.14499 < t ∧ t < 0.2006 := by constructor <;> linarith

theorem mg_limit {r W u a b c : ℝ} (hr : 0.36199 ≤ r)
    (hw : 0.0624 ≤ W) (hu : 0.14499 ≤ u) (ha : 0.14502 ≤ a)
    (hb : 0.14502 ≤ b) (hc : 0.14502 ≤ c) :
    1 < r+W+u+a+b+c := by linarith

theorem mg_chord {u a b : ℝ} (ha : 0 < a) (hu : a ≤ u) (hv : u ≤ b) :
    1/u ≤ (a+b-u)/(a*b) := by
  have hp : 0 < u := by linarith
  have hq : 0 < b := by linarith
  rw [div_le_div_iff₀ hp (by positivity)]
  nlinarith [mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr hv)]

theorem mg_budget :
    (0.08555-0.05944)/2*(1/0.05944+1/0.08555 : ℝ) < 0.38 ∧
    (0.38:ℝ)*(0.14805-0.14499)*0.51006/0.14499 <
      0.42*(0.14790-0.14502)*0.507/0.14790 ∧
    (0.51006:ℝ) < 1.01*0.507 := by norm_num

theorem mg_lost {P N D E H : ℝ} (hp : 0 ≤ P) (hn : N ≤ 0.42*P+E)
    (hd : D ≤ 2*1.01*N) (hh : P-D ≤ H) :
    0.15*P-2.02*E ≤ H := by linarith

theorem mg_sum {ι : Type*} (I : Finset ι) (s : Finset ι) (a : ι → ℝ)
    (hs : s ⊆ I) (ha : ∀ i ∈ I, 0 ≤ a i) (x : ℝ) :
    (∑ i ∈ s, a i)*max x 0 ≤ max ((∑ i ∈ I, a i)*x) 0 := by
  have h := sum_le_sum_of_subset_of_nonneg hs (fun i hi _ => ha i hi)
  rcases le_total x 0 with hx|hx
  · rw [max_eq_right hx, mul_zero]
    exact le_max_right _ _
  · rw [max_eq_left hx]
    exact (mul_le_mul_of_nonneg_right h hx).trans (le_max_left _ _)

end B33

#print axioms B33.mg_box
#print axioms B33.mg_aux
#print axioms B33.mg_shared
#print axioms B33.mg_band
#print axioms B33.mg_limit
#print axioms B33.mg_chord
#print axioms B33.mg_budget
#print axioms B33.mg_lost
#print axioms B33.mg_sum
