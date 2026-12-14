import Mathlib

namespace B33

theorem periodic_levels {a b c d : ℕ}
    (ha : Squarefree a) (hb : Squarefree b) (hc : Squarefree c) (hd : Squarefree d)
    (hr : (a.lcm b).Coprime (c.lcm d)) :
    Squarefree (a.lcm b * c.lcm d) := by
  have aux {m n : ℕ} (hm : Squarefree m) (hn : Squarefree n) :
      Squarefree (m.lcm n) := by
    apply Squarefree.squarefree_of_dvd _ (squarefree_primorial (m+n))
    exact Nat.lcm_dvd (hm.dvd_primorial.trans (primorial_dvd_primorial (by omega)))
      (hn.dvd_primorial.trans (primorial_dvd_primorial (by omega)))
  exact (Nat.squarefree_mul hr).mpr ⟨aux ha hb, aux hc hd⟩

theorem periodic_residue {x y : ℕ} (h : x.Coprime y) (k l k' l' : ℤ)
    (he : (k*y-l*x) ≡ (k'*y-l'*x) [ZMOD (x:ℤ)]) :
    k ≡ k' [ZMOD (x:ℤ)] := by
  rw [Int.modEq_iff_dvd] at he ⊢
  have h₁ : (x:ℤ) ∣ (k'-k)*y := by
    rw [show (k'-k)*y = (k'*y-l'*x)-(k*y-l*x)+(l'-l)*x by ring]
    exact dvd_add he (dvd_mul_left ..)
  apply Int.natAbs_dvd_natAbs.mp
  have h₂ := Int.natAbs_dvd_natAbs.mpr h₁
  simp only [Int.natAbs_mul, Int.natAbs_natCast] at h₂ ⊢
  exact h.dvd_of_dvd_mul_right h₂

noncomputable def oldCost (h u : ℝ) :=
  (1+h)/2+u+max 0 (u-0.25)/2-0.8203125

noncomputable def periodicCost (h u v : ℝ) :=
  max ((h-1)/2+1.61*u) (2*u-0.5-v/2) + max 0 (0.25-u) +
  0.28*max 0 (oldCost h u+0.000025)

theorem periodic_cut {h u : ℝ} (hh : h ≤ 0.175) (hu : u ≤ 0.2625)
    (hc : -0.0000125 < oldCost h u) :
    let e := oldCost h u
    let w := 2.56*(e+0.000025)
    0.23275 < u ∧ e ≤ 0.0359375 ∧ 0 < w ∧
      0.0829 ≤ h-w ∧ 0.01775 < u-h-0.04 ∧
      e+7*w/64-h/2 ≤ -0.0414 ∧
      e-(0.5-7/64)*w = -0.000025 := by
  dsimp [oldCost] at *
  rw [max_def] at *
  split_ifs at * <;> refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem periodic_main {h u v : ℝ} (he : -0.0000125 < oldCost h u) :
    (h-1)/2+1.5*u+max 0 (0.25-u)+max (0.11*u) ((u-h-v)/2)+
      7/64*(2.56*(oldCost h u+0.000025)) = periodicCost h u v := by
  unfold periodicCost
  rw [max_eq_right (show 0 ≤ oldCost h u+0.000025 by linarith),
    max_def (0.11*u), max_def ((h-1)/2+1.61*u)]
  split_ifs <;> linarith

theorem periodic_trim {h u v : ℝ} (hh : h ≤ 0.175) (hu : u ≤ 0.2462) (hv : 0 ≤ v) :
    periodicCost h u v ≤ -0.00004 := by
  unfold periodicCost oldCost
  rw [max_eq_left (show u-0.25 ≤ 0 by linarith),
    max_eq_right (show 0 ≤ 0.25-u by linarith), max_def, max_def]
  split_ifs <;> linarith

theorem periodic_example :
    0.82030 < (1.16:ℝ)/2+0.25 ∧
    0.99999 < (1.16:ℝ)/2+1.5*0.25+0.56-0.5 ∧
    periodicCost 0.16 0.25 0.04 ≤ -0.00001 ∧
    -0.00001 < periodicCost 0.16 0.25 0 := by
  norm_num [periodicCost, oldCost, max_def]

end B33

#print axioms B33.periodic_levels
#print axioms B33.periodic_residue
#print axioms B33.periodic_cut
#print axioms B33.periodic_main
#print axioms B33.periodic_trim
#print axioms B33.periodic_example
