module
public import Init
@[expose] public section

namespace QBD.Ch17

theorem exceptional_root_partition : 6 + 72 + 2*3*(10+1+16) = (240 : Nat) := rfl

theorem exceptional_adjoint_dimensions : 78*1 + 1*8 + 27*3 + 27*3 = (248 : Nat) := rfl

theorem exceptional_fundamental_dimensions : 16+10+1 = (27 : Nat) := rfl

theorem exceptional_charge_neutrality : 16*1 + 10*(-2) + 1*4 = (0 : Int) := rfl

def sixHypercharge : List Int := [-2, -2, -2, 3, 3]

theorem sixHypercharge_traceless : sixHypercharge.sum = 0 := rfl

theorem standardModel_kernel_arithmetic (j : Int) :
    ((3*(2*j)) % 6 = 0 ∧ (2*(-3*j)) % 6 = 0) ∧
      ((2*j) % 6 = 0 ∧ (-3*j) % 6 = 0 ↔ j % 6 = 0) := by omega

theorem standardModel_kernel_residues (j : Int) :
    j % 6 = 0 ∨ j % 6 = 1 ∨ j % 6 = 2 ∨ j % 6 = 3 ∨ j % 6 = 4 ∨ j % 6 = 5 := by omega

end QBD.Ch17
