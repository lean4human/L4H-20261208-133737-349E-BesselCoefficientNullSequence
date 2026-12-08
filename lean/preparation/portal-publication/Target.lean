import Mathlib.Analysis.SpecialFunctions.Bessel
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

open Filter MeasureTheory Set
open scoped Topology

/-- The real Bessel function of the first kind at integer order. -/
noncomputable def acostaBabbBesselJ (order : ℕ) (x : ℝ) : ℝ :=
  (Complex.besselJ (order : ℂ) (x : ℂ)).re

/-- Index 0 is the first positive zero of J₀. Subsequent indices enumerate the
positive zeros in increasing order. -/
noncomputable def acostaBabbZero : ℕ → ℝ
  | 0 => sInf {x : ℝ | 0 < x ∧ acostaBabbBesselJ 0 x = 0}
  | n + 1 => sInf {x : ℝ | acostaBabbZero n < x ∧ 0 < x ∧ acostaBabbBesselJ 0 x = 0}

/-- The measure x dx on [0,1]. -/
noncomputable def acostaBabbWeight : Measure ℝ :=
  (volume.restrict (Icc (0 : ℝ) 1)).withDensity ENNReal.ofReal

/-- The coefficient f_(n+1) with the paper's normalization on p. 3. -/
noncomputable def acostaBabbCoefficient (f : ℝ → ℝ) (n : ℕ) : ℝ :=
  let j := acostaBabbZero n
  2 / (acostaBabbBesselJ 1 j) ^ 2 *
    (∫ x in (0 : ℝ)..1, f x * acostaBabbBesselJ 0 (j * x) * x)

/-- Acosta Babb, arXiv:2410.17681v1, §6, Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n) → Tendsto a atTop (𝓝 0) →
    ∃ f : ℝ → ℝ, Integrable f acostaBabbWeight ∧
      (∀ n, a n ≤ acostaBabbCoefficient f n / Real.sqrt (acostaBabbZero n)) ∧
      Tendsto (fun n => acostaBabbCoefficient f n / Real.sqrt (acostaBabbZero n)) atTop (𝓝 0)
