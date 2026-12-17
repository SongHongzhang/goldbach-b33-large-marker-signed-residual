import Mathlib

namespace B33

theorem browdif_clear (d e a c i u : ℤ) (h : i*d*c = u*e*a) :
    i ∣ u*e*a ∧ u ∣ i*d*c := by
  constructor
  · rw [← h]; exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  · rw [h]; exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _

theorem browdif_single (u i : ℤ) (h : IsCoprime u i) (a b : ℤ)
    (ha : IsCoprime u b) (hd : u ∣ i*a*b) : u ∣ a := by
  rw [mul_right_comm] at hd
  exact (h.mul_right ha).dvd_of_dvd_mul_left hd

theorem browdif_cost (q h l k t : ℝ)
    (hq : 0 < q) (hh : 0 < h) (hl : 0 < l) (hk : 0 < k) (ht : 0 < t) :
    (q*k*(l^2/t)/(h*k^2*l^2)^2)^4*(l^2*h^2*k^2/q)^2 *
      (h^4*l^4/(q*l^2/t))*(q*l^2/t*k^2) = q^2/(t^4*k^6) := by
  field_simp

theorem browdif_coverage (s x y z a c g : ℝ)
    (hx : 8499999/100000 ≤ x) (hy : 1099999/100000 ≤ y)
    (hz : z ≤ 1120001/10000) (hS : s ≤ 5601/100)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hg : 0 ≤ g)
    (hG : 6*a+4*c+g < 51/10) :
    let p := 2*s-x-8*a-6*c-2*g
    let h := x+2*y-2*a-c-g-s
    let l := y-a-c-g
    let k := s+x+y-z
    87/100 < 2*h-x-l ∧ l < h ∧
    p+x/2-3*k/2 < 951/100-8*a-6*c-2*g-(56-s)/2 ∧
    (48/5 ≤ 8*a+6*c+2*g+(56-s)/2 → p+x/2-3*k/2 < -9/100) := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · intro h; linarith

end B33

#print axioms B33.browdif_clear
#print axioms B33.browdif_single
#print axioms B33.browdif_cost
#print axioms B33.browdif_coverage
