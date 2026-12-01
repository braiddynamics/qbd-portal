module

public import QBDMathlib.Ch10.Defs
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Probability.Distributions.Binomial

@[expose] public section

namespace QBDMathlib.Ch10

noncomputable section

open Matrix
open scoped BigOperators

abbrev Operator (N : Type*) := Matrix N N ℂ

variable {N S : Type*} [Fintype N] [DecidableEq N] [Fintype S]

structure Recovery (N S : Type*) [Fintype N] [DecidableEq N] [Fintype S] where
  projector : S → Operator N
  inverse : S → Operator N
  hermitian : ∀ s, (projector s).conjTranspose = projector s
  idempotent : ∀ s, projector s * projector s = projector s
  orthogonal : ∀ s t, s ≠ t → projector s * projector t = 0
  complete : ∑ s, projector s = 1
  inverse_unitary : ∀ s, (inverse s).conjTranspose * inverse s = 1

def Recovery.kraus (R : Recovery N S) (s : S) : Operator N :=
  R.inverse s * R.projector s

def Recovery.channel (R : Recovery N S) (ρ : Operator N) : Operator N :=
  ∑ s, R.kraus s * ρ * (R.kraus s).conjTranspose

theorem recovery_trace_preservation (R : Recovery N S) :
    ∑ s, (R.kraus s).conjTranspose * R.kraus s = 1 := by
  calc
    _ = ∑ s, R.projector s := by
      apply Finset.sum_congr rfl
      intro s _
      rw [Recovery.kraus, Matrix.conjTranspose_mul, R.hermitian,
        ← Matrix.mul_assoc, Matrix.mul_assoc (R.projector s), R.inverse_unitary,
        Matrix.mul_one, R.idempotent]
    _ = 1 := R.complete

theorem recovery_exact (R : Recovery N S) (code E ρ : Operator N) (s : S)
    (hcode : code.conjTranspose = code) (hρ : code * ρ * code = ρ)
    (isolated : ∀ t, t ≠ s → R.projector t * E * code = 0)
    (selected : R.projector s * E * code = E * code)
    (undo : R.inverse s * E * code = code) :
    R.channel (E * ρ * E.conjTranspose) = ρ := by
  have hterm (t : S) : R.kraus t * (E * ρ * E.conjTranspose) * (R.kraus t).conjTranspose =
      (R.kraus t * E * code) * ρ * (R.kraus t * E * code).conjTranspose := by
    conv_lhs => rw [← hρ]
    simp only [Matrix.conjTranspose_mul, hcode, Matrix.mul_assoc]
  have hcorrect : R.kraus s * E * code = code := by
    simpa only [Recovery.kraus, Matrix.mul_assoc] using
      calc
        R.inverse s * (R.projector s * E * code) = R.inverse s * (E * code) :=
          congrArg (fun a => R.inverse s * a) selected
        _ = code := by simpa only [Matrix.mul_assoc] using undo
  classical
  rw [Recovery.channel, Finset.sum_eq_single s]
  · rw [hterm, hcorrect, hcode, hρ]
  · intro t _ hts
    rw [hterm]
    have hz : R.kraus t * E * code = 0 := by
      simpa only [Recovery.kraus, Matrix.mul_assoc, Matrix.mul_zero] using
        congrArg (fun a => R.inverse t * a) (isolated t hts)
    simp [hz]
  · simp

/-- The mass of the zero- and one-error histories of independent edge noise. -/
def successfulMass (n : ℕ) (p : ℝ) : ℝ :=
  (1 - p)^n + (n : ℝ) * p * (1 - p)^(n - 1)

theorem independent_error_bound (n : ℕ) (p : ℝ) (hp : 0 ≤ p) (hp₁ : p ≤ 1) :
    1 - (n.choose 2 : ℝ) * p^2 ≤ successfulMass n p := by
  cases n with
  | zero => simp [successfulMass]
  | succ n =>
    induction n with
    | zero => norm_num [successfulMass]
    | succ n ih =>
      have hpow : (1 - p)^n ≤ 1 := pow_le_one₀ (sub_nonneg.mpr hp₁) (by linarith)
      have hfactor : 0 ≤ ((n + 1 : ℕ) : ℝ) * p^2 := by positivity
      have hstep : ((n + 1 : ℕ) : ℝ) * p^2 * (1 - p)^n ≤
          ((n + 1 : ℕ) : ℝ) * p^2 := by
        simpa only [mul_one] using mul_le_mul_of_nonneg_left hpow hfactor
      have hmass : successfulMass (n + 2) p = successfulMass (n + 1) p -
          ((n + 1 : ℕ) : ℝ) * p^2 * (1 - p)^n := by
        simp only [successfulMass, Nat.add_sub_cancel, show n + 2 - 1 = n + 1 by omega,
          pow_succ' (1 - p) n, pow_succ' (1 - p) (n + 1), Nat.cast_add, Nat.cast_one,
          Nat.cast_ofNat]
        ring
      have hchoose : (((n + 2).choose 2 : ℕ) : ℝ) =
          ((n + 1).choose 2 : ℝ) + ((n + 1 : ℕ) : ℝ) := by
        rw [show (n + 2).choose 2 = (n + 1).choose 1 + (n + 1).choose 2 from
          Nat.choose_succ_succ (n + 1) 1, Nat.cast_add, Nat.choose_one_right, add_comm]
      change 1 - ((n + 2).choose 2 : ℝ) * p^2 ≤ successfulMass (n + 2) p
      rw [hmass, hchoose]
      linarith only [ih, hstep]

