module

public import QBDMathlib.Ch16.L16_5_5_WaldStokesIdentity
public import QBDMathlib.Ch16.L16_5_6_RadonBoostPolarization
public import QBDMathlib.Ch16.L16_5_7_RadialConstraintElimination

@[expose] public section

namespace QBDMathlib.Ch16.Sourced
open Filter MeasureTheory Matrix
open scoped Topology Interval
noncomputable section

/-- At one point, evaluated on an oriented tangent tuple. The linear functional
is the pulled-back interior product. Its geometric interpretation is external. -/
structure Slice (d : ℕ) where
  g : (Fin (d+1) → ℝ) →ₗ[ℝ] (Fin (d+1) → ℝ) →ₗ[ℝ] ℝ
  symmetric : ∀ v w, g v w = g w v
  u : Fin (d+1) → ℝ
  unit : g u u = -1
  future : 0 < u 0
  spacelike : ∀ v, g v u = 0 → v ≠ 0 → 0 < g v v
  pull : (Fin (d+1) → ℝ) →ₗ[ℝ] ℝ
  tangent : ∀ v, g v u = 0 → pull v = 0
  oriented : 0 < pull u

abbrev Frame (d : ℕ) := Fin d → ℝ
abbrev Event (X : Type*) := X × Set.Ioi (0 : ℝ)
/-- Symmetric tensor blocks, with radial index raised in the radial equations.
Only values at positive z are tested. -/
abbrev Blocks (d : ℕ) (X : Type*) :=
  (Event X → Matrix (Fin d) (Fin d) ℝ) ×
  (Fin d → X → ℝ → ℝ) × (X → ℝ → ℝ)

/-- Direction, translated time, centre and positive radius. -/
abbrev Ball (d : ℕ) (C : Type*) := Frame d × ℝ × C × Set.Ioi (0 : ℝ)

/-- One fixed-source perturbation and one subtraction scheme at one order,
in natural units. X indexes full radial rays. Weight includes frame normalization. -/
structure Data (d : ℕ) (X C : Type*) [MeasurableSpace X] where
  dim : 3 ≤ d
  G : ℝ
  positive : 0 < G
  /-- δ(G_ab + Λg_ab) on the common AdS background. -/
  F : Blocks d X
  /-- δT_bulk for the same variation, with boundary sources held fixed. -/
  T : Blocks d X
  admitted : Frame d → ℝ → Prop
  time : Frame d → X → ℝ
  μ : Ball d C → Measure (Event X)
  onSlice : ∀ b, ∀ᵐ p ∂μ b, time b.1 p.1 = b.2.1
  weight : Ball d C → Event X → ℝ
  h : Ball d C → ℝ
  area : Ball d C → ℝ
  bulk : Ball d C → ℝ
  /-- Net remaining local and quantum terms after matched counterterms. -/
  extra : Ball d C → ℝ
  entropy : Ball d C → ℝ

variable {d : ℕ} {X C : Type*} [MeasurableSpace X] (P : Data d X C)

def k := 8 * Real.pi * P.G
def E : Blocks d X := P.F - k P • P.T
def a (b : Ball d C) := P.area b / (4 * P.G)
def Test (b : Ball d C) := P.admitted b.1 b.2.1
def density (U : Blocks d X) (b : Ball d C) (p : Event X) :=
  P.weight b p * boostQuadratic (U.1 p) b.1
def B (U : Blocks d X) (b : Ball d C) := ∫ p, density P U b p ∂P.μ b
def FirstLaw := ∀ b, Test P b → P.h b = P.entropy b
def Tangential := ∀ p, (E P).1 p = 0
def Mixed := ∀ i x z, 0 < z → (E P).2.1 i x z = 0
def Normal := ∀ x z, 0 < z → (E P).2.2 x z = 0
def Vanishes := Tangential P ∧ Mixed P ∧ Normal P

