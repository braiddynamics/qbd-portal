module

public import QBDMathlib.Ch09.L9_2_10_EncodedControlCorrespondence
public import QBDMathlib.Ch09.L9_2_11_ClosedLieAlgebra
public import QBDMathlib.Ch09.L9_2_13_AntisymmetricMultiplet
public import QBD.Ch09

@[expose] public section

namespace QBDMathlib.Ch09

open scoped Matrix

attribute [local instance 100] LieRing.ofAssociativeRing

noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def admittedExchange {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W)
    (k : Fin 4) : preserving W :=
  ⟨Complex.I • controls.exchange k, ⟨A k, by
    rw [Matrix.smul_mul, controls.exchange_action k, ← Matrix.mul_smul]
    rfl⟩⟩

def admittedImbalance {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W)
    (k : Fin 4) : preserving W :=
  ⟨Complex.I • controls.imbalance k, ⟨C k, by
    rw [Matrix.smul_mul, controls.imbalance_action k, ← Matrix.mul_smul]
    rfl⟩⟩

def representedClosure {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W) :
    LieSubalgebra ℝ M5 :=
  (LieSubalgebra.lieSpan ℝ (preserving W)
    (Set.range (admittedExchange controls) ∪ Set.range (admittedImbalance controls))).map
      (compressLie W controls.isometry)

theorem representedClosure_eq_eight {W : Matrix ι (Fin 5) ℂ}
    (controls : AdmittedControls W) : representedClosure controls = eight := by
  let f := compressLie W controls.isometry
  have ha (k : Fin 4) : f (admittedExchange controls k) = A k := by
    apply compress_intertwiner W controls.isometry
    change (Complex.I • controls.exchange k) * W = W * (Complex.I • X k)
    rw [Matrix.smul_mul, controls.exchange_action k, Matrix.mul_smul]
  have hc (k : Fin 4) : f (admittedImbalance controls k) = C k := by
    apply compress_intertwiner W controls.isometry
    change (Complex.I • controls.imbalance k) * W = W * (Complex.I • Z k)
    rw [Matrix.smul_mul, controls.imbalance_action k, Matrix.mul_smul]
  change (LieSubalgebra.lieSpan ℝ (preserving W) _).map f = eight
  rw [LieSubalgebra.map_lieSpan, Set.image_union,
    ← Set.range_comp' f (admittedExchange controls),
    ← Set.range_comp' f (admittedImbalance controls), funext ha, funext hc]
  rfl

open QBD.Ch09

/-- A coherent realization transports the three-factor relation to the
encoded image of the five-register action. -/
theorem encoded_yang_baxter {K H : Type} (R : K × K → K × K)
    (U : Register5 K → H) (rewrite : Fin 4 → H → H)
    (intertwines : ∀ i p, rewrite i (U p) = U (liftPair R i p))
    (yangBaxter : ∀ p, firstPair R (secondPair R (firstPair R p)) =
      secondPair R (firstPair R (secondPair R p))) (i : Fin 3) (p : Register5 K) :
    rewrite i.castSucc (rewrite i.succ (rewrite i.castSucc (U p))) =
      rewrite i.succ (rewrite i.castSucc (rewrite i.succ (U p))) := by
  simpa only [intertwines] using congrArg U (liftPair_yang_baxter R yangBaxter i p)

theorem encoded_distant_commutativity {K H : Type} (R : K × K → K × K)
    (U : Register5 K → H) (rewrite : Fin 4 → H → H)
    (intertwines : ∀ i p, rewrite i (U p) = U (liftPair R i p))
    (i j : Fin 4) (h : Distant i j) (p : Register5 K) :
    rewrite i (rewrite j (U p)) = rewrite j (rewrite i (U p)) := by
  simpa only [intertwines] using congrArg U (liftPair_distant R i j h p)

theorem topological_unification {W : Matrix ι (Fin 5) ℂ} (controls : AdmittedControls W) :
    representedClosure controls = su5 ∧
    Module.finrank ℝ (representedClosure controls) = 24 ∧
    Module.finrank ℂ (Fin 5 → ℂ) = 5 ∧ Module.finrank ℂ Skew5 = 10 ∧
    (∀ V : Submodule ℂ Skew5, ExteriorInvariant V → V ≠ ⊥ → V = ⊤) ∧
    (∀ (Word : Type) (e : Encoding Word) (k : Fin 4) (v : State (Fin 5)),
      codeProjection e (diagonal (imbalance e k) (encode e v)) =
        diagonal (imbalance e k) (encode e v)) ∧
    (∀ r j m, signedCheck r m (rungWord j) = 1) := by
  rw [representedClosure_eq_eight]
  refine ⟨full_target, eight_dimension, antiFundamental_dimensions.2.2,
    exterior_dimension, exterior_irreducible, ?_, signed_check_on_word⟩
  intro Word e k v
  simp [diagonal_intertwining, codeProjection, decode_encode]

end

end QBDMathlib.Ch09
