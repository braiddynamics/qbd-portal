module

public import QBD.Ch05.Defs
public import QBDMathlib.Ch04.Defs

@[expose] public section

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

/-- §5.4.1. Equality of creation and baseline deletion at a fixed density. -/
def TranscendentalBalance (drive friction catalysis density : ℝ) : Prop :=
  creationFlux drive friction density = baselineDeletionFlux catalysis density

end

end QBDMathlib.Ch05