/-- Fidelity of a pure input against a mixture, with conditional overlaps for
each history. Corrected histories have overlap one. -/
theorem pure_state_fidelity_bound {History : Type*} [Fintype History]
    (corrected : Finset History) (prob overlap : History → ℝ)
    (nonnegProb : ∀ h, 0 ≤ prob h) (nonnegOverlap : ∀ h, 0 ≤ overlap h)
    (exactRecovery : ∀ h ∈ corrected, overlap h = 1)
    (n : ℕ) (p : ℝ) (hp : 0 ≤ p) (hp₁ : p ≤ 1)
    (mass : ∑ h ∈ corrected, prob h = successfulMass n p) :
    1 - (n.choose 2 : ℝ) * p^2 ≤ ∑ h, prob h * overlap h := by
  classical
  calc
    _ ≤ successfulMass n p := independent_error_bound n p hp hp₁
    _ = ∑ h ∈ corrected, prob h * overlap h := by
      rw [← mass]
      exact Finset.sum_congr rfl fun h hh => by rw [exactRecovery h hh, mul_one]
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun h _ _ =>
      mul_nonneg (nonnegProb h) (nonnegOverlap h)

theorem recovery_preserves_trace (R : Recovery N S) (ρ : Operator N) :
    (R.channel ρ).trace = ρ.trace := by
  calc
    _ = ∑ s, Matrix.trace ((R.kraus s).conjTranspose * R.kraus s * ρ) := by
      rw [Recovery.channel, Matrix.trace_sum]
      apply Finset.sum_congr rfl
      intro s _
      rw [Matrix.trace_mul_comm, Matrix.mul_assoc]
    _ = Matrix.trace ((∑ s, (R.kraus s).conjTranspose * R.kraus s) * ρ) := by
      rw [Finset.sum_mul, Matrix.trace_sum]
    _ = _ := by rw [recovery_trace_preservation, Matrix.one_mul]

open scoped ComplexOrder unitInterval
open MeasureTheory

theorem recovery_positive (R : Recovery N S) {ρ : Operator N} (hρ : ρ.PosSemidef) :
    (R.channel ρ).PosSemidef :=
  Matrix.posSemidef_sum _ fun s _ => hρ.mul_mul_conjTranspose_same (R.kraus s)

def pureDensity (ψ : N → ℂ) : Operator N := Matrix.vecMulVec ψ (star ψ)

def pureOverlap (ψ : N → ℂ) (ρ : Operator N) : ℝ :=
  (star ψ ⬝ᵥ ρ *ᵥ ψ).re

omit [DecidableEq N] in
theorem pure_overlap_nonnegative (ψ : N → ℂ) {ρ : Operator N} (hρ : ρ.PosSemidef) :
    0 ≤ pureOverlap ψ ρ :=
  (Complex.nonneg_iff.mp (hρ.dotProduct_mulVec_nonneg ψ)).1

omit [DecidableEq N] in
theorem normalized_pure_overlap (ψ : N → ℂ) (hψ : star ψ ⬝ᵥ ψ = 1) :
    pureOverlap ψ (pureDensity ψ) = 1 := by
  simp [pureOverlap, pureDensity, Matrix.vecMulVec_mulVec, hψ]

/-- Aggregate the recovered output over the independent error-count distribution. -/
def iidRecoveredState (n : ℕ) (p : I) (output : ℕ → Operator N) : Operator N :=
  ∑ k ∈ Finset.range (n + 1),
    ((ProbabilityTheory.binomial n p).real {k} : ℂ) • output k

omit [DecidableEq N] in
theorem iid_pure_state_fidelity_bound (n : ℕ) (p : I) (ψ : N → ℂ)
    (hψ : star ψ ⬝ᵥ ψ = 1) (output : ℕ → Operator N)
    (positive : ∀ k, (output k).PosSemidef)
    (corrected : ∀ k ≤ 1, output k = pureDensity ψ) :
    1 - (n.choose 2 : ℝ) * (p : ℝ)^2 ≤ pureOverlap ψ (iidRecoveredState n p output) := by
  have overlap_eq (k : ℕ) (hk : k ≤ 1) : pureOverlap ψ (output k) = 1 := by
    rw [corrected k hk, normalized_pure_overlap ψ hψ]
  have split :
      pureOverlap ψ (iidRecoveredState n p output) =
        ∑ k ∈ Finset.range (n + 1),
          (ProbabilityTheory.binomial n p).real {k} * pureOverlap ψ (output k) := by
    simp [pureOverlap, iidRecoveredState, Matrix.sum_mulVec, dotProduct_sum,
      Matrix.smul_mulVec, dotProduct_smul, Complex.mul_re]
  rw [split]
  refine (independent_error_bound n p p.property.1 p.property.2).trans ?_
  cases n with
  | zero => simp [successfulMass, overlap_eq 0 (by decide)]
  | succ n =>
    calc
      _ = ∑ k ∈ ({0, 1} : Finset ℕ),
          (ProbabilityTheory.binomial (n + 1) p).real {k} * pureOverlap ψ (output k) := by
        simp [successfulMass, ProbabilityTheory.binomial_real_singleton,
          overlap_eq 0 (by decide), overlap_eq 1 (by decide)]
      _ ≤ _ := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro k hk
          simp at hk
          rcases hk with rfl | rfl <;> simp
        · intro k _ _
          exact mul_nonneg (by rw [ProbabilityTheory.binomial_real_singleton]; exact ProbabilityTheory.binomial_nonneg)
            (pure_overlap_nonnegative ψ (positive k))

end

end QBDMathlib.Ch10
