import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
namespace WidthStrictness
open MeasureTheory
variable {E : Type*} [NormedAddCommGroup E] [MeasurableSpace E]
/-- The strict Gaussian-noise step of the mean-width proof. The measure µ of
the base point charges every nonempty open set. The averaged perturbed support
function A has the Jensen lower bound, and its value at zero is strictly
positive after subtracting h 0. -/
theorem strict_mean_gap (μ : Measure E) [Measure.IsOpenPosMeasure μ] (A h : E → ℝ)
    (hA : Integrable A μ) (hh : Integrable h μ) (cA : Continuous A) (ch : Continuous h)
    (jensen : ∀ x, h x ≤ A x) (zero_gap : h 0 < A 0) :
    (∫ x, h x ∂μ) < ∫ x, A x ∂μ := by
  have hgap : 0 < ∫ x, (A x - h x) ∂μ := by
    apply integral_pos_of_integrable_nonneg_nonzero (cA.sub ch) (hA.sub hh)
      (x := 0) (fun x => sub_nonneg.mpr (jensen x))
    exact ne_of_gt (sub_pos.mpr zero_gap)
  rw [integral_sub hA hh] at hgap
  exact sub_pos.mp hgap
/-- A nondegenerate noise distribution gives the required strict gap at zero
when the body contains a centered ball of radius r. -/
theorem noise_strictness (μ ν : Measure E) [Measure.IsOpenPosMeasure μ]
    (h : E → ℝ) (r : ℝ) (hr : 0 < r) (h0 : h 0 = 0)
    (ball : ∀ y, r * ‖y‖ ≤ h y) (hn : Integrable (fun y : E => ‖y‖) ν)
    (nondegenerate : 0 < ∫ y, ‖y‖ ∂ν) (noise_int : Integrable h ν)
    (base_int : Integrable h μ) (base_cont : Continuous h)
    (avg_int : Integrable (fun x => ∫ y, h (x+y) ∂ν) μ)
    (avg_cont : Continuous (fun x => ∫ y, h (x+y) ∂ν))
    (jensen : ∀ x, h x ≤ ∫ y, h (x+y) ∂ν) :
    (∫ x, h x ∂μ) < ∫ x, (∫ y, h (x+y) ∂ν) ∂μ := by
  apply strict_mean_gap μ _ h avg_int base_int avg_cont base_cont jensen
  simp only [h0,zero_add]
  have lower := integral_mono (hn.const_mul r) noise_int ball
  rw [integral_const_mul] at lower
  exact (mul_pos hr nondegenerate).trans_le lower
end WidthStrictness
#print axioms WidthStrictness.noise_strictness
