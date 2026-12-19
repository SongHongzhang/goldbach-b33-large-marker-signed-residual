import Mathlib

namespace B33

theorem bslcost_shift {G : Type} [CommGroup G] (h w c : G) :
    c/(h*w) = c*h/(h^2*w) := by
  simp only [div_eq_mul_inv, mul_inv_rev, sq]
  rw [show c*h*(w⁻¹*(h⁻¹*h⁻¹)) = c*(w⁻¹*h⁻¹)*(h*h⁻¹) by ac_rfl,
    mul_inv_cancel, mul_one]

theorem bslcost_abel (n : ℕ) (a b : ℕ → ℂ) :
    ∑ i ∈ Finset.range n, (a (i+1)-a i)*b i =
    a n*b n-a 0*b 0 + ∑ i ∈ Finset.range n, a (i+1)*(b i-b (i+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]
    ring

theorem bslcost_delta (t q r V : ℝ) (hq : 0 ≤ q) (h : r^2 ≤ q*V)
    (hV : V ≤ t) : r^2 ≤ q*t := h.trans (mul_le_mul_of_nonneg_left hV hq)

theorem bslcost_cover (q h r m d : ℝ) (hq : 0 < q) (hh : 0 < h)
    (hr : 0 < r) (he : q*r ≤ d*(q/h)*r*m) : h ≤ d*m := by
  field_simp at he
  nlinarith

theorem bslcost_rank (a b t r q : ℝ)
    (h : a = b+t) (g : t ≤ r*q) : a-r*q ≤ b := by linarith

theorem bslcost_window (s x y z : ℝ) (hs : s ≤ 56.01) (hx : x ≥ 84.99999)
    (hy : y ≥ 10.99999) (hz : z ≤ 112.0001) :
    let d := x+2*y-s
    let k := s+x+y-z
    d > 50.98 ∧ d+k-x > 5.999 ∧ (0.6-(d+k-x))/2 < -2.69 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem bfullrank_energy (m h k : ℝ) (hm : 0 < m)
    (hk : k^2 ≤ m) (hh : m ≤ h^2) :
    k^2+k^4/m ≤ 2*k^2 ∧ m*(h^2+h^4/m) ≤ 2*h^4 := by
  constructor
  · have h1 : k^4/m ≤ k^2 := (div_le_iff₀ hm).mpr
      (by nlinarith [mul_le_mul_of_nonneg_left hk (sq_nonneg k)])
    linarith
  · rw [mul_add, mul_div_cancel₀ _ hm.ne']
    nlinarith [mul_le_mul_of_nonneg_right hh (sq_nonneg h)]

theorem bfullrank_trace (r x y : ℝ) (hr : 0 ≤ r) (h : x^2 ≤ r*y) (hy : y ≤ 1)
    (hx : 0 ≤ x) : x ≤ Real.sqrt r := by
  rw [Real.le_sqrt hx hr]
  nlinarith

theorem bfullrank_sizes (s x y z a c g : ℝ)
    (hx : 84.99999 ≤ x) (hu : x ≤ 85.00001)
    (hy : 10.99999 ≤ y) (hv : y ≤ 11)
    (hw : 111.9999 ≤ z) (hs : s ≤ 56.01)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (_hg : 0 ≤ g) (hm : 6*a+4*c+g < 5.1) :
    let d := x+2*y-2*a-c-g-s
    let k := s+x+y-z
    let l := y-a-c-g
    2*k < x ∧ 2*d-x-l > 0.87 := by
  dsimp
  constructor <;> linarith

end B33

#print axioms B33.bslcost_shift
#print axioms B33.bslcost_abel
#print axioms B33.bslcost_delta
#print axioms B33.bslcost_cover
#print axioms B33.bslcost_rank
#print axioms B33.bslcost_window
#print axioms B33.bfullrank_energy
#print axioms B33.bfullrank_trace
#print axioms B33.bfullrank_sizes
