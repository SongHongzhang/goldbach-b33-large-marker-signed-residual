import Mathlib

namespace B33

/-- The gcd can be removed in two successive steps. -/
theorem two_gcd_steps (x a b : ℕ) (hx : 0 < x) :
    let s := x.gcd a
    x.gcd (a*b) = s * (x/s).gcd b := by
  dsimp
  set s := x.gcd a
  have hp : 0 < s := Nat.gcd_pos_of_pos_left _ hx
  have hc : (x/s).Coprime (a/s) := Nat.coprime_div_gcd_div_gcd hp
  have hx' : s * (x/s) = x := Nat.mul_div_cancel' (Nat.gcd_dvd_left x a)
  have ha' : s * (a/s) = a := Nat.mul_div_cancel' (Nat.gcd_dvd_right x a)
  calc
    _ = Nat.gcd (s*(x/s)) (s*(a/s*b)) := by rw [← mul_assoc, hx', ha']
    _ = _ := by rw [Nat.gcd_mul_left, Nat.gcd_comm (x/s) (a/s*b), hc.symm.gcd_mul_left_cancel, Nat.gcd_comm]

/-- Only the first free variable must be invertible.
    The target and the second free variable may be nonunits. -/
theorem free_pair {t r l c z i j : ℕ} (ht : t*i ≡ 1 [MOD c])
    (hr : r*j ≡ 1 [MOD c]) :
    t*r*l ≡ z [MOD c] ↔ l ≡ z*i*j [MOD c] := by
  have he : t*r*(z*i*j) ≡ z [MOD c] := by
    rw [show t*r*(z*i*j) = (t*i)*(r*j)*z by ring]
    simpa using (ht.mul hr).mul_right z
  have hc := (Nat.coprime_of_mul_modEq_one (i*j)
    (show (t*r)*(i*j) ≡ 1 [MOD c] by
      rw [mul_mul_mul_comm]
      simpa using ht.mul hr)).symm
  exact ⟨fun h => (h.trans he.symm).cancel_left_of_coprime hc,
    fun h => (h.mul_left (t*r)).trans he⟩

theorem two_scales {f g₁ g₂ j q n x : ℝ} (hf : 0 < f) (hg₁ : 0 < g₁)
    (hg₂ : 0 < g₂) (hj : 0 < j) (hq : 0 < q) (hn : 0 < n) (hx : 0 < x) :
    let c := x/(g₁*g₂)
    let a := q/(f*g₂)
    let b := n/(q*j)
    a*b/c = n*g₁/(x*f*j) ∧ (c/a)*(c/b) = x^2*f*j/(n*g₁^2*g₂) := by
  dsimp
  constructor <;> field_simp

theorem good_part {a b c h e : ℝ} (hab : a ≤ b) (hbc : b ≤ c)
    (hh' : h ≤ 1/2000) (hl : 59/100 ≤ h+a+b+c)
    (hu : h+a+b+c ≤ 61/100) (hpair : b+c ≤ 441/1000)
    (he : 0 ≤ e) (he' : e ≤ 2/1000000) :
    h+a+e ≤ 205/1000 ∧ 38/100 ≤ b+c-e ∧ b+c-e ≤ 442/1000 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem longer_outside {p q j u v : ℝ} (hp : p ≤ 61/100)
    (hq : q ≤ 438/1000) (hj : j ≤ 1/16) (hv : 484/10000 ≤ v)
    (hvu : v ≤ u) (huv : u+v = q) :
    let w := max u (v+j)
    let h := p+q+j-1
    p+w-1 ≤ -4/10000 ∧ 2*h-w ≤ -29/1000 ∧
    2*h+q+j-w/2-p ≤ -13/1000 := by
  have h₁ := le_max_left u (v+j)
  have h₂ := le_max_right u (v+j)
  have h₃ : max u (v+j) ≤ 3896/10000 := max_le (by linarith) (by linarith)
  dsimp only
  refine ⟨?_, ?_, ?_⟩ <;> linarith

end B33

#print axioms B33.two_gcd_steps
#print axioms B33.free_pair
#print axioms B33.two_scales
#print axioms B33.good_part
#print axioms B33.longer_outside
