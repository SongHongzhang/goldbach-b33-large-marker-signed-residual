import Mathlib
namespace B33

theorem split_sieve_gcd {u v g : ℕ} (hg : g ∣ u*v) :
    ∃ a b i j : ℕ, g = a*b ∧ u = a*i ∧ v = b*j := by
  obtain ⟨a,b,ha,hb,hab⟩ := Nat.dvd_mul.mp hg
  obtain ⟨i,hi⟩ := ha
  obtain ⟨j,hj⟩ := hb
  exact ⟨a,b,i,j,hab.symm,hi,hj⟩

theorem strip_sieve_gcd {a b i j y q n : ℕ} (h : a*i*(b*j) + a*b*y*q = a*b*n)
    (hp : 0 < a*b) : i*j + y*q = n := by
  apply Nat.eq_of_mul_eq_mul_left hp
  convert h using 1
  ring

theorem local_sieve_budget (p : ℝ) (hp : 0 < p) :
    (1-1/p)*(1-2/p) + (2/p-1/p^2) + (p-1)/p^2 = 1 := by
  field_simp
  ring

theorem cutoff_count (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a+b ≤ 1) (t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    0 ≤ (1-a-b)+t*a ∧ (1-a-b)+t*a ≤ 1 := by
  constructor
  · exact add_nonneg (by linarith) (mul_nonneg ht ha)
  · nlinarith

theorem fourth_divisor (e : ℕ) :
    (e+2)*(e+3)*(e+4) ≤ 24*(e+1)^3 := by
  calc
    _ ≤ (2*(e+1))*(3*(e+1))*(4*(e+1)) := by gcongr <;> omega
    _ = 24*(e+1)^3 := by ring

theorem tolerance_log : Real.log (8 / 0.003) < 8 := by
  apply (Real.log_lt_iff_lt_exp (by norm_num : (0 : ℝ) < 8 / 0.003)).mpr
  calc
    _ < (2.7 : ℝ)^8 := by norm_num
    _ ≤ (Real.exp 1)^8 := by
      gcongr
      linarith [Real.exp_one_gt_d9]
    _ = Real.exp 8 := by rw [← Real.exp_nat_mul]; norm_num

theorem tolerance_budget {r x : ℝ} (hr : r ≤ 0.003) (hx : x ≤ 0.015) :
    2-3+x+9*r+(1-0.043) ≤ -0.001 ∧
    2-3+x+18*r ≤ -0.931 ∧
    (3/2:ℝ)*0.5382 < 1 ∧ (1:ℝ)-0.05+0.01 < 1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

#print axioms split_sieve_gcd
#print axioms strip_sieve_gcd
#print axioms local_sieve_budget
#print axioms cutoff_count
#print axioms fourth_divisor
#print axioms tolerance_log
#print axioms tolerance_budget
end B33
