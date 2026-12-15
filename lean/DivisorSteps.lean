import Mathlib

namespace B33

def CoversUp (S : Set ℝ) (s g : ℝ) : Prop :=
  ∀ x : ℝ, 0 ≤ x → x ≤ s → ∃ y ∈ S, x ≤ y ∧ y ≤ x+g

theorem steps_one {a g : ℝ} (hg : a ≤ g) :
    CoversUp {0,a} a g := by
  intro x hx hx'
  exact ⟨a, by simp, hx', by linarith⟩

theorem steps_join {S : Set ℝ} {a s g : ℝ} (h : CoversUp S s g)
    (h0 : 0 ∈ S) (hg : a ≤ s+g) :
    CoversUp (S ∪ (fun y => y+a) '' S) (s+a) g := by
  intro x hx hx'
  by_cases h1 : x ≤ s
  · obtain ⟨y,hy,hx1,hx2⟩ := h x hx h1
    exact ⟨y,Or.inl hy,hx1,hx2⟩
  by_cases h2 : a ≤ x
  · obtain ⟨y,hy,hx1,hx2⟩ := h (x-a) (by linarith) (by linarith)
    exact ⟨y+a,Or.inr ⟨y,hy,rfl⟩,by linarith,by linarith⟩
  exact ⟨0+a,Or.inr ⟨0,h0,rfl⟩,by linarith,by linarith⟩

theorem steps_window {x y g h l v z : ℝ} {S : Set ℝ}
    (hc : CoversUp S (x+y) g) (h0 : 0 ∈ S)
    (hg : g ≤ 0.24990+v/4-h) (hg' : g ≤ 1/16)
    (hh : h ≤ 0.2028) (hv : 0 ≤ v)
    (he : h+0.0003 ≤ l+x+y) (hl : l ≤ 0.24995)
    (hz : 0 ≤ z) (hz' : z ≤ 0.00002) :
    ∃ w ∈ S, h+0.00003 ≤ l+w-z ∧ l+w-z ≤ 17/64 ∧
      2*(l+w-z)-0.5-v/2+max 0 (0.25-(l+w-z)) ≤ -0.00005 := by
  by_cases h1 : h+0.00005 ≤ l
  · exact ⟨0,h0,by linarith,by linarith,by rw [max_def]; split <;> linarith⟩
  obtain ⟨w, hw, lo, hi⟩ := hc (h+0.00005-l) (by linarith) (by linarith)
  refine ⟨w,hw,by linarith,by linarith,?_⟩
  rw [max_def]
  split <;> linarith

theorem steps_full {x y h v : ℝ} (hx : x ≤ 0.0625)
    (hv : 0 ≤ v) (hh : h ≤ 0.2028)
    (hx' : 0.24990+v/4-h < x) (hy' : 0.24990+v/4-h < y) :
    0.1874 < h ∧ 0.0471 < x ∧ 0.0471 < y ∧ 0.7496 < 4*h-v := by
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem steps_split {a b : ℝ} (ha : 0.0155 ≤ a) (hb : a+b ≤ 0.0625)
    (hc : 0.0155 ≤ b) : a ≤ 0.047 ∧ b ≤ 0.047 := by
  constructor <;> linarith

theorem steps_middle {a b c d h v : ℝ}
    (ha : 0.0471 < a+c) (hb : 0.0471 < b+d)
    (hc : c < 0.0155) (hd : d < 0.0155) (hc' : 0 ≤ c) (hd' : 0 ≤ d)
    (hu : a+c ≤ 0.0625) (hu' : b+d ≤ 0.0625)
    (hv : 0 ≤ v) (hh : h ≤ 0.2028) :
    let g := 0.24988+v/4-h
    0.0316 < min a b ∧ c+d ≤ g ∧ max a b ≤ min a b+g ∧ g > 0.047 := by
  dsimp
  rw [min_def,max_def]
  split_ifs <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem steps_exception {p q a b c d h v : ℝ}
    (he : h = p+q+a+b+c+d-1) (hv : p+a+c-q-b-d ≤ v)
    (ha : a+c ≤ 0.0625) (hb : b+d ≤ 0.0625)
    (hx : 0.24988+v/4-h+c+d < a) (hy : 0.24988+v/4-h+c+d < b)
    (hs : h ≤ 0.2028) (hn : 0 ≤ v) :
    c+d < 0.01028 ∧ 6*(c+d) < 3*p+5*q-4.24952 := by
  constructor <;> linarith

theorem steps_guard {a c d h v : ℝ} (hc : c ≤ 0.0000002) (hd : d ≤ 0.0000002)
    (hx : 0.24990+v/4-h < a+c) : 0.24988+v/4-h+c+d < a := by
  linarith

theorem steps_density {p q x y u : ℝ}
    (hs : p+q ≤ 1.0778) (hq : q < p) (hu : u ≤ q/2)
    (he : 0.82030 < (p+q+x+y)/2+u+max 0 (u-1/4)/2) :
    0.00445 < x+y ∧ 0.002225 < max x y := by
  simp only [max_def] at *
  split_ifs at * <;> constructor <;> linarith

end B33

#print axioms B33.steps_one
#print axioms B33.steps_join
#print axioms B33.steps_window
#print axioms B33.steps_full
#print axioms B33.steps_split
#print axioms B33.steps_middle
#print axioms B33.steps_exception
#print axioms B33.steps_guard
#print axioms B33.steps_density
