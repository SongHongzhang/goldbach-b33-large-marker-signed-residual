import Mathlib

namespace B33

theorem wy_indices {R : Type*} [CommRing R] {s : R} (hs : s^2=1) (n k l : R) :
    -s*(n-s*k) = -(s*n)+k ∧ s*(n+s*l)=s*n+l := by
  constructor
  · linear_combination k*hs
  · linear_combination l*hs

theorem wy_diag {n s k l : ℤ} (hs : s ≠ 0) :
    n-s*k=n+s*l ↔ l = -k := by
  constructor
  · intro h
    apply mul_left_cancel₀ hs
    linear_combination -h
  · rintro rfl
    ring

theorem wy_short {D E V M c : ℤ} (h : V*D=E^2)
    (hd : D=M*E*c) (he : E ≠ 0) : E=V*M*c ∧ D=V*M^2*c^2 := by
  have hh : E=V*M*c := by
    apply mul_left_cancel₀ he
    linear_combination -h+V*hd
  exact ⟨hh, by rw [hd,hh]; ring⟩

theorem wy_arg {U V M c : ℝ} (hv : V ≠ 0) (hm : M ≠ 0) (hc : c ≠ 0) :
    U*V/((V*M^2*c^2)*(V*M*c)) = U/V/(M*c)^3 := by field_simp

theorem wy_support {a x y z L : ℝ} (hl : 0 < L) (ha : L ≤ a*x)
    (hy : L ≤ y) (hz : L ≤ z) (hb : x*y*z ≤ a) (hp : 0 < a) :
    L^3 ≤ a^2 := by
  have hx : 0 < x := pos_of_mul_pos_right (hl.trans_le ha) hp.le
  have hyy := hl.trans_le hy
  calc
    _ = L*L*L := by ring
    _ ≤ a*x*y*z := by gcongr
    _ = a*(x*y*z) := by ring
    _ ≤ a^2 := by rw [sq]; gcongr

theorem wy_gap {M L A : ℝ} (hm : 0 < M) (hl : 2/M ≤ L) (ha : A^2 ≤ 2/M^3) :
    A^2 < L^3 := by
  have ht : 2/M^3 < (2/M)^3 := by rw [div_pow]; gcongr; norm_num
  exact ha.trans_lt (ht.trans_le (by gcongr))

theorem wy_ratio {U V D E : ℝ} (hu : U ≠ 0) (hd : D ≠ 0) (he : E ≠ 0) :
    (V*D/E^2)/(U*E/D^2)=V/U*(D/E)^3 := by field_simp

theorem wy_phase {U V D E a b : ℝ} (hu : 0 < U) (hv : 0 < V)
    (hd : 0 < D) (he : 0 < E) (ha : a=V*D/E^2) (hb : b=U*E/D^2) :
    Real.log (D/E)=(Real.log (a/b)+Real.log (U/V))/3 := by
  rw [ha,hb,wy_ratio hu.ne' hd.ne' he.ne',Real.log_mul (by positivity) (by positivity),
    Real.log_pow,Real.log_div hv.ne' hu.ne',Real.log_div hu.ne' hv.ne']
  push_cast
  ring

#print axioms wy_indices
#print axioms wy_diag
#print axioms wy_short
#print axioms wy_arg
#print axioms wy_support
#print axioms wy_gap
#print axioms wy_ratio
#print axioms wy_phase
end B33
