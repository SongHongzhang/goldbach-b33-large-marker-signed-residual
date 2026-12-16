import Mathlib

namespace B33

theorem iw_box {p r R V e : ℝ}
    (hp : 0.5739 ≤ p ∧ p ≤ 0.5741) (hr : 0.36695 ≤ r ∧ r ≤ 0.36705)
    (hR : 0.14295 ≤ R ∧ R ≤ 0.14305) (hv : 0.0609 ≤ V ∧ V ≤ 0.0611)
    (he : 0 ≤ e ∧ e ≤ 0.0001) :
    let d := 1/16 - V
    let G := 1.0855-p-r-R
    0.507 < r+R ∧ 0.06255 ≤ p-(r+R) ∧ 0 ≤ G ∧
    0.1381+d+e+(G+d)/3 < R ∧ R < 0.14805-G-max d e := by
  dsimp
  rw [max_eq_left (by linarith : e ≤ 1/16 - V)]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem iw_window {g R h v : ℝ} (hg : 0.079 ≤ g ∧ g ≤ 0.080)
    (hR : 0.14295 ≤ R ∧ R ≤ 0.14305) (hh : h ≤ 0.210501) (hv : 0 ≤ v) :
    h ≤ 0.2135 ∧ h+0.00005 ≤ g+R ∧ g+R ≤ 17/64 ∧
    3*(g+R)+h ≤ 0.99985 ∧ g+R ≤ 0.24995+v/4 := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

theorem iw_order {g z V x t : ℝ}
    (hg : 0 < g) (hx : 0 < x)
    (hz : x < z ∧ z ≤ 2*x) (hv : 0 < V)
    (ht : 1/(4*x*g*V) < t ∧ t ≤ 1/(3*x*g*V)) :
    1/4 < z*g*V*t ∧ z*g*V*t ≤ 2/3 := by
  obtain ⟨a,b⟩ := ht
  rw [div_lt_iff₀ (by positivity)] at a
  rw [le_div_iff₀ (by positivity)] at b
  have tp : 0 < t := by
    by_contra! c
    have := mul_nonpos_of_nonpos_of_nonneg c (by positivity : 0 ≤ 4*x*g*V)
    linarith
  have hlow := mul_lt_mul_of_pos_right hz.1 (by positivity : 0 < g*V*t)
  have := mul_le_mul_of_nonneg_right hz.2 (by positivity : 0 ≤ g*V*t)
  constructor <;> linarith

theorem iw_short {p g : ℝ} (hp : 0.5739 ≤ p ∧ p ≤ 0.5741)
    (hg : 0.079 ≤ g ∧ g ≤ 0.080) :
    0.4939 ≤ p-g ∧ p-g ≤ 0.4951 ∧ 0.2631 < p-g := by
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem iw_steps {s y x : ℕ} (hx : x < s) (hs : s < y) {a : ℕ} (ha : y ≤ a) :
    x < a ∧ ¬ a ≤ x := by omega

theorem iw_scale {n x g V L : ℝ} (hx : x ≠ 0) (hg : g ≠ 0) (hv : V ≠ 0)
    (hl : L ≠ 0) :
    (x/L)*(n/(x*g*V*L))*L*L = n/(g*V) := by field_simp

theorem iw_split (u : ℝ) :
    max u 0 - max (-u) 0 = u ∧ max u 0 + max (-u) 0 = |u| := by
  rcases le_total u 0 with h|h
  · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), abs_of_nonpos h]
    constructor <;> ring
  · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), abs_of_nonneg h]
    constructor <;> ring

end B33

#print axioms B33.iw_box
#print axioms B33.iw_window
#print axioms B33.iw_order
#print axioms B33.iw_short
#print axioms B33.iw_steps
#print axioms B33.iw_scale
#print axioms B33.iw_split
