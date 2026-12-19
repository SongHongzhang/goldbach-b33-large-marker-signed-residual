import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace B33

variable {R : Type*} [CommRing R]

theorem bcubtrace_sym (a b c d : R) :
    (a+b-c-d)^2-4*(a*b+c*d) =
    (a+b+c+d)^2-4*(a*b+a*c+a*d+b*c+b*d+c*d) := by ring

theorem bcubtrace_curve (x t p r : R) :
    ((x-t)^2-4*p)*((x+t)^2-4*r) =
    (x^2+t^2-2*p-2*r)^2-4*(t*x+p-r)^2 := by ring

theorem bcubtrace_mid (x t p r u : R) :
    (2*u-(x^2+t^2-2*p-2*r))^2-((x-t)^2-4*p)*((x+t)^2-4*r) =
    -4*(u*(x^2+t^2-2*p-2*r-u)-(t*x+p-r)^2) := by ring

theorem bcubtrace_last (x t p r u : R) :
    ((u-t^2)*x-t*(p-r))^2-u*((u-(t^2-p-r))^2-4*p*r) =
    (u-t^2)*(u*(x^2+t^2-2*p-2*r-u)-(t*x+p-r)^2) := by ring

theorem bcubtrace_exception (x t p r : R) :
    t^2*(x^2+t^2-2*p-2*r-t^2)-(t*x+p-r)^2 =
    -2*t*(p-r)*x-2*t^2*(p+r)-(p-r)^2 := by ring

theorem bcubtrace_scale (w z s : R) :
    w*s*((w*s-w)^2-w^2*z)=w^3*(s*((s-1)^2-z)) := by ring

end B33

#print axioms B33.bcubtrace_sym
#print axioms B33.bcubtrace_curve
#print axioms B33.bcubtrace_mid
#print axioms B33.bcubtrace_last
#print axioms B33.bcubtrace_exception
#print axioms B33.bcubtrace_scale
