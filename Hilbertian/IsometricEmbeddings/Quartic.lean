import Mathlib.Data.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace Hilbertian

/-- Four-direction quartic identity. -/
theorem quartic_four (x y : ℝ) :
    (x^2 + y^2)^2 =
      (2/3 : ℝ) * (x^4 + y^4) +
      (1/6 : ℝ) * ((x+y)^4 + (x-y)^4) := by
  ring

/-- Three-direction identity, parameterized by a real square root of three. -/
theorem quartic_three (x y s : ℝ) (hs : s^2 = 3) :
    (x^2 + y^2)^2 =
      (8/9 : ℝ) * x^4 +
      (1/18 : ℝ) * ((x+s*y)^4 + (x-s*y)^4) := by
  have hs4 : s^4 = 9 := by
    calc
      s^4 = (s^2)^2 := by ring
      _ = 9 := by rw [hs]; norm_num
  linear_combination -(2/3 : ℝ) * x^2 * y^2 * hs -
    (1/9 : ℝ) * y^4 * hs4

#print axioms quartic_four
#print axioms quartic_three

end Hilbertian
