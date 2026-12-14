import Mathlib

namespace B33
open ArithmeticFunction

theorem pair_wedge {α q a : ℝ} (hl : 7/16 ≤ q) (hu : q ≤ 0.494)
    (hp : α+q ≤ 1.00005) (ha : a ≤ α+0.00001) :
    5*a/2+q < 31/16 ∧ 8*a+29*q < 147/8 ∧ 28*a+61*q < 355/8 ∧
    2*q+6*0.04885 < 41/32 ∧ 2*q+1/16 < 1+0.05055 ∧
    4*q+6*(1/16) < 77/32 ∧ 2*q+6*(1/16) < 47/32 := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem pair_cofactors {d r k : ℝ} (h : 0.04885 ≤ d) (hr : d+0.0119 < r)
    (hk : r+k ≤ 1/16) : k < 0.00175 ∧ 1/16 < 2*r ∧ d < r := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem large_prime_unique {l r a b : ℕ} (hp : l.Prime) (hq : r.Prime)
    (hb : 0 < b) (hl : b < l) (h : l*a = r*b) : l = r ∧ a = b := by
  have hd : l ∣ r*b := by rw [← h]; exact dvd_mul_right l a
  have he := (Nat.prime_dvd_prime_iff_eq hp hq).mp
    ((hp.dvd_mul.mp hd).resolve_right (fun h' => hl.not_ge (Nat.le_of_dvd hb h')))
  subst r
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hp.pos h⟩

theorem pair_moebius {l r a k : ℕ} (hp : l.Prime) (hq : r.Prime)
    (ha : 0 < a) (ha' : a < l) (hk : 0 < k) (hk' : k < r) :
    moebius (l*a) * moebius (r*k) = moebius a * moebius k := by
  have hl := hp.coprime_iff_not_dvd.mpr (fun h => ha'.not_ge (Nat.le_of_dvd ha h))
  have hr := hq.coprime_iff_not_dvd.mpr (fun h => hk'.not_ge (Nat.le_of_dvd hk h))
  rw [isMultiplicative_moebius.2 hl, isMultiplicative_moebius.2 hr,
    moebius_apply_prime hp, moebius_apply_prime hq]
  ring

theorem pair_spectrum {q l i j t : ℝ}
    (hq : 7/16 ≤ q) (hq' : q ≤ 0.494) (hj : j ≤ 1/16)
    (ht' : t ≤ 0.05055)
    (hl : 0 ≤ l) (hl' : l ≤ t+0.0119)
    (hi' : l+i ≤ 1/16)
    (hsel : i = 0 ∨ t+0.0119 ≤ 2*l) :
    let θ : ℝ := 7/32
    let p := q+l
    let w := 2*q+l
    let h := w+i+j+t-1
    let y := i+j+2*t
    let r := 2*t+2*i
    let s := 2*t+2*j
    let v := h+y+t
    let m := max v (r+s)
    let E := 2*(h+y)-2*(w+2*y)
    let F := E+θ+max 0 (θ*v-h)
    h-y ≤ -0.0001 ∧ 0 < 2*q-r-m ∧ 1+v = w+r+s ∧
    F+w+s+m+r ≤ -0.0001 ∧ F+1+v+r+s ≤ -0.0001 ∧
    E+q+s+2*θ*(w+r/2)+(1-θ)*m+(1-2*θ)*(p+r) ≤ -0.0001 ∧
    E+2*p+v+r ≤ -0.0001 := by
  dsimp
  rcases le_total (2*q+l+i+j+t-1+(i+j+2*t)+t) (2*t+2*i+(2*t+2*j)) with hm|hm
  · rw [max_eq_right hm]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      rcases hsel with hs|hs <;> linarith
  · rw [max_eq_left hm]
    refine ⟨by linarith,by linarith,by ring,?_,?_,by linarith,by linarith⟩ <;>
      simp only [add_max, max_add, max_le_iff] <;> constructor <;>
      rcases hsel with hs|hs <;> linarith

end B33

#print axioms B33.pair_wedge
#print axioms B33.pair_cofactors
#print axioms B33.large_prime_unique
#print axioms B33.pair_moebius
#print axioms B33.pair_spectrum
