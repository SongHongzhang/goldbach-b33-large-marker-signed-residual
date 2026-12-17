import Mathlib

namespace B33

theorem brhosmall_cost (d t : ℝ) (hd : 0 ≤ d) (ht : 0 < t) (h : t ≤ d) :
    d ≤ d^2/t := by
  rw [le_div_iff₀ ht]
  nlinarith

theorem brhosmall_fibre {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i)^2 ≤ (s.card : ℝ)*(∑ i ∈ s, f i ^ 2) := by
  simpa using Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) f

theorem brhosmall_triangle {ι : Type*} (s : Finset ι) (a b : ι → ℝ) :
    (∑ i ∈ s, a i * b i)^2 ≤ (∑ i ∈ s, a i ^ 2)*(∑ i ∈ s, b i ^ 2) := by
  exact Finset.sum_mul_sq_le_sq_mul_sq s a b

theorem brhosmall_normal (h k q l p : ℝ)
    (hh : 0 < h) (hk : 0 < k) (hq : 0 < q) (hl : 0 < l) (hp : 0 < p) :
    let w := h^2*k^2/q
    let u := h*k^3*l^2/(p*q)
    (h^2*l^4*k)/(h*u^2)=q^2*p^2/(h*k^5) ∧
    (k^2*l^4*w)/(h*u^2)=q*p^2/(h*k^2) := by
  dsimp
  constructor <;> field_simp

theorem brhosmall_window
    (s x y z a c g : ℝ)
    (_hx : 8499999/100000 ≤ x) (_hu : x ≤ 8500001/100000)
    (_hy : 1099999/100000 ≤ y) (_hv : y ≤ 11)
    (_hz : z ≤ 1120001/10000) (_hw : 1119999/10000 ≤ z)
    (_hs : s ≤ 5601/100) (_hl : 533/10 ≤ s)
    (_ha : 0 ≤ a) (_hc : 0 ≤ c) (_hg : 0 ≤ g)
    (_hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let p := 2*s-x-8*a-6*c-2*g
    let l := y-a-c-g
    let v := x+2*p-d-2*k
    let b := v+max (-10*l/3) (-(d+2*l)/3)
    d/3+2*x+2*p-d-5*k+5 < -4.0 ∧
    d/3+b-5 < -4.0 ∧ b+x/2-k+12 < -1.7 := by
  dsimp
  rcases le_total (-10*(y-a-c-g)/3) (-(x+2*y-2*a-c-g-s+2*(y-a-c-g))/3) with h | h
  · rw [max_eq_right h]
    repeat' first | apply And.intro | linarith
  · rw [max_eq_left h]
    repeat' first | apply And.intro | linarith

end B33

#print axioms B33.brhosmall_cost
#print axioms B33.brhosmall_fibre
#print axioms B33.brhosmall_triangle
#print axioms B33.brhosmall_normal
#print axioms B33.brhosmall_window
