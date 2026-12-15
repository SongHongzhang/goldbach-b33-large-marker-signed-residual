import Mathlib

namespace B33

open ArithmeticFunction Finset
open scoped ArithmeticFunction
noncomputable section

theorem wide_support (w f : ArithmeticFunction ℝ) (D : ℕ)
    (hw : ∀ a < D, w a = 0) (i m : ℕ) (hm : m < D^i) :
    (w^i * f) m = 0 := by
  induction i generalizing m with
  | zero =>
    rw [pow_zero] at hm
    have : m = 0 := by omega
    simp [this]
  | succ i ih =>
    rw [pow_succ', mul_assoc, ArithmeticFunction.mul_apply]
    refine sum_eq_zero fun a ha => ?_
    have he := (Nat.mem_divisorsAntidiagonal.mp ha).1
    by_cases hl : a.1 < D
    · rw [hw a.1 hl, zero_mul]
    have hr : a.2 < D^i := by
      by_contra! hc
      apply hm.not_ge
      rw [pow_succ', ← he]
      exact Nat.mul_le_mul (le_of_not_gt hl) hc
    rw [ih a.2 hr, mul_zero]

theorem wide_quadratic (f x : ArithmeticFunction ℝ) (m D : ℕ)
    (hx : ∀ a < D, (1-x) a = 0) (hm : m < D^3) (i : ℕ) :
    (x^i*f) m = f m - i * ((1-x)*f) m +
      i * ((i:ℝ)-1) / 2 * ((1-x)^(2:ℕ)*f) m := by
  have h2 (j : ℕ) : ((1-x)^(2:ℕ)*(x^j*f)) m = ((1-x)^(2:ℕ)*f) m := by
    induction j with
    | zero => simp
    | succ j hj =>
      have h := wide_support (1-x) (x^j*f) D hx 3 m hm
      have he : (1-x)^(2:ℕ)*(x^(j+1)*f) =
          (1-x)^(2:ℕ)*(x^j*f) - (1-x)^(3:ℕ)*(x^j*f) := by ring
      rw [he, sub_apply, h, sub_zero, hj]
  have h1 (j : ℕ) : ((1-x)*(x^j*f)) m = ((1-x)*f) m -
      j * ((1-x)^(2:ℕ)*f) m := by
    induction j with
    | zero => simp
    | succ j hj =>
      have he : (1-x)*(x^(j+1)*f) = (1-x)*(x^j*f) - (1-x)^(2:ℕ)*(x^j*f) := by ring
      rw [he, sub_apply, h2, hj, Nat.cast_succ]
      ring
  induction i with
  | zero => simp
  | succ i ih =>
    have he : x^(i+1)*f = x^i*f - (1-x)*(x^i*f) := by ring
    rw [he, sub_apply, h1, ih, Nat.cast_succ]
    ring

def wideCoeff (k i : ℕ) : ℤ :=
  (-1 : ℤ)^i * Nat.choose 15 (i+1) * Nat.choose i k

set_option maxRecDepth 8000 in
set_option maxHeartbeats 3000000 in
theorem wide_moments :
    (∀ k : Fin 15, (∑ i ∈ range 15, wideCoeff k.val i) = (-1 : ℤ)^k.val) ∧
    (∀ k : Fin 3, (∑ i ∈ range 15, wideCoeff k.val i * (i+1 : ℕ)) = 0 ∧
      (∑ i ∈ range 15, wideCoeff k.val i * (i+1 : ℕ) * (i:ℤ)) = 0) := by
  decide +kernel

theorem wide_restore (x f : ArithmeticFunction ℝ) (m D : ℕ)
    (hx : ∀ a < D, (1-x) a = 0) (hm : m < D^3) (k : Fin 3) :
    (∑ i ∈ range 15, (wideCoeff k.val i : ℝ)*(x^(i+1)*f) m)
    = (-1 : ℝ)^k.val * f m := by
  have h0 := congrArg (Int.cast : ℤ → ℝ) (wide_moments.1 ⟨k.val, by omega⟩)
  have h1 := congrArg (Int.cast : ℤ → ℝ) (wide_moments.2 k).1
  have h2 := congrArg (Int.cast : ℤ → ℝ) (wide_moments.2 k).2
  push_cast at h0 h1 h2
  let L := ((1-x)*f) m
  let Q := ((1-x)^(2:ℕ)*f) m / 2
  have he (i : ℕ) : (wideCoeff k.val i : ℝ)*(x^(i+1)*f) m =
      (wideCoeff k.val i : ℝ)*f m - (wideCoeff k.val i : ℝ)*(i+1 : ℝ)*L +
      (wideCoeff k.val i : ℝ)*(i+1 : ℝ)*i*Q := by
    rw [wide_quadratic f x m D hx hm, Nat.cast_succ]
    unfold L Q
    ring
  simp_rw [he]
  rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, ← sum_mul,
    h0, h1, h2]
  ring

end

theorem wide_lengths {r b : ℝ} (hr : 0.0392*r ≤ 0.5785) (hb : b < 0.0856) :
    r < 15 ∧ b < 3*0.0392 ∧ b+0.0392 < 0.12495 ∧
      (0.14805 : ℝ)+0.0392 < 0.18745 ∧ (0.21055 : ℝ)+0.0392 < 0.24995 := by
  exact ⟨by linarith,by linarith,by linarith,by norm_num,by norm_num⟩

theorem wide_completion {m r s d i h k : ℝ}
    (hm : m ≤ 0.5785) (hr : r+s < 0.0856) (hs : 0 ≤ s)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (hh : h ≤ 0.2105)
    (hk : k ≤ (m+s)/2+r+d+i) :
    k < 0.49985 ∧ h+k/2 < 0.460425 := by
  constructor <;> linarith

theorem wide_intervals {l a b d i : ℝ}
    (hs : a+b ≤ 1.0855) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) :
    let h := a+b+d+i-1
    (0.0856 ≤ l ∧ l ≤ 0.12495 → h+0.00005 ≤ l+d+i ∧ l+d+i ≤ 0.24995) ∧
    (0.14805 ≤ l ∧ l ≤ 0.18745 → h+0.00005 ≤ l+d ∧ l+d ≤ 0.24995) ∧
    (0.21055 ≤ l ∧ l ≤ 0.24995 → h+0.00005 ≤ l ∧ l ≤ 0.24995) := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> rintro ⟨_,_⟩ <;> constructor <;> linarith

