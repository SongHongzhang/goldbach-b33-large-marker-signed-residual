import Mathlib

namespace B33

def mwRows (g x y a b c : ℝ) : List ℝ :=
  [1,1+g,1+x,1+y,1+2*g+a,1+g+x+b,1+3*g+3*a+c,1+g+y,
    1+2*x,1+2*g+x+a+2*b,1+4*g+6*a+4*c,1+4*x]

theorem mw_table (u : ℝ) :
    mwRows (-3/4) (-1/2+u) (-1/4) (1/2) (1/4-u/2) (-1/4) =
    [1,1/4,1/2+u,3/4,0,u/2,0,0,2*u,0,0,4*u-1] := by
  simp only [mwRows, List.cons.injEq, and_true]
  repeat' first | constructor | ring

theorem mw_force {g x y a b c : ℝ}
    (h1 : 1+2*g+a = 0) (h2 : 1+3*g+3*a+c = 0)
    (h3 : 1+4*g+6*a+4*c = 0) (h4 : 1+g+y = 0)
    (h5 : 1+2*g+x+a+2*b = 0) :
    g = -3/4 ∧ y = -1/4 ∧ a = 1/2 ∧ b = -x/2 ∧ c = -1/4 := by
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

theorem mw_three :
    mwRows (-3/4) (-1/4) (-1/4) (1/2) (1/8) (-1/4) =
    [1,1/4,3/4,3/4,0,1/8,0,0,1/2,0,0,0] := by
  norm_num [mwRows]

theorem mw_two :
    mwRows (-3/4) (-1/2) (-1/4) (1/2) (1/4) (-1/4) =
    [1,1/4,1/2,3/4,0,0,0,0,0,0,0,-1] := by
  norm_num [mwRows]

theorem mw_trade (x : ℝ) : 1+4*x = 2*(1+2*x)-1 ∧
    (0 ≤ 1+4*x → 1/2 ≤ 1+2*x) := by
  constructor
  · ring
  · intro; linarith

theorem mw_no_pair {α u v : ℝ} (ha : 0.56955 < α)
    (hu : u+α/4 < 0.21055) (hv : v+α/4 < 0.21055) :
    u+v < 0.1381 := by linarith

theorem mw_sizes :
    (0.5785:ℝ)-0.2631 = 0.3154 ∧
    (0.3154:ℝ) < 0.1381+0.2006 ∧
    (0.3154:ℝ) < 2*0.1381+0.05255 ∧
    (0.24995:ℝ) < 0.05255+0.2006 ∧
    (0.24995:ℝ) < 2*0.1381 ∧
    (0.21055:ℝ) < 0.24995 := by norm_num

end B33

#print axioms B33.mw_table
#print axioms B33.mw_force
#print axioms B33.mw_three
#print axioms B33.mw_two
#print axioms B33.mw_trade
#print axioms B33.mw_no_pair
#print axioms B33.mw_sizes
