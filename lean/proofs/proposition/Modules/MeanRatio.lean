import D5.S3.Analytic.Fourier.PositiveDefiniteImaginaryAxis
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

-- Adapted from trureturing, D5/S3/Quantum/Matrix/FuruichiAmlashiHyperbolicRatio.lean
-- (Apache-2.0). The quotient, scale, domain and evaluation point are changed.
noncomputable section
open Complex
namespace MeanRatio

def ratio (p t : ℝ) : ℝ :=
  if t = 0 then 1 else Real.sinh t / (t * Real.rpow (Real.cosh (p*t)) (1/p))

private def extension (p : ℝ) (z : ℂ) : ℂ :=
  dslope Complex.sinh 0 z /
    Complex.exp (((1/p : ℝ) : ℂ) * Complex.log (Complex.cosh (p*z)))

private lemma cosh_re (z : ℂ) :
    (Complex.cosh z).re = Real.cosh z.re * Real.cos z.im := by
  conv_lhs => rw [← Complex.re_add_im z]
  rw [Complex.cosh_add, Complex.cosh_mul_I, Complex.sinh_mul_I]
  simp [← Complex.ofReal_sinh, ← Complex.ofReal_cosh, ← Complex.ofReal_cos,
    ← Complex.ofReal_sin, Complex.mul_re, Complex.mul_im]

private lemma cosh_re_pos {z : ℂ} (hz : ‖z‖ < Real.pi / 2) :
    0 < (Complex.cosh z).re := by
  rw [cosh_re]
  exact mul_pos (Real.cosh_pos _) (Real.cos_pos_of_mem_Ioo
    (abs_lt.mp ((Complex.abs_im_le_norm z).trans_lt hz)))

private lemma exp_log_real (a b : ℝ) (hb : 0 < b) :
    Complex.exp ((a : ℂ) * Complex.log (b : ℂ)) = (b ^ a : ℝ) := by
  rw [← Complex.ofReal_log hb.le, ← Complex.ofReal_mul, ← Complex.ofReal_exp,
    Real.rpow_def_of_pos hb]
  congr 2
  ring


private lemma analytic (p : ℝ) (hp : 0 < p) :
    DifferentiableOn ℂ (extension p) (Metric.ball 0 (Real.pi / 2 / p)) := by
  have hd : DifferentiableOn ℂ (dslope Complex.sinh 0)
      (Metric.ball 0 (Real.pi / 2 / p)) :=
    (Complex.differentiableOn_dslope (Metric.ball_mem_nhds 0 (by positivity))).mpr
      Complex.differentiable_sinh.differentiableOn
  intro z hz
  have hn : ‖z‖ < Real.pi / 2 / p := by simpa [Metric.mem_ball] using hz
  have hzn : ‖(p : ℂ) * z‖ < Real.pi / 2 := by
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hp,mul_comm]
    exact (lt_div_iff₀ hp).mp hn
  apply DifferentiableWithinAt.div (hd z hz)
  · apply DifferentiableAt.differentiableWithinAt
    have hmul : DifferentiableAt ℂ (fun w : ℂ => (p : ℂ) * w) z :=
      (differentiableAt_const _).mul differentiableAt_id
    have hc : DifferentiableAt ℂ (fun w : ℂ => Complex.cosh (p * w)) z :=
      hmul.ccosh
    have hl : DifferentiableAt ℂ (fun w : ℂ => Complex.log (Complex.cosh (p * w))) z :=
      hc.clog (Or.inl (cosh_re_pos hzn))
    exact (hl.const_mul ((1/p : ℝ) : ℂ)).cexp
  · exact Complex.exp_ne_zero _

private lemma onReal (p x : ℝ) : extension p x = (ratio p x : ℂ) := by
  by_cases hx : x = 0
  · subst x
    simp [extension,ratio,dslope_same,Complex.deriv_sinh]
  · have hxc : (x : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hx
    rw [extension, ← Complex.ofReal_mul, ← Complex.ofReal_cosh,
      exp_log_real _ _ (Real.cosh_pos _), dslope_of_ne _ hxc, slope_def_field]
    simp only [Complex.sinh_zero, sub_zero, ← Complex.ofReal_sinh]
    rw [ratio, ite_eq_right hx, div_mul_eq_div_div]
    push_cast
    rfl

theorem result (p : ℝ) (hp : 0 < p) (h : p < 1/2) :
    ¬ D5.S3.Weil.ZetaLinear.FiniteInversePoissonCriterion.PositiveDefinite
      (fun x => (ratio p x : ℂ)) := by
  intro hf
  have hr : Real.pi < Real.pi / 2 / p := (lt_div_iff₀ hp).mpr (by
    nlinarith [Real.pi_pos])
  have H := D5.S3.Analytic.Fourier.PositiveDefiniteImaginaryAxis.le_re_of_positiveDefinite
    hf (fun _ => Complex.ofReal_im _) (analytic p hp) (fun x _ => onReal p x)
    Real.pi_pos.le hr
  have hz : (Real.pi : ℂ) * Complex.I ≠ 0 := mul_ne_zero
    (Complex.ofReal_ne_zero.mpr Real.pi_pos.ne') Complex.I_ne_zero
  rw [extension,dslope_of_ne _ hz,slope_def_field,Complex.sinh_mul_I,
    ← Complex.ofReal_sin,Real.sin_pi] at H
  norm_num [ratio] at H

end MeanRatio
end
