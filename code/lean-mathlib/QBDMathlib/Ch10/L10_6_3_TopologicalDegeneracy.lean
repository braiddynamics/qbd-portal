module

public import QBD.Ch10.Defs
public import QBDMathlib.Ch10.L10_6_2_TemperatureControl

@[expose] public section

namespace QBDMathlib.Ch10

open QBD.Ch10
noncomputable section

def quadraticWritheEnergy (base coupling : ℝ) (w : WritheTriple) (s : ℝ) : ℝ :=
  base + coupling * ((w.1 : ℝ)^2 + (w.2.1 : ℝ)^2 + (w.2.2 : ℝ)^2 - s)

def gibbsPair (β E F : ℝ) : ℝ := Real.exp (-β * E) / (Real.exp (-β * E) + Real.exp (-β * F))

theorem logical_writhe_degenerate (base coupling : ℝ) :
    quadraticWritheEnergy base coupling wZero 0 = quadraticWritheEnergy base coupling wOne 2 := by
  norm_num [quadraticWritheEnergy, wZero, wOne]

theorem gibbs_equal_weights (β E F : ℝ) (h : E = F) :
    gibbsPair β E F = 1 / 2 ∧ gibbsPair β F E = 1 / 2 := by
  subst F
  have hp := (Real.exp_pos (-β * E)).ne'
  unfold gibbsPair
  constructor <;> field_simp [← two_mul, hp] <;> norm_num

theorem logical_writhe_gibbs (base coupling β : ℝ) :
    gibbsPair β (quadraticWritheEnergy base coupling wZero 0)
      (quadraticWritheEnergy base coupling wOne 2) = 1 / 2 ∧
    gibbsPair β (quadraticWritheEnergy base coupling wOne 2)
      (quadraticWritheEnergy base coupling wZero 0) = 1 / 2 :=
  gibbs_equal_weights β _ _ (logical_writhe_degenerate base coupling)

end
end QBDMathlib.Ch10
