module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

namespace QBDMathlib

abbrev Op (I : Type*) := Matrix I I ℂ

end QBDMathlib

namespace QBDMathlib.Core.Matrix

abbrev tensor {m n p q : Type*} (A : _root_.Matrix m n ℂ) (B : _root_.Matrix p q ℂ) :
    _root_.Matrix (m × p) (n × q) ℂ := _root_.Matrix.kroneckerMap (· * ·) A B

scoped infixr:70 " ⊗ₘ " => tensor

end QBDMathlib.Core.Matrix
