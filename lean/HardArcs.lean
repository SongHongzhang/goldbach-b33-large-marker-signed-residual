import Mathlib

namespace B33
open Finset

theorem ha_band {M h : ℝ} (hM : 0 < M) (hh : M ≤ h) (hh' : h ≤ 2*M) :
    1/4 ≤ h/(4*M) ∧ h/(4*M) ≤ 1/2 := by
  rw [le_div_iff₀ (by positivity), div_le_iff₀ (by positivity)]
  constructor <;> linarith

theorem ha_l1 {ι : Type*} (I : Finset ι) (a : ι → ℝ) {M J : ℝ}
    (hm : 0 < M) (hc : (I.card : ℝ) ≤ 4*M)
    (he : ∑ i ∈ I, a i ^ 2 ≤ J/M) :
    (∑ i ∈ I, a i)^2 ≤ 4*J := by
  have h := sum_mul_sq_le_sq_mul_sq I (fun _ => (1:ℝ)) a
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one] at h
  refine h.trans ((mul_le_mul_of_nonneg_right hc
    (sum_nonneg fun _ _ => sq_nonneg _)).trans ?_)
  have e := (le_div_iff₀ hm).mp he
  linarith

theorem ha_inj {K : ℤ} (hK : 0 < K) : Function.Injective (fun h : ℤ => K*h) := by
  exact fun _ _ h => mul_left_cancel₀ hK.ne' h

theorem ha_count {N K d r : ℝ} (hk : 0 < K)
    (h : N ≤ K*(1+(2*r/K)*(4*d^2))) : N ≤ K+8*r*d^2 := by
  apply h.trans
  field_simp
  exact le_of_eq (by ring)

theorem ha_layer {a b c : ℝ} (ha : 1 ≤ a) (hb : 0 ≤ b) :
    (b+a*c)/a^2 ≤ (b+c)/a := by
  have hp : 0 < a := by linarith
  field_simp
  nlinarith

theorem ha_sample {n d A B S : ℝ} (hd : 0 < d) (hn : n ≤ d^2)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hs : S^2 ≤ (n+d^2)*A*B/d^2) :
    S^2 ≤ 2*A*B := by
  apply hs.trans
  rw [div_le_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_right hn (mul_nonneg ha hb)]

theorem ha_exponents {k d : ℝ} (hk : k ≤ 0.85) (hd : d ≤ 0.573976) :
    k+0.15 ≤ 1 ∧ (1+k)/2 ≤ 0.925 ∧ 1/2+d-0.15/2 ≤ 0.998976 := by
  constructor <;> first | linarith | constructor <;> linarith

theorem ha_error {x y e f : ℝ} (h : |x-y| ≤ e) (hy : |y| ≤ f) : |x| ≤ f+e := by
  linarith [abs_sub_abs_le_abs_sub x y]

end B33
#print axioms B33.ha_band
#print axioms B33.ha_l1
#print axioms B33.ha_inj
#print axioms B33.ha_count
#print axioms B33.ha_layer
#print axioms B33.ha_sample
#print axioms B33.ha_exponents
#print axioms B33.ha_error
