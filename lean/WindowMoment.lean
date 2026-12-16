import Mathlib
namespace B33

theorem anchor_unique {a d e r s : ℕ} (hs : 0 < s) (hd : d*s=a*r)
    (he : e*s=a*r) : d=e := Nat.eq_of_mul_eq_mul_right hs (hd.trans he.symm)

theorem reduced_ratio {a d : ℕ} (ha : 0 < a) (hd : 0 < d) :
    ∃ r s : ℕ, Nat.Coprime r s ∧ 0 < r ∧ 0 < s ∧ r ∣ d ∧ s ∣ a ∧ d*s=a*r := by
  have hg : 0 < Nat.gcd d a := Nat.gcd_pos_of_pos_left _ hd
  have h1 := Nat.gcd_dvd_left d a
  have h2 := Nat.gcd_dvd_right d a
  refine ⟨d / Nat.gcd d a, a / Nat.gcd d a, Nat.coprime_div_gcd_div_gcd hg,
    Nat.div_pos (Nat.le_of_dvd hd h1) hg, Nat.div_pos (Nat.le_of_dvd ha h2) hg,
    Nat.div_dvd_of_dvd h1, Nat.div_dvd_of_dvd h2, ?_⟩
  apply Nat.eq_of_mul_eq_mul_left hg
  rw [mul_left_comm, Nat.mul_div_cancel' h2, mul_left_comm (Nat.gcd d a),
    Nat.mul_div_cancel' h1, mul_comm]

theorem anchor_width {a d T Z : ℝ} (ha : Z < T*a) (hd : d ≤ Z) :
    d < T*a := hd.trans_lt ha

theorem local_cube {N k : ℕ} (h : N ≤ 3^k) : N^3 ≤ N*9^k := by
  calc
    _ = N*N^2 := by ring
    _ ≤ N*(3^k)^2 := by gcongr
    _ = _ := by rw [← pow_mul, mul_comm k, pow_mul]; norm_num

theorem largest_band {x y p : ℝ} (hx : p < x+y) (hy : x-y < p) :
    x-y < p ∧ p < x+y ∧ x+y-(x-y)=2*y := by exact ⟨hy,hx,by ring⟩

theorem short_moment_cost {t : ℝ} (ht : t ≤ 0.0035) :
    (3^3-1)*2*t < 1 ∧ (3^4-1)*2*t < 1 ∧
    (0.0155:ℝ)+0.0037*(1+6.4) < 0.043 ∧
    (0.044:ℝ)+0.03+2*0.007*7 < 1 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

#print axioms anchor_unique
#print axioms reduced_ratio
#print axioms anchor_width
#print axioms local_cube
#print axioms largest_band
#print axioms short_moment_cost
end B33
