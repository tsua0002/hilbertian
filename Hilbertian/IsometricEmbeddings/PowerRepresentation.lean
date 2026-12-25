import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Even-exponent isometric embeddings as sums of powers of linear forms
-/

open scoped BigOperators

namespace Hilbertian

/-- `a` represents the `k`-th power of the Euclidean quadratic form as a sum of
`2k`-th powers of the real linear forms `⟪a j, ·⟫`. -/
def IsPowerRepresentation {n N : ℕ} (k : ℕ) (a : Fin N → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ x : EuclideanSpace ℝ (Fin n), ∑ j, (inner (a j) x : ℝ) ^ (2 * k) = ‖x‖ ^ (2 * k)

/-- Real `ℓ_{2k}^N`, with Mathlib's counting-measure norm. -/
abbrev EvenLp (k N : ℕ) : Type := PiLp ((2 * k : ℕ) : ENNReal) (fun _ : Fin N => ℝ)

instance evenLpFact (k : ℕ) [NeZero k] : Fact ((1 : ENNReal) ≤ ((2 * k : ℕ) : ENNReal)) :=
  ⟨by have := NeZero.pos k; exact_mod_cast (by omega : 1 ≤ 2 * k)⟩

theorem EvenLp.norm_pow {k N : ℕ} [NeZero k] (x : EvenLp k N) :
    ‖x‖ ^ (2 * k) = ∑ j, x j ^ (2 * k) := by
  have hk : 2 * k ≠ 0 := mul_ne_zero two_ne_zero (NeZero.ne k)
  have he (j : Fin N) : ‖x j‖ ^ (2 * k) = x j ^ (2 * k) := by
    rw [Real.norm_eq_abs, (even_two_mul k).pow_abs]
  rw [PiLp.norm_eq_of_nat (2 * k) rfl, one_div,
    Real.rpow_inv_natCast_pow (Finset.sum_nonneg fun _ _ => by positivity) hk]
  exact Finset.sum_congr rfl fun j _ => he j

/-- Linear isometries `ℓ₂ⁿ → ℓ_{2k}^N` are exactly power representations with `N` terms. -/
theorem nonempty_evenLp_embedding_iff {n N k : ℕ} [NeZero k] :
    Nonempty (EuclideanSpace ℝ (Fin n) →ₗᵢ[ℝ] EvenLp k N) ↔
      ∃ a : Fin N → EuclideanSpace ℝ (Fin n), IsPowerRepresentation k a := by
  have hk : 2 * k ≠ 0 := mul_ne_zero two_ne_zero (NeZero.ne k)
  constructor
  · rintro ⟨f⟩
    let g (j : Fin N) : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] ℝ :=
      { toFun := fun x => f x j
        map_add' := fun x y => by rw [map_add]; rfl
        map_smul' := fun c x => by rw [map_smul]; rfl }
    refine ⟨fun j => (InnerProductSpace.toDual ℝ _).symm (LinearMap.toContinuousLinearMap (g j)),
      fun x => ?_⟩
    simp only [InnerProductSpace.toDual_symm_apply]
    rw [← f.norm_map x, EvenLp.norm_pow]
    rfl
  · rintro ⟨a, ha⟩
    let f : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EvenLp k N :=
      { toFun := fun x j => inner (a j) x
        map_add' := fun x y => by funext j; exact inner_add_right _ _ _
        map_smul' := fun c x => by funext j; exact inner_smul_right _ _ _ }
    refine ⟨⟨f, fun x => ?_⟩⟩
    rw [← pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) hk, EvenLp.norm_pow]
    exact ha x

#print axioms nonempty_evenLp_embedding_iff

end Hilbertian
