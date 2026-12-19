import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

theorem bdilm_fibre {F : Type} [Field F] (a b l t : F)
    (hl : l ≠ 0) (ht : t ≠ 0) :
    (a+t)/l + b*(a+t)/(l*t) = (a+b+(t+a*b/t))/l := by
  field_simp
  ring

theorem bdilm_quadratic {F : Type} [Field F] (a b t z : F)
    (h : t^2-(z-a-b)*t+a*b = 0) :
    (2*t-(z-a-b))^2=(z-a-b)^2-4*a*b := by
  calc
    _ = (z-a-b)^2-4*a*b + 4*(t^2-(z-a-b)*t+a*b) := by ring
    _ = _ := by rw [h]; ring

theorem bdilm_parseval (q d e m : ℝ) :
    q*m-1-(q*(1-d)+1)-(q*(1-e)+1)+(q-1)+(q*d-1)*(q*e-1)
    = q*(m+q*d*e-1)-3 := by ring

theorem bdilm_collision {F : Type} [Field F] (h l k i w v : F)
    (a : h^2*k=l^2*w) (b : h^2*i=l^2*v) (hh : h ≠ 0) :
    k*v=i*w := by
  apply mul_left_cancel₀ (pow_ne_zero 2 hh)
  rw [← mul_assoc, ← mul_assoc, a, b]
  ring

theorem bdilm_trace (H K Q : ℝ) (h : H ≠ 0) (k : K ≠ 0) :
    (H*K^2)*(Q^2*K^2)/(H*K^4)^2 = Q^2/(H*K^4) := by field_simp

theorem bdilm_budget :
    ((85:ℝ)-51-40)/2 = -3 ∧ (85:ℝ)/2-51/4-40 = -10.25 ∧
    (85:ℝ)/2-40-27 = -24.5 := by refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.bdilm_fibre
#print axioms B33.bdilm_quadratic
#print axioms B33.bdilm_parseval
#print axioms B33.bdilm_collision
#print axioms B33.bdilm_trace
#print axioms B33.bdilm_budget
