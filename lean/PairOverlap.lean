import Mathlib

namespace B33

theorem povl_compat (s t x y i k l m j h g : ℤ)
    (h₁ : g ∣ x-h*s) (h₂ : g ∣ y-h*t)
    (h₃ : g ∣ x+l-h*(s+j*i)) (h₄ : g ∣ y+m-h*(t+j*k)) :
    g ∣ i*m-k*l := by
  obtain ⟨a,ha⟩ := h₁
  obtain ⟨b,hb⟩ := h₂
  obtain ⟨c,hc⟩ := h₃
  obtain ⟨d,hd⟩ := h₄
  exact ⟨i*(d-b)-k*(c-a), by linear_combination i*hd-i*hb-k*hc+k*ha⟩

theorem povl_image (s t x y u v : ℤ) :
    x*(s*v-t*u)-u*(s*y-t*x)=s*(x*v-y*u) ∧
    y*(s*v-t*u)-v*(s*y-t*x)=t*(x*v-y*u) := by
  constructor <;> ring

theorem povl_limit (s t x y i k j a b : ℤ) :
    s*(a*y)-t*(a*x)=a*(s*y-t*x) ∧
    (s+j*i)*(b*y)-(t+j*k)*(b*x)=b*((s*y-t*x)+j*(i*y-k*x)) := by
  constructor <;> ring

theorem povl_parallel (a b w j k h r g : ℤ)
    (ha : g ∣ a*r-h*w) (hb : g ∣ b*r-h*(w+j*k*r)) :
    g ∣ r*((b-a)*w-j*k*a*r) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨w*y-(w+j*k*r)*x, by linear_combination w*hy-(w+j*k*r)*hx⟩

theorem povl_step (a b w j k h r g : ℤ)
    (ha : g ∣ a*r-h*w) (hb : g ∣ b*r-h*(w+j*k*r)) :
    g ∣ r*(b-a-j*k*h) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨y-x, by linear_combination hy-hx⟩

theorem povl_harmonic (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    |y-x|/(|x| * |y|) ≤ 1/|x| + 1/|y| := by
  rw [div_le_iff₀ (by positivity)]
  calc
    _ ≤ |y|+|x| := abs_sub y x
    _ = _ := by field_simp

theorem povl_ratio (Q j N r : ℝ) :
    Q*(Q/j)*r*N^2 = Q^2*N*r*(N/j) := by ring

theorem povl_scales :
    (10.9999+5.299-5.14 : ℚ) > 2*5.301 ∧
    (10.9999+5.299-5.14 : ℚ) > 11.0001 ∧
    (2*(11.0001+5.301) : ℚ) < 84.9999-11.0001 ∧
    (5.301-10.9999 : ℚ) < -5.69 := by norm_num

end B33

#print axioms B33.povl_compat
#print axioms B33.povl_image
#print axioms B33.povl_limit
#print axioms B33.povl_parallel
#print axioms B33.povl_step
#print axioms B33.povl_harmonic
#print axioms B33.povl_ratio
#print axioms B33.povl_scales
