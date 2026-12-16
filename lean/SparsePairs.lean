import Mathlib

namespace B33

theorem sp_repeated {a b t u t' u' : ℤ} (h : IsCoprime a b)
    (he : t*b-u*a = t'*b-u'*a) : a ∣ t-t' := by
  have he' : (t-t')*b = (u-u')*a := by linarith
  obtain ⟨x,y,hxy⟩ := h
  refine ⟨(t-t')*x+(u-u')*y, ?_⟩
  calc
    _ = (t-t')*(x*a+y*b) := by rw [hxy, mul_one]
    _ = _ := by linear_combination y * he'

theorem sp_step {a b b' t u u' v : ℤ} (h : t*b-u*a = v)
    (h' : t*b'-u'*a = v) (ha : a ≠ 0) (hb : b = b') : u = u' := by
  subst b'
  exact mul_right_cancel₀ ha (by linarith : u*a = u'*a)

theorem sp_small {D K V : ℝ} (hd : 0 < D) (hk : 0 < K) :
    (D^2*K^2+D*K^3)*(V/(D*K)) = V*(D*K+K^2) := by
  field_simp

theorem sp_absorb {w k t : ℝ} (hw : 0 < w)
    (hk : 1 ≤ k) (ht : k ≤ t) :
    min 1 (w*t/k) * (1+w*t) ≤ 2*w*t := by
  have hw0 : 0 ≤ w*t := mul_nonneg hw.le (by linarith)
  have ha : min 1 (w*t/k) ≤ w*t := by
    apply le_trans (min_le_right _ _)
    exact div_le_self hw0 hk
  have hb := mul_le_mul_of_nonneg_right (min_le_left (1:ℝ) (w*t/k))
    hw0
  linarith

theorem sp_loss {L : ℝ} (h : 1 ≤ L) :
    L^2 * L^4 ≤ L^7 := by
  nlinarith [mul_le_mul_of_nonneg_left h (show 0 ≤ L^6 by positivity)]

theorem sp_collision {s x y u w : ℝ} (hh : x+y-1-u ≤ 2*s-1)
    (hw : 2*s-1 < w) : x+y-1-u-w < 0 := by linarith

theorem sp_zero {x y v : ℝ} (hx : x ≤ 93/169+1/16)
    (hy : y ≤ 93/169+1/16) (hv : v ≤ 1/16) :
    2*(x+y-1)-y+v < -0.099 := by linarith

theorem sp_main {s x y u m r w : ℝ} (hx : x ≤ s+1/16)
    (hy : y ≤ s+1/16) (hu : u ≤ 1/8) (hm : 0 ≤ m) (hmr : m+r ≤ 1)
    (hw : 2*s-1 < w) (hr : 25*r ≤ 73-128*s) (hr' : 41*r ≤ 145-256*s) :
    (max x y+y)/2+3*u/2-1-w+(x+y-1-u)+(r+w)/2+
      7*m/128+max 0 (m/2-2*u)/4+7*(1-m-r)/64 < 0 := by
  have hxy : max x y ≤ s+1/16 := max_le hx hy
  rcases max_choice (0:ℝ) (m/2-2*u) with h | h <;> rw [h] <;> linarith

theorem sp_range {s : ℝ} (hs : s < 93/169) :
    2*s-1 < min ((73-128*s)/25) ((145-256*s)/41) := by
  apply lt_min <;> linarith

theorem sp_examples :
    (2*(0.511475:ℝ)-1 = 0.02295) ∧ (2*(0.5234:ℝ)-1 = 0.0468) ∧
    min ((73-128*(0.511475:ℝ))/25) ((145-256*0.511475)/41) = 0.301248 ∧
    min ((73-128*(0.5234:ℝ))/25) ((145-256*0.5234)/41) = 0.240192 ∧
    min ((73-128*(0.55:ℝ))/25) ((145-256*0.55)/41) = 21/205 := by
  norm_num [min_def]

end B33
#print axioms B33.sp_repeated
#print axioms B33.sp_step
#print axioms B33.sp_small
#print axioms B33.sp_absorb
#print axioms B33.sp_loss
#print axioms B33.sp_collision
#print axioms B33.sp_zero
#print axioms B33.sp_main
#print axioms B33.sp_range
#print axioms B33.sp_examples
