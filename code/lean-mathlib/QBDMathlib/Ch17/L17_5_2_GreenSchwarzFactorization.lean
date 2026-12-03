module
public import QBDMathlib.Ch17.L17_4_5_OrthogonalRankEightSplitting
@[expose] public section

namespace QBDMathlib.Ch17

def anomaly12 (n r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) : ℚ :=
  ((n+8)*(r₆/362880+r₂*r₄/276480+r₂^3/663552) -
    (P₂+r₂)/2*(r₄/5760+r₂^2/4608) + (P₄+r₄)*r₂/1152 -
    (P₆+r₆)/720)/2

def greenSchwarz4 (r₂ P₂ : ℚ) : ℚ := r₂ - P₂/30
def greenSchwarz8 (r₂ r₄ P₂ P₄ : ℚ) : ℚ :=
  r₄ + r₂^2/4 - P₂*r₂/30 + P₄/3 - P₂^2/900

def gaugeRemainder (P₂ P₄ P₆ : ℚ) : ℚ := -P₆ + P₄*P₂/48 - P₂^3/14400

theorem irreducible_gravity_coefficient (n : ℚ) :
    anomaly12 n 0 0 1 0 0 0 = 0 ↔ n = 496 := by
  unfold anomaly12
  constructor <;> intro h <;> linarith

theorem anomaly12_expansion (n r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) :
    anomaly12 n r₂ r₄ r₆ P₂ P₄ P₆ =
      (n-496)/725760*r₆ + ((n-496)/552960+1/768)*r₂*r₄ +
      ((n-496)/1327104+1/3072)*r₂^3 - P₂*r₄/23040 -
      P₂*r₂^2/18432 + P₄*r₂/2304 - P₆/1440 := by
  unfold anomaly12
  ring

theorem factorization_with_remainder (r₂ r₄ r₆ P₂ P₄ P₆ : ℚ) :
    anomaly12 496 r₂ r₄ r₆ P₂ P₄ P₆ =
      greenSchwarz4 r₂ P₂ * greenSchwarz8 r₂ r₄ P₂ P₄ / 768 +
        gaugeRemainder P₂ P₄ P₆ / 1440 := by
  unfold anomaly12 greenSchwarz4 greenSchwarz8 gaugeRemainder
  ring

/-- Sum over the four choices of signs for an orthogonal root pair. -/
def signedPairTrace (k : ℕ) (x y : ℚ) : ℚ :=
  (x+y)^k + (x-y)^k + (-x+y)^k + (-x-y)^k

theorem signed_pair_expansion (x y : ℚ) :
    signedPairTrace 2 x y = 4*(x^2+y^2) ∧
    signedPairTrace 4 x y = 4*(x^4+y^4)+24*x^2*y^2 ∧
    signedPairTrace 6 x y = 4*(x^6+y^6)+60*(x^4*y^2+x^2*y^4) := by
  unfold signedPairTrace
  refine ⟨?_, ?_, ?_⟩ <;> ring

theorem so32_trace_reduction (s₂ s₄ s₆ : ℚ) :
    60*s₂ = 30*(2*s₂) ∧
    60*s₄ + 24*((s₂^2-s₄)/2) = 24*(2*s₄)+3*(2*s₂)^2 ∧
    60*s₆ + 60*(s₄*s₂-s₆) = 15*(2*s₂)*(2*s₄) := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Integer moments before dividing doubled coordinates by two.
These are the representative even monomials in degrees two, four and six. -/
def doubledRootMoment (exponents : List ℕ) : ℤ :=
  (e8Roots.map (fun v => (List.zipWith (fun x k => x^k) v exponents).prod)).sum

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem e8_trace_moments :
    doubledRootMoment [2] = 240 ∧
    doubledRootMoment [4] = 576 ∧ doubledRootMoment [2,2] = 192 ∧
    doubledRootMoment [6] = 1920 ∧ doubledRootMoment [4,2] = 384 ∧
    doubledRootMoment [2,2,2] = 128 := by decide +kernel

theorem e8_trace_reduction (s₂ s₄ s₆ pairs orderedPairs triples : ℚ)
    (hp : s₂^2 = s₄ + 2*pairs) (hc : s₂^3 = s₆ + 3*orderedPairs + 6*triples) :
    (28+32)*s₂ = 60*s₂ ∧
    (28+8)*s₄+(24+48)*pairs = (60*s₂)^2/100 ∧
    (28+2)*s₆+(60+30)*orderedPairs+180*triples = (60*s₂)^3/7200 := by
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination -36*hp
  · linear_combination -30*hc

theorem so32_gauge_remainder (p₂ p₄ : ℚ) :
    gaugeRemainder (30*p₂) (24*p₄+3*p₂^2) (15*p₂*p₄) = 0 := by
  unfold gaugeRemainder
  ring

theorem e8_pair_gauge_remainder (u v : ℚ) :
    gaugeRemainder (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) = 0 := by
  unfold gaugeRemainder
  ring

theorem so32_anomaly_factorization (r₂ r₄ r₆ p₂ p₄ : ℚ) :
    anomaly12 496 r₂ r₄ r₆ (30*p₂) (24*p₄+3*p₂^2) (15*p₂*p₄) =
      greenSchwarz4 r₂ (30*p₂)*greenSchwarz8 r₂ r₄ (30*p₂) (24*p₄+3*p₂^2)/768 := by
  rw [factorization_with_remainder, so32_gauge_remainder, zero_div, add_zero]

theorem e8_pair_anomaly_factorization (r₂ r₄ r₆ u v : ℚ) :
    anomaly12 496 r₂ r₄ r₆ (u+v) (u^2/100+v^2/100) (u^3/7200+v^3/7200) =
      greenSchwarz4 r₂ (u+v)*greenSchwarz8 r₂ r₄ (u+v) (u^2/100+v^2/100)/768 := by
  rw [factorization_with_remainder, e8_pair_gauge_remainder, zero_div, add_zero]

/-- With the factor 1/768 in the coupling and δB = ω, the variations cancel
pointwise. The same equality exhibits the convention moving it into δB. -/
theorem greenSchwarz_descent {A : Type*} [Ring A] [Algebra ℚ A] (ω X₈ : A) :
    (1/768 : ℚ) • (ω * X₈) + ((-1/768 : ℚ) • ω) * X₈ = 0 := by
  rw [smul_mul_assoc, ← add_smul]
  norm_num

end QBDMathlib.Ch17
