import Mathlib

namespace B33

open ArithmeticFunction

theorem rp_inverse (m : ℕ) :
    ∑ a ∈ m.divisorsAntidiagonal, (moebius : ArithmeticFunction ℝ) a.1 =
      if m = 1 then 1 else 0 := by
  have h : (moebius : ArithmeticFunction ℝ) * (zeta : ArithmeticFunction ℝ) = 1 := by
    rw [mul_comm, coe_zeta_mul_coe_moebius]
  have e := DFunLike.congr_fun h m
  rw [ArithmeticFunction.mul_apply, ArithmeticFunction.one_apply] at e
  refine Eq.trans ?_ e
  refine Finset.sum_congr rfl fun a ha => ?_
  have hn : a.2 ≠ 0 := by
    obtain ⟨he, hm⟩ := Nat.mem_divisorsAntidiagonal.mp ha
    intro hh
    simp [hh] at he
    exact hm he.symm
  simp [hn]

theorem rp_first {a b x y : ℝ} (hw : 0.0392 < b-a)
    (hx : x < a) (hy : a ≤ y) (hs : y-x ≤ 0.0392) : a ≤ y ∧ y < b := by
  constructor <;> linarith

theorem rp_width : (0.0392:ℝ) < 0.12495-0.0856 ∧
    (0.0392:ℝ) < 0.18745-0.14805 ∧ (0.0392:ℝ) < 0.24995-0.21055 ∧
    (0.14805:ℝ)-0.12495 = 0.0231 ∧ (0.21055:ℝ)-0.18745 = 0.0231 := by
  norm_num

theorem rp_gap {x y L U : ℝ} (h : U-L = 0.0231)
    (hl : L < x) (hu : x+y < U) : y < 0.0231 := by linarith

theorem rp_core {x f t : ℝ} (hx : 0.0392 < x) (hf : f ≤ t)
    (ht : t < 0.0231) : 0.0161 < x-f := by linarith

theorem rp_interval {a b x t s : ℝ} (hw : 0.0392 < b-a)
    (ht : t < 0.0231) (h0 : x < a ∨ b < x) (h1 : x+t < a ∨ b < x+t)
    (hs : 0 ≤ s) (hu : s ≤ t) : x+s < a ∨ b < x+s := by
  rcases h0 with h|h
  · left
    rcases h1 with h1|h1 <;> linarith
  · right
    linarith

theorem rp_chain {s t x y u v : ℝ} (hu : u ≤ s)
    (hv : s+v ≤ t) (hx : 0 ≤ u) (hy : 0 ≤ v) (he : y = x+u) :
    x ≤ y ∧ y ≤ y+v ∧ y+v ≤ x+t := by
  constructor
  · linarith
  constructor <;> linarith

theorem rp_bound {d i j v t a b : ℝ}
    (hs : a+b+t < d+0.00005)
    (ha : 0.24995+v-(d+i+j)-0.00005+t < a)
    (hb : 0.24995+v-(d+i+j)-0.00005+t < b) :
    3*t+2*v+3*(0.0855-d)+2*(0.125-i-j) < 0.00675 := by linarith

theorem rp_prime {x y : ℝ} (hy : 0.0392 < y)
    (hs : x+y < 0.0856) : x < 2*0.0392 := by linarith

end B33

#print axioms B33.rp_inverse
#print axioms B33.rp_first
#print axioms B33.rp_width
#print axioms B33.rp_gap
#print axioms B33.rp_core
#print axioms B33.rp_interval
#print axioms B33.rp_chain
#print axioms B33.rp_bound
#print axioms B33.rp_prime
