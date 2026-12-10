import Mathlib.MeasureTheory.Integral.Bochner.SumMeasure
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open MeasureTheory

/-- The unit-circle points at polar angles psi, phi, and -phi. -/
def fanCirclePoints (phi psi : ℝ) : Set ℂ :=
  {Complex.exp ((psi : ℂ) * Complex.I),
    Complex.exp ((phi : ℂ) * Complex.I),
    Complex.exp ((-phi : ℂ) * Complex.I)}

/-- The distance energy of a probability measure on K. -/
noncomputable def fanCircleEnergy
    (r : ℝ) (K : Set ℂ) (mu : ProbabilityMeasure K) : ℝ :=
  ∫ x : K, ∫ y : K, dist (x : ℂ) (y : ℂ) ^ r
    ∂(mu : Measure K) ∂(mu : Measure K)

/-- Riesz capacity with exponent -r in Fan's convention. -/
noncomputable def fanCircleCapacity (r : ℝ) (K : Set ℂ) : ℝ :=
  (sSup (Set.range (fanCircleEnergy r K))) ^ r⁻¹

def wishpool_target_prop : Prop :=
  ∀ (r phi psi : ℝ), 2 ≤ r →
    Real.pi / 2 < phi → phi ≤ 2 * Real.pi / 3 →
    0 ≤ psi → psi ≤ 2 * Real.pi - 3 * phi →
    fanCircleCapacity r (fanCirclePoints phi psi) ≤
      fanCircleCapacity r (fanCirclePoints phi (2 * Real.pi - 3 * phi))
