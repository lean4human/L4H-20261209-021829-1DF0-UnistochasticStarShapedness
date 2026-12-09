import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.UnitaryGroup

/-- The order-`d` flat bistochastic matrix from Section I. -/
noncomputable def UnistochasticStarShape.flat (d : ℕ) : Matrix (Fin d) (Fin d) ℝ :=
  Matrix.of fun _ _ => 1 / (d : ℝ)

/-- Equation (39), with `λ = 0` at `B` and `λ = 1` at the flat matrix. -/
noncomputable def UnistochasticStarShape.segment {d : ℕ}
    (B : Matrix (Fin d) (Fin d) ℝ) (t : ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  (1 - t) • B + t • flat d

/-- Definition 4. Squared moduli of a square unitary matrix are bistochastic. -/
def UnistochasticStarShape.IsUnistochastic {d : ℕ}
    (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∃ U : Matrix (Fin d) (Fin d) ℂ, U ∈ Matrix.unitaryGroup (Fin d) ℂ ∧
    ∀ i j, B i j = ‖U i j‖ ^ 2

/-- ArXiv:2101.11288v1, Section V. Star-shapedness of the full unistochastic set. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 < d → ∀ B : Matrix (Fin d) (Fin d) ℝ,
    UnistochasticStarShape.IsUnistochastic B →
    ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      UnistochasticStarShape.IsUnistochastic (UnistochasticStarShape.segment B t)
