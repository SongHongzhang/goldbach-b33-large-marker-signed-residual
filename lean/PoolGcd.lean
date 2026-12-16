import Mathlib
namespace B33
open Finset

theorem pool_identity {z m a b k l g h : ℤ} (hg : g ≠ 0) (hh : h ≠ 0)
    (hz : z ≠ 0) (ha : g * a = z) (hb : h * b = z) :
    a*k*m = b*l ↔ k*m*h = l*g := by
  have he : (g*h)*(a*k*m-b*l) = z*(k*m*h-l*g) := by
    linear_combination k*m*h*ha - l*g*hb
  rw [← sub_eq_zero, ← sub_eq_zero (a := k*m*h)]
  have he' := congrArg (fun x => x = 0) he
  simpa [mul_eq_zero, hg, hh, hz] using (Iff.of_eq he')

theorem pool_quad {x : ℕ} (hx : x ≠ 0) (S : Finset (ℕ × ℕ × ℕ × ℕ))
    (he : ∀ v ∈ S, v.1*v.2.1*v.2.2.1*v.2.2.2 = x) :
    S.card ≤ x.divisors.card^4 := by
  have h : S ⊆ x.divisors ×ˢ (x.divisors ×ˢ (x.divisors ×ˢ x.divisors)) := by
    rintro ⟨k,a,b,g⟩ hv
    have ht : k*a*b*g = x := he _ hv
    simp only [mem_product, Nat.mem_divisors, hx, ne_eq, not_false_eq_true, and_true]
    rw [← ht]
    exact ⟨dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_right _ _) _) _,
      dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_left _ _) _) _,
      dvd_mul_of_dvd_left (dvd_mul_left _ _) _, dvd_mul_left _ _⟩
  refine (card_le_card h).trans ?_
  simp only [card_product]
  exact le_of_eq (by ring)

theorem pool_ratio {G P W A B N : ℝ} (hg : 0 < G) (ha : 0 < A) (hb : 0 < B)
    (hn : 0 < N) :
    let H := G*P*W*A*B/N
    H/(G*A*B) = P*W/N ∧ H*A*B*G/(A*B*G)^2 = P*W/N := by
  dsimp
  constructor <;> field_simp

theorem pool_spectrum {x y u v t : ℝ} (hx : x ≤ 5/8) (hy : y ≤ 5/8)
    (hxy : x+y ≤ 9/8) (hu : u ≤ 1/8) (hv : v ≤ 1/16)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    2*(x+y-1)-y+v ≤ -3/16 ∧
    (max x y+y)/2+3*u/2-1+7*t/128+max 0 (t/2-2*u)/4+
      7*(1-t)/64 ≤ -9/128 := by
  have hm : max x y ≤ 5/8 := max_le hx hy
  constructor
  · linarith
  rcases max_choice (0:ℝ) (t/2-2*u) with h | h <;> rw [h] <;> linarith

theorem pool_short {s t : ℝ} (hs : s ≤ 9/16) (ht : t ≤ 9/16) :
    max s t+2/16 ≤ 11/16 := by linarith [max_le hs ht]

#print axioms pool_identity
#print axioms pool_quad
#print axioms pool_ratio
#print axioms pool_spectrum
#print axioms pool_short
end B33
