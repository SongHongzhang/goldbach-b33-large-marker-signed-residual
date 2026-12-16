import Mathlib

namespace B33

theorem affine_shift (n t u m : ℤ) :
    u*(n-t*m) + (t-u)*n = t*(n-u*m) := by ring

theorem affine_lattice {n t u v : ℤ} (h : IsCoprime t u) :
    (u ∣ v ∧ t ∣ v+(t-u)*n) ↔ ∃ m : ℤ, v = u*(n-t*m) := by
  constructor
  · rintro ⟨⟨a,rfl⟩, ha⟩
    have h1 : t ∣ u*(n-a) := by
      convert dvd_sub (dvd_mul_right t n) ha using 1
      ring
    obtain ⟨m,hm⟩ := h.dvd_of_dvd_mul_left h1
    exact ⟨m, by rw [← hm]; ring⟩
  · rintro ⟨m,rfl⟩
    rw [affine_shift]
    exact ⟨dvd_mul_right _ _, dvd_mul_right _ _⟩

theorem affine_forced {t u z g a b : ℕ} (ht : t.Coprime z)
    (hu : u.Coprime z) (hg : g ∣ z) (ha : u ∣ g*a) (hb : t ∣ g*b) :
    u*t ∣ a*b := by
  exact Nat.mul_dvd_mul ((hu.coprime_dvd_right hg).dvd_of_dvd_mul_left ha)
    ((ht.coprime_dvd_right hg).dvd_of_dvd_mul_left hb)

theorem affine_scale {n T P W A B G : ℝ} (hn : 0 < n) (ht : 0 < T)
    (ha : 0 < A) (hb : 0 < B) (hg : 0 < G) :
    let H := G*P*W*A*B/(n*T)
    H/(G*A*B*T^2) = (P*W*T/n)/(T^2)^2 := by
  dsimp
  field_simp

theorem affine_budget {x y u v t : ℝ} (hx : x ≤ 0.573) (hy : y ≤ 0.573)
    (hu : u ≤ 0.146) (hv : v ≤ 0.073)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    2*(x+y-1)-y+v ≤ -0.208 ∧
    (max x y+y)/2+3*u/2-1+7*t/128+max 0 (t/2-2*u)/4+
      7*(1-t)/64 ≤ -0.098 := by
  have hm : max x y ≤ 0.573 := max_le hx hy
  constructor
  · linarith
  rcases max_choice (0:ℝ) (t/2-2*u) with h | h <;> rw [h] <;> linarith

#print axioms affine_shift
#print axioms affine_lattice
#print axioms affine_forced
#print axioms affine_scale
#print axioms affine_budget
end B33
