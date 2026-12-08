import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open scoped BigOperators

/-- The doubly positive sequences in §2 of the paper. -/
def kkQGammaAdmissible (g : ℕ → ℝ) : Prop :=
  (∃ n, g n ≠ 0) ∧ (∀ n, 0 ≤ g n) ∧
    (∀ n : ℕ, 1 ≤ n → g (n - 1) * g (n + 1) ≤ g n ^ 2) ∧
    (∀ a b c, a < b → b < c → g a ≠ 0 → g c ≠ 0 → g b ≠ 0)

/-- The reciprocal of equation (6), including its extension by zero at the poles. -/
noncomputable def kkReciprocalQGamma (q t : ℝ) : ℝ :=
  (∏' j : ℕ, (1 - q ^ (t + j))) /
    ((∏' j : ℕ, (1 - q ^ ((j : ℝ) + 1))) * (1 - q) ^ (1 - t))

/-- The degree-m Cauchy coefficient of the generalized Turánian of equation (16). -/
noncomputable def kkQGammaTuranCoeff (q : ℝ) (g : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1), g k * g (m - k) *
    (kkReciprocalQGamma q ((k : ℝ) + μ + α) *
      kkReciprocalQGamma q (((m - k : ℕ) : ℝ) + μ + β) -
      kkReciprocalQGamma q ((k : ℝ) + μ) *
        kkReciprocalQGamma q (((m - k : ℕ) : ℝ) + μ + α + β))

/-- The coefficient-positivity clause of Conjecture 1 for real shifts. -/
def wishpool_target_prop : Prop :=
  ∀ q : ℝ, 0 < q → q < 1 → ∀ g : ℕ → ℝ, kkQGammaAdmissible g →
    ∀ μ α β : ℝ, 0 < α → 0 < β → max (-β) (-1) ≤ μ →
      ∀ m : ℕ, 0 < kkQGammaTuranCoeff q g μ α β m
