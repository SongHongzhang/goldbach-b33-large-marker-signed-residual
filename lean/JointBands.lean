import Mathlib

namespace B33

theorem jb_margin {a b e j : ℝ} (ha : a ≤ 0.000003) (hb : b ≤ e) :
    0.2631+j/3+0.000004 ≤ 0.263105+(j+e-a-b)/3 := by linarith

theorem jb_small {a b d e g s : ℝ}
    (h : s+(0.0625-d+a)+(0.0625-e+b) < 0.21055-(g+d+e-a-b)) :
    s < 0.08555-g := by linarith

theorem jb_bands {d e g j s : ℝ}
    (h : (s < 0.14805-g-max d e ∧
          0.2631+j/3+0.000004 < s+(0.0625-d)+(0.0625-e)) ∨
         (s < 0.21055-g-d-e ∧
          0.2631+j/3+0.000004 < s+min (0.0625-d) (0.0625-e))) :
    0.000004 < 0.00995-g-d-e-max d e-j/3 := by
  rcases h with ⟨hl, hr⟩ | ⟨hl,hr⟩
  · linarith
  · rcases max_choice d e with hm|hm <;> rw [hm] <;>
      linarith [min_le_left (0.0625-d) (0.0625-e), min_le_right (0.0625-d) (0.0625-e)]

theorem jb_bridge {g d e j y s t : ℝ}
    (hp : 0.1381+d+e+j/3+0.000004 < s+t)
    (ht : t < 0.08555-g) (hy : 0.21055-g-d-e-0.000004 < y) :
    0.2631+j/3 < y+s := by linarith

theorem jb_section {x y g d e j m : ℝ}
    (hx : 0.56955 < x) (hg : 0 ≤ g) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hj : j/3 < 0.00249) (hw : 0.000004 < 0.00995-g-d-e-m-j/3)
    (hl : 0.21055-g-d-e-0.000004 < y) (hr : y < 0.21055-g-d-e) :
    0.2006+m+j/3 < y ∧ 0.2631+j/3 < x-y := by constructor <;> linarith

theorem jb_integrals :
    (0.229 : ℝ) < 4*(0.56955/2-0.26559)/0.5785^2 ∧
    ((0.5^2/12+5*0.5*0.073/12)/0.359+(0.5*0.05+0.073^2/2)/0.2631+
      3*0.073^3/(24*0.1381) : ℝ) < 0.206 ∧
    (0.00003 : ℝ) < 0.000004/(0.21055*0.5785) := by norm_num

theorem jb_balance {p m d : ℝ} (hp : 0.229 < p) (hp' : p < 0.38)
    (hm : 0 ≤ m) (hm' : m < 0.206) (hd : 0.00003 < d) :
    0 < (p-m)/d ∧ (p-m)/d < 13000 ∧ p-m-((p-m)/d)*d = 0 := by
  have h : 0 < d := by linarith
  refine ⟨div_pos (by linarith) h, (div_lt_iff₀ h).2 (by linarith), ?_⟩
  rw [div_mul_cancel₀ _ h.ne', sub_self]

end B33
#print axioms B33.jb_margin
#print axioms B33.jb_small
#print axioms B33.jb_bands
#print axioms B33.jb_bridge
#print axioms B33.jb_section
#print axioms B33.jb_integrals
#print axioms B33.jb_balance
