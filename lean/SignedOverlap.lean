import Mathlib

/-! The signed overlap correction for a list of two-element sets. -/
namespace B33
open Finset

variable {ι α : Type*} [DecidableEq α]

theorem incidence_gram (s : Finset ι) (t : Finset α) (A : ι → Finset α)
    (x : ι → ℝ) (h : ∀ i ∈ s, A i ⊆ t) :
    (∑ v ∈ t, (∑ i ∈ s, if v ∈ A i then x i else 0)^2) =
      ∑ i ∈ s, ∑ j ∈ s, ((A i ∩ A j).card : ℝ) * (x i * x j) := by
  simp only [sq, sum_mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i hi => ?_
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  have he : t.filter (fun v => v ∈ A i ∩ A j) = A i ∩ A j := by
    ext v
    exact mem_filter.trans (and_iff_right_of_imp (fun hv => h i hi (mem_inter.mp hv).1))
  calc
    _ = ∑ v ∈ t, if v ∈ A i ∩ A j then x i * x j else 0 := by
      refine sum_congr rfl fun v _ => ?_
      by_cases hi' : v ∈ A i <;> by_cases hj' : v ∈ A j <;> simp [hi', hj']
    _ = _ := by rw [← sum_filter, he, sum_const, nsmul_eq_mul]

theorem signed_overlap (s : Finset ι) (t : Finset α) (A : ι → Finset α)
    (x : ι → ℝ) (h : ∀ i ∈ s, A i ⊆ t) (h₂ : ∀ i ∈ s, (A i).card = 2) :
    (∑ i ∈ s, x i)^2 -
      (∑ i ∈ s, ∑ j ∈ s, if Disjoint (A i) (A j) then x i * x j else 0) =
    (∑ v ∈ t, (∑ i ∈ s, if v ∈ A i then x i else 0)^2) -
      ∑ e ∈ s.image A, (∑ i ∈ s, if e = A i then x i else 0)^2 := by
  classical
  have hb : ∀ i ∈ s, ({A i} : Finset (Finset α)) ⊆ s.image A :=
    fun i hi => singleton_subset_iff.mpr (mem_image_of_mem A hi)
  have hg := incidence_gram s (s.image A) (fun i => {A i}) x hb
  simp only [mem_singleton] at hg
  rw [incidence_gram s t A x h, hg, sq, sum_mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun i hi => ?_
  rw [← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun j hj => ?_
  by_cases hij : A i = A j
  · have hn : ¬Disjoint (A j) (A j) := by
      simp only [disjoint_iff_inter_eq_empty, inter_self]
      intro he
      have := h₂ j hj
      simp [he] at this
    rw [hij, ite_eq_right hn]
    simp [h₂ j hj]
    ring
  have hd : Disjoint ({A i} : Finset (Finset α)) {A j} := by simp [hij]
  rw [disjoint_iff_inter_eq_empty.mp hd]
  by_cases hdis : Disjoint (A i) (A j)
  · simp [hdis, disjoint_iff_inter_eq_empty.mp hdis]
  have hne : A i ∩ A j ≠ ∅ := mt disjoint_iff_inter_eq_empty.mpr hdis
  have hl := card_pos.mpr (nonempty_iff_ne_empty.mpr hne)
  have hu : (A i ∩ A j).card < 2 := by
    by_contra! hc
    apply hij
    have hi' : A i ∩ A j = A i := eq_of_subset_of_card_le inter_subset_left
      ((h₂ i hi).le.trans hc)
    have hj' : A i ∩ A j = A j := eq_of_subset_of_card_le inter_subset_right
      ((h₂ j hj).le.trans hc)
    exact hi'.symm.trans hj'
  have ho : (A i ∩ A j).card = 1 := by omega
  simp [hdis, ho]

end B33

#print axioms B33.incidence_gram
#print axioms B33.signed_overlap
