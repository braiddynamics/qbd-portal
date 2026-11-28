import QBD.Ch05.Defs
import QBDMathlib.Ch04.Defs

open QBDMathlib.Ch04

namespace QBDMathlib.Ch05

noncomputable section

/-- §5.2.1. The constitutive intensive fluxes and the separate damped deletion closure. -/
def creationFlux (drive friction density : ℝ) : ℝ :=
  (drive + 9 * density ^ 2) * additionTension friction (6 * density)

def baselineDeletionFlux (catalysis density : ℝ) : ℝ :=
  (1 / 2) * density * (1 + 6 * catalysis * density)

def dampedDeletionFlux (friction catalysis density : ℝ) : ℝ :=
  baselineDeletionFlux catalysis density * additionTension friction (6 * density)

def netFlux (drive friction catalysis density : ℝ) : ℝ :=
  creationFlux drive friction density - baselineDeletionFlux catalysis density

/-- §5.3.1. Observations from the specified 100-vertex protocol with first-pause
stopping and a 1500-tick ceiling. -/
structure ViabilityStatistics where
  ignitionMean : ℝ
  survivalFraction : ℝ
  ignitionSkewness : ℝ
  activeMean : ℝ
  activeMedian : ℝ
  activeFano : ℝ

/-- Empirical criteria. The tolerance for the approximate Fano factor is supplied
by the analysis protocol. -/
def RegionOfPhysicalViability (observe : ℝ × ℝ → ViabilityStatistics)
    (fanoTolerance : ℝ) : Set (ℝ × ℝ) :=
  {p | let s := observe p
       |s.ignitionMean - 0.0290| ≤ 0.0052 ∧
       |s.survivalFraction - 0.270| ≤ 0.044 ∧ s.ignitionSkewness = 1.867 ∧
       |s.activeMean - 0.0919| ≤ 0.0119 ∧ s.activeMedian = 0.0800 ∧
       |s.activeFano - 4.14| ≤ fanoTolerance}

/-- §5.3.4. The reported active corridor within the empirical viability region. -/
def ViabilityChannel (observe : ℝ × ℝ → ViabilityStatistics) (fanoTolerance : ℝ) :
    Set (ℝ × ℝ) :=
  {p ∈ RegionOfPhysicalViability observe fanoTolerance | p.1 ∈ Set.Icc 0.35 0.50}

/-- §5.4.1. Equality of creation and baseline deletion at a fixed density. -/
def TranscendentalBalance (drive friction catalysis density : ℝ) : Prop :=
  creationFlux drive friction density = baselineDeletionFlux catalysis density

end

end QBDMathlib.Ch05
