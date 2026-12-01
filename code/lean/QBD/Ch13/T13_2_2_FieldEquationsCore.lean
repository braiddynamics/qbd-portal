module

public import QBD.Ch13.Defs

@[expose] public section

namespace QBD.Ch13

variable {α : Type} (G_alg : AddCommGroup α)

theorem conserved_along_equiv_closure {α β : Type} {R : α → α → Prop} (f : α → β)
    (h_cons : IsConservedObservable R f) {x y : α} (h_eqv : EquivClosure R x y) :
    f x = f y := by
  induction h_eqv with
  | refl a => rfl
  | fwd a b hR => exact h_cons a b hR
  | bwd a b hR => exact (h_cons b a hR).symm
  | trans a b c _ _ hab hbc => exact hab.trans hbc

/-- A conserved observable on a weakly connected rewrite space is constant. -/
theorem general_adjoint_kernel_is_one_dimensional {α β : Type} {R : α → α → Prop}
    (h_conn : IsWeaklyConnected R) (f : α → β) (h_cons : IsConservedObservable R f) :
    ∀ (x y : α), f x = f y := by
  intro x y
  exact conserved_along_equiv_closure f h_cons (h_conn x y)

theorem detailed_balance_implies_zero_divergence {V : Type}
    (T : DiscreteOneForm V α G_alg) (u : V) (neighbors : List V)
    (h_bal : ∀ v, v ∈ neighbors → T.flux u v = G_alg.zero) :
    discrete_divergence G_alg T u neighbors = G_alg.zero := by
  unfold discrete_divergence
  have fold_zero (l : List V) (h : ∀ v, v ∈ l → T.flux u v = G_alg.zero) :
      l.foldl (fun acc v => G_alg.add acc (T.flux u v)) G_alg.zero = G_alg.zero := by
    induction l with
    | nil => rfl
    | cons v vs ih =>
      simp only [List.foldl_cons, h v (List.Mem.head vs), G_alg.add_zero]
      exact ih (fun w hw => h w (List.Mem.tail v hw))
  exact fold_zero neighbors h_bal

theorem cycle_flux_uv (u v w : Nat) :
    cycle_flux G_alg u v w u v = G_alg.one := by
  dsimp [cycle_flux]
  have h : u = u ∧ v = v := ⟨rfl, rfl⟩
  rw [ite_eq_left h]

theorem cycle_flux_uw (u v w : Nat)
    (h_uv : u ≠ v) (h_vw : v ≠ w) (h_wu : w ≠ u) :
    cycle_flux G_alg u v w u w = G_alg.neg G_alg.one := by
  dsimp [cycle_flux]
  have h1 : ¬ (u = u ∧ w = v) := by intro h; exact h_vw h.2.symm
  have h2 : ¬ (u = v ∧ w = u) := by intro h; exact h_uv h.1
  have h3 : ¬ (u = v ∧ w = w) := by intro h; exact h_uv h.1
  have h4 : ¬ (u = w ∧ w = v) := by intro h; exact h_wu h.1.symm
  have h5 : ¬ (u = w ∧ w = u) := by intro h; exact h_wu h.1.symm
  have h6 : u = u ∧ w = w := ⟨rfl, rfl⟩
  rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4,
    ite_eq_right h5, ite_eq_left h6]

theorem cycle_circulation_divergence_free (u v w : Nat)
    (h_uv : u ≠ v) (h_vw : v ≠ w) (h_wu : w ≠ u) :
    G_alg.add (cycle_flux G_alg u v w u v) (cycle_flux G_alg u v w u w) = G_alg.zero := by
  rw [cycle_flux_uv, cycle_flux_uw G_alg u v w h_uv h_vw h_wu]
  rw [G_alg.add_comm]
  exact G_alg.add_left_neg G_alg.one

theorem stationary_multi_tick_invariant {S : Type} (U : SchedulerStep S) (s : S)
    (h_stat : IsStationaryState U s) :
    ∀ (k : Nat), multi_step U k s = s := by
  intro k
  induction k with
  | zero => rfl
  | succ n ih =>
    dsimp [multi_step]
    rw [ih]
    exact h_stat

/-- The sum of the first `m` successive action increments. -/
def orbitVariation {State : Type} (s : Nat → State) (S : State → Int) (m : Nat) : Int :=
  ((List.range m).map fun k => S (s (k + 1)) - S (s k)).sum

theorem orbit_variation_telescopes {State : Type} (s : Nat → State) (S : State → Int)
    (m : Nat) : orbitVariation s S m = S (s m) - S (s 0) := by
  induction m with
  | zero => simp [orbitVariation]
  | succ m ih =>
    unfold orbitVariation at *
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp
    omega

theorem cyclic_orbit_zero_variation {State : Type} (s : Nat → State) (S : State → Int)
    (m : Nat) (hperiod : s m = s 0) : orbitVariation s S m = 0 := by
  rw [orbit_variation_telescopes, hperiod, Int.sub_self]

end QBD.Ch13
