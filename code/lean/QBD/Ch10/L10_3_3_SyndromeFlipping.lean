module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def relativeSyndrome (checks : J → PauliOp n) (e : PauliOp n) : J → Bool :=
  fun j => symplecticInner (checks j) e

theorem single_edge_detected (checks : J → PauliOp n) (e : Fin n)
    (hz : ∃ j z, checks j = pureZ z ∧ z e = true)
    (hx : ∃ j x, checks j = pureX x ∧ x e = true) :
    (∃ j, relativeSyndrome checks (singleX e) j = true) ∧
    (∃ j, relativeSyndrome checks (singleY e) j = true) ∧
    (∃ j, relativeSyndrome checks (singleZ e) j = true) := by
  obtain ⟨jz, z, hcheckz, hz⟩ := hz
  obtain ⟨jx, x, hcheckx, hx⟩ := hx
  refine ⟨⟨jz, ?_⟩, ⟨jz, ?_⟩, ⟨jx, ?_⟩⟩
  · simp [relativeSyndrome, hcheckz, hz]
  · rw [relativeSyndrome, hcheckz]
    have h : symplecticInner (pureZ z) (singleY e) =
        symplecticInner (pureZ z) (singleX e) := by
      simp [symplecticInner, pureZ, singleY, singleX, pureX]
    rw [h, singleX_bit, hz]
  · simp [relativeSyndrome, hcheckx, hx]

/-- Signed check action and inner-product identities needed for the sector argument.
The commutation sign is defined by the binary Pauli supports. -/
structure SyndromeModel (checks : J → PauliOp n) (State : Type) where
  check : J → State → State
  error : PauliOp n → State → State
  neg : State → State
  inner : State → State → Rat
  check_isometry : ∀ j u v, inner (check j u) (check j v) = inner u v
  inner_neg : ∀ u v, inner u (neg v) = -inner u v
  check_error : ∀ j E u, check j (error E u) =
    if relativeSyndrome checks E j then neg (error E (check j u)) else error E (check j u)

theorem flipped_syndrome_orthogonal {checks : J → PauliOp n}
    (M : SyndromeModel checks State) (E : PauliOp n) (j : J)
    (flip : relativeSyndrome checks E j = true) (u v : State)
    (hu : M.check j u = u) (hv : M.check j v = v) :
    M.check j (M.error E v) = M.neg (M.error E v) ∧
    M.inner u (M.error E v) = 0 := by
  have hflip : M.check j (M.error E v) = M.neg (M.error E v) := by
    simp [M.check_error, flip, hv]
  refine ⟨hflip, ?_⟩
  have h := M.check_isometry j u (M.error E v)
  rw [hu, hflip, M.inner_neg] at h
  have hn := congrArg Rat.num h
  rw [Rat.neg_num] at hn
  exact Rat.num_eq_zero.mp (by omega)

end QBD.Ch10
