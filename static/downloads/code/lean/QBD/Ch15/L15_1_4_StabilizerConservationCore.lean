module

public import QBD.Ch15.Defs

@[expose] public section

namespace QBD.Ch15

open Lean.Grind

theorem conjugation_eq_iff [Semiring A] (u s v : A) (hu : u * v = 1)
    (hv : v * u = 1) : u * s * v = s ↔ u * s = s * u := by
  constructor
  · intro h
    simpa only [Semiring.mul_assoc, hv, Semiring.mul_one] using
      congrArg (· * u) h
  · intro h
    rw [h, Semiring.mul_assoc, hu, Semiring.mul_one]

theorem listProd_commutes [Semiring A] (s : A) (us : List A)
    (h : ∀ u ∈ us, u * s = s * u) : listProd us * s = s * listProd us := by
  induction us with
  | nil => simp [listProd, Semiring.one_mul, Semiring.mul_one]
  | cons u us ih =>
    rw [listProd, Semiring.mul_assoc, ih (fun v hv => h v (List.mem_cons_of_mem _ hv)),
      ← Semiring.mul_assoc, h u (by simp), Semiring.mul_assoc]

end QBD.Ch15
