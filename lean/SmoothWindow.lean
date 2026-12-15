import Mathlib

namespace B33

theorem sw_gap {u w σ v d l r k : ℝ}
    (hu : w = u+1/16-σ) (hs : 2*d ≤ σ)
    (hv : 0.06255 ≤ v) (hl : l ≤ d)
    (hk : u-0.00001 ≤ k) :
    w-(v-l+r)-(k-l-r) ≤ -0.00004 ∧
    w-k ≤ 0.06251-σ := by
  constructor <;> linarith

theorem sw_range {U k t h : ℝ} (ha : 0.2631 ≤ U)
    (hb : U ≤ 0.27305) (ht : 0 ≤ t) (ht' : t ≤ 0.00597)
    (hl : 0.2005 ≤ k) (hk : k ≤ h) (hh : h ≤ 0.2105) :
    let E := (1+h-t)/2+1.5*U-0.9453125-57/64*(h-k)
    0.19453 ≤ k-t ∧ k-t-U ≤ -0.0526 ∧
    E ≤ 0.0695125 ∧ E-25/64*(k-t) ≤ -0.0088 ∧ U+(k-t) ≤ 0.48355 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

theorem sw_large {U k t h b : ℝ}
    (hu : U ≤ 0.27305) (ht : 0 ≤ t) (hk : k ≤ h)
    (hh : h ≤ 0.2105) (hb : U-(k-t)-0.000025 ≤ b) :
    2*U-0.5 ≤ b ∧
    (1+h-t)/2+U-0.8203125-57/64*(h-k)+max (-b) (k-t-U) ≤ -0.0045375 := by
  constructor
  · linarith
  · rcases le_total (-b) (k-t-U) with he|he
    · rw [max_eq_right he]
      linarith
    · rw [max_eq_left he]
      linarith

theorem sw_exponent (h t k w : ℝ) :
    k-t+w-(1+h-t-w)/2+7/64*(h-k) =
      (h-1+3*w)/2-57/64*(h-k)-t/2 := by
  ring

theorem sw_base {h u k w σ : ℝ} (hw : w = u + 1/16 - σ) :
    (h-1+3*w)/2-57/64*(h-k) =
      2*(k-13/64)-25/64*(h-k)-1.5*(k-u+σ) := by
  rw [hw]
  ring

theorem sw_filter {h k u σ ε : ℝ}
    (hl : u - ε ≤ k) (hh : k ≤ h)
    (hf : -ε ≤ 2*(k-13/64)-25/64*(h-k)-1.5*(k-u+σ)) :
    13/64+25/153*(h-13/64)+32/51*σ-160/153*ε ≤ k ∧
    13/64+3/4*σ-5/4*ε ≤ h := by
  constructor <;> linarith

theorem sw_ceiling {h k U ε : ℝ} (hk : k ≤ h)
    (hf : -ε ≤ (h-1+3*U)/2-57/64*(h-k)) :
    1-2*ε ≤ h+3*U ∧ h-k ≤ 32/57*(h-1+3*U+2*ε) := by
  constructor <;> linarith

end B33
#print axioms B33.sw_gap
#print axioms B33.sw_range
#print axioms B33.sw_large
#print axioms B33.sw_exponent
#print axioms B33.sw_base
#print axioms B33.sw_filter
#print axioms B33.sw_ceiling
