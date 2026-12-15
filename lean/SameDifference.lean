import Mathlib

namespace B33
open Finset

theorem sd_window {m m' p q n A : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hn : 0 < n) (ha : 0 < A) (he : q*m-p*m'=(q-p)*n) :
    let x := q*m/(n*A)
    let r := p/A
    let d := (q-p)/A
    x/(r+d) = m/n ∧ (x-d)/r = m'/n := by
  dsimp
  rw [← add_div, show p+(q-p)=q by ring]
  constructor
  · field_simp
  · field_simp
    linarith

theorem sd_inverse (x w b z k i : ℤ) (hi : x*i ≡ 1 [ZMOD w*b]) :
    x*(z*k*i) ≡ z*k [ZMOD w*b] := by
  simpa [mul_assoc, mul_left_comm, mul_comm] using hi.mul_left (z*k)

theorem sd_support (s : Finset ℕ) (A P W : ℕ) (f : ℕ → ℕ)
    (hs : s.card ≤ 2*A) (hf : ∀ p ∈ s, f p*A^2 ≤ P*W) :
    (∑ p ∈ s, f p)*A^2 ≤ 2*A*(P*W) := by
  rw [sum_mul]
  apply le_trans (sum_le_sum hf)
  simpa using Nat.mul_le_mul_right (P*W) hs

theorem sd_power {a y u l b : ℝ} (ha : a ≤ 0.573975) (hy : y ≤ 0.573975)
    (hv : u ≤ 0.21055) (ho : y-u ≤ 0.373375)
    (hl : l ≤ 0.0263) (hb : 1 ≤ b) (ht : b ≤ 1+l) :
    let h := a+y+l-1
    h-u+l ≤ -0.00005 ∧ 2*h-y ≤ -0.22 ∧
    (max a y+y)/2+l+1.5*u-(1+l)+7*b/128+max 0 (b/2-2*u)/4+
      7*(1+l-b)/64+l ≤ -0.00476 := by
  dsimp
  have hm := max_le ha hy
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · rcases max_choice (0 : ℝ) (b/2-2*u) with h | h <;> rw [h] <;> linarith

theorem sd_budget {A P W U H N T : ℝ} (ha : 0 < A) (hh : 0 < H)
    (ht : 0 < T) (he : P*W*U=N*H) :
    (A/H)^2*(P*W/A)*(P*W*U^2/(A*T)) = N^2/T := by
  field_simp
  nlinarith [congrArg (fun x : ℝ => x^2) he]

theorem sd_slots {a v : ℝ} {k : ℕ} (ha : 0.56955 < a) (hv : 0.05255 < v)
    (h : a + v + k*0.0263 ≤ 1) : k ≤ 14 := by
  by_contra! hn
  have : (15 : ℝ) ≤ k := by exact_mod_cast hn
  linarith

end B33

#print axioms B33.sd_window
#print axioms B33.sd_inverse
#print axioms B33.sd_support
#print axioms B33.sd_power
#print axioms B33.sd_budget
#print axioms B33.sd_slots
