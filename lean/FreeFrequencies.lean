import Mathlib

namespace B33

theorem ff_count {g x y m z : ℤ} (hg : g ≠ 0) :
    (g*x ∣ g*m ∧ g*y ∣ g*z-g*m) ↔ (x ∣ m ∧ y ∣ z-m) := by
  rw [← mul_sub, mul_dvd_mul_iff_left hg, mul_dvd_mul_iff_left hg]

theorem ff_density {x y z g : ℝ} (hg : g ≠ 0) :
    g*z*g/((g*x)*(g*y)) = z/(x*y) := by
  rw [show g*z*g=g^2*z by ring,show g*x*(g*y)=g^2*(x*y) by ring]
  exact mul_div_mul_left _ _ (pow_ne_zero _ hg)

theorem ff_crt {x y z m b : ℤ} (h : IsCoprime x y)
    (hb : x*b ≡ 1 [ZMOD y]) :
    (x ∣ m ∧ y ∣ z-m) ↔ m ≡ x*b*z [ZMOD x*y] := by
  simp only [Int.modEq_iff_dvd] at *
  constructor
  · rintro ⟨hx,hy⟩
    apply IsCoprime.mul_dvd h
    · exact Int.dvd_sub (dvd_mul_of_dvd_left (dvd_mul_right x b) z) hx
    · convert Int.dvd_sub hy (dvd_mul_of_dvd_left hb z) using 1
      ring
  · intro hd
    constructor
    · have hm := (dvd_mul_right x y).trans hd
      convert Int.dvd_sub (dvd_mul_of_dvd_left (dvd_mul_right x b) z) hm using 1
      ring
    · have hm := (dvd_mul_left y x).trans hd
      convert Int.dvd_add hm (dvd_mul_of_dvd_left hb z) using 1
      ring

theorem ff_short {u h t ξ : ℝ} (k : ξ ≤ h-t) :
    ξ-(u-t) ≤ h-u := by
  linarith

theorem ff_gap {u w σ v t d e B ξ : ℝ}
    (hu : w = u+1/16-σ) (hs : 2*d ≤ σ)
    (hv : 0.06255 ≤ v) (ht : t = d+e-B)
    (hk : u-t-0.00001 ≤ ξ) :
    w-(v-d+e-B)-ξ ≤ -0.00004 := by
  linarith

theorem ff_simplex {u w σ h t ξ : ℝ} (hw : w = u+1/16-σ) :
    2*((h-t-1+3*w)/2-57/64*(h-t-ξ)) =
    4*(h-13/64)-3*σ-t-3*(ξ-u+t)-153/32*(h-t-ξ) := by
  rw [hw]
  ring

theorem ff_frequency {u w σ h t ξ η : ℝ}
    (hw : w = u+1/16-σ) (h1 : u-t-η ≤ ξ)
    (h2 : -η ≤ (h-t-1+3*w)/2-57/64*(h-t-ξ))
    (h3 : ξ ≤ h-t) :
    13/64+3/4*(σ-t)-5/4*η ≤ ξ ∧
    3*σ+t+153/32*(h-t-ξ) ≤ 4*(h-13/64)+5*η := by
  constructor <;> linarith

theorem ff_position {h t d e m B η : ℝ}
    (ht : t = d+e-B) (he : B ≤ e) (hm : m = max d e)
    (hf : 3*(d+e+m)+t ≤ 4*(h-13/64)+5*η) :
    7*d+3*e ≤ 4*(h-13/64)+5*η ∧
    4*d+6*e ≤ 4*(h-13/64)+5*η ∧
    4*d+4*e+3*m-4*(h-13/64)-5*η ≤ B := by
  have hleft := le_max_left d e
  have := le_max_right d e
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33
#print axioms B33.ff_count
#print axioms B33.ff_density
#print axioms B33.ff_crt
#print axioms B33.ff_short
#print axioms B33.ff_gap
#print axioms B33.ff_simplex
#print axioms B33.ff_frequency
#print axioms B33.ff_position
