module

public import QBDMathlib.Ch15.L15_4_2_QuantumTeleportation
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex

@[expose] public section

namespace QBDMathlib.Ch15

open QBDMathlib.Core.QuantumGates
open Matrix
open scoped BigOperators

def historyTerm {α : Type*} [Fintype α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ) (j k : Fin m) : ℂ :=
  (M * U * P j * ρ * P k * star U).trace

theorem history_conj {α : Type*} [Fintype α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ)
    (hM : star M = M) (hρ : star ρ = ρ) (hP : ∀ j, star (P j) = P j) (j k : Fin m) :
    historyTerm M U ρ P k j = star (historyTerm M U ρ P j k) := by
  unfold historyTerm
  rw [← Matrix.trace_conjTranspose, ← Matrix.star_eq_conjTranspose]
  simp only [star_mul, hM, hρ, hP, star_star]
  calc
    _ = (M * (U * P k * ρ * P j * star U)).trace := by simp only [Matrix.mul_assoc]
    _ = ((U * P k * ρ * P j * star U) * M).trace := Matrix.trace_mul_comm _ _
    _ = _ := by simp only [Matrix.mul_assoc]

theorem history_sum {α : Type*} [Fintype α] [DecidableEq α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ) (hc : ∑ j, P j = 1) :
    (M * U * ρ * star U).trace = ∑ j, ∑ k, historyTerm M U ρ P j k := by
  calc
    _ = (M * U * (∑ j, P j) * ρ * (∑ k, P k) * star U).trace := by rw [hc, mul_one, mul_one]
    _ = _ := by
      simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.trace_sum, historyTerm]
      exact Finset.sum_comm

