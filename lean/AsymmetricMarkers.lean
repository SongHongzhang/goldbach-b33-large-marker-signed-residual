import Mathlib

namespace B33

/-- Divisors of the shared part need no coprimality with either quotient. -/
theorem asymmetric_zero {k l : ℤ} {d e f A B : ℕ}
    (ha : e ∣ A) (hb : f ∣ B) (h : Nat.Coprime A B) :
    Nat.gcd (k*B-l*A).natAbs (d*(e*f)) ∣
      d*(Nat.gcd k.natAbs e * Nat.gcd l.natAbs f) := by
  have aux : ∀ (x y : ℤ) (u v r : ℕ), r ∣ u → Nat.Coprime u v →
      Nat.gcd (x*v-y*u).natAbs r ∣ Nat.gcd x.natAbs r := by
    intro x y u v r hr huv
    let a := Nat.gcd (x*v-y*u).natAbs r
    have ht : a ∣ r := Nat.gcd_dvd_right _ _
    have h₁ : (a:ℤ) ∣ x*v-y*u := by
      apply Int.natAbs_dvd_natAbs.mp
      simpa using (show a ∣ (x*v-y*u).natAbs from Nat.gcd_dvd_left _ _)
    have h₂ : (a:ℤ) ∣ y*u := dvd_mul_of_dvd_right (by exact_mod_cast ht.trans hr) _
    have h₃ : (a:ℤ) ∣ x*v := (dvd_sub_left h₂).mp h₁
    have h₄ : a ∣ x.natAbs*v := by
      simpa [Int.natAbs_mul] using Int.natAbs_dvd_natAbs.mpr h₃
    exact Nat.dvd_gcd ((huv.of_dvd_left (ht.trans hr)).dvd_of_dvd_mul_right h₄) ht
  refine dvd_trans (Nat.gcd_mul_right_dvd_mul_gcd ..) (Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) ?_)
  refine dvd_trans (Nat.gcd_mul_right_dvd_mul_gcd ..) (Nat.mul_dvd_mul (aux k l A B e ha h) ?_)
  rw [← Int.natAbs_neg (k*B-l*A), neg_sub]
  exact aux l k B A f hb h.symm

theorem asymmetric_scales {P W A B c d z : ℝ}
    (hp : 0 < P) (hw : 0 < W) (ha : 0 < A) (hb : 0 < B)
    (hc : 0 < c) (hd : 0 < d) (hz : 0 < z) :
    let H := P*A*W*B/z
    let r := A^2/c
    let s := B^2/d
    let M := W*s/P
    let N := H*A*B/(c*d)
    M*N/(r*s) = (W*B)^2/(z*d) ∧
      P*A^2*B*H^2/(P*W*(A*B)^2) = H^2/(W*B) := by
  dsimp
  constructor <;> field_simp

theorem asymmetric_middle {p q i j l : ℝ} (h : p+q ≤ 1.0468)
    (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hl : 0.04685 ≤ l) (hu : l ≤ 0.23436) :
    let u := if l ≤ 0.10933 then l+i+j else if l ≤ 0.17183 then l+j else l
    p+i+q+j-1+0.00003 ≤ u ∧ u ≤ 0.23436 ∧
      (p+i+q+j)/2+u-0.8203125 ≤ -0.0000525 := by
  dsimp
  split_ifs <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem asymmetric_region {p q i j : ℝ} (hq : 0.5 < q) (ho : q ≤ p)
    (h : p+q ≤ 1.0468) (hi : i ≤ 1/16) (hj : j ≤ 1/16) :
    1.5*(q+j)+0.04685+i-1 ≤ -0.0118 ∧
    p-2*0.23436 < 0.07808 ∧ p < 8*0.069 ∧ 2*0.1 < (0.23436:ℝ) ∧
    2*(p+i+q+j-1)-min (p+i) (q+j) ≤ -0.2189 ∧
    p+i+q+j-1-0.23436 ≤ -0.06256 := by
  rw [min_def]
  split <;> refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem asymmetric_product {a y u : ℝ} (hy : 0.5 ≤ y) :
    a+y-1+u-(a+y-u)/2+max 0 (y-0.5)+max 0 (0.25-u) =
      (a+y)/2+1.5*u+y-0.5+max 0 (0.25-u)-1 := by
  rw [max_eq_right (show 0 ≤ y-0.5 by linarith)]
  ring

theorem asymmetric_cut {p q i j u : ℝ} (hq : 0.5 < q) (ho : q ≤ p)
    (h : p+q ≤ 1.0468) (hi : i ≤ 1/16) (hj : j ≤ 1/16) (hu : 2*u ≤ q)
    (hs : 0.82030 < (p+q+i+j)/2+u+max 0 (u-0.25)/2)
    (ht : 0.99999 < (p+q+i+j)/2+1.5*u+min (p+i) (q+j)-0.5+max 0 (0.25-u)) :
    0.2344 < u ∧ 0.05870 < i+j ∧ 2.99998 < p+4.5*q+i+3*j := by
  have hq' := min_le_right (p+i) (q+j)
  rw [max_def] at hs ht
  split_ifs at hs ht <;> refine ⟨?_,?_,?_⟩ <;> linarith

theorem asymmetric_example :
    let a : ℝ := 0.539+0.0625
    let y : ℝ := 0.5077+0.035
    let u : ℝ := 0.2538
    (a+y)/2+u+max 0 (u-0.25)/2 = 0.8278 ∧
    (a+y)/2+1.5*u+y-0.5+max 0 (0.25-u) = 0.9955 := by
  norm_num [max_def]

end B33

#print axioms B33.asymmetric_zero
#print axioms B33.asymmetric_scales
#print axioms B33.asymmetric_middle
#print axioms B33.asymmetric_region
#print axioms B33.asymmetric_product
#print axioms B33.asymmetric_cut
#print axioms B33.asymmetric_example
