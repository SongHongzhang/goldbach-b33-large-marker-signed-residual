import Mathlib

namespace B33

def ppRows (g x y a b c : ℝ) : List ℝ :=
  [1,1+g,1+x,1+y,1+2*g+a,1+g+x+b,1+3*g+3*a+c,1+g+y,
    1+2*x,1+2*g+x+a+2*b,1+4*g+6*a+4*c,1+4*x]

theorem pp_table (u : ℝ) :
    ppRows (-1) (-1) (-1-u) (5/6) (7/12) (-1/2) =
    [1,0,0,-u,-1/6,-5/12,0,-1-u,-1,0,0,-3] := by
  simp only [ppRows, List.cons.injEq, and_true]
  repeat' first | constructor | ring

theorem pp_rigid {g x a b c : ℝ}
    (hg : 1+g = 0) (hx : 1+x = 0)
    (h3 : 1+3*g+3*a+c = 0) (h4 : 1+4*g+6*a+4*c = 0)
    (hm : 1+2*g+x+a+2*b = 0) :
    a = 5/6 ∧ b = 7/12 ∧ c = -1/2 := by
  exact ⟨by linarith, by linarith, by linarith⟩

theorem pp_integrals :
    (0.08555-0.05255 : ℝ)/4*(1/0.05255+2/0.06905+1/0.08555) < 0.5 ∧
    (0.14805-0.1381 : ℝ)/0.1381 < 0.073 ∧
    (0.21055-0.2006 : ℝ)/0.2006 < 0.05 ∧
    (0.21055-0.2006 : ℝ)/0.21055/0.5785 > 0.08 := by norm_num

theorem pp_density :
    (0.56955/2-0.2631 : ℝ)*4/0.5785^2 > 0.259 ∧
    (0.5^2/12 + 5*0.5*0.073/12 + 0.5*0.05 + 0.073^2/2 : ℝ)/0.2631 +
      3*0.073^3/(24*0.1381) < 0.243 ∧
    (0.5785/2-0.2631 : ℝ)/0.2631^2 < 0.38 := by norm_num

theorem pp_center {Z N Y G : ℝ} (hz : 0.259 < Z) (hz' : Z < 0.38)
    (hn : 0 ≤ N) (hn' : N < 0.243) (hy : 0.08 < Y) (hg : 0 ≤ G) :
    let u := (Z-N)/(Y+G)
    0 < u ∧ u < 4.75 ∧ Z-N-u*Y-u*G = 0 := by
  have hd : 0 < Y+G := by linarith
  dsimp
  refine ⟨div_pos (by linarith) hd, (div_lt_iff₀ hd).mpr (by linarith), ?_⟩
  field_simp
  ring

theorem pp_obstruction {x : ℝ} (hx : 1+x ≤ 0) :
    1+4*x ≤ -3 ∧ 1+2*x ≤ -1 := by constructor <;> linarith

theorem pp_limits {x y z : ℝ} (hx : 0.1381 < x) (hy : 0.1381 < y)
    (hz : 0.2006 < z) (hz' : z < 0.21055) :
    0.24995 < x+y ∧ 0.24995 < z+0.05255 ∧ 0.2631 < 0.56955-z := by
  exact ⟨by linarith, by linarith, by linarith⟩

end B33

#print axioms B33.pp_table
#print axioms B33.pp_rigid
#print axioms B33.pp_integrals
#print axioms B33.pp_density
#print axioms B33.pp_center
#print axioms B33.pp_obstruction
#print axioms B33.pp_limits
