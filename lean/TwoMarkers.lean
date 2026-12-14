import Mathlib

namespace B33

/-- Each inverse need only exist at its own modulus. -/
theorem lift_two_phases (q j₁ j₂ d₁ d₂ a₁ a₂ z h₁ h₂ : ℤ)
    (ha : d₁*a₁ ≡ 1 [ZMOD q*j₁]) (hb : d₂*a₂ ≡ 1 [ZMOD q*j₂]) :
    (z*(h₁*j₂*a₁ - h₂*j₁*a₂))*(d₁*d₂) ≡
    z*(h₁*j₂*d₂-h₂*j₁*d₁) [ZMOD q*j₁*j₂] := by
  obtain ⟨s, hs⟩ := Int.modEq_iff_dvd.mp ha
  obtain ⟨t, ht⟩ := Int.modEq_iff_dvd.mp hb
  apply Int.modEq_iff_dvd.mpr
  refine ⟨z*(h₁*d₂*s-h₂*d₁*t), ?_⟩
  linear_combination z*h₁*j₂*d₂ * hs - z*h₂*j₁*d₁ * ht

/-- The diagonal is the equality of two products of three integers.
    Each nonzero product has only divisor-bounded multiplicity. -/
theorem triple_fiber (T : ℕ) (ht : 0 < T) :
    {x : (ℕ × ℕ × ℕ) | x.1 * x.2.1 * x.2.2 = T}.ncard ≤
      T.divisors.card ^ 2 := by
  let f : ℕ × ℕ × ℕ → ℕ × ℕ := fun x => (x.1, x.2.1)
  have hf : Set.MapsTo f {x : ℕ × ℕ × ℕ | x.1 * x.2.1 * x.2.2 = T}
      (↑(T.divisors ×ˢ T.divisors) : Set (ℕ × ℕ)) := by
    rintro ⟨a,b,c⟩ (h : a*b*c = T)
    change (a,b) ∈ T.divisors ×ˢ T.divisors
    rw [Finset.mem_product, Nat.mem_divisors, Nat.mem_divisors]
    exact ⟨⟨⟨b*c, by rw [← mul_assoc, h]⟩, ht.ne'⟩,
      ⟨⟨a*c, by rw [← mul_assoc, mul_comm b a, h]⟩, ht.ne'⟩⟩
  have hi : Set.InjOn f {x : ℕ × ℕ × ℕ | x.1 * x.2.1 * x.2.2 = T} := by
    rintro ⟨a,b,c⟩ (h : a*b*c = T) ⟨d,e,k⟩ (l : d*e*k = T) (he : (a,b) = (d,e))
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj he
    have hab : 0 < a*b := Nat.pos_of_ne_zero fun hz => by rw [hz, zero_mul] at h; omega
    rw [Nat.eq_of_mul_eq_mul_left hab (h.trans l.symm)]
  simpa [sq] using Set.ncard_le_ncard_of_injOn f hf hi (Finset.finite_toSet _)

/-- The three exponents after squaring in both markers. -/
theorem two_marker_budget {p q d j g δ : ℝ}
    (hd : d ≤ 1/16 - g) (hj : j ≤ 1/16 - g)
    (hmin : 7/16 ≤ q) (hpq : p+q ≤ 1-δ)
    (hline : p+5/2*q ≤ 27/16-δ) :
    let h := p+q+d+j+g-1
    h-d-j-2*g ≤ -δ-g ∧ 2*h-q-2*g ≤ -3/16-2*δ-4*g ∧
    2*h+q/2+j-p-2*g ≤ -δ-5*g := by
  dsimp
  constructor
  · linarith
  constructor <;> linarith

end B33

#print axioms B33.lift_two_phases
#print axioms B33.triple_fiber
#print axioms B33.two_marker_budget
