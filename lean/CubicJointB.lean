import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace B33

theorem bcubjoint_square (u v w z : ℚ) (hw : w ≠ 0) (h : u*w^2=v*z^2) :
    u*v=(v*z/w)^2 := by
  field_simp
  nlinarith [congrArg (fun a : ℚ => v*a) h]

theorem bcubjoint_coeff (b s t p r : ℚ)
    (hl : -2*(b+s) = -2*(b+t))
    (hc : (b-s)^2-4*p=(b-t)^2-4*r) :
    s=t ∧ p=r := by
  have e : s=t := by linarith
  rw [e] at hc
  exact ⟨e, by linarith⟩

theorem bcubjoint_return (x y : ℝ) :
    x*(x-1)+y*(y-1)+x+y=x^2+y^2 := by ring

theorem bcubjoint_clip (m t u v : ℝ) (ht : 0 < t)
    (hu : m*t ≤ u+v) : m ≤ (u+v)/t := by
  rw [le_div_iff₀ (by linarith : 0 < t)]
  linarith

theorem bcubjoint_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz0 : 111.9999 ≤ z) (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    2*k < x-4.96 ∧ x < 3*k ∧
    p+3*k/2-3*x/4-d/4-l+0.4 < -0.06 := by
  rw [_hk, _hp, _hd, _hl]
  refine ⟨?_, ?_, ?_⟩
  · linarith only [_hs, _hxx, _hyy, _hz0]
  · linarith only [_hss, _hx, _hy, _hz]
  · linarith only [_hs, _hx, _hz0, _ha, _hc, _hg]

end B33

#print axioms B33.bcubjoint_square
#print axioms B33.bcubjoint_coeff
#print axioms B33.bcubjoint_return
#print axioms B33.bcubjoint_clip
#print axioms B33.bcubjoint_window
