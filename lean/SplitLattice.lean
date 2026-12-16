import Mathlib

namespace B33

theorem split_shift {n t u a b f d h x y : ℤ}
    (hn : n = a*x) (hn' : n = b*y) (ht : t = a*h*f) (hu : u = b*h*d) :
    a*b*h*(f*y-d*x) = (t-u)*n := by
  rw [ht, hu]
  linear_combination -a*h*f*hn' + b*h*d*hn

theorem split_lattice {x y X Y f d c e : ℤ}
    (hfd : IsCoprime f d) (hcf : IsCoprime c f)
    (hed : IsCoprime e d) (hce : IsCoprime c e) (hf : f ≠ 0) :
    (f*(Y-y) = d*(X-x) ∧ c ∣ X-x ∧ e ∣ Y-y) ↔
    ∃ m : ℤ, x = X-c*e*f*m ∧ y = Y-c*e*d*m := by
  constructor
  · rintro ⟨h, hc, he⟩
    have hx : f ∣ d*(X-x) := ⟨Y-y, h.symm⟩
    obtain ⟨k,hk⟩ := hfd.dvd_of_dvd_mul_left hx
    have hy : Y-y = d*k := mul_left_cancel₀ hf (by rw [h, hk]; ring)
    rw [hk] at hc
    rw [hy] at he
    obtain ⟨m,hm⟩ := hce.mul_dvd (hcf.dvd_of_dvd_mul_left hc)
      (hed.dvd_of_dvd_mul_left he)
    refine ⟨m, ?_, ?_⟩
    · rw [hm] at hk
      linear_combination -hk
    · rw [hm] at hy
      linear_combination -hy
  · rintro ⟨m,rfl,rfl⟩
    exact ⟨by ring, ⟨e*f*m, by ring⟩, ⟨c*d*m, by ring⟩⟩

theorem split_crt {c e x y i j b w : ℤ}
    (hi : c*x*i = 1+y*e*b) (hj : y*e*j = 1+c*w) (z l r : ℤ) :
    let t := c*i*(-z+y*r)+y*e*j*l
    c ∣ t-l ∧ y*e ∣ x*t+z-y*r := by
  dsimp
  constructor
  · exact ⟨i*(-z+y*r)+w*l, by linear_combination l*hj⟩
  · exact ⟨b*(-z+y*r)+x*j*l, by linear_combination (-z+y*r)*hi⟩

theorem split_scale {P W G A B M d f t s : ℝ}
    (hp : 0 < P) (hw : 0 < W) (hg : 0 < G) (ha : 0 < A) (hb : 0 < B)
    (hm : 0 < M) (hd : 0 < d) (hf : 0 < f) (ht : 0 < t) (hs : 0 < s) :
    let H := G*P*W*A*B/M
    let R := d*A^2/t
    let S := f*B^2/s
    let V := H*A*B/(t*s)
    W*S/P*V/G = (W*S)^2*R/(M*d*f) ∧ V/(R*S) = G*P*W/(M*d*f) ∧
    P*W*G*A*B/H = M := by
  dsimp
  constructor
  · field_simp
  constructor <;> field_simp

theorem split_budget {x y u v t m r s : ℝ}
    (hm : 0.92 ≤ m) (hr : r ≤ 1-m) (hs : s ≤ 1-m)
    (hx : x ≤ m/2+1/16) (hy : y ≤ m/2+1/16)
    (hu : u ≤ 1/8) (hv : v ≤ 1/16) (ht : 0 ≤ t) (ht' : t ≤ m+r+s) :
    2*(x+y-m)-y+v ≤ -0.21 ∧
    (max x y+y)/2+3*u/2-m+(r+s)/2+max 0 (s-r)/4+7*t/128+
      max 0 (t/2-2*u-r-s)/4+7*(m+r+s-t)/64 ≤ -0.011875 := by
  have hxy : max x y ≤ m/2+1/16 := max_le hx hy
  constructor
  · linarith
  rcases max_choice (0:ℝ) (s-r) with h | h <;> rw [h] <;>
    rcases max_choice (0:ℝ) (t/2-2*u-r-s) with h' | h' <;> rw [h'] <;> linarith

#print axioms split_shift
#print axioms split_lattice
#print axioms split_crt
#print axioms split_scale
#print axioms split_budget
end B33
