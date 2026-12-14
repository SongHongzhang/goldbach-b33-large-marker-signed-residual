import Mathlib

namespace B33
open Finset

/-- A common divisor of the target and the short variable stays in the weight. -/
theorem keep_short {s d k z t m : ℕ} (hs : s ≠ 0) (hd : d ∣ t)
    (hz : d ∣ z) (hc : d.Coprime k) :
    s * (m*t) ≡ s*z [MOD s*(d*k)] ↔ m*t ≡ z [MOD k] := by
  rw [Nat.ModEq.mul_left_cancel_iff' hs, ← Nat.modEq_and_modEq_iff_modEq_mul hc]
  have h : m*t ≡ z [MOD d] :=
    (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_right hd m)).trans
      (Nat.modEq_zero_iff_dvd.mpr hz).symm
  exact and_iff_right h

/-- A discrete telescoping majorant, including scales below 1. -/
theorem multiple_tail {H d : ℝ} (hH : 0 < H) (hd : 0 < d) (N : ℕ) :
    (∑ i ∈ range N, d * (H / (H + d * ((i:ℝ)+1)))^2) ≤ H := by
  suffices (∑ i ∈ range N, d * (H / (H + d * ((i:ℝ)+1)))^2)
      ≤ H - H^2/(H + d*N) from this.trans (sub_le_self _ (by positivity))
  induction N with
  | zero => simp; field_simp; linarith
  | succ N ih =>
    rw [sum_range_succ, Nat.cast_succ]
    refine (add_le_add_left ih _).trans ?_
    have ha : 0 < H + d * (N:ℝ) := by positivity
    have hb : 0 < H + d * ((N:ℝ)+1) := by positivity
    field_simp
    nlinarith [sq_nonneg (H*d)]

/-- A finite weighted bound uniform in the height H and cutoff M. -/
theorem gcd_tail {H : ℝ} (hH : 0 < H) {b : ℕ} (hb : b ≠ 0) (M : ℕ) :
    (∑ h ∈ Icc 1 M, (Nat.gcd h b : ℝ) * (H / (H + h))^2)
      ≤ b.divisors.card * H := by
  let w (d i h : ℕ) : ℝ :=
    if h = d * (i+1) then (d:ℝ) * (H / (H + d * ((i:ℝ)+1)))^2 else 0
  have hw (d i h : ℕ) : 0 ≤ w d i h := by unfold w; split <;> positivity
  calc
    _ ≤ ∑ h ∈ Icc 1 M, ∑ d ∈ b.divisors, ∑ i ∈ range M, w d i h := by
      refine sum_le_sum fun h hh => ?_
      obtain ⟨hp,hm⟩ := mem_Icc.mp hh
      let d := h.gcd b
      have hd : d ∈ b.divisors := Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_right h b,hb⟩
      have hdv : d ∣ h := Nat.gcd_dvd_left h b
      obtain ⟨i, hi⟩ := hdv
      cases i with
      | zero => simp at hi; omega
      | succ i =>
        have hi' : i ∈ range M := by
          apply mem_range.mpr
          have hv : i+1 ∣ h := by rw [hi]; exact dvd_mul_left _ _
          exact Nat.lt_of_succ_le ((Nat.le_of_dvd hp hv).trans hm)
        refine le_trans ?_ (single_le_sum (f := fun l => ∑ i ∈ range M, w l i h)
          (fun l _ => sum_nonneg fun j _ => hw l j h) hd)
        refine le_trans ?_ (single_le_sum (f := fun j => w d j h) (fun j _ => hw d j h) hi')
        dsimp only [w]
        rw [ite_eq_left hi]
        change (d:ℝ) * (H / (H + h))^2 ≤ _
        have he : (h:ℝ) = d * ((i:ℝ)+1) := by exact_mod_cast hi
        rw [he]
    _ = ∑ d ∈ b.divisors, ∑ i ∈ range M, ∑ h ∈ Icc 1 M, w d i h := by
      rw [sum_comm]
      exact sum_congr rfl fun d _ => sum_comm
    _ ≤ ∑ _d ∈ b.divisors, H := by
      refine sum_le_sum fun d hd => ?_
      have hd' : 0 < (d:ℝ) := by exact_mod_cast Nat.pos_of_mem_divisors hd
      refine le_trans ?_ (multiple_tail hH hd' M)
      refine sum_le_sum fun i _ => ?_
      simp only [w, sum_ite_eq', mem_Icc]
      split <;> first | exact le_rfl | positivity
    _ = _ := by simp

theorem log_join {q t : ℝ} (hq : q ≤ 0.5005) (ht : 0.064 ≤ t) (ht' : t ≤ 0.109) :
    1/16 < t ∧ 2*q + 1/16 < 1+t ∧ 4*q+6*t < 85/32 ∧ 2*q+6*t < 53/32 := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem log_spectrum {q i j t : ℝ}
    (hq : 7/16 ≤ q) (hq' : q ≤ 0.5005)
    (hi' : i ≤ 1/16) (hj' : j ≤ 1/16)
    (ht' : t ≤ 0.064) :
    let θ : ℝ := 7/32
    let p := q+i
    let w := q+p
    let h := w+j+t-1
    let u := j+2*t
    let r := 2*t
    let s := 2*t+2*j
    let v := h+u+t
    let m := max v (r+s)
    let E := 2*(h+u)-2*(w+2*u)
    let F := E+θ+max 0 (θ*v-h)
    0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r ≤ -0.019 ∧ F+1+v+r+s ≤ -0.019 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) ≤ -0.019 ∧
    E+2*p+v+r ≤ -0.019 := by
  dsimp
  rcases le_total (q+(q+i)+j+t-1+(j+2*t)+t) (2*t+(2*t+2*j)) with h|h
  · rw [max_eq_right h]
    refine ⟨by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;> linarith
  · rw [max_eq_left h]
    refine ⟨by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;> linarith

end B33

#print axioms B33.keep_short
#print axioms B33.multiple_tail
#print axioms B33.log_spectrum
#print axioms B33.log_join
#print axioms B33.gcd_tail
