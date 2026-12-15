import Mathlib

namespace B33

def localRam (p m : ℕ) : ℝ := if p ∣ m then (p : ℝ)-1 else -1

theorem ep_local (p m r : ℕ) :
    localRam p m * localRam p r =
      if p ∣ m+r then ((p : ℝ)-1) + ((p : ℝ)-2) * localRam p m
      else -1 - localRam p m - localRam p r := by
  unfold localRam
  by_cases hm : p ∣ m
  · have he : p ∣ m+r ↔ p ∣ r := Nat.dvd_add_right hm
    by_cases hr : p ∣ r <;> simp [hm, hr, he] <;> ring
  · by_cases hr : p ∣ r
    · have he : ¬ p ∣ m+r := fun h => hm ((Nat.dvd_add_left hr).mp h)
      simp [hm, hr, he]
    · by_cases h : p ∣ m+r <;> simp [hm, hr, h]
      ring

theorem ep_two (m r : ℕ) (he : 2 ∣ m+r) :
    localRam 2 m * localRam 2 r = 1 := by
  rw [ep_local, ite_eq_left he]
  norm_num

theorem ep_size (p : ℝ) (hp : 2 ≤ p) :
    |p-1| + |p-2| ≤ 2*p ∧ (3 : ℝ) ≤ 2*p := by
  rw [abs_of_nonneg (show 0 ≤ p-1 by linarith), abs_of_nonneg (show 0 ≤ p-2 by linarith)]
  constructor <;> linarith

theorem ep_modulus {s t g x y f : ℝ}
    (h : s*t = g*f*(x*y)) (hs : s ≠ 0) (ht : t ≠ 0) :
    (x*y)/(s*t) = 1/(g*f) := by
  have h0 := mul_ne_zero hs ht
  rw [h] at h0 ⊢
  exact (div_eq_div_iff h0 (left_ne_zero_of_mul h0)).2 (by ring)

theorem ep_solve {x y a b k : ℤ} (he : a*y-b*x ≡ k [ZMOD x*y]) :
    a*y ≡ k [ZMOD x] ∧ -(b*x) ≡ k [ZMOD y] := by
  have h1 := he.of_dvd (dvd_mul_right x y)
  have h2 := he.of_dvd (dvd_mul_left y x)
  simp only [Int.modEq_iff_dvd] at h1 h2 ⊢
  constructor
  · convert Int.dvd_sub h1 (dvd_mul_left x b) using 1
    ring
  · convert Int.dvd_add h2 (dvd_mul_right y a) using 1
    ring

theorem ep_ends (n : ℕ) {z v w : ℂ} (h : v*z^n = w) (hz : z ≠ 1) :
    v * ∑ m ∈ Finset.range n, z^m = (w-v)/(z-1) := by
  rw [geom_sum_eq hz, ← mul_div_assoc, mul_sub, h, mul_one]

theorem ep_half (n : ℕ) {z v w : ℂ} (h : v*z^n = w) (hz : z ≠ 1) :
    v * ((1+z)/2) * ∑ m ∈ Finset.range n, z^m =
      ((1+z)/(2*(z-1))) * (w-v) := by
  rw [mul_comm v, mul_assoc, ep_ends n h hz]
  rw [div_mul_div_comm, div_mul_eq_mul_div]

theorem ep_pair (a b : ℝ) :
    (Complex.exp (a*Complex.I) - Complex.exp (-b*Complex.I)) -
    (Complex.exp (-a*Complex.I) - Complex.exp (b*Complex.I)) =
    2*Complex.I*(Complex.sin a+Complex.sin b) := by
  rw [Complex.sin, Complex.sin]
  simp only [neg_mul]
  ring_nf
  simp [Complex.I_sq]
  ring

end B33
#print axioms B33.ep_local
#print axioms B33.ep_two
#print axioms B33.ep_size
#print axioms B33.ep_modulus
#print axioms B33.ep_solve
#print axioms B33.ep_ends
#print axioms B33.ep_half
#print axioms B33.ep_pair
