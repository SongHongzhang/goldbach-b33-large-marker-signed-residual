import Mathlib

namespace B33

theorem blckz_lift (k l p r q t D : ℤ)
    (h : D*k*l = k*r-p*l+t*q) :
    (D*k+p)*l = k*r+t*q := by linarith

theorem blckz_cross {F : Type*} [CommRing F] (k l p r w z u v T : F)
    (h : k*w=T*p*u) (i : l*z=T*r*v) :
    k*r*w*v=p*l*u*z := by
  calc
    _ = k*w*(r*v) := by ring
    _ = p*u*(T*r*v) := by rw [h]; ring
    _ = _ := by rw [← i]; ring

theorem blckz_step (q k l p r t D : ℝ) (hq : q ≠ 0) (hk : k ≠ 0)
    (hl : l ≠ 0) (h : D*k*l=k*r-p*l+t*q) :
    D/q=t/(k*l)+(r/l-p/k)/q := by
  field_simp
  linarith

theorem blckz_count (Z g N L j K H q : ℝ) (hz : 0 < Z) (hg : 0 < g)
    (hl : 0 < L) (hj : 0 < j) :
    (Z/g)*(H*L*N/(q*j))*(K*j/L)*(K^2*g/Z)=H*N*K^3/q := by
  field_simp

theorem blckz_cost (H q K P : ℝ) (hq : 0 < q) (hh : 0 < H) (hp : 0 < P)
    (h : K^4=P*q) :
    q/(H*P^2)*(H*K^4/q^2)=1/P := by
  rw [h]
  field_simp

theorem blckz_ranges (s : ℝ) (hs : 5599/100 ≤ s) (ht : s ≤ 56) :
    let p := 4*s-149
    (34-p)/2 ≤ -2048/100 ∧ (85-64+13-p)/2 ≤ -2048/100 ∧
    (p-40)/2 ≥ 1748/100 ∧ 85 > 2*(s-16) := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.blckz_lift
#print axioms B33.blckz_cross
#print axioms B33.blckz_step
#print axioms B33.blckz_count
#print axioms B33.blckz_cost
#print axioms B33.blckz_ranges
