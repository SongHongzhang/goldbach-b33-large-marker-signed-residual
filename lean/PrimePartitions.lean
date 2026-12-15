import Mathlib

namespace B33

theorem pp_insert (k : ℕ) :
    ((k+1:ℕ) : ℤ) * ((-1:ℤ)^k * (k.factorial : ℤ)) +
      (-1:ℤ)^(k+1) * ((k+1).factorial : ℤ) = 0 := by
  rw [pow_succ, Nat.factorial_succ]
  push_cast
  ring

theorem pp_order (j k : ℕ) :
    (-1:ℤ)^(j+k+1) * (j.factorial : ℤ) * (k.factorial : ℤ) =
      -(((-1:ℤ)^j * (j.factorial : ℤ)) * ((-1:ℤ)^k * (k.factorial : ℤ))) := by
  rw [pow_succ, pow_add]
  ring

theorem pp_cut {a b : ℚ} (ha : 0 < a) (hb : 0 < b) :
    (1/(a+b))*((a+b)/(2*a*b)) = (1/a)*(1/b)/2 := by
  have h : 0 < a+b := by linarith
  field_simp

theorem pp_nogap {x y : ℝ} (hx : x < 0.0856) (hy : y < 0.0856)
    (hs : 0.0856 ≤ x+y) : 0.0856 ≤ x+y ∧ x+y < 0.24995 := by
  constructor <;> linarith

theorem pp_limit :
    (15:ℝ)*0.0392 > 0.5785 ∧ (3:ℝ)*0.0392 > 0.0856 ∧
    (0.507:ℝ)-0.0856 > 0.24995 ∧ (3:ℝ)*0.24995 > 0.5785 := by norm_num

theorem pp_signs :
    ((1:ℤ) = (-1)^0 ∧ -1 = (-1:ℤ)^1 ∧ -1+2 = (-1:ℤ)^2) ∧
    ((-1:ℤ) = -(-2)^0 ∧ 2 = -(-2:ℤ)^1 ∧ 2-6 = -(-2:ℤ)^2) := by norm_num

theorem pp_combine (x y a b : ℤ) :
    -(a*b + (-a*x)*b + a*(-b*y)) = a*b*(x+y-1) := by ring

theorem pp_example :
    ((3:ℤ)+1-1) - 2*(2*1+1-1)+(4*0+1-1) = -1 ∧
    ((3:ℤ)+3-1) = 5 := by norm_num

end B33

#print axioms B33.pp_insert
#print axioms B33.pp_order
#print axioms B33.pp_cut
#print axioms B33.pp_nogap
#print axioms B33.pp_limit
#print axioms B33.pp_signs
#print axioms B33.pp_combine
#print axioms B33.pp_example
