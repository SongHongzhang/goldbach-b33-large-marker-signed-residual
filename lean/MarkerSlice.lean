import Mathlib

namespace B33

theorem slice_direction {a y b v : ℝ} (hy : y ≤ a) (ha : a ≤ 0.5725)
    (hb : 0.2478 < b) (hv : v ≤ b)
    (hs : (a+y)/2+b+max 0 (b-0.25)/2 ≤ 0.820305) :
    let h := a+y-1
    h-b < -0.10280 ∧ 2*h-y+v ≤ -0.034695 ∧
    (max a y + y)/2+b+max 0 (b-0.25)/2-0.8203125 ≤ -0.0000075 := by
  dsimp
  rw [max_eq_left hy]
  refine ⟨?_,?_,?_⟩ <;> linarith [le_max_left (0:ℝ) (b-0.25)]

theorem slice_room {p q x i b : ℝ} (hp : 0.507 < p) (hq : 0.507 < q)
    (hd : 0.06025 < x) (hj : 0.06025 < i)
    (hs : (p+q+x+i)/2+b+max 0 (b-0.25)/2 ≤ 0.820305) :
    2*b < 0.50408 ∧ 0.00292 < p-2*b ∧ 0.00292 < q-2*b ∧
    0.00046 < (min p q - 2*b)/2 - 0.001 := by
  have hm := le_max_right (0:ℝ) (b-0.25)
  rw [min_def]
  split <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem slice_cut (p q x i b z : ℝ) :
    (z < (p+q+x+i)/2+b+max 0 (b-0.25)/2) ↔
    (2*z-p-q-2*b-max 0 (b-0.25) < x+i) := by
  constructor <;> intro h <;> linarith

theorem slice_buffer {t u : ℝ}
    (hd : 0.12050 < t) (he : u ≤ max t 0.12051) :
    u ≤ t+0.00001 ∧ 0.060255 ≤ max t 0.12051 / 2 := by
  rw [max_def] at *
  split_ifs at * <;> constructor <;> linarith

theorem slice_progression {a : ℕ} (ha : 0 < a) (c v : ℕ) :
    a ∣ c*v ↔ a / a.gcd c ∣ v := by
  have hg := Nat.gcd_pos_of_pos_left c ha
  have he := Nat.div_mul_cancel (Nat.gcd_dvd_left a c)
  constructor
  · intro h
    have hd := Nat.dvd_gcd (dvd_mul_right a v) h
    rw [Nat.gcd_mul_right, Nat.mul_comm (a.gcd c)] at hd
    apply Nat.dvd_of_mul_dvd_mul_right hg
    rwa [he]
  · intro h
    have hd := Nat.mul_dvd_mul h (Nat.gcd_dvd_right a c)
    rwa [he, Nat.mul_comm v] at hd

theorem slice_region {c w v : ℝ} (hc : 0 < c) (hw : 0 < w) :
    w ≤ v ↔ c ≤ c*w*v / w^2 := by
  rw [le_div_iff₀ (by positivity : 0 < w^2), sq, ← mul_assoc]
  exact (mul_le_mul_iff_right₀ (mul_pos hc hw)).symm

end B33

#print axioms B33.slice_direction
#print axioms B33.slice_room
#print axioms B33.slice_cut
#print axioms B33.slice_buffer
#print axioms B33.slice_progression
#print axioms B33.slice_region
