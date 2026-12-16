import Mathlib

namespace B33

open Finset

theorem hd_large {X Y R a : ℝ} (ha : 0 ≤ a)
    (h : R*a ≤ X*(a/2)+Y*R) (hx' : X ≤ R) (hr' : 0 < R) :
    a/2 ≤ Y := by
  apply le_of_mul_le_mul_left _ hr'
  nlinarith [mul_le_mul_of_nonneg_right hx' ha]

theorem hd_tail {ι : Type*} (S : Finset ι) (f : ι → ℝ) {a : ℝ}
    (ha : 0 ≤ a) (hf : ∀ i ∈ S, a ≤ f i) :
    S.card*a^2 ≤ ∑ i ∈ S, f i^2 := by
  have h : ∑ _i ∈ S, a^2 ≤ ∑ i ∈ S, f i^2 :=
    sum_le_sum fun i hi => pow_le_pow_left₀ ha (hf i hi) 2
  simpa using h

theorem hd_pairs {ι : Type*} (D : Finset ι) (r : ι → ℝ)
    {B : ℝ} (hb : 0 ≤ B) (h : B ≤ ∑ z ∈ D, r z) :
    B^2 ≤ D.card * ∑ z ∈ D, (r z)^2 := by
  have h1 := sum_mul_sq_le_sq_mul_sq D (fun _ => (1:ℝ)) r
  have h2 : B^2 ≤ (∑ z ∈ D, r z)^2 := by gcongr
  exact h2.trans (by simpa using h1)

theorem hd_multiplicity {ι : Type*} (S : Finset ι) (r : ι → ℝ)
    {M : ℝ} (hr : ∀ i ∈ S, 0 ≤ r i) (hm : ∀ i ∈ S, r i ≤ M) :
    ∑ i ∈ S, r i^2 ≤ M * ∑ i ∈ S, r i := by
  rw [mul_sum]
  exact sum_le_sum fun i hi => by
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hm i hi) (hr i hi)

theorem hd_cancel {R M H : ℝ} (hR : 0 < R) (h : R^2 ≤ H*(M*R)) :
    R ≤ H*M := by
  apply le_of_mul_le_mul_right _ hR
  nlinarith

theorem hd_weight {ι : Type*} (I : Finset ι)
    (w f : ι → ℝ) {B : ℝ} (hw : ∀ i ∈ I, 0 ≤ w i)
    (hs : ∑ i ∈ I, w i = 1) (h : ∀ i ∈ I, f i^2 ≤ B) :
    (∑ i ∈ I, w i*f i)^2 ≤ B := by
  have hv : ∑ i ∈ I, w i * f i^2 ≤ B := by
    calc
      _ ≤ ∑ i ∈ I, w i * B :=
        sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (h i hi) (hw i hi)
      _ = _ := by rw [← sum_mul, hs, one_mul]
  let m := ∑ i ∈ I, w i * f i
  have hp : 0 ≤ ∑ i ∈ I, w i * (f i - m)^2 :=
    sum_nonneg fun i hi => mul_nonneg (hw i hi) (sq_nonneg _)
  simp_rw [show ∀ i, w i*(f i-m)^2 = w i*f i^2 - (w i*f i)*(2*m)+w i*m^2
      from fun i => by ring] at hp
  rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, hs] at hp
  change m^2 ≤ B
  change 0 ≤ _ - m * (2*m) + 1*m^2 at hp
  linarith

theorem hd_triple (k : ℝ) :
    (11/24-2*k)/3 = 11/72-2*k/3 := by ring

end B33
#print axioms B33.hd_large
#print axioms B33.hd_tail
#print axioms B33.hd_pairs
#print axioms B33.hd_multiplicity
#print axioms B33.hd_cancel
#print axioms B33.hd_weight
#print axioms B33.hd_triple
