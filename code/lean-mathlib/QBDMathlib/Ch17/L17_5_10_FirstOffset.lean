module

public import QBDMathlib.Ch17.L17_5_9_ReferenceRecovery

@[expose] public section

namespace QBDMathlib.Ch17.Offset
open Matrix QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped ComplexOrder
noncomputable section

def binary (p : ℝ) := shannonEntropy (prob p)
def tilt (p : ℝ) (b : Bool) := if b then 1-p else p

theorem rowLog (x n : ℝ) (hn : 0 < n) :
    n * (x/n * Real.log (x/n)) = x * Real.log x - x * Real.log n := by
  by_cases hx : x = 0
  · simp [hx]
  rw [Real.log_div hx hn.ne']
  field_simp

theorem conditional (p : Weight) (b s : Bool) :
    shannonEntropy ((model p b).μ s) =
      binary p.val + 2 * Real.log 2 -
        (if s then -1 else 1) * tilt p.val b * Real.log 2 := by
  let g := spectrum p.val b s
  rw [shannonEntropy_eq_neg_sum]
  change -(∑ k, g (idx b s k) * Real.log (g (idx b s k))) = _
  rw [(idx b s).sum_comp (fun i => g i * Real.log (g i)), Fintype.sum_sigma]
  have hp (f : Bool) : 0 < (rankN (b ^^ f) s : ℝ) := by
    rw [slotCount]; split_ifs <;> norm_num
  simp only [g, spectrum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    show ∀ b s, Fintype.card (Slots b s) = rankN b s from fun _ _ => rfl]
  simp only [rowLog _ _ (hp _)]
  simp only [binary, shannonEntropy_eq_neg_sum, Fintype.sum_bool, slotCount]
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4:ℝ) = 2^2 by norm_num, Real.log_pow]; norm_num
  have h8 : Real.log 8 = 3 * Real.log 2 := by
    rw [show (8:ℝ) = 2^3 by norm_num, Real.log_pow]; norm_num
  cases b <;> cases s <;> norm_num [prob, tilt, h4, h8] <;> ring

def observableIn (b : Bool) (v : Bit → ℂ) : Op Bit :=
  basis b * diagonal v * (basis b)ᴴ

def K (p : Weight) (b : Bool) : Op Bit :=
  observableIn b (fun s => (shannonEntropy ((model p b).μ s) : ℂ))

def algebra (b : Bool) := Set.range (observableIn b)


theorem rotateMul (b : Bool) (A B : Op Bit) :
    ((basis b)ᴴ * A * basis b) * ((basis b)ᴴ * B * basis b) =
      (basis b)ᴴ * (A * B) * basis b := by
  have u : basis b * (basis b)ᴴ = 1 := by
    have e := unitBasis b
    rw [basisStar] at e
    rw [basisStar,e]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (basis b), u, Matrix.one_mul]

theorem readObservable (b : Bool) (v : Bit → ℂ) :
    (basis b)ᴴ * observableIn b v * basis b = diagonal v := by
  rw [observableIn, Matrix.mul_assoc _ _ (basis b), Matrix.mul_assoc, unitBasis, Matrix.mul_one,
    ← Matrix.mul_assoc, unitBasis, Matrix.one_mul]

theorem maximal (b : Bool) : commutant (algebra b) = algebra b := by
  have u : basis b * (basis b)ᴴ = 1 := by
    have e := unitBasis b
    rw [basisStar] at e
    rw [basisStar,e]
  have back (A : Op Bit) :
      basis b * ((basis b)ᴴ * A * basis b) * (basis b)ᴴ = A := by
    rw [Matrix.mul_assoc _ _ (basis b)ᴴ, Matrix.mul_assoc _ _ (basis b)ᴴ,
      u, Matrix.mul_one, ← Matrix.mul_assoc, u, Matrix.one_mul]
  ext A
  constructor
  · intro h
    let M := (basis b)ᴴ * A * basis b
    have e : diagonal (fun i => M i i) = M := by
      ext i j
      by_cases hij : i = j
      · subst j; simp
      let v : Bit → ℂ := fun k => if k = i then 1 else 0
      have g : diagonal v * M = M * diagonal v := by
        unfold M
        rw [← readObservable b v, rotateMul, rotateMul, h _ ⟨v,rfl⟩]
      have a := congrArg (fun X : Op Bit => X i j) g
      simp [v, Ne.symm hij] at a
      simp [hij,a]
    refine ⟨fun i => M i i, ?_⟩
    rw [observableIn,e]
    exact back _
  rintro ⟨v,rfl⟩ _ ⟨w,rfl⟩
  have e (v w : Bit → ℂ) : observableIn b v * observableIn b w = observableIn b (v*w) := by
    simp only [observableIn, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul,
      ← Matrix.mul_assoc (diagonal v), diagonal_mul_diagonal]
    rfl
  rw [e,e,mul_comm]

