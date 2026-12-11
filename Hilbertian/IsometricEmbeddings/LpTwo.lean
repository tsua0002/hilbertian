import Hilbertian.IsometricEmbeddings.Quartic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Tactic.FinCases

open scoped BigOperators

/-!
# The least ℓ₄ target dimension for the Euclidean plane

We use `Fin n → ℝ` as the underlying coordinate vector space and write the
ℓ₂ and ℓ₄ norms explicitly. The three-direction identity gives the upper
bound, and failure of the parallelogram law in ℓ₄² gives the lower bound.
-/

namespace Hilbertian

/-- The Euclidean norm on the coordinate plane. -/
noncomputable def l2Norm (x : Fin 2 → ℝ) : ℝ :=
  Real.sqrt (x 0 ^ 2 + x 1 ^ 2)

/-- The ℓ₄ norm on real coordinate vectors, expressed using two square roots.
Even powers allow the absolute values in the usual definition to be omitted. -/
noncomputable def l4Norm {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  Real.sqrt (Real.sqrt (∑ i, x i ^ 4))

/-- A real linear isometric embedding from the Euclidean plane into ℓ₄ⁿ.
The norms are the coordinate norms above. Preservation of the distance induced
by these norms and injectivity follow from linearity and norm preservation. -/
def IsL2L4Embedding {n : ℕ} (f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin n → ℝ)) : Prop :=
  ∀ x, l4Norm (f x) = l2Norm x

theorem IsL2L4Embedding.distance_eq {n : ℕ}
    {f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin n → ℝ)}
    (hf : IsL2L4Embedding f) (x y : Fin 2 → ℝ) :
    l4Norm (f x - f y) = l2Norm (x - y) := by
  rw [← map_sub, hf (x - y)]

theorem IsL2L4Embedding.injective {n : ℕ}
    {f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin n → ℝ)}
    (hf : IsL2L4Embedding f) : Function.Injective f := by
  intro x y h
  have hz : l2Norm (x - y) = 0 := by
    rw [← hf.distance_eq x y, h, sub_self]
    simp [l4Norm]
  have h₀ := sq_nonneg (x 0 - y 0)
  have h₁ := sq_nonneg (x 1 - y 1)
  change Real.sqrt ((x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2) = 0 at hz
  obtain ⟨hx₀, hx₁⟩ := (add_eq_zero_iff_of_nonneg h₀ h₁).mp
    ((Real.sqrt_eq_zero (add_nonneg h₀ h₁)).mp hz)
  funext i
  fin_cases i
  · exact sub_eq_zero.mp (sq_eq_zero_iff.mp hx₀)
  · exact sub_eq_zero.mp (sq_eq_zero_iff.mp hx₁)

private noncomputable def fourthRoot (r : ℝ) : ℝ :=
  Real.sqrt (Real.sqrt r)

private theorem fourthRoot_pow_four {r : ℝ} (hr : 0 ≤ r) : fourthRoot r ^ 4 = r := by
  rw [show (4 : ℕ) = 2 * 2 by decide, pow_mul, fourthRoot,
    Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt hr]

/-- Fourth-root weights turn the three positive quartic coefficients into
the coordinate scalings of a real linear map. -/
noncomputable def quarticEmbedding : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun x := ![fourthRoot (8 / 9) * x 0,
    fourthRoot (1 / 18) * (x 0 + Real.sqrt 3 * x 1),
    fourthRoot (1 / 18) * (x 0 - Real.sqrt 3 * x 1)]
  map_add' x y := by
    funext i
    fin_cases i <;> simp [Pi.add_apply] <;> ring
  map_smul' c x := by
    funext i
    fin_cases i <;> simp [Pi.smul_apply, smul_eq_mul] <;> ring

/-- The fourth power of the target norm equals the fourth power of the
Euclidean norm. This is the three-direction quartic identity. -/
theorem quarticEmbedding_fourth_power (x : Fin 2 → ℝ) :
    (∑ i, quarticEmbedding x i ^ 4) = (x 0 ^ 2 + x 1 ^ 2) ^ 2 := by
  rw [Fin.sum_univ_three]
  change (fourthRoot (8 / 9) * x 0) ^ 4 +
    (fourthRoot (1 / 18) * (x 0 + Real.sqrt 3 * x 1)) ^ 4 +
    (fourthRoot (1 / 18) * (x 0 - Real.sqrt 3 * x 1)) ^ 4 = _
  rw [mul_pow, mul_pow, mul_pow, fourthRoot_pow_four (by norm_num : (0 : ℝ) ≤ 8 / 9),
    fourthRoot_pow_four (by norm_num : (0 : ℝ) ≤ 1 / 18)]
  rw [quartic_three (x 0) (x 1) (Real.sqrt 3) (Real.sq_sqrt (by norm_num))]
  ring

theorem quarticEmbedding_isometric : IsL2L4Embedding quarticEmbedding := by
  intro x
  simp only [l4Norm, l2Norm, quarticEmbedding_fourth_power,
    Real.sqrt_sq (add_nonneg (sq_nonneg (x 0)) (sq_nonneg (x 1)))]

private theorem l4Norm_sq {n : ℕ} (x : Fin n → ℝ) :
    l4Norm x ^ 2 = Real.sqrt (∑ i, x i ^ 4) :=
  Real.sq_sqrt (Real.sqrt_nonneg _)

private theorem l2Norm_sq (x : Fin 2 → ℝ) : l2Norm x ^ 2 = x 0 ^ 2 + x 1 ^ 2 :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))

