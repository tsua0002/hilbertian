import Hilbertian.IsometricEmbeddings.PowerRepresentation
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Sym.Card

/-!
# The dimension lower bound

A representation of `‖x‖^(2k)` by `2k`-th powers of linear forms on `ℝⁿ` has at least
`(n + k - 1).choose k` terms. This is classical (Reznick 1992, Lyubich–Vaserstein 1993).
The proof uses rotations and moments, and needs neither integration nor apolarity.
-/

open scoped BigOperators

namespace Hilbertian

/-- The monomial indexed by `s`, evaluated at `x`. -/
def monomialEval {n d : ℕ} (s : Sym (Fin n) d) (x : Fin n → ℝ) : ℝ :=
  ((s : Multiset (Fin n)).map x).prod

theorem monomialEval_append {n d e : ℕ} (s : Sym (Fin n) d) (t : Sym (Fin n) e)
    (x : Fin n → ℝ) :
    monomialEval (s.append t) x = monomialEval s x * monomialEval t x := by
  simp [monomialEval, Sym.coe_append]

theorem monomialEval_smul {n d : ℕ} (s : Sym (Fin n) d) (c : ℝ) (x : Fin n → ℝ) :
    monomialEval s (fun i => c * x i) = c ^ d * monomialEval s x := by
  simp [monomialEval, Multiset.prod_map_mul]

/-- Monomials of a fixed degree are linearly independent as real functions. -/
theorem coeff_eq_zero_of_forall {n d : ℕ} (c : Sym (Fin n) d → ℝ)
    (h : ∀ x : Fin n → ℝ, ∑ s, c s * monomialEval s x = 0) : c = 0 := by
  classical
  let p : MvPolynomial (Fin n) ℝ :=
    ∑ s : Sym (Fin n) d, MvPolynomial.monomial (Multiset.toFinsupp (s : Multiset (Fin n))) (c s)
  have hp : p = 0 := by
    apply MvPolynomial.funext
    intro x
    rw [map_zero, ← h x]
    simp only [p, map_sum]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [MvPolynomial.eval_monomial, monomialEval, Finset.prod_multiset_map_count]
    rfl
  funext s
  have hs := congrArg (MvPolynomial.coeff (Multiset.toFinsupp (s : Multiset (Fin n)))) hp
  simpa [p, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial, Sym.coe_inj] using hs

theorem inner_pow_eq_sum {n : ℕ} (d : ℕ) (a x : EuclideanSpace ℝ (Fin n)) :
    (inner a x : ℝ) ^ d = ∑ s : Sym (Fin n) d,
      ((s : Multiset (Fin n)).multinomial : ℝ) * monomialEval s a * monomialEval s x := by
  classical
  have : (inner a x : ℝ) = ∑ i, a i * x i := by
    simp [PiLp.inner_apply, mul_comm]
  rw [this, Finset.sum_pow, Finset.sym_univ]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Multiset.prod_map_mul, mul_assoc]
  rfl

/-- The identity determines all moments of degree `2k`. -/
theorem IsPowerRepresentation.moments_eq {n N k : ℕ} {a b : Fin N → EuclideanSpace ℝ (Fin n)}
    (ha : IsPowerRepresentation k a) (hb : IsPowerRepresentation k b)
    (s : Sym (Fin n) (2 * k)) :
    ∑ j, monomialEval s (a j) = ∑ j, monomialEval s (b j) := by
  have key := coeff_eq_zero_of_forall
    (fun s : Sym (Fin n) (2 * k) => ((s : Multiset (Fin n)).multinomial : ℝ) *
      (∑ j, monomialEval s (a j) - ∑ j, monomialEval s (b j))) (by
    intro x
    let y : EuclideanSpace ℝ (Fin n) := x
    have expand (u : Fin N → EuclideanSpace ℝ (Fin n)) :
        ∑ j, (inner (u j) y : ℝ) ^ (2 * k) =
          ∑ s : Sym (Fin n) (2 * k), ((s : Multiset (Fin n)).multinomial : ℝ) *
            (∑ j, monomialEval s (u j)) * monomialEval s x := by
      simp_rw [inner_pow_eq_sum, Finset.mul_sum, Finset.sum_mul]
      exact Finset.sum_comm
    have h := (ha y).trans (hb y).symm
    rw [expand a, expand b, ← sub_eq_zero, ← Finset.sum_sub_distrib] at h
    rw [← h]
    exact Finset.sum_congr rfl fun s _ => by ring)
  have h := congrFun key s
  have hm : ((s : Multiset (Fin n)).multinomial : ℝ) ≠ 0 := by
    exact_mod_cast (Nat.multinomial_pos _ _).ne'
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hm)

