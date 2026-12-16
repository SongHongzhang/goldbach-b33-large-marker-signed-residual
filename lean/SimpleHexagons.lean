import Mathlib

namespace B33

theorem sh_trace {ι : Type*} (s : Finset ι) (x : ι → ℝ) :
    (∑ i ∈ s, x i ^ 4)^2 ≤
      (∑ i ∈ s, x i ^ 2) * ∑ i ∈ s, x i ^ 6 := by
  have hx (i : ι) : x i * x i ^ 3 = x i ^ 4 := by ring
  have hy (i : ι) : (x i ^ 3)^2 = x i ^ 6 := by ring
  have e : (∑ i ∈ s, x i * x i ^ 3) = ∑ i ∈ s, x i ^ 4 :=
    Finset.sum_congr rfl (fun i _ => hx i)
  have f : (∑ i ∈ s, (x i ^ 3)^2) = ∑ i ∈ s, x i ^ 6 :=
    Finset.sum_congr rfl (fun i _ => hy i)
  rw [← e, ← f]
  exact Finset.sum_mul_sq_le_sq_mul_sq s x (fun i => x i ^ 3)

theorem sh_repeat {x y n : ℝ} (hn : 0 ≤ n) (hy : 0 ≤ y)
    (h : x ^ 2 ≤ n ^ 2 * y ^ 2) :
    n*x ≤ n^2*y := by
  have hx : x ≤ n*y := by
    by_contra! h'
    nlinarith [mul_self_lt_mul_self (mul_nonneg hn hy) h']
  convert mul_le_mul_of_nonneg_left hx hn using 1
  ring

theorem sh_absorb {T S A : ℝ} (h : T^2 ≤ S + A*T + A^2) :
    T^2 ≤ 2*S + 3*A^2 := by nlinarith [sq_nonneg (T-A)]

theorem sh_tally {j t X Q : ℝ} (hj : 0 ≤ j) (ht : 0 ≤ t) (h : j*t*X = Q) :
    j * (t*(t-1)) * X^2 ≤ Q * (t*X) := by
  rw [← h]
  nlinarith [show 0 ≤ j*t*X^2 by positivity]

theorem sh_budget {q j t w z : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003)
    (hw : |w| ≤ 0.0001) (hz : -5.2 ≤ z ∧ z ≤ 0.01) :
    let d := w+2*q-t+z
    d/2 > 26.39 ∧ q-j-d > 15.98 ∧
      (0.01 : ℝ) - 30.6/6 < -5.05 ∧ (0.01 : ℝ) - 15.98/3 < -5.31 := by
  simp only [abs_le] at *
  repeat' apply And.intro
  all_goals first | norm_num1; done | linarith

#print axioms sh_trace
#print axioms sh_repeat
#print axioms sh_absorb
#print axioms sh_tally
#print axioms sh_budget
end B33
