import Mathlib

namespace B33

/-- The first crossing in an ordered list, including lists with repeats. -/
theorem crossing_exists (l : List ℕ) (a B : ℕ) (ha : a < B) (h : B ≤ a*l.prod) :
    ∃ (s : List ℕ) (p : ℕ) (r : List ℕ),
    l = s ++ p :: r ∧ a*s.prod < B ∧ B ≤ a*s.prod*p := by
  induction l generalizing a with
  | nil => simp at h; omega
  | cons x xs ih =>
    rw [List.prod_cons, ← mul_assoc] at h
    by_cases hx : B ≤ a*x
    · exact ⟨[], x, xs, rfl, by simpa using ha, by simpa using hx⟩
    obtain ⟨s,p,r,hs,hu,hv⟩ := ih (a*x) (by omega) h
    exact ⟨x :: s, p, r, by simp [hs], by simpa [mul_assoc] using hu,
      by simpa [mul_assoc] using hv⟩

theorem crossing_unique (s t r u : List ℕ) (p q a B : ℕ)
    (h : s ++ p :: r = t ++ q :: u)
    (hc : a*s.prod < B) (hd : B ≤ a*s.prod*p)
    (he : a*t.prod < B) (hf : B ≤ a*t.prod*q) :
    s = t ∧ p = q ∧ r = u := by
  induction s generalizing t a with
  | nil =>
    cases t with
    | nil => simpa using h
    | cons y t =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      simp only [List.prod_nil, mul_one, h.1] at hd
      rw [List.prod_cons, ← mul_assoc] at he
      have ht : 0 < t.prod := by
        by_contra! hz
        have hz' : t.prod = 0 := by omega
        simp [hz'] at hf
        omega
      have := Nat.le_mul_of_pos_right (a*y) ht
      omega
  | cons x s ih =>
    cases t with
    | nil =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      simp only [List.prod_nil, mul_one, ← h.1] at hf
      rw [List.prod_cons, ← mul_assoc] at hc
      have hs : 0 < s.prod := by
        by_contra! hz
        have hz' : s.prod = 0 := by omega
        simp [hz'] at hd
        omega
      have := Nat.le_mul_of_pos_right (a*x) hs
      omega
    | cons y t =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨rfl,h⟩ := h
      have hp := ih t (a*x) h (by simpa [mul_assoc] using hc)
        (by simpa [mul_assoc] using hd) (by simpa [mul_assoc] using he)
        (by simpa [mul_assoc] using hf)
      exact ⟨by rw [hp.1],hp.2⟩

theorem prime_crossing {σ b t a p r : ℝ}
    (hs : σ ≤ 0.5088) (hb : b ≤ 0.082) (ht : 0.2489 ≤ t)
    (ha : a < b) (hc : b ≤ a+p) (hu : a+p+r < σ-t)
    (hr : r = 0 ∨ p ≤ r) :
    (b ≤ a+p ∧ a+p ≤ t) ∨ (b ≤ p ∧ p ≤ t) ∨ (t < p ∧ r = 0) := by
  by_cases h : a+p ≤ t
  · exact Or.inl ⟨hc,h⟩
  right
  by_cases hp : p ≤ t
  · exact Or.inl ⟨by linarith,hp⟩
  right
  exact ⟨by linarith,hr.resolve_right (by linarith)⟩

open ArithmeticFunction
local notation "ζ₀" => (zeta : ArithmeticFunction ℝ)
local notation "μ₀" => (moebius : ArithmeticFunction ℝ)

theorem remove_short (P : ArithmeticFunction ℝ) :
    (μ₀*μ₀)*(ζ₀*P)*(ζ₀*P) = P*P := by
  calc
    _ = (ζ₀*μ₀)*(ζ₀*μ₀)*(P*P) := by ring
    _ = _ := by rw [coe_zeta_mul_coe_moebius,one_mul,one_mul]

end B33

#print axioms B33.crossing_exists
#print axioms B33.crossing_unique
#print axioms B33.prime_crossing
#print axioms B33.remove_short
