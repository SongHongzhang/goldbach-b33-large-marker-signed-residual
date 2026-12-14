import Mathlib

namespace B33

theorem shared_spacing {m t u z g : ℕ} (ht : m*t ≡ z [MOD g])
    (hu : m*u ≡ z [MOD g]) (hz : Nat.Coprime z g) :
    t ≡ u [MOD g] := by
  have h : Nat.Coprime (m*t) g := ht.gcd_eq.trans hz
  exact Nat.ModEq.cancel_left_of_coprime
    (Nat.coprime_mul_iff_left.mp h).1.symm (ht.trans hu.symm)

/-- With the other frequency fixed, the first lies in a single class. -/
theorem fiber_spacing {a m H K R : ℕ} (hm : 0 < m)
    (h : a*H ≡ R [MOD m]) (k : a*K ≡ R [MOD m]) :
    H ≡ K [MOD m / m.gcd a] := by
  exact (h.trans k.symm).cancel_left_div_gcd hm

theorem moving_budget {q i j t : ℝ}
    (hq : 7/16 ≤ q) (hq' : q ≤ 0.503)
    (hi' : i ≤ 1/16) (hj' : j ≤ 1/16)
    (ht' : t ≤ 0.09)
    (hd : 2*q + 1/16 < 1+t)
    (ha : 4*q+6*t < 77/32) (hb : 2*q+6*t < 47/32) :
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
    h < u ∧ 0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r < 0 ∧ F+1+v+r+s < 0 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) < 0 ∧
    E+2*p+v+r < 0 := by
  dsimp
  rcases le_total (q+(q+i)+j+t-1+(j+2*t)+t) (2*t+(2*t+2*j)) with h|h
  · rw [max_eq_right h]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_lt_iff] <;> constructor <;> linarith
  · rw [max_eq_left h]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_lt_iff] <;> constructor <;> linarith

theorem short_window {q t : ℝ} (hq : q ≤ 0.470)
    (ht : 0.003 ≤ t) (ht' : t ≤ 1/16) :
    2*q + 1/16 < 1+t ∧ 4*q+6*t < 77/32 ∧ 2*q+6*t < 47/32 := by
  refine ⟨?_,?_,?_⟩ <;> linarith

end B33

#print axioms B33.shared_spacing
#print axioms B33.fiber_spacing
#print axioms B33.moving_budget
#print axioms B33.short_window
