import Mathlib

namespace B33

/-- Short prefixes for the new strip. -/
theorem strip_prefix {x t κ : ℝ} (hk : κ ≤ 0.0001) (hx : x < κ)
    (ht : t ≤ 0.14) (h : κ ≤ x+t) :
    κ ≤ x+t ∧ x+t < 0.141 := by
  exact ⟨h, by linarith⟩

theorem strip_long {q i t : ℝ}
    (hq : q ≤ 29/64) (hi : i ≤ 1/16) (ht : t ≤ 0.141)
    (hl : 0.06442 ≤ t) :
    let θ : ℝ := 7/32
    let h := 2*q+i+t-1
    let y := 2*t
    let v := h+3*t-i
    h-y ≤ -0.095 ∧ 2*h-q ≤ -0.23 ∧
      2*(h+y-q)+θ/2 + max 0 (1/2-2*y)/2 + max 0 (v-2*y) +
        max 0 (θ*v-h) ≤ -0.013 := by
  dsimp
  refine ⟨by linarith, by linarith, ?_⟩
  simp only [max_def]
  split_ifs <;> linarith

theorem strip_bottom {a q : ℝ} (ha : a ≤ 0.58) (hq : q ≤ 29/64) :
    2.5*a+q ≤ 1.9374 ∧ a+2*q ≤ 1.578025 ∧
      1-(0.58-0.0001)+q+1/16 < 0.937 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

/-- The two conditions of the three-smooth-variable estimate. -/
theorem strip_three {κ c q i : ℝ} (hk : 0 < κ) (ht : κ ≤ 0.0001)
    (hc : 1-7*κ ≤ c) (hq : q ≤ 29/64-10*κ) (hi : i ≤ 1/16) :
    let D := q+i-c/2
    26*κ ≤ i-4*D ∧ 0.19 < q/2-2*D ∧ 0 < i-4*D := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem strip_product {P A W B z c d : ℝ}
    (hp : 0 < P) (ha : 0 < A) (hw : 0 < W) (hb : 0 < B) (hz : 0 < z)
    (hc : 0 < c) (hd : 0 < d) :
    let r := A^2/c
    let s := B^2/d
    let M := W*s/P
    let N := P*A*W*B/z*(A*B/(c*d))
    M*N/(r*s) = (W*B)^2/(d*z) ∧ M*N*z = (W*s)^2*r ∧
      r*M/W^2 = (A*B)^2/(P*W*c*d) := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem strip_choice {a q i l : ℝ} (ha : a ≤ 0.6668) (hq : q ≤ 29/64)
    (hi : i ≤ 1/16) (hl : 0.14 < l) (hs : 3*l ≤ 2/3) :
    let y := q+i
    let h := a+y-1
    let v := if l ≤ 0.185 then i else 0
    let u := l+v
    h-u ≤ -0.0025 ∧ 2*h-y+v ≤ -0.088 ∧ u ≤ 0.2475 := by
  dsimp
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem strip_off {a y u : ℝ} (ha : a ≤ 0.6668)
    (hy : y ≤ 29/64+1/16) (hu : u ≤ 0.2475) :
    a+y-1+u-(a+y-u)/2+max 0 (1/4-u)+max 0 (y-1/2) ≤ -0.019 := by
  simp only [max_def]
  split_ifs <;> linarith

end B33

#print axioms B33.strip_prefix
#print axioms B33.strip_long
#print axioms B33.strip_bottom
#print axioms B33.strip_three
#print axioms B33.strip_product
#print axioms B33.strip_choice
#print axioms B33.strip_off