theorem wide_trap {a b d i t l : ℝ}
    (hs : a+b ≤ 1.0855) (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (ht : 0.24995 ≤ t) (hl : 0.0856 ≤ l) (hu : l ≤ 0.24995)
    (h0 : l < a+b+d+i-1+0.00005 ∨ t < l)
    (h1 : l+d < a+b+d+i-1+0.00005 ∨ t < l+d)
    (h2 : l+i < a+b+d+i-1+0.00005 ∨ t < l+i)
    (h3 : l+d+i < a+b+d+i-1+0.00005 ∨ t < l+d+i) :
    t-(a+b+d+i-1)-0.00005 < min d i ∧ 0.0394 < min d i := by
  rcases h0 with h0|h0 <;> rcases h1 with h1|h1 <;>
    rcases h2 with h2|h2 <;> rcases h3 with h3|h3 <;>
    constructor <;> apply lt_min <;> linarith

theorem wide_density {a b d i h v : ℝ} (hs : a+b ≤ 1.0855)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625) (hh : h = a+b+d+i-1)
    (hv : a+d-b-i ≤ v)
    (hl : min 0.2631 (0.24995+v/4)-h-0.00005 < d) :
    0.05255 < d ∨ 4.2496 < 3*a+5*b := by
  rcases le_total 0.2631 (0.24995+v/4) with he|he
  · rw [min_eq_left he] at hl; left; linarith
  · rw [min_eq_right he] at hl; right; linarith

theorem wide_short_sum {l t r h d i : ℝ}
    (hx : (l+r+max d i < h+0.00005 ∧ t < l+d+i) ∨
      (l+r < h+0.00005 ∧ t < l+min d i)) :
    t-h-0.00005+r < min d i := by
  rcases le_total d i with he|he
  · rw [max_eq_right he,min_eq_left he] at hx
    rw [min_eq_left he]
    rcases hx with hx|hx <;> linarith
  · rw [max_eq_left he,min_eq_right he] at hx
    rw [min_eq_right he]
    rcases hx with hx|hx <;> linarith

theorem wide_ceiling {a b d i h v t : ℝ} (hs : a+b ≤ 1.0855)
    (hd : d ≤ 0.0625) (hi : i ≤ 0.0625)
    (hh : h = a+b+d+i-1) (hv : a+d-b-i ≤ v)
    (hl : min 0.2631 (0.24995+v/4)-h-0.00005+t < d) :
    (0.05255+t < d ∧ t < 0.00995) ∨ 4.2496+4*t < 3*a+5*b := by
  rcases le_total 0.2631 (0.24995+v/4) with he|he
  · rw [min_eq_left he] at hl; left; constructor <;> linarith
  · rw [min_eq_right he] at hl; right; linarith

end B33

#print axioms B33.wide_support
#print axioms B33.wide_quadratic
#print axioms B33.wide_moments
#print axioms B33.wide_restore
#print axioms B33.wide_lengths
#print axioms B33.wide_completion
#print axioms B33.wide_intervals
#print axioms B33.wide_trap
#print axioms B33.wide_density
#print axioms B33.wide_short_sum
#print axioms B33.wide_ceiling
