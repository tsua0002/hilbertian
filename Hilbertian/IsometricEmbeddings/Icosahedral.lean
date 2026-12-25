import Hilbertian.IsometricEmbeddings.LowerBound
import Mathlib.Data.Real.GoldenRatio

/-!
# The least ℓ₄ target dimension for Euclidean three-space

Classical: six icosahedral axes attain the dimension lower bound.
-/

open scoped BigOperators

namespace Hilbertian

/-- The six icosahedral axes, for a root `f` of `f² = f + 1`. -/
theorem icosahedral_quartic (x y z f : ℝ) (hf : f ^ 2 = f + 1) :
    (y + f*z)^4 + (y - f*z)^4 + (x + f*y)^4 + (x - f*y)^4 + (f*x + z)^4 + (-f*x + z)^4 =
      (6 * f + 6) * (x^2+y^2+z^2)^2 := by
  have h4 : f ^ 4 = 3 * f + 2 := by linear_combination (f^2 + f + 2) * hf
  ring_nf
  linear_combination 2 * (x^4 + y^4 + z^4) * h4 + 12 * (x^2*y^2 + x^2*z^2 + y^2*z^2) * hf

theorem exists_powerRepresentation_icosahedron :
    ∃ a : Fin 6 → EuclideanSpace ℝ (Fin 3), IsPowerRepresentation 2 a := by
  obtain ⟨f, hf0, hf⟩ : ∃ f : ℝ, 0 < f ∧ f ^ 2 = f + 1 :=
    ⟨goldenRatio, gold_pos, gold_sq⟩
  set w : ℝ := Real.sqrt (Real.sqrt (1 / (6 * f + 6)))
  have hw : w ^ 4 = 1 / (6 * f + 6) := by
    rw [show w ^ 4 = (w ^ 2) ^ 2 by ring, Real.sq_sqrt (Real.sqrt_nonneg _),
      Real.sq_sqrt (by positivity)]
  refine ⟨![w • !₂[0, 1, f], w • !₂[0, 1, -f], w • !₂[1, f, 0], w • !₂[1, -f, 0],
    w • !₂[f, 0, 1], w • !₂[-f, 0, 1]], fun x => ?_⟩
  have hx : ‖x‖ ^ (2 * 2) = (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) ^ 2 := by
    rw [pow_mul, EuclideanSpace.norm_eq,
      Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _), Fin.sum_univ_three]
    simp
  have hd : (6 * f + 6) ≠ 0 := by positivity
  rw [hx]
  simp only [Fin.sum_univ_six, PiLp.inner_apply, Fin.sum_univ_three]
  simp
  have h := icosahedral_quartic (x 0) (x 1) (x 2) f hf
  have hw' : w ^ 4 * (6 * f + 6) = 1 := by rw [hw]; field_simp
  linear_combination w ^ 4 * h + (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) ^ 2 * hw'

/-- Six is the least target dimension for an isometric embedding of `ℓ₂³` into real `ℓ₄`. -/
theorem least_l2_l4_dimension_three :
    IsLeast {N : ℕ | Nonempty (EuclideanSpace ℝ (Fin 3) →ₗᵢ[ℝ] EvenLp 2 N)} 6 := by
  refine ⟨nonempty_evenLp_embedding_iff.mpr exists_powerRepresentation_icosahedron, ?_⟩
  rintro N ⟨f⟩
  exact choose_le_of_evenLp_embedding f

#print axioms exists_powerRepresentation_icosahedron
#print axioms least_l2_l4_dimension_three

end Hilbertian