/-- The Euclidean norm satisfies the parallelogram law. -/
theorem l2Norm_parallelogram (x y : Fin 2 → ℝ) :
    l2Norm (x + y) ^ 2 + l2Norm (x - y) ^ 2 =
      2 * (l2Norm x ^ 2 + l2Norm y ^ 2) := by
  simp only [l2Norm_sq, Pi.add_apply, Pi.sub_apply]
  ring

/-- ℓ₄² fails the parallelogram law on its two coordinate unit vectors. -/
theorem l4Norm_two_not_parallelogram :
    let u : Fin 2 → ℝ := ![1, 0]
    let v : Fin 2 → ℝ := ![0, 1]
    l4Norm (u + v) ^ 2 + l4Norm (u - v) ^ 2 ≠
      2 * (l4Norm u ^ 2 + l4Norm v ^ 2) := by
  simp only [l4Norm_sq, Fin.sum_univ_two, Pi.add_apply, Pi.sub_apply]
  norm_num
  intro h
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have he : Real.sqrt 2 = 2 := by linear_combination (1 / 2 : ℝ) * h
  rw [he] at hs
  norm_num at hs

/-- In dimension two an injective endomorphism is surjective, so it would
transfer the Euclidean parallelogram law to the entire target. -/
theorem no_l2_l4_embedding_two (f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ)) :
    ¬ IsL2L4Embedding f := by
  intro hf
  have hs : Function.Surjective f :=
    LinearMap.surjective_of_injective hf.injective
  obtain ⟨x, hx⟩ := hs ![1, 0]
  obtain ⟨y, hy⟩ := hs ![0, 1]
  apply l4Norm_two_not_parallelogram
  rw [← hx, ← hy, ← map_add, ← map_sub, hf (x + y), hf (x - y), hf x, hf y]
  exact l2Norm_parallelogram x y

/-- Every target allowing the embedding has dimension at least three. -/
theorem three_le_of_l2_l4_embedding {n : ℕ}
    (f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin n → ℝ)) (hf : IsL2L4Embedding f) : 3 ≤ n := by
  have h : Module.finrank ℝ (Fin 2 → ℝ) ≤ Module.finrank ℝ (Fin n → ℝ) :=
    LinearMap.finrank_le_finrank_of_injective hf.injective
  simp only [Module.finrank_pi, Fintype.card_fin] at h
  by_contra hn
  have he : n = 2 := by omega
  subst n
  exact no_l2_l4_embedding_two f hf

/-- Three is the least target dimension of a real linear isometric embedding
of ℓ₂² into a finite-dimensional ℓ₄ space. -/
theorem least_l2_l4_dimension :
    IsLeast {n : ℕ | ∃ f : (Fin 2 → ℝ) →ₗ[ℝ] (Fin n → ℝ), IsL2L4Embedding f} 3 :=
  ⟨⟨quarticEmbedding, quarticEmbedding_isometric⟩,
    fun _ ⟨f, hf⟩ => three_le_of_l2_l4_embedding f hf⟩

#print axioms quarticEmbedding_isometric
#print axioms no_l2_l4_embedding_two
#print axioms least_l2_l4_dimension

end Hilbertian
