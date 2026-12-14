import Mathlib

namespace B33

/-- A gap in the divisors around the square root forces one large prime. -/
theorem one_large_factor {a b m : ℕ} (ha : 1 < a) (h : a*a ≤ b) (hm : a ≤ m)
    (hu : m ≤ b*b) (gap : ∀ r, r ∣ m → a ≤ r → b < r) :
    ∃ p s : ℕ, p.Prime ∧ b < p ∧ s < a ∧ m = p*s := by
  have hex : ∃ r : ℕ, r ∣ m ∧ a ≤ r := ⟨m,dvd_refl _,hm⟩
  let r := Nat.find hex
  obtain ⟨hrm,har⟩ := Nat.find_spec hex
  have hbr : b < r := gap r hrm har
  have hsmall (x : ℕ) (hd : x ∣ r) (hx : x < r) : x < a := by
    by_contra! hn
    exact hx.not_ge (Nat.find_min' hex ⟨hd.trans hrm,hn⟩)
  have hp : r.Prime := by
    by_contra hn
    obtain ⟨x,y,hx,hy,he⟩ :=
      (Nat.not_prime_iff_exists_mul_eq (show 2 ≤ r by omega)).mp hn
    have hx' : x < a := hsmall x ⟨y,he.symm⟩ hx
    have hy' : y < a := hsmall y ⟨x,by rw [mul_comm]; exact he.symm⟩ hy
    have := (Nat.mul_le_mul hx'.le hy'.le).trans h
    omega
  obtain ⟨s,hs⟩ : r ∣ m := hrm
  refine ⟨r,s,hp,hbr,?_,hs⟩
  by_contra! hsa
  have hbs := gap s ⟨r,by rw [mul_comm]; exact hs⟩ hsa
  have hlt := Nat.mul_lt_mul_of_lt_of_lt hbr hbs
  omega

theorem shifted_saving {p q r d j g : ℝ}
    (hpq : p+q ≤ 0.9685) (hline : p+5/2*q ≤ 1.696)
    (hq : 0.483 ≤ q) (hg : 0 ≤ g) (hr : 0 ≤ r) (hr' : r ≤ 0.03135)
    (hd : r+d ≤ 1/16) (hj : j ≤ 1/16)
    (hcase : 0.010 ≤ r ∨ r+d ≤ 0.057 ∨ j ≤ 0.057) :
    let x := p+r
    let h := x+q+d+j+g-1
    h-d-j-2*g ≤ -0.00015 ∧ 2*h-q-2*g ≤ -0.296 ∧
    2*h+q/2+j-x-2*g ≤ -0.0015 := by
  dsimp
  refine ⟨by linarith,by linarith,?_⟩
  rcases hcase with h|h|h <;> linarith

theorem prime_prefix {a b r p : ℕ} (h : a*a ≤ b) (hr : r < a)
    (hp : p < a) (hcross : a ≤ r*p) : a ≤ r*p ∧ r*p ≤ b :=
  ⟨hcross,(Nat.mul_le_mul hr.le hp.le).trans h⟩

end B33

#print axioms B33.one_large_factor
#print axioms B33.shifted_saving
#print axioms B33.prime_prefix
