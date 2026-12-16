module

public import QBDMathlib.Ch17.L17_3_4_GroupPerturbation
public import QBDMathlib.Ch17.L17_3_5_GroupRows
public import QBDMathlib.Ch17.L17_3_6_GroupFactor
public import QBDMathlib.Ch17.L17_3_7_GroupComposition

@[expose] public section

namespace QBDMathlib.Ch17
open Matrix
open scoped ComplexOrder
noncomputable section

variable {G B : Type*} [Fintype G] [Fintype B] [DecidableEq G] [DecidableEq B]

theorem prediction_agreement {P : Table G G} {g : G → B} (h : GroupPrediction P g) :
    GroupAgreement P g := by
  obtain ⟨Q, hQ⟩ := h
  intro Φ Ψ hΦ hΨ ρ σ hρ hσ he
  have h₁ := hQ [⟨Φ, hΦ⟩] ρ hρ
  have h₂ := hQ [⟨Ψ, hΨ⟩] σ hσ
  rw [he] at h₁
  exact h₁.trans h₂.symm

theorem prediction_of_factor {P : Table G G} {g : G → B} {Q : Table B B}
    (hs : GroupOverlap P g)
    (he : Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p) :
    GroupPrediction P g :=
  ⟨Q, fun xs ρ _ => group_iteration (fun Φ => grouped_pullback hs he Φ.property) xs ρ⟩

theorem prediction_of_rows {P : Table G G} {g : G → B} (hg : Function.Surjective g)
    (hs : GroupOverlap P g) (hr : EqualGroupRows P g) : GroupPrediction P g := by
  obtain ⟨_, he⟩ := group_factor hg hr
  exact prediction_of_factor hs he

theorem grouped_population_closure (P : Table G G) {g : G → B}
    (hg : Function.Surjective g) :
    GroupPrediction P g ↔ GroupOverlap P g ∧ EqualGroupRows P g := by
  constructor
  · intro h
    have ha := prediction_agreement h
    exact ⟨agreement_overlap ha, agreement_rows ha⟩
  · exact fun ⟨hs, hr⟩ => prediction_of_rows hg hs hr

theorem grouped_population_matrix (P : Table G G) {g : G → B}
    (hg : Function.Surjective g) :
    GroupPrediction P g ↔ GroupOverlap P g ∧
      ∃ Q : Table B B, Matrix.of P.p * aggregation g = aggregation g * Matrix.of Q.p := by
  constructor
  · intro h
    obtain ⟨hs, hr⟩ := (grouped_population_closure P hg).1 h
    exact ⟨hs, group_factor hg hr⟩
  · exact fun ⟨hs, _, he⟩ => prediction_of_factor hs he

end
end QBDMathlib.Ch17

