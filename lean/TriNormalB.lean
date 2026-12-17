import Mathlib

namespace B33

theorem btrinorm_det {F : Type*} [CommRing F] (x y z u v w a b c : F) :
    (x*v-y*u)*c + (y*w-z*v)*a + (z*u-x*w)*b =
    x*(v*c-w*b)-y*(u*c-w*a)+z*(u*b-v*a) := by ring

theorem btrinorm_zero {F : Type*} [CommRing F] (i j k r s A B : F)
    (hr : r^2=A) (hs : s^2=B) (he : i+j*r+k*s=0) :
    (i^2+j^2*A-k^2*B)^2-4*i^2*j^2*A=0 := by
  rw [← hr, ← hs]
  calc
    _ = (i+j*r+k*s)*(i+j*r-k*s)*(i-j*r+k*s)*(i-j*r-k*s) := by ring
    _ = 0 := by rw [he]; ring

theorem btrinorm_nonzero (i j k A B : ℚ) (h : i ≠ 0 ∨ j ≠ 0 ∨ k ≠ 0)
    (ha : ∀ t : ℚ, t^2 ≠ A) (hb : ∀ t : ℚ, t^2 ≠ B)
    (hc : ∀ t : ℚ, t^2*B ≠ A) :
    (i^2+j^2*A-k^2*B)^2-4*i^2*j^2*A ≠ 0 := by
  intro hz
  have hm : B ≠ 0 := fun e => hb 0 (by rw [e]; norm_num)
  by_cases hi : i=0
  · rw [hi] at hz
    have he : j^2*A-k^2*B=0 := by simpa using hz
    by_cases hj : j=0
    · have hk : k ≠ 0 := by tauto
      simp [hj,hk,hm] at he
    · apply hc (k/j)
      field_simp
      linarith
  by_cases hj : j=0
  · rw [hj] at hz
    have he : i^2-k^2*B=0 := by simpa using hz
    by_cases hk : k=0
    · simp [hk,hi] at he
    · apply hb (i/k)
      field_simp
      linarith
  apply ha ((i^2+j^2*A-k^2*B)/(2*i*j))
  field_simp
  linarith

theorem btrinorm_scales (h q d : ℝ) (hh : 0 < h) (hq : 0 < q) (hd : 0 < d) :
    h^2*h^2/h/q/q=h^3/q^2 ∧
    d*q*(h^2*d^2/q)/(h^2*d^2/q)^2=q^2/(h^2*d) := by
  constructor <;> field_simp

theorem btrinorm_budget (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    let p := 2*s-x-8*a-6*c-2*g
    let r := d+k-x
    3*d < 2*x-8 ∧ d+k/2 < x-10 ∧
    p+l/2-r-k/2-139/20 < -4/10 ∧
    p+l/2-r-d/4-139/10 < -12/100 := by
  dsimp
  repeat' first | constructor | linarith

end B33

#print axioms B33.btrinorm_det
#print axioms B33.btrinorm_zero
#print axioms B33.btrinorm_nonzero
#print axioms B33.btrinorm_scales
#print axioms B33.btrinorm_budget