theorem IsPowerRepresentation.map {n N k : ℕ} {a : Fin N → EuclideanSpace ℝ (Fin n)}
    (ha : IsPowerRepresentation k a)
    (R : EuclideanSpace ℝ (Fin n) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin n)) :
    IsPowerRepresentation k (fun j => R (a j)) := by
  intro x
  have h := ha (R.symm x)
  rw [R.symm.norm_map] at h
  rw [← h]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← R.inner_map_map (a j) (R.symm x), R.apply_symm_apply]

/-- The square-sum of a degree-`k` form over a representation depends only on the form. -/
theorem IsPowerRepresentation.sum_sq_form_eq {n N k : ℕ} {a b : Fin N → EuclideanSpace ℝ (Fin n)}
    (ha : IsPowerRepresentation k a) (hb : IsPowerRepresentation k b)
    (c : Sym (Fin n) k → ℝ) :
    ∑ j, (∑ s, c s * monomialEval s (a j)) ^ 2 =
      ∑ j, (∑ s, c s * monomialEval s (b j)) ^ 2 := by
  have expand (u : Fin N → EuclideanSpace ℝ (Fin n)) :
      ∑ j, (∑ s, c s * monomialEval s (u j)) ^ 2 =
        ∑ s : Sym (Fin n) k, ∑ t : Sym (Fin n) k, c s * c t *
          ∑ j, monomialEval (Sym.cast (two_mul k).symm (s.append t)) (u j) := by
    simp_rw [sq, Finset.sum_mul_sum, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun j _ => ?_
    have : monomialEval (Sym.cast (two_mul k).symm (s.append t)) (u j) =
        monomialEval s (u j) * monomialEval t (u j) := monomialEval_append s t (u j)
    rw [this]; ring
  rw [expand a, expand b]
  simp_rw [ha.moments_eq hb]

/-- No nonzero degree-`k` form vanishes at all vectors of a representation: its square-sum
stays zero after every rotation, so it vanishes on a sphere, hence everywhere. -/
theorem IsPowerRepresentation.form_eq_zero {n N k : ℕ} {a : Fin N → EuclideanSpace ℝ (Fin n)}
    (ha : IsPowerRepresentation k a) (c : Sym (Fin n) k → ℝ)
    (hc : ∀ j, ∑ s, c s * monomialEval s (a j) = 0) : c = 0 := by
  apply coeff_eq_zero_of_forall
  have hR (R : EuclideanSpace ℝ (Fin n) ≃ₗᵢ[ℝ] EuclideanSpace ℝ (Fin n)) (j : Fin N) :
      ∑ s, c s * monomialEval s (R (a j)) = 0 := by
    have h := (ha.map R).sum_sq_form_eq ha c
    simp only [hc, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      Finset.sum_const_zero] at h
    exact pow_eq_zero_iff two_ne_zero |>.mp
      ((Finset.sum_eq_zero_iff_of_nonneg fun _ _ => sq_nonneg _).mp h j (Finset.mem_univ j))
  intro y
  let y' : EuclideanSpace ℝ (Fin n) := y
  change ∑ s, c s * monomialEval s y' = 0
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · -- Degree zero: the form is constant, and the identity forces `N = 1`.
    have hN : (N : ℝ) = 1 := by simpa using ha 0
    have hN' : 0 < N := Nat.pos_of_ne_zero fun h0 => by simp [h0] at hN
    rw [← hc ⟨0, hN'⟩]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [Sym.eq_nil_of_card_zero s]; rfl
  by_cases hy0 : y' = 0
  · refine Finset.sum_eq_zero fun s _ => ?_
    have h := monomialEval_smul s 0 y'
    rw [zero_pow hk.ne', zero_mul] at h
    have hz : (fun i => 0 * y' i) = (y' : Fin n → ℝ) := by
      funext i; rw [hy0]; simp
    rw [hz] at h
    rw [h, mul_zero]
  · have hex : ∃ j, a j ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      have h := ha y'
      rw [Finset.sum_eq_zero] at h
      · exact pow_ne_zero _ (norm_ne_zero_iff.mpr hy0) h.symm
      · intro j _
        rw [hcon j, inner_zero_left, zero_pow (by omega)]
    obtain ⟨j, hj⟩ := hex
    set r : ℝ := ‖a j‖ / ‖y'‖
    have hr : r ≠ 0 := div_ne_zero (norm_ne_zero_iff.mpr hj) (norm_ne_zero_iff.mpr hy0)
    have hn : ‖a j‖ = ‖r • y'‖ := by
      rw [norm_smul, Real.norm_of_nonneg (by positivity)]
      exact (div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hy0)).symm
    have h := hR (Submodule.reflection (Submodule.span ℝ {a j - r • y'})ᗮ) j
    rw [Submodule.reflection_sub hn] at h
    have h2 : r ^ k * ∑ s, c s * monomialEval s y' = 0 := by
      rw [← h, Finset.mul_sum]
      refine Finset.sum_congr rfl fun s _ => ?_
      have : monomialEval s (r • y' : EuclideanSpace ℝ (Fin n)) = r ^ k * monomialEval s y' :=
        monomialEval_smul s r y'
      rw [this]; ring
    exact (mul_eq_zero.mp h2).resolve_left (pow_ne_zero _ hr)

/-- Classical lower bound: a representation has at least `dim` (degree-`k` forms in `n`
variables) terms. Edge cases `n = 0` and `k = 0` are included. -/
theorem IsPowerRepresentation.choose_le {n N k : ℕ} {a : Fin N → EuclideanSpace ℝ (Fin n)}
    (ha : IsPowerRepresentation k a) : (n + k - 1).choose k ≤ N := by
  classical
  let L : (Sym (Fin n) k → ℝ) →ₗ[ℝ] (Fin N → ℝ) :=
    { toFun := fun c j => ∑ s, c s * monomialEval s (a j)
      map_add' := fun c d => by
        funext j; simp [add_mul, Finset.sum_add_distrib]
      map_smul' := fun r c => by
        funext j; simp [Finset.mul_sum, mul_assoc] }
  have hL : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    exact fun c hc => ha.form_eq_zero c fun j => congrFun hc j
  have h := LinearMap.finrank_le_finrank_of_injective hL
  simpa [Module.finrank_pi, Sym.card_sym_eq_choose] using h

/-- The classical lower bound for isometric embeddings of `ℓ₂ⁿ` into `ℓ_{2k}^N`. -/
theorem choose_le_of_evenLp_embedding {n N k : ℕ} [NeZero k]
    (f : EuclideanSpace ℝ (Fin n) →ₗᵢ[ℝ] EvenLp k N) : (n + k - 1).choose k ≤ N := by
  obtain ⟨a, ha⟩ := nonempty_evenLp_embedding_iff.mp ⟨f⟩
  exact ha.choose_le

/-- The plane requires at least `k + 1` coordinates. -/
theorem succ_le_of_plane_evenLp_embedding {N k : ℕ} [NeZero k]
    (f : EuclideanSpace ℝ (Fin 2) →ₗᵢ[ℝ] EvenLp k N) : k + 1 ≤ N := by
  have h := choose_le_of_evenLp_embedding f
  rwa [show 2 + k - 1 = k + 1 by omega, Nat.choose_succ_self_right] at h

#print axioms IsPowerRepresentation.choose_le
#print axioms choose_le_of_evenLp_embedding
#print axioms succ_le_of_plane_evenLp_embedding

end Hilbertian
