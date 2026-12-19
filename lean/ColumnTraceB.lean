import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bcoltrace_norm (k q h : ℝ) (hk : k ≠ 0) (hh : h ≠ 0) :
    (h^2*k^3+q^2*h^2*k+q*k^2*h*k)/(h^2*k^4) =
    1/k + q^2/k^3 + q/(h*k) := by
  field_simp

theorem bcoltrace_gram (t d e a b u v : ℝ)
    (ht : t=d+e) (hd : d ≤ a*b) (he : e^2 ≤ (u*v)^2)
    (hu : 0 ≤ u) (hv : 0 ≤ v) : t ≤ a*b+u*v := by
  have h := mul_nonneg hu hv
  nlinarith

theorem bcoltrace_window (s x y z a c g d k l p : ℝ)
    (_hx : 84.99999 ≤ x) (_hxx : x ≤ 85.00001)
    (_hy : 10.99999 ≤ y) (_hyy : y ≤ 11)
    (_hz : z ≤ 112.0001) (_hs : s ≤ 56.01) (_hss : 53.3 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g) (_hw : 6*a+4*c+g < 5.1)
    (_hd : d=x+2*y-2*a-c-g-s) (_hk : k=s+x+y-z)
    (_hl : l=y-a-c-g) (_hp : p=2*s-x-8*a-6*c-2*g) :
    let t := (x-d)/2-k;
    -k < t ∧ x-3*k < t-5.24 ∧
    2*p+30.85-d+t-l < -0.104 ∧
    2*p+t-2*l < 9.036 ∧
    p+x/2-3*k/2-l < -1.49 := by
  dsimp
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bcoltrace_norm
#print axioms B33.bcoltrace_gram
#print axioms B33.bcoltrace_window