theorem central (p : Weight) (b : Bool) :
    K p b ∈ algebra b ∩ commutant (algebra b) := by
  rw [maximal]
  exact ⟨⟨_,rfl⟩,⟨_,rfl⟩⟩

def Zlog : Op Bit := diagonal sign
def Xlog : Op Bit := fun i j => if i = j then 0 else 1
def centerTerm (p : Weight) : ℂ := ↑(binary p.val + 2 * Real.log 2)
def gap (p : Weight) (b : Bool) : ℂ := ↑(tilt p.val b * Real.log 2)


theorem singletonEntropy (c : Code Bit Side Side) (h : ∀ s, c.l s = 1)
    (ρ : Op (Logical c)) (hp : ρ.PosSemidef) (s : Bit) :
    dataEntropy c ρ s = 0 := by
  unfold dataEntropy
  split
  · rename_i hm
    let _ : Unique (L c s) := by unfold L; rw [h]; infer_instance
    have e := logical_sum c hp s hm
    rw [Fintype.sum_unique] at e
    have a := vonNeumannEntropy_eq_shannon (base_psd c hp s).isHermitian
    change vonNeumannEntropy (base c ρ s) = shannonEntropy (logicalWeights c hp s) at a
    rw [show base c ρ s = normalized c ρ s hm by simp [base, hm]] at a
    rw [a]
    simp [shannonEntropy_eq_neg_sum, e]
  rfl

theorem offsetCoordinates (p : Weight) (b : Bool) :
    basis b * (offset (model p b)).submatrix (label p b) (label p b) * (basis b)ᴴ =
      K p b := by
  unfold K observableIn
  congr 2
  ext i j
  by_cases h : i = j
  · subst j
    cases i <;> simp [offset, sectorProjection, label]
  simp [offset, sectorProjection, label, h]

theorem physicalEntropy (p : Weight) (b d : Bool)
    (ρ : Op (Logical (both p b d))) (h : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained (both p b d) ρ) =
      shannonEntropy (Ch16.Cut.mass (both p b d) ρ) + (ρ * offset (both p b d)).trace.re := by
  have e : ∀ s, (both p b d).l s = 1 := by cases d <;> intro s <;> rfl
  rw [recorded_sector_entropy _ h]
  simp [singletonEntropy _ e ρ h.1]

theorem firstOffset (p : Weight) :
    K p false = centerTerm p • (1 : Op Bit) - gap p false • Zlog := by
  ext i j
  cases i <;> cases j <;>
    simp [K, observableIn, basis, conditional, centerTerm, gap, Zlog, sign]

theorem expectation (p : Weight) (b : Bool) (ρ : Op (Logical (model p b))) :
    (basis b * ρ.submatrix (label p b) (label p b) * (basis b)ᴴ * K p b).trace =
      (ρ * offset (model p b)).trace := by
  rw [← offsetCoordinates, Matrix.mul_assoc, ← Matrix.mul_assoc (basis b)ᴴ,
    ← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul,
    ← Matrix.mul_assoc, trace_mul_cycle,
    ← Matrix.mul_assoc (basis b)ᴴ, unitBasis, Matrix.one_mul, submatrix_mul_equiv]
  exact (label p b).sum_comp (fun i => (ρ * offset (model p b)) i i)

theorem entropyIdentity (p : Weight) (b : Bool) (ρ : Op (Logical (model p b)))
    (h : ρ.PosSemidef ∧ ρ.trace = 1) :
    vonNeumannEntropy (retained (model p b) ρ) =
      shannonEntropy (Ch16.Cut.mass (model p b) ρ) +
        (basis b * ρ.submatrix (label p b) (label p b) * (basis b)ᴴ * K p b).trace.re := by
  rw [expectation]
  exact physicalEntropy p b false ρ h

end
end QBDMathlib.Ch17.Offset

