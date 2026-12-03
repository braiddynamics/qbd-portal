module

public import QBD.Ch10.L10_2_3_GeometricCommutation

@[expose] public section

namespace QBD.Ch10

def bitSyndrome (H : CycleIncidence m n) (e : Fin n) : Support m :=
  fun j => symplecticInner (pureZ (H j)) (singleX e)

theorem bit_syndrome_column (H : CycleIncidence m n) (e : Fin n) :
    bitSyndrome H e = fun j => H j e := by
  funext j
  exact singleX_bit (H j) e

theorem bit_flips_detectable_iff (H : CycleIncidence m n) :
    (∀ e, bitSyndrome H e ≠ fun _ => false) ↔
    (∀ e, (fun j => H j e) ≠ fun _ => false) := by simp [bit_syndrome_column]

theorem bit_flips_distinguishable_iff (H : CycleIncidence m n) :
    (∀ e f, e ≠ f → bitSyndrome H e ≠ bitSyndrome H f) ↔
    (∀ e f, e ≠ f → (fun j => H j e) ≠ (fun j => H j f)) := by
  simp [bit_syndrome_column]

end QBD.Ch10
