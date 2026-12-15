import Mathlib

namespace B33
open Finset

theorem ue_fourth {ι : Type*} (s : Finset ι) (f w : ι → ℝ) :
    (∑ i ∈ s, |f i| * w i)^4 ≤
      (∑ i ∈ s, (f i)^2)^2 * ((s.filter (fun i => f i ≠ 0)).card *
      (∑ i ∈ s, (w i)^4)) := by
  let t := s.filter (fun i => f i ≠ 0)
  have sub : t ⊆ s := filter_subset _ _
  have h : ∑ i ∈ t, |f i| * w i = ∑ i ∈ s, |f i| * w i := by
    apply sum_subset sub
    intro i hi ht
    simp_all [t]
  have h₁ : (∑ i ∈ t, |f i| * w i)^2 ≤
      (∑ i ∈ s, (f i)^2) * ∑ i ∈ t, (w i)^2 := by
    refine le_trans (sum_mul_sq_le_sq_mul_sq t (fun i => |f i|) w) ?_
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    simp only [sq_abs]
    exact sum_le_sum_of_subset_of_nonneg sub (by intros; positivity)
  have h₂ : (∑ i ∈ t, (w i)^2)^2 ≤ (t.card : ℝ) * ∑ i ∈ s, (w i)^4 := by
    have hh := sum_mul_sq_le_sq_mul_sq t (fun _ => (1:ℝ)) (fun i => (w i)^2)
    simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, ← pow_mul, show (2:ℕ)*2 = 4 by decide] at hh
    refine hh.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    exact sum_le_sum_of_subset_of_nonneg sub (by intros; positivity)
  rw [← h, show (4:ℕ)=2*2 by decide, pow_mul]
  refine le_trans (pow_le_pow_left₀ (sq_nonneg _) h₁ 2) ?_
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left h₂ (sq_nonneg _)

theorem ue_bad {B t s n : ℕ} (h : s ∣ n-B*t) (hb : B*t ≤ n) :
    Nat.gcd B s ∣ n := by
  have h₀ := dvd_trans (Nat.gcd_dvd_right B s) h
  have h₁ := dvd_mul_of_dvd_left (Nat.gcd_dvd_left B s) t
  simpa [Nat.sub_add_cancel hb] using dvd_add h₀ h₁

theorem ue_two_classes {p n B u v : ℤ} (hp : ¬ p ∣ n)
    (h₁ : u ≡ 0 [ZMOD p]) (h₂ : B*v ≡ n [ZMOD p]) :
    ¬ u ≡ v [ZMOD p] := by
  intro h
  have hh := h₂.symm.trans ((h.symm.trans h₁).mul_left B)
  rw [mul_zero, Int.modEq_zero_iff_dvd] at hh
  exact hp hh

theorem ue_lcm {a b c d h : ℕ} (ha : a ∣ h) (hb : b ∣ h)
    (hc : c ∣ h) (hd : d ∣ h) :
    Nat.lcm (Nat.lcm a b) (Nat.lcm c d) ∣ h :=
  Nat.lcm_dvd (Nat.lcm_dvd ha hb) (Nat.lcm_dvd hc hd)

theorem ue_length {t r w : ℝ} (ht : 0.2631 < t) (hu : t+r ≤ 0.511475)
    (hw : w ≤ 0.0625) :
    0.426 ≤ 1-t-r-w ∧ 0.0625+0.2 < t ∧ r+w ≤ 0.310875 := by
  constructor
  · linarith
  constructor <;> linarith

theorem ue_savings {x y : ℝ} (hx : 0.4 ≤ x) (hy : y ≤ 0.3) :
    0.5-1.4*x ≤ -0.02 ∧ 1.4*y+0.02-(1+0.9)/4 ≤ -0.02 ∧
    (-0.02:ℝ)/4 = -0.005 := by
  exact ⟨by linarith, by linarith, by norm_num⟩

end B33

#print axioms B33.ue_fourth
#print axioms B33.ue_bad
#print axioms B33.ue_two_classes
#print axioms B33.ue_lcm
#print axioms B33.ue_length
#print axioms B33.ue_savings
