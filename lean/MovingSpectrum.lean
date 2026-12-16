import Mathlib

namespace B33
open Finset

theorem ms_alias {u n v k y z : ℤ}
    (h : u*v = 1 + n*k) (h1 : n ∣ v*y - v*z) :
    n ∣ y-z := by
  obtain ⟨b,hb⟩ := h1
  refine ⟨u*b - k*(y-z), ?_⟩
  linear_combination u * hb - (y-z) * h

theorem ms_slope {F : Type*} [Field F] {c d f : F}
    (hc : c ≠ 0) (hd : d ≠ 0) (hf : f ≠ 0) (h : d ≠ f) :
    c / d ≠ c / f := by
  intro he
  rw [div_eq_div_iff hd hf] at he
  exact h (mul_left_cancel₀ hc he.symm)

theorem ms_shift {F : Type*} [Field F] (a b c h : F) (ha : a ≠ 0) :
    a*h + b = c → h = (c-b)/a := by
  intro he
  rw [eq_div_iff ha]
  linear_combination he

theorem ms_difference (a b c h x : ℝ) :
    (a*(x+h)^2+b*(x+h)+c) - (a*x^2+b*x+c) =
      2*a*h*x + a*h^2 + b*h := by ring

theorem ms_gram {ι : Type*} (s : Finset ι) (a : ι → ℝ)
    (h b : ℝ) (hb : 0 ≤ b) :
    h * ∑ i ∈ s, a i ^ 2 + b * (∑ i ∈ s, a i)^2 ≤
    (h + b*s.card) * ∑ i ∈ s, a i ^ 2 := by
  have hx : (∑ i ∈ s, a i)^2 ≤ s.card * ∑ i ∈ s, a i^2 := by
    simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] using
      sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) a
  rw [add_mul, mul_assoc]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hx hb)

theorem ms_cost {q j t w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) :
    let h := q-j
    let d := 2*q-t
    let n := w+2*j+d
    h+5.8 < n ∧ n+0.01 < q ∧
      0.01+(21+(q/2-h))/2 < -5.2 ∧
      0.01+(5.2+(q/2-h)/2)/2 < -5.2 ∧
      d > 57.99 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals linarith

#print axioms ms_alias
#print axioms ms_slope
#print axioms ms_shift
#print axioms ms_difference
#print axioms ms_gram
#print axioms ms_cost
end B33
