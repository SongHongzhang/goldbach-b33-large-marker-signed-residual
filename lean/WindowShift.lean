import Mathlib

namespace B33

theorem ws_det {R : Type*} [CommRing R] {u p v w y b c N L : R}
    (hp : p+u*y=N*b) (hv : w+v*y=N*L*c) :
    p*v-u*w=N*(v*b-u*L*c) := by
  linear_combination v*hp-u*hv

theorem ws_div {l L v : ℤ} (b c u : ℤ) (hv : l ∣ v) (hL : l ∣ L) :
    l ∣ v*b-u*L*c :=
  dvd_sub (dvd_mul_of_dvd_left hv _) (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hL _) _)

theorem ws_grid {p u v w x y : ℤ} (hc : IsCoprime u p)
    (h : p*v-u*w=p*x-u*y) : u ∣ v-x := by
  apply hc.dvd_of_dvd_mul_left
  exact ⟨w-y,by linear_combination h⟩

theorem ws_mass {K R Q l : ℝ} (hk : 0 ≤ K) (hq : 0 < Q) (hr : Q ≤ R) (hl : 1 ≤ l) :
    K/l*(1+R/(Q*l))*l ≤ 2*K*R/Q := by
  have hp : 0 < l := by linarith
  have h : 1+R/(Q*l) ≤ 2*R/Q := by
    field_simp
    nlinarith
  calc
    _ = K*(1+R/(Q*l)) := by field_simp
    _ ≤ K*(2*R/Q) := by gcongr
    _ = _ := by ring

theorem ws_norm {H Q R X M N A t : ℝ} (hq : Q ≠ 0) (hr : R ≠ 0)
    (hx : X ≠ 0) (hm : M ≠ 0) (hn : N ≠ 0) (ha : A ≠ 0) (ht : t ≠ 0) :
    H^2*(Q*R/(N*A))*(R/Q)*(Q*R/X)^2/(M*t*R^2) =
      (Q*H/X)*(H/M)*(Q*R/X)*R/(N*A*t) := by field_simp

theorem ws_equal {u p v w : ℝ} (hu : 0 < u) (hw : 0 < w)
    (h : p*v=u*w) (a : ℝ) : a * Real.log (p*v/(u*w))=0 := by
  rw [h, div_self (by positivity),Real.log_one,mul_zero]

theorem ws_budget {q j t w : ℝ} (hq : |q-85| ≤ 0.0001)
    (hj : |j-11| ≤ 0.0001) (ht : |t-112| ≤ 0.0003) (hw : 0 ≤ w)
    (hw' : w ≤ 0.0001) :
    let m := w + 3*j + 41.7
    let r := q+(2*q-t-41.7)+0.01
    r < 101.311 ∧ q+r-175.93 < 10.39 ∧
    q-j-m+10.39+r-111.05 < -0.04 ∧ 111.05-m < 36.36 ∧ 111.05-m > 36.34 := by
  simp only [abs_le] at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

#print axioms ws_det
#print axioms ws_div
#print axioms ws_grid
#print axioms ws_mass
#print axioms ws_norm
#print axioms ws_equal
#print axioms ws_budget
end B33
