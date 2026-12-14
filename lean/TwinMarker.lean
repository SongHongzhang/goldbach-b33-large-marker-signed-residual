import Mathlib

namespace B33
open Finset

theorem inner_exponent (a y v : ℝ) :
    let w := y-v
    let h := a+y-1
    h+v-(w+a)/2+7/128+max 0 ((0.5-2*v)/4)+max 0 ((w+v-a)/2) =
      (max a y+y)/2+v+max 0 (v-0.25)/2-0.8203125 := by
  dsimp
  simp only [max_def]
  split_ifs <;> linarith

def twinRange (σ b t R : ℝ) : Prop :=
  (σ = 0.507 ∧ b = 0.078 ∧ t = 0.2505 ∧ R = 0.4303) ∨
  (σ = 0.5088 ∧ b = 0.082 ∧ t = 0.2489 ∧ R = 0.42855)

theorem twin_first {σ b t R a q j : ℝ} (hr : twinRange σ b t R)
    (ha : a ≤ σ+1/16) (hq : q ≤ σ) (hj : j ≤ 1/16) :
    σ < 8*0.064 ∧ 1.5*a+q-R+j-1 ≤ -0.0003 ∧ q+j-1 < -0.4 ∧
    q-b ≤ R ∧ 2*b < t ∧ σ-2*t < 0.064 ∧ 2*t > R := by
  rcases hr with ⟨rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl⟩ <;>
    refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem twin_pick {σ b t R q j l : ℝ} (hr : twinRange σ b t R)
    (hq : q ≤ σ) (hj : j ≤ 1/16) (hl : l ≤ R) (hv : q-l ≤ t) :
    let w := if l+j ≤ R then l+j else l
    w ≤ R ∧ q+j-w ≤ t := by
  dsimp
  split
  · constructor <;> linarith
  · rcases hr with ⟨rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl⟩ <;>
      constructor <;> linarith

theorem twin_second {σ b t R a y v : ℝ} (hr : twinRange σ b t R)
    (ha : a ≤ σ+1/16) (hy : y ≤ σ+1/16) (hw : y-v ≤ R) (hv : v ≤ t) :
    a+y-v-1 ≤ -0.00015 ∧ 2*(a+y-1)-(y-v) ≤ -0.035 ∧
    (max a y+y)/2+v+max 0 (v-0.25)/2-0.8203125 ≤ -0.00006 := by
  rcases hr with ⟨rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl⟩ <;>
    refine ⟨?_,?_,?_⟩
  all_goals first | linarith | (simp only [max_def]; split_ifs <;> linarith)

theorem small_total {ι : Type*} (f : ι → ℝ) (S : Finset ι) {b t : ℝ}
    (hb : 0 < b) (ht : 2*b ≤ t) (hf : ∀ i ∈ S, f i < b)
    (he : ∀ T ⊆ S, b ≤ ∑ i ∈ T, f i → t < ∑ i ∈ T, f i) :
    ∑ i ∈ S, f i < b := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa using hb
  | @insert i S hi ih =>
    have hsub := Finset.subset_insert i S
    have hs := ih (fun j hj => hf j (hsub hj)) (fun T hT => he T (hT.trans hsub))
    have hx := hf i (mem_insert_self _ _)
    by_contra! h
    have hw := he _ (Finset.Subset.refl _) h
    rw [sum_insert hi] at hw
    linarith

theorem exactly_two {σ b t R q r c : ℝ} {k : ℕ} (hr : twinRange σ b t R)
    (hlo : 0.5039 < q) (hhi : q ≤ σ) (hc : 0 ≤ c) (hs : c < b)
    (he : q = r+c) (hl : k*t ≤ r) (hu : r ≤ k*(σ-t)) :
    k = 2 ∧ c ≤ σ-2*t ∧ c < b := by
  have h₂ : k = 2 := by
    by_contra hn
    have hd : (k : ℝ) ≤ 1 ∨ 3 ≤ (k : ℝ) := by
      have : k ≤ 1 ∨ 3 ≤ k := by omega
      exact_mod_cast this
    rcases hr with ⟨rfl,rfl,rfl,rfl⟩|⟨rfl,rfl,rfl,rfl⟩ <;>
      rcases hd with h|h <;> linarith
  subst k
  norm_num at hl
  exact ⟨rfl,by linarith,hs⟩

end B33

#print axioms B33.inner_exponent
#print axioms B33.twin_first
#print axioms B33.twin_pick
#print axioms B33.twin_second
#print axioms B33.small_total
#print axioms B33.exactly_two