theorem interference_off_diagonal {α : Type*} [Fintype α] [DecidableEq α] {m : ℕ}
    (M U ρ : Matrix α α ℂ) (P : Fin m → Matrix α α ℂ)
    (hM : star M = M) (hρ : star ρ = ρ) (hP : ∀ j, star (P j) = P j) (hc : ∑ j, P j = 1) :
    (M * U * ρ * star U).trace - ∑ j, historyTerm M U ρ P j j =
      ∑ j, ∑ k, if j < k then (2 : ℂ) * ((historyTerm M U ρ P j k).re : ℂ) else 0 := by
  let q := historyTerm M U ρ P
  have split (j k : Fin m) :
      q j k = (if k = j then q j k else 0) +
        (if j < k then q j k else 0) + (if k < j then q j k else 0) := by
    rcases lt_trichotomy j k with h | rfl | h
    · simp [h, h.ne.symm, h.not_gt]
    · simp
    · simp [h, h.ne, h.not_gt]
  have hsum : ∑ j, ∑ k, q j k = (∑ j, q j j) +
      (∑ j, ∑ k, if j < k then q j k else 0) +
      (∑ j, ∑ k, if k < j then q j k else 0) := by
    calc
      _ = ∑ j, ∑ k, ((if k = j then q j k else 0) +
          (if j < k then q j k else 0) + (if k < j then q j k else 0)) :=
        Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => split j k
      _ = _ := by simp [Finset.sum_add_distrib]
  have swap : (∑ j, ∑ k, if k < j then q j k else 0) =
      ∑ j, ∑ k, if j < k then star (q j k) else 0 := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro k _
    rw [show q k j = star (q j k) from history_conj M U ρ P hM hρ hP j k]
  rw [history_sum _ _ _ _ hc]
  change (∑ j, ∑ k, q j k) - ∑ j, q j j = _
  rw [hsum, swap, add_assoc, add_sub_cancel_left, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  by_cases h : j < k
  · simp [h, q, Complex.add_conj]
  · simp [h]

noncomputable def phaseFactor (φ : ℝ) : ℂ := Complex.exp ((φ : ℂ) * Complex.I)

theorem phase_star (φ : ℝ) : star (phaseFactor φ) = phaseFactor (-φ) := by
  change (starRingEnd ℂ) (Complex.exp ((φ : ℂ) * Complex.I)) = _
  rw [← Complex.exp_conj, map_mul]
  simp [phaseFactor]

theorem phase_unit (φ : ℝ) : phaseFactor φ * star (phaseFactor φ) = 1 := by
  rw [phase_star, phaseFactor, phaseFactor, ← Complex.exp_add]
  have h : (↑φ : ℂ) * Complex.I + ↑(-φ) * Complex.I = 0 := by push_cast; ring
  rw [h, Complex.exp_zero]

theorem phase_real (φ : ℝ) : (phaseFactor φ).re = Real.cos φ := by
  simp [phaseFactor, Complex.exp_mul_I, ← Complex.ofReal_cos]

theorem phase_sum (φ : ℝ) : phaseFactor φ + star (phaseFactor φ) = (2 * Real.cos φ : ℝ) := by
  rw [← phase_real φ]
  exact Complex.add_conj _

noncomputable def psiPhi (φ : ℝ) (i : PairIndex) : ℂ :=
  if i = (0, 0) then bellScale else if i = (1, 1) then bellScale * phaseFactor φ else 0

noncomputable def dephasePaths (ρ : TwoQubit) : TwoQubit :=
  fun i j => if i.1 = j.1 then ρ i j else 0

noncomputable def plusPair (i : PairIndex) : ℂ := ketPlus i.1 * ketPlus i.2

theorem plus_pair_entry (i : PairIndex) : plusPair i = 1 / 2 := by
  rcases i with ⟨i, j⟩
  fin_cases i <;> fin_cases j <;> simp [plusPair, ketPlus_eq_bellScale, bellScale_mul_self]

theorem two_path_marginals (φ : ℝ) :
    partialTraceB (outer (psiPhi φ)) = (1 / 2 : ℂ) • 1 ∧
    partialTraceB (dephasePaths (outer (psiPhi φ))) = (1 / 2 : ℂ) • 1 := by
  have hz : (starRingEnd ℂ) (phaseFactor φ) * phaseFactor φ = 1 := by
    rw [starRingEnd_apply, mul_comm, phase_unit]
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [partialTraceB, dephasePaths, outer, psiPhi, Fin.sum_univ_two, Matrix.one_apply,
      bellScale_star, bellScale_conj, bellScale_mul_self, star_mul, ← mul_assoc,
      mul_comm (phaseFactor φ) bellScale, hz] <;>
    first | (calc _ = (bellScale * bellScale) * ((starRingEnd ℂ) (phaseFactor φ) * phaseFactor φ) := by ring
          _ = _ := by rw [bellScale_mul_self, hz, mul_one])

theorem two_path_probabilities (φ : ℝ) :
    expectation plusPair (outer (psiPhi φ)) = (1 + Real.cos φ : ℝ) / 4 ∧
    expectation plusPair (dephasePaths (outer (psiPhi φ))) = 1 / 4 := by
  have hu := phase_unit φ
  have hs := phase_sum φ
  simp only [Complex.ofReal_mul, Complex.ofReal_ofNat, Complex.ofReal_cos] at hs
  have hb := bellScale_mul_self
  constructor <;>
    simp only [expectation, dotProduct, Matrix.mulVec, Pi.star_apply, plus_pair_entry, star_div₀,
      star_one, star_ofNat, Fintype.sum_prod_type, Fin.sum_univ_two] <;>
    norm_num [dephasePaths, outer, psiPhi, star_mul, bellScale_star, bellScale_conj,
      Complex.ofReal_add] <;> simp only [starRingEnd_apply] <;>
    first
    | linear_combination (1 / 4 : ℂ) * hu * bellScale ^ 2 +
        (1 / 4 : ℂ) * hs * bellScale ^ 2 +
        (1 / 4 : ℂ) * hb * (2 + Complex.cos (φ : ℂ) * 2)
    | linear_combination (1 / 4 : ℂ) * hu * bellScale ^ 2 + (1 / 2 : ℂ) * hb

theorem two_path_interference (φ : ℝ) :
    expectation plusPair (outer (psiPhi φ)) -
      expectation plusPair (dephasePaths (outer (psiPhi φ))) = (Real.cos φ : ℂ) / 4 := by
  rw [(two_path_probabilities φ).1, (two_path_probabilities φ).2]
  push_cast
  ring

theorem trace_rank_one_effect {ι : Type*} [Fintype ι]
    (ρ : Matrix ι ι ℂ) (v : ι → ℂ) : (ρ * outer v).trace = expectation v ρ := by
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, outer, expectation,
    dotProduct, Matrix.mulVec, Pi.star_apply]
  simp_rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem two_path_effect_probabilities (φ : ℝ) :
    (outer (psiPhi φ) * outer plusPair).trace = (1 + Real.cos φ : ℝ) / 4 ∧
    (dephasePaths (outer (psiPhi φ)) * outer plusPair).trace = 1 / 4 := by
  simp only [trace_rank_one_effect]
  exact two_path_probabilities φ

theorem two_path_endpoints :
    expectation plusPair (outer (psiPhi 0)) = 1 / 2 ∧
    expectation plusPair (outer (psiPhi (Real.pi / 2))) = 1 / 4 := by
  norm_num [(two_path_probabilities 0).1, (two_path_probabilities (Real.pi / 2)).1]

end QBDMathlib.Ch15
