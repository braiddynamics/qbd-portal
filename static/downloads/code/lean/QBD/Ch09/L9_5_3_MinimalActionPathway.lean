module

public import Std

@[expose] public section

namespace QBD.Ch09

/-- The modeled candidates with one charged antilepton and one neutral meson. -/
inductive ProtonChannel where
  | positronPion | positronKaon | muonPion | muonKaon | tauPion | tauKaon
  deriving DecidableEq

structure ChannelCosts where
  positron : Nat
  muon : Nat
  tau : Nat
  pion : Nat
  kaon : Nat

def ChannelCosts.finalCost (c : ChannelCosts) : ProtonChannel → Nat
  | .positronPion => c.positron + c.pion
  | .positronKaon => c.positron + c.kaon
  | .muonPion => c.muon + c.pion
  | .muonKaon => c.muon + c.kaon
  | .tauPion => c.tau + c.pion
  | .tauKaon => c.tau + c.kaon

def ChannelCosts.change (c : ChannelCosts) (protonCost : Nat) (channel : ProtonChannel) : Int :=
  (c.finalCost channel : Int) - protonCost

theorem positron_pion_unique_minimum (c : ChannelCosts) (protonCost : Nat)
    (hμ : c.positron < c.muon) (hτ : c.muon < c.tau) (hK : c.pion < c.kaon)
    (channel : ProtonChannel) :
    c.change protonCost .positronPion ≤ c.change protonCost channel ∧
      (c.change protonCost channel = c.change protonCost .positronPion ↔
        channel = .positronPion) := by
  cases channel <;> simp [ChannelCosts.change, ChannelCosts.finalCost] <;> omega

end QBD.Ch09