/-- Regulated charges include matched subtractions. J is represented per unit
induced volume. The raised vector represents ξᵃF_ab with the last index raised. -/
structure Charge (b : Ball d C) where
  slice : Event X → Slice d
  raised : Event X → Fin (d+1) → ℝ
  pairing : ∀ᵐ p ∂P.μ b, (slice p).g (raised p) (slice p).u = density P P.F b p
  outer : ℝ → ℝ
  inner : ℝ → ℝ
  dχ : ℝ → ℝ
  J : ℝ → ℝ
  stokes : ∀ ε > 0, outer ε - inner ε = dχ ε
  offShell : ∀ ε > 0, dχ ε = -2 * J ε / (16 * Real.pi * P.G)
  boundary : Tendsto outer (𝓝[>] 0) (𝓝 (P.h b))
  horizon : Tendsto inner (𝓝[>] 0) (𝓝 (((2 * Real.pi) / (8 * Real.pi * P.G)) * P.area b))
  pullback : Tendsto J (𝓝[>] 0) (𝓝 (∫ p,
    (slice p).pull (raised p) / (slice p).pull (slice p).u ∂P.μ b))

structure Comparison where
  charge : ∀ b, Test P b → Charge P b
  finiteF : ∀ b, Test P b → Integrable (density P P.F b) (P.μ b)
  finiteT : ∀ b, Test P b → Integrable (density P P.T b) (P.μ b)
  corrected : ∀ b, Test P b → P.entropy b = a P b + P.bulk b + P.extra b
  modular : ∀ b, Test P b → P.bulk b = B P P.T b
  cancellation : ∀ b, Test P b → P.extra b = 0

/-- Coarea after removing the nonzero ball prefactor. Injectivity restricted
to this residual on each admitted translated slice. -/
structure Transform where
  shell : Frame d → ℝ → C → ℝ → ℝ
  factor : Ball d C → ℝ
  nonzero : ∀ b, Test P b → factor b ≠ 0
  regular : ∀ u τ, P.admitted u τ → ∀ c, Continuous (shell u τ c)
  coarea : ∀ b, Test P b → B P (E P) b = factor b *
    ∫ r in (0 : ℝ)..b.2.2.2.val, (b.2.2.2.val ^ 2 - r ^ 2) * shell b.1 b.2.1 b.2.2.1 r
  injective : ∀ u τ, P.admitted u τ → (∀ c r, 0 < r → shell u τ c r = 0) →
    ∀ p : Event X, P.time u p.1 = τ → boostQuadratic ((E P).1 p) u = 0

def Through (x : X) (u : Frame d) := P.admitted u (P.time u x)

structure Coverage where
  symm : ∀ p, ((E P).1 p)ᵀ = (E P).1 p
  t : Fin d
  rest : ∀ x, Through P x (boostBasis t 1)
  plus : ∀ x i, i ≠ t → Through P x (boostBasis t 1 + boostBasis i (1/2))
  minus : ∀ x i, i ≠ t → Through P x (boostBasis t 1 + boostBasis i (-(1/2)))
  pair : ∀ x i j, i ≠ t → j ≠ t → i ≠ j →
    Through P x (boostBasis t 1 + (boostBasis i (1/2) + boostBasis j (1/2)))

abbrev Divergence (d : ℕ) (X : Type*) :=
  Blocks d X → Event X → Fin (d+1) → ℝ

/-- Require linearity only on the smooth combination in use. -/
structure Conservation (D : Divergence d X) : Prop where
  linear : D (P.F - k P • P.T) = D P.F - k P • D P.T
  bianchi : D P.F = 0
  matter : D P.T = 0

structure MixedData (D : Divergence d X) : Prop where
  reduce : D (E P) = 0 → Tangential P → ∀ i x z, 0 < z →
    deriv ((E P).2.1 i x) z - ((d + 1 : ℝ) / z) * (E P).2.1 i x z = 0
  diff : ∀ i x z, 0 < z → DifferentiableAt ℝ ((E P).2.1 i x) z
  limit : ∀ i x, Tendsto (fun z : ℝ => z ^ (-(d + 1 : ℝ)) * (E P).2.1 i x z)
    (𝓝[>] 0) (𝓝 0)

structure NormalData (D : Divergence d X) : Prop where
  reduce : D (E P) = 0 → Tangential P → Mixed P → ∀ x z, 0 < z →
    deriv ((E P).2.2 x) z - ((d : ℝ) / z) * (E P).2.2 x z = 0
  diff : ∀ x z, 0 < z → DifferentiableAt ℝ ((E P).2.2 x) z
  limit : ∀ x, Tendsto (fun z : ℝ => z ^ (-(d : ℝ)) * (E P).2.2 x z)
    (𝓝[>] 0) (𝓝 0)

end
end QBDMathlib.Ch16.Sourced
