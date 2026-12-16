module

public import QBDMathlib.Ch17.RelayEntropyDefs
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section
namespace QBDMathlib.Ch17.Relay.Entropy
open Matrix Marked QBDMathlib.Ch16 QBDMathlib.Ch16.Cut
open scoped Kronecker ComplexOrder
noncomputable section
set_option maxHeartbeats 1200000

def response (x : ℝ) := J x - x*bitCost - x*bitCost

theorem response_eq (x : ℝ) :
    response x = Real.binEntropy x + x*(Real.log 3 - 2*Real.log 2) := by
  simp only [response,J,binary,bitCost,Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub,Real.negMulLog_eq_neg]
  ring

theorem half_pos : 0 < response (1/2) := by
  rw [response_eq,one_div,Real.binEntropy_two_inv]
  linarith [Real.log_pos (by norm_num : (1:ℝ) < 3)]

theorem one_neg : response 1 < 0 := by
  rw [response_eq,Real.binEntropy_one]
  have h := Real.log_lt_log (by norm_num : (0:ℝ) < 3) (by norm_num : (3:ℝ) < 2*2)
  rw [Real.log_mul (by norm_num) (by norm_num)] at h
  linarith

theorem below_root {x y : ℝ} (hx : 0 < x) (hxy : x < y) (hy : y ≤ 1)
    (hz : response y = 0) : 0 < response x := by
  have hp := hx.trans hxy
  have h := Real.strictConcave_binEntropy.2 (show y ∈ Set.Icc (0:ℝ) 1 from ⟨hp.le,hy⟩)
    (show (0:ℝ) ∈ Set.Icc (0:ℝ) 1 from ⟨le_rfl,zero_le_one⟩) hp.ne'
    (div_pos hx hp) (sub_pos.mpr ((div_lt_one hp).mpr hxy))
    (by ring : x/y + (1-x/y) = 1)
  simp only [smul_eq_mul,mul_zero,add_zero,div_mul_cancel₀ _ hp.ne',Real.binEntropy_zero] at h
  rw [response_eq] at hz ⊢
  rw [show Real.binEntropy y = -(y*(Real.log 3 - 2*Real.log 2)) by linarith,
    mul_neg,← mul_assoc,div_mul_cancel₀ _ hp.ne'] at h
  linarith

theorem unique_crossing : ∃! x : ℝ, x ∈ Set.Ioo (0:ℝ) 1 ∧ response x = 0 := by
  have hc : Continuous response := by
    rw [funext response_eq]
    fun_prop
  obtain ⟨x,hx,hz⟩ := intermediate_value_Icc' (by norm_num : (1:ℝ)/2 ≤ 1)
    hc.continuousOn (show (0:ℝ) ∈ Set.Icc (response 1) (response (1/2)) from
      ⟨one_neg.le,half_pos.le⟩)
  have hp : 0 < x := lt_of_lt_of_le (by norm_num) hx.1
  have hl : x < 1 := hx.2.lt_of_ne (by intro he; rw [he] at hz; exact one_neg.ne hz)
  refine ⟨x,⟨⟨hp,hl⟩,hz⟩,?_⟩
  rintro y ⟨⟨hy,hu⟩,he⟩
  rcases lt_trichotomy y x with h|h|h
  · exact ((below_root hy h hl.le hz).ne' he).elim
  · exact h
  · exact ((below_root hp h hu.le he).ne' hz).elim

end
end QBDMathlib.Ch17.Relay.Entropy

