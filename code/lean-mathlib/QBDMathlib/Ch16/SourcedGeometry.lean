module

public import QBDMathlib.Ch16.SourcedGeometryRadial
public import QBDMathlib.Ch16.SourcedGeometryDefect
public import QBDMathlib.Ch16.T16_6_2_SourcedFirstLawEquivalence

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

variable {d : ℕ} {C : Type*} {P : Data d (Point d) C} {q : Chart d}

/-- Physical identification of the two covariant fields on the chart.
Only symmetry, coordinate regularity and separate divergence identities
are required of them. -/
structure Sources (q : Chart d) (P : Data d (Point d) C) where
  F : Tensor d
  T : Tensor d
  geometry : P.F = pack q F
  stress : P.T = pack q T
  symF : Symmetric F
  symT : Symmetric T
  regF : Regular F
  regT : Regular T
  bianchi : divergence q P.F = 0
  conserved : divergence q P.T = 0

structure Directions (q : Chart d) (P : Data d (Point d) C) : Prop where
  rest : ∀ x, Through P x (boostBasis q.t 1)
  plus : ∀ x i, i ≠ q.t → Through P x (boostBasis q.t 1 + boostBasis i (1/2))
  minus : ∀ x i, i ≠ q.t → Through P x (boostBasis q.t 1 + boostBasis i (-(1/2)))
  pair : ∀ x i j, i ≠ q.t → j ≠ q.t → i ≠ j →
    Through P x (boostBasis q.t 1 + (boostBasis i (1/2) + boostBasis j (1/2)))

def Sources.residual (s : Sources q P) := s.F - k P • s.T

theorem packed_residual (s : Sources q P) : E P = pack q s.residual := by
  rw [E, s.geometry, s.stress]
  refine Prod.ext rfl (Prod.ext ?_ ?_)
  · funext i x z
    simp [pack, Sources.residual, smul_eq_mul]
    ring
  · funext x z
    simp [pack, Sources.residual, smul_eq_mul]
    ring

theorem residual_symmetry (s : Sources q P) : Symmetric s.residual := by
  intro i j x z hz
  simp only [Sources.residual, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [s.symF i j x z hz, s.symT i j x z hz]

theorem chart_coverage (s : Sources q P) (f : Directions q P) : Nonempty (Coverage P) := by
  refine ⟨⟨?_, q.t, f.rest, f.plus, f.minus, f.pair⟩⟩
  intro p
  rw [packed_residual s]
  ext i j
  exact residual_symmetry s (some j) (some i) p.1 p.2 p.2.property

theorem chart_conservation (s : Sources q P) : Conservation P (divergence q) := by
  refine ⟨?_, s.bianchi, s.conserved⟩
  rw [s.geometry, s.stress]
  exact divergence_sub q (raised_regular q s.symF s.regF) (raised_regular q s.symT s.regT) _

theorem residual_regular (s : Sources q P) : Regular (up q (E P)) := by
  rw [packed_residual s]
  exact raised_regular q (residual_symmetry s) (regular_sub s.regF s.regT _)

theorem chart_forward (s : Sources q P) (m : Dictionaries P) (hc : Matched P)
    (r : Transform P) (f : Directions q P) (hf : Falloff P) (law : FirstLaw P) :
    Vanishes P := by
  obtain ⟨cover⟩ := chart_coverage s f
  have hr := residual_regular s
  exact sourced_forward (m.matching hc) r cover (chart_conservation s)
    (mixed_data q hr hf) (normal_data q hr hf) law

theorem chart_equivalence (s : Sources q P) (m : Dictionaries P) (hc : Matched P)
    (r : Transform P) (f : Directions q P) (hf : Falloff P) :
    FirstLaw P ↔ Vanishes P :=
  ⟨chart_forward s m hc r f hf, fun h => tangential_reverse m hc h.1⟩

def CovariantZero (s : Sources q P) :=
  ∀ a b x z, 0 < z → s.residual a b x z = 0

theorem covariant_forward (s : Sources q P) (h : Vanishes P) : CovariantZero s := by
  obtain ⟨ht,hm,hn⟩ := h
  unfold Tangential at ht
  unfold Mixed at hm
  unfold Normal at hn
  rw [packed_residual s] at ht hm hn
  intro a b x z hz
  have hf : factor q none z ≠ 0 := by
    simp only [factor, signature]
    have := q.radius
    positivity
  have mixed (i : Fin d) : s.residual none (some i) x z = 0 :=
    (mul_eq_zero.mp (show factor q none z * s.residual none (some i) x z = 0 from
      hm i x z hz)).resolve_left hf
  cases a with
  | none =>
    cases b with
    | none => exact (mul_eq_zero.mp (show factor q none z * s.residual none none x z = 0 from
        hn x z hz)).resolve_left hf
    | some i => exact mixed i
  | some i =>
    cases b with
    | none => rw [residual_symmetry s _ _ x z hz]; exact mixed i
    | some j => exact congrFun (congrFun (ht (x,⟨z,hz⟩)) i) j

theorem covariant_reverse (s : Sources q P) (m : Dictionaries P) (hc : Matched P)
    (h : CovariantZero s) : FirstLaw P := by
  apply tangential_reverse m hc
  intro p
  rw [packed_residual s]
  ext i j
  exact h (some i) (some j) p.1 p.2 p.2.property

theorem poincare_first_law (s : Sources q P) (m : Dictionaries P) (hc : Matched P)
    (r : Transform P) (f : Directions q P) (hf : Falloff P) :
    FirstLaw P ↔ CovariantZero s :=
  ⟨fun law => covariant_forward s (chart_forward s m hc r f hf law), covariant_reverse s m hc⟩

end
end QBDMathlib.Ch16.Sourced.Geometry
