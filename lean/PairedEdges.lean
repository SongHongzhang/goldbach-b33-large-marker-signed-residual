import DivisorPair

namespace B33
open ArithmeticFunction

def edgeSum (u m : ℕ) : ℤ :=
  ∑ d ∈ m.divisors, if d ≤ u then moebius d else 0

def noEdge (m x u : ℕ) : Prop :=
  ∀ d : ℕ, d ∣ m → d ≤ u → u < x*d → False

theorem edge_vanish {x a m u : ℕ} (hx : x.Prime) (ha : a ∣ m)
    (hxa : x ∣ a) (hu : noEdge m x u) : edgeSum u a = 0 := by
  unfold edgeSum
  rw [dp_pair hx hxa]
  refine Finset.sum_eq_zero fun d hd => ite_eq_right ?_
  rintro ⟨_,h1,h2⟩
  exact hu d (dvd_trans (Nat.mem_divisors.mp hd).1 ha) h1 h2

theorem cofactor_edge {x b m D : ℕ} (hx : x.Prime) (hm : x ∣ m)
    (hb : b ∣ m) (hpos : 0 < b) (hxb : ¬ x ∣ b) (hD : noEdge m x D) :
    edgeSum (D/b) (m/b) = 0 := by
  have hprod : b*(m/b) = m := Nat.mul_div_cancel' hb
  have hm' : x ∣ b*(m/b) := by rw [hprod]; exact hm
  have hc : x ∣ m/b := (hx.dvd_mul.mp hm').resolve_left hxb
  apply edge_vanish hx (dvd_refl (m/b)) hc
  intro r hr hrD hxr
  apply hD (b*r)
  · exact (Nat.mul_dvd_mul_left b hr).trans (dvd_of_eq hprod)
  · rw [mul_comm]
    exact (Nat.le_div_iff_mul_le hpos).mp hrD
  · rw [show x*(b*r) = x*r*b by ring]
    exact lt_of_not_ge fun h => hxr.not_ge ((Nat.le_div_iff_mul_le hpos).mpr h)

theorem paired_edges {x b m U D : ℕ} (hx : x.Prime) (hm : x ∣ m)
    (hb : b ∣ m) (hpos : 0 < b) (hU : noEdge m x U) (hD : noEdge m x D)
    (a c : ℝ) (hc : x ∣ b → c = 0) :
    (a*(edgeSum U b : ℝ) + c) * (edgeSum (D/b) (m/b) : ℝ) = 0 := by
  by_cases hxb : x ∣ b
  · simp [edge_vanish hx hb hxb hU, hc hxb]
  · simp [cofactor_edge hx hm hb hpos hxb hD]

theorem prime_edge {x q m U : ℕ} (hx : x.Prime) (hm : x ∣ m)
    (hq : q ∣ m) (hqx : ¬ x ∣ q) (hU : noEdge m x U) :
    edgeSum U (m/q) = 0 := by
  have h : x ∣ q*(m/q) := by rw [Nat.mul_div_cancel' hq]; exact hm
  exact edge_vanish hx (Nat.div_dvd_of_dvd hq) ((hx.dvd_mul.mp h).resolve_left hqx) hU

#print axioms edge_vanish
#print axioms cofactor_edge
#print axioms paired_edges
#print axioms prime_edge
end B33
