import Mathlib

namespace B33

theorem bmpxz_crt (a g u v k w h : ℚ)
    (hg : g ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0)
    (hk : k ≠ 0) (hw : w ≠ 0) (hh : h ≠ 0) :
    (a/(g*u)^2/k)*(a/(g*v)^2/w)/(h/(g*u*v))^2 = a^2/(g^2*h^2*k*w) ∧
    (a/(g*u)^2/k)/(h/(g*u*v)) = a*v/(g*u*h*k) := by
  constructor <;> field_simp

theorem bmpxz_gap (v i r u t : ℤ) :
    v*(t*i)-r*(t*u) = t*(v*i-r*u) := by ring

theorem bmpxz_diagonal (u v i r : ℕ) (hu : 0 < u)
    (h₁ : u.Coprime v) (h₂ : i.Coprime r) (h : v*i=r*u) :
    u=i ∧ v=r := by
  have a : u ∣ i := h₁.dvd_of_dvd_mul_left (h.symm ▸ dvd_mul_left u r)
  have b : i ∣ u := h₂.dvd_of_dvd_mul_left (h ▸ dvd_mul_left i v)
  have c := Nat.dvd_antisymm a b
  exact ⟨c, mul_right_cancel₀ (ne_of_gt hu) (by rw [← c] at h; exact h)⟩

theorem bmpxz_collision (q j d g t : ℚ) :
    ((q+2*(j-g)-t)-((q+2*j-g-d)+(2*(j-g)-t)))/2 =
      (d+g)/2-j := by ring

theorem bmpxz_cost (q j d g k t : ℚ) :
    -t+((d+g)/2-j)-k+(11-j+g+t/2) =
      d/2-2*j+11-k+3*g/2-t/2 ∧
    (q/2+j-d)-g+(d/2-2*j+11-k+3*g/2)/2 =
      (q+11)/2-3*d/4-k/2-g/4 := by constructor <;> ring

theorem bmpxz_range :
    (85+22-36 : ℚ) < 85 ∧ (1.5*37.4-42.5 : ℚ) < 22 ∧
    (85-53.3 : ℚ) > 0 ∧ (22:ℚ) < 36 := by norm_num

end B33

#print axioms B33.bmpxz_crt
#print axioms B33.bmpxz_gap
#print axioms B33.bmpxz_diagonal
#print axioms B33.bmpxz_collision
#print axioms B33.bmpxz_cost
#print axioms B33.bmpxz_range
