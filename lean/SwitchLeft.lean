import Mathlib

namespace B33
open Finset

theorem sw_partition {ι : Type*} (s : Finset ι) (w p c : ι → ℝ) :
    (∑ i ∈ s, w i * c i) -
    (∑ i ∈ s, |w i| * (if w i < 0 then p i else c i)) =
    ∑ i ∈ s, (min (w i) 0) * (p i + c i) := by
  rw [← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  by_cases h : w i < 0
  · rw [ite_eq_left h, abs_of_neg h, min_eq_left h.le]
    ring
  · rw [ite_eq_right h, abs_of_nonneg (not_lt.mp h), min_eq_right (not_lt.mp h)]
    ring

theorem sw_dual {x y z : ℝ} (h : 0 ≤ x) (h' : 0 ≤ y) :
    (0 ≤ |z| * (if z < 0 then x else y)) ∧
    z*y - |z| * (if z < 0 then x else y) = min z 0 * (x+y) := by
  by_cases hz : z < 0
  · rw [ite_eq_left hz, abs_of_neg hz, min_eq_left hz.le]
    exact ⟨mul_nonneg (neg_nonneg.mpr hz.le) h, by ring⟩
  · rw [ite_eq_right hz, abs_of_nonneg (not_lt.mp hz), min_eq_right (not_lt.mp hz)]
    exact ⟨mul_nonneg (not_lt.mp hz) h', by ring⟩

theorem sw_short {a y s D I : ℝ} (ha : a-y ≥ 0.06255) (hi : I ≤ 0.0625)
    (hd : 0.05255 < D) :
    let h := y+I-a+s
    h-(s+D+I) < -0.115 ∧ h-(s+I) ≤ -0.06255 ∧ h-s ≤ -0.00005 := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem sw_pair {x g k : ℝ} (hg : x+g < 0.21055) (hk : x+k < 0.21055)
    (h : 0.1381 < g+k) : x < 0.1415 := by linarith

theorem sw_four {x y z w : ℝ} (h : 0.56955 < x+y+z+w)
    (hx : x < 0.1415) (hy : y < 0.1415) (hz : z < 0.1415)
    (hw : w < 0.1415) : False := by linarith

theorem sw_triple {d e G x y z : ℝ}
    (hxy : 0.1381+d+e+(G+d)/3 < x+y)
    (hyz : 0.1381+d+e+(G+d)/3 < y+z)
    (hxz : 0.1381+d+e+(G+d)/3 < x+z)
    (ht : x+y+z < 0.21055-G-d-e) :
    6*d+5*e+3*G < 0.0068 := by linarith

end B33

#print axioms B33.sw_partition
#print axioms B33.sw_dual
#print axioms B33.sw_short
#print axioms B33.sw_pair
#print axioms B33.sw_four
#print axioms B33.sw_triple
