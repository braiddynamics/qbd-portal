module

public import QBD.Ch07.Defs

@[expose] public section

namespace QBD.Ch07

/-- Isolated accounting counts each shared cycle twice, while registration counts it once. -/
theorem registered_sharing_balance (s : RegisteredSupport Cycle) :
    informationalInertia s.combined + s.savings =
      (s.isolated 0).length + (s.isolated 1).length + (s.isolated 2).length := by
  simp [informationalInertia, RegisteredSupport.combined, RegisteredSupport.isolated,
    RegisteredSupport.savings]
  omega

theorem integer_geometric_efficiency (s : RegisteredSupport Cycle) :
    informationalInertia s.combined =
      (s.isolated 0).length + (s.isolated 1).length + (s.isolated 2).length - s.savings := by
  have h := registered_sharing_balance s
  omega

/-- A single registered quantum supporting two isolated unit twists saves one quantum. -/
theorem unit_shared_saving (cycle : Cycle) :
    let s : RegisteredSupport Cycle := ⟨[], [], [], [cycle], [], [], by simp⟩
    (s.isolated 0).length = 1 ∧ (s.isolated 1).length = 1 ∧
      informationalInertia s.combined = 1 ∧ s.savings = 1 :=
  ⟨rfl, rfl, rfl, rfl⟩

end QBD.Ch07

#print axioms QBD.Ch07.registered_sharing_balance
#print axioms QBD.Ch07.integer_geometric_efficiency
#print axioms QBD.Ch07.unit_shared_saving
