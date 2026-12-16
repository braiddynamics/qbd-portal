module

public import QBDMathlib.Ch16.SourcedGeometryMetric

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Geometry
open Filter MeasureTheory Matrix
open scoped Topology
noncomputable section

variable {d : ℕ} (q : Chart d)
abbrev Components (d : ℕ) := Blocks d (Point d)

def Symmetric (U : Tensor d) :=
  ∀ a b x z, 0 < z → U a b x z = U b a x z

/-- Only derivatives entering the divergence are needed. -/
def Regular (U : Tensor d) :=
  ∀ a b x z, 0 < z → DifferentiableAt ℝ (line a (U a b) x z) (atCoord a x z)

/-- Store the covariant tangential block and the raised radial row. -/
def pack (U : Tensor d) : Components d :=
  (fun p i j => U (some i) (some j) p.1 p.2,
   fun i x z => factor q none z * U none (some i) x z,
   fun x z => factor q none z * U none none x z)

def up (M : Components d) : Tensor d
  | none, none => M.2.2
  | none, some j => M.2.1 j
  | some i, none => fun x z => sgn q i * M.2.1 i x z
  | some i, some j => fun x z =>
    if hz : 0 < z then factor q (some i) z * M.1 (x,⟨z,hz⟩) i j else 0

theorem raise_index {U : Tensor d} (hs : Symmetric U) (a b : Idx d)
    (x : Point d) {z : ℝ} (hz : 0 < z) :
    up q (pack q U) a b x z = ∑ e, inverse q a e z * U e b x z := by
  simp only [inverse, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  cases a <;> cases b <;> simp [up, pack, hz, factor, signature]
  rw [hs none _ x z hz]
  ring

theorem raised_regular {U : Tensor d} (hs : Symmetric U) (hr : Regular U) :
    Regular (up q (pack q U)) := by
  intro a b x z hz
  have he : line a (up q (pack q U) a b) x z =
      fun w => factor q a (if a = none then w else z) * line a (U a b) x z w := by
    funext w
    cases a with
    | none => cases b <;> rfl
    | some i =>
      simp only [line, raise_index q hs _ _ _ hz, inverse, ite_mul, zero_mul,
        Finset.sum_ite_eq, Finset.mem_univ, ite_true, reduceCtorEq, ite_false]
  rw [he]
  apply DifferentiableAt.mul _ (hr a b x z hz)
  cases a <;> simp only [factor, reduceCtorEq, ite_true, ite_false] <;> fun_prop

theorem up_sub (M N : Components d) (k : ℝ) :
    up q (M - k • N) = up q M - k • up q N := by
  funext a b x z
  cases a <;> cases b <;>
    simp [up, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
  all_goals try split
  all_goals ring

theorem regular_sub {U V : Tensor d} (hu : Regular U) (hv : Regular V) (k : ℝ) :
    Regular (U - k • V) := by
  intro a b x z hz
  have hh := (hu a b x z hz).sub ((hv a b x z hz).const_mul k)
  cases a <;> exact hh

/-- Coordinate contraction ∂ₐUᵃ_b + Γᵃ_ae Uᵉ_b − Γᵉ_ab Uᵃ_e. -/
def contracted (U : Tensor d) (x : Point d) (z : ℝ) (b : Idx d) :=
  (∑ a, diff a (U a b) x z) +
  (∑ e, (∑ a, gamma q x z a a e) * U e b x z) -
  ∑ a, ∑ e, gamma q x z e a b * U a e x z

/-- Coordinate covariant derivative ∇ᵢ Uᵃ_b, with both connection actions. -/
def covariantDerivative (U : Tensor d) (x : Point d) (z : ℝ) (i a b : Idx d) :=
  diff i (U a b) x z + (∑ e, gamma q x z a i e * U e b x z) -
    ∑ e, gamma q x z e i b * U a e x z

theorem divergence_contraction (U : Tensor d) (x : Point d) (z : ℝ) (b : Idx d) :
    (∑ a, covariantDerivative q U x z a a b) = contracted q U x z b := by
  simp only [covariantDerivative, Finset.sum_sub_distrib, Finset.sum_add_distrib, contracted,
    Finset.sum_mul]
  rw [Finset.sum_comm (f := fun a e => gamma q x z a a e * U e b x z)]

def divergence : Divergence d (Point d) :=
  fun M p j => contracted q (up q M) p.1 p.2 (finSuccEquiv d j)

theorem divergence_sub {M N : Components d} (hm : Regular (up q M))
    (hn : Regular (up q N)) (k : ℝ) :
    divergence q (M - k • N) = divergence q M - k • divergence q N := by
  funext p j
  have hd (a b : Idx d) :
      diff a ((up q M - k • up q N) a b) p.1 p.2 =
      diff a (up q M a b) p.1 p.2 - k * diff a (up q N a b) p.1 p.2 := by
    have he := deriv_sub (hm a b p.1 p.2 p.2.property)
      ((hn a b p.1 p.2 p.2.property).const_mul k)
    rw [deriv_const_mul k (hn a b p.1 p.2 p.2.property)] at he
    cases a <;> exact he
  simp only [divergence, up_sub, contracted, hd]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, divergence, contracted]
  simp only [mul_sub, mul_left_comm _ k, Finset.sum_sub_distrib, ← Finset.mul_sum]
  ring

end
end QBDMathlib.Ch16.Sourced.Geometry
