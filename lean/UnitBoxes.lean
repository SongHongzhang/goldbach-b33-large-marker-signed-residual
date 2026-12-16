import Mathlib

namespace B33

theorem unit_corner {p q b v w e : ℝ} (he : 0 < e)
    (hs : p+q ≤ 197/176+e)
    (hg : max (151/128-q/8) ((23/8+q)/3)-e < p+q)
    (hb : 0 ≤ b) (ha : p = b+v+w) (hv : v ≤ w)
    (hl : 7/16-(p+q-1+2*e)-2*e < v) :
    85/176-16*e < q ∧ q < 85/176+6*e ∧
    7/11-17*e < p ∧ p < 7/11+17*e ∧
    b < 27*e ∧ 7/22-5*e < v ∧ w < 7/22+22*e := by
  have h := le_max_left (151/128-q/8) ((23/8+q)/3)
  have h' := le_max_right (151/128-q/8) ((23/8+q)/3)
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem unit_excess {d c k e : ℝ} (he : 0 < e) (he' : e ≤ 1/100000)
    (hc : 1-29*e ≤ c) (hk : 4/11-19*e ≤ k) (hk' : k ≤ 4/11+19*e)
    (hd : d ≤ 6/11+6*e) :
    1.5*d+k/2-c ≤ 47.5*e ∧ 1.25*d-(c+k)/2 ≤ 31.5*e ∧
    1.75*d-c < -0.04 ∧
    (d ≤ 6/11-40*e → 3*d+k-2*c ≤ -43*e ∧ 2.5*d-c-k ≤ -52*e) := by
  refine ⟨?_,?_,?_, fun h => ⟨?_,?_⟩⟩ <;> linarith

theorem unit_losses {d c k l a b f m v : ℝ}
    (ha : a ≤ l) (hb : b ≤ l) (hf : f ≤ l)
    (hm : m ≤ 2*d+k-c-a-b) (hv : v ≤ d-k-f) :
    let z := a+b+f-d-2*l
    z+m+v/2 ≤ 1.5*d+k/2-c-1.5*l ∧
    z+m/2+v+(d-l)/4 ≤ 1.25*d-(c+k)/2-1.25*l ∧
    z+m+v-(d-l)/4 ≤ 1.75*d-c-1.75*l := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem unit_shorten {e t : ℝ} (he : 0 < e) (ht : 120*e ≤ t) :
    47.5*e-t/2 ≤ -12*e ∧ 31.5*e-t/2 ≤ -28*e := by
  constructor <;> linarith

theorem unit_support {d q a b f l t x y z e : ℝ}
    (he : 0 < e) (hd : 6/11-40*e ≤ d) (hd' : d ≤ 6/11+6*e)
    (hq : q ≤ 85/176+6*e)
    (ha : 7/22-23*e ≤ a) (ha' : a ≤ 7/22+23*e)
    (hb : 4/11-19*e ≤ b) (hb' : b ≤ 4/11+19*e)
    (hf : 0 ≤ f) (hf' : f ≤ l) (hl : l ≤ 100*e)
    (ht : -e ≤ t) (ht' : t ≤ 120*e)
    (hx : x = d-a-f-t) (hy : y = d-b-f-t) (hz : z = d-l-q) :
    5/22-300*e ≤ x ∧ x ≤ 5/22+300*e ∧
    2/11-300*e ≤ y ∧ y ≤ 2/11+300*e ∧ 1/16-146*e ≤ z := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem unit_ratio {r k E : ℝ} (hr : 0 < r) (hk : 0 < k) (he : E ≤ k^3) :
    E / (r*k*k^2) * r ≤ 1 := by
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right he hr.le]

#print axioms unit_corner
#print axioms unit_excess
#print axioms unit_losses
#print axioms unit_shorten
#print axioms unit_support
#print axioms unit_ratio
end B33
