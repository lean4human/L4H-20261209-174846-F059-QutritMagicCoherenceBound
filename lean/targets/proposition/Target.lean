import Mathlib

open scoped BigOperators

/-- The pure-state density matrix in the computational basis. -/
noncomputable def QutritMagicCoherenceBound.density (x : Fin 3 → ℂ) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  Matrix.vecMulVec x (star x)

/-- Entrywise ℓ₁ coherence, summing over ordered off-diagonal pairs. -/
noncomputable def QutritMagicCoherenceBound.coherence
    (ρ : Matrix (Fin 3) (Fin 3) ℂ) : ℝ :=
  ∑ i, ∑ j, if i = j then 0 else ‖ρ i j‖

/-- The nine Wigner entries of Eq. (12), indexed from zero in Lean. -/
noncomputable def QutritMagicCoherenceBound.wigner (ρ : Matrix (Fin 3) (Fin 3) ℂ) : Fin 3 → Fin 3 → ℝ :=
  fun p q =>
    ![![(ρ 0 0).re + 2 * (ρ 1 2).re,
        (ρ 1 1).re + 2 * (ρ 0 2).re,
        (ρ 2 2).re + 2 * (ρ 0 1).re],
      ![(ρ 0 0).re - (ρ 1 2).re - Real.sqrt 3 * (ρ 1 2).im,
        (ρ 1 1).re - (ρ 0 2).re + Real.sqrt 3 * (ρ 0 2).im,
        (ρ 2 2).re - (ρ 0 1).re - Real.sqrt 3 * (ρ 0 1).im],
      ![(ρ 0 0).re - (ρ 1 2).re + Real.sqrt 3 * (ρ 1 2).im,
        (ρ 1 1).re - (ρ 0 2).re - Real.sqrt 3 * (ρ 0 2).im,
        (ρ 2 2).re - (ρ 0 1).re + Real.sqrt 3 * (ρ 0 1).im]] p q / 3

/-- Sum negativity in the normalization of Eq. (13). -/
noncomputable def QutritMagicCoherenceBound.sumNegativity
    (ρ : Matrix (Fin 3) (Fin 3) ℂ) : ℝ :=
  (∑ p, ∑ q, |QutritMagicCoherenceBound.wigner ρ p q|) - 1

/-- Mukhopadhyay–Sazim–Pati's Eq. (18) for normalized pure qutrit states. -/
def wishpool_target_prop : Prop :=
  ∀ x : Fin 3 → ℂ, ∑ i, Complex.normSq (x i) = 1 →
    QutritMagicCoherenceBound.coherence (QutritMagicCoherenceBound.density x) / 2 *
        Real.sqrt (1 -
          QutritMagicCoherenceBound.coherence (QutritMagicCoherenceBound.density x) / 2) ≤
      QutritMagicCoherenceBound.sumNegativity (QutritMagicCoherenceBound.density x)
