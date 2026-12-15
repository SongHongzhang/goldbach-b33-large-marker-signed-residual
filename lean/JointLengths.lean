import Mathlib

namespace B33

theorem jl_step {h t x y : ℝ} (hw : 0.05255 ≤ t-h)
    (hs : y-x ≤ 0.03125) (hx : x < h) (hy : y < h ∨ t < y) :
    y < h := by rcases hy with hy|hy <;> linarith

theorem jl_start {s D I H T : ℝ} (hD : 0.05255 < D) (hI : 0.05255 < I)
    (uD : D ≤ 0.0625) (uI : I ≤ 0.0625)
    (ht : 0.2631 ≤ T) (hh : H ≤ 0.21055) :
    (0.1381 < s ∧ s < 0.14805 → s+max D I < T ∧ H < s+D+I) ∧
    (0.2006 < s ∧ s < 0.21055 → s < T ∧ H < s+min D I) := by
  have hm := max_le uD uI
  have hn := lt_min hD hI
  constructor <;> intro h <;> constructor <;> linarith

theorem jl_cross {s A B c H T : ℝ}
    (h : (s+max A B+c < H ∧ T < s+A+B) ∨
         (s+c < H ∧ T < s+min A B)) :
    T-H+c < min A B := by
  have := min_add_max A B
  rcases h with h|h <;> linarith

theorem jl_moving {m v z t : ℝ} (hm : m ≤ 0.0625)
    (hv : m+0.00005 ≤ v)
    (ht : t = 17/64 ∨ t = (0.99985-(0.2105-z))/3 ∨ t = 0.24995+v/4)
    (h : t-(0.21055-z) < m) :
    0.05255+4*z/3 < m := by
  rcases ht with h1|h1|h1 <;> linarith

theorem jl_support {m z δ : ℝ} (hm : m ≤ 0.0625)
    (hd : 0 ≤ δ) (hz : 0.0625-m+δ ≤ z)
    (h : 0.05255+4*z/3 < m) :
    z < 0.0074625 ∧ 0.0582357 < m ∧ 1.0780375 < 1.0855-δ := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem jl_top {v z m : ℝ} (hv : m+0.00005 ≤ v)
    (hz : z < 0.0074625) (h : 0.05255+4*z/3 < m) :
    0.2631+z/3 ≤ 17/64 ∧ 3*(0.2631+z/3)+(0.2105-z) ≤ 0.99985 ∧
    0.2631+z/3 ≤ 0.24995+v/4 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

theorem jl_cost {m z σ τ : ℝ}
    (hu : 2*m+σ ≤ 0.125) (hz : 0 ≤ z)
    (hs : 0 ≤ σ) (h : 0.05255+1.332*z+σ+τ < m) :
    3*σ+2*τ+2.664*z < 0.0199 ∧ σ+τ < 0.00995 := by
  constructor <;> linarith

theorem jl_dense {A B x y z t : ℝ}
    (h : 0.05255+4*z/3 < min (A+x) (B+y))
    (hd : 0.0582357 < min (A+x) (B+y))
    (hx : x ≤ 2*0.0000001) (hy : y ≤ 2*0.0000001)
    (ht : t ≤ 13*0.0000001) :
    0.05255+1.332*z+t < min A B := by
  rw [lt_min_iff] at h hd ⊢
  constructor <;> linarith

end B33

#print axioms B33.jl_step
#print axioms B33.jl_start
#print axioms B33.jl_cross
#print axioms B33.jl_moving
#print axioms B33.jl_support
#print axioms B33.jl_top
#print axioms B33.jl_cost
#print axioms B33.jl_dense
