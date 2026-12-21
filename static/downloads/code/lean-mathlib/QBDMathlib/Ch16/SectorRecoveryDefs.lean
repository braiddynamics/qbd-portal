module

public import QBDMathlib.Ch16.L16_7_4_SectorErasure

@[expose] public section

namespace QBDMathlib.Ch16.Cut
open QBDMathlib.Core.Matrix
open Matrix
open scoped Kronecker ComplexOrder
noncomputable section

variable {S A B : Type*} [Fintype S] [Fintype A] [Fintype B] (c : Code S A B)

abbrev Data := Σ s, L c s
def compress (X : Op A) (s : S) := (c.W s)ᴴ * X * c.W s
def strip (X : Op A) (s : S) := partialTrace (compress c X s)
def success (s : S) (k : D c s) : Matrix (L c s) A ℂ :=
  ((c.W s)ᴴ).submatrix (fun i => (i,k)) id
def imageP := ∑ s, leftRange c s
variable [DecidableEq A]
def reject := (1 : Op A) - imageP c

variable [DecidableEq S]
/-- The fallback is a basis state of the direct sum, selected once per decoder. -/
def flagVec (p : Data c) (s : S) (i : L c s) : ℂ := if (⟨s,i⟩ : Data c) = p then 1 else 0
def fallback (p : Data c) (s : S) : Op (L c s) := vecMulVec (flagVec c p s) (star (flagVec c p s))
def failure (p : Data c) (s : S) (a : A) : Matrix (L c s) A ℂ :=
  fun i b => flagVec c p s i * reject c a b

def decode (p : Data c) (s : S) : Op A →ₗ[ℂ] Op (L c s) where
  toFun X := (∑ k, success c s k * X * (success c s k)ᴴ) +
    ∑ a, failure c p s a * X * (failure c p s a)ᴴ
  map_add' X Y := by simp only [Matrix.mul_add, Matrix.add_mul, Finset.sum_add_distrib]; abel
  map_smul' z X := by simp [Matrix.mul_smul, Matrix.smul_mul, Finset.smul_sum, smul_add]

def liftRef {F I J : Type*} (Φ : Op I →ₗ[ℂ] Op J) (X : Op (F × I)) : Op (F × J) :=
  fun x y => Φ (X.submatrix (Prod.mk x.1) (Prod.mk y.1)) x.2 y.2

abbrev exchange : Code S B A where
  l := c.r
  r := c.l
  d := c.d
  μ := c.μ
  nonneg := c.nonneg
  norm := c.norm
  W := c.V
  V := c.W
  left := c.right
  right := c.left
  leftOrth := c.rightOrth
  rightOrth := c.leftOrth

def flipLogical : Logical (exchange c) ≃ Logical c where
  toFun x := ⟨x.1,x.2.swap⟩
  invFun x := ⟨x.1,x.2.swap⟩
  left_inv _ := rfl
  right_inv _ := rfl

def observable (X : ∀ s, Op (L c s)) : Op (Logical c) :=
  blockDiagonal' fun s => X s ⊗ₘ (1 : Op (R c s))
def leftAlg : Set (Op (Logical c)) := Set.range (observable c)
def flipOp (X : Op (Logical c)) := X.submatrix (flipLogical c) (flipLogical c)
def rightAlg : Set (Op (Logical c)) := {X | flipOp c X ∈ leftAlg (exchange c)}
def commutant {I : Type*} [Fintype I] (M : Set (Op I)) : Set (Op I) :=
  {Y | ∀ X ∈ M, X * Y = Y * X}

end
end QBDMathlib.Ch16.Cut
