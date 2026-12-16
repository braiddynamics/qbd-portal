module

public import QBDMathlib.Ch16.SourcedTransformGaussian

@[expose] public section

namespace QBDMathlib.Ch16.Sourced.Balls
open Filter MeasureTheory Matrix Set BoundedContinuousFunction
open scoped Topology NNReal ENNReal
noncomputable section

variable {n : ℕ}

def kernel (c : Space n) (s : ℝ) (hs : 0 ≤ s) : Half n →ᵇ ℝ :=
  mkOfBound ⟨fun p => Real.exp (-s * square c p),
    (continuous_const.mul (square_continuous c)).rexp⟩ 2 fun x y =>
      (dist_le_norm_add_norm _ _).trans (by
        exact (add_le_add (exp_bound c hs x) (exp_bound c hs y)).trans (by norm_num))

theorem kernel_apply (c : Space n) (s : ℝ) (hs : 0 ≤ s) (p : Half n) :
    kernel c s hs p = Real.exp (-s * square c p) := rfl

theorem kernel_zero (c : Space n) : kernel c 0 le_rfl = 1 := by
  ext p
  simp [kernel_apply]

def generators (n : ℕ) : Set (Half n →ᵇ ℝ) :=
  {g | ∃ c s hs, g = kernel c s hs}

def tests (n : ℕ) := Submodule.span ℝ (generators n)

theorem kernel_mem (c : Space n) (s : ℝ) (hs : 0 ≤ s) : kernel c s hs ∈ tests n :=
  Submodule.subset_span ⟨c, s, hs, rfl⟩

/-- Completing the square keeps the new center on the boundary. -/
theorem kernel_product (a b : Space n) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    kernel a s hs * kernel b t ht ∈ tests n := by
  by_cases hz : s + t = 0
  · have hs0 : s = 0 := by linarith
    subst s
    rw [kernel_zero, one_mul]
    exact kernel_mem _ _ _
  let m : Space n := fun i => (s * a i + t * b i) / (s + t)
  let k := ∑ i, s * t * (a i - b i) ^ 2 / (s + t)
  have he (p : Half n) : -s * square a p + -t * square b p =
      -k + -(s+t) * square m p := by
    have h (i : Fin n) : s * (p.1 i - a i) ^ 2 + t * (p.1 i - b i) ^ 2 =
        s * t * (a i - b i) ^ 2 / (s + t) + (s + t) * (p.1 i - m i) ^ 2 := by
      unfold m
      field_simp
      ring
    have hh := Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ => h i)
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum] at hh
    unfold square k
    linear_combination -hh
  have e : kernel a s hs * kernel b t ht =
      Real.exp (-k) • kernel m (s+t) (add_nonneg hs ht) := by
    ext p
    simp only [_root_.mul_apply, _root_.smul_apply,
      kernel_apply, smul_eq_mul, ← Real.exp_add, he]
  rw [e]
  exact (tests n).smul_mem _ (kernel_mem _ _ _)

def gaussianAlgebra (n : ℕ) : StarSubalgebra ℝ (Half n →ᵇ ℝ) where
  carrier := tests n
  add_mem' := (tests n).add_mem
  algebraMap_mem' r := by
    rw [Algebra.algebraMap_eq_smul_one]
    exact (tests n).smul_mem r ((kernel_zero (0 : Space n)) ▸ kernel_mem 0 0 le_rfl)
  star_mem' := by
    intro f hf
    have : star f = f := by ext; simp
    rwa [this]
  mul_mem' := by
    intro f g hf hg
    have h : tests n * tests n ≤ tests n := by
      unfold tests
      rw [Submodule.span_mul_span, Submodule.span_le]
      rintro _ ⟨_, ⟨a,s,hs,rfl⟩, _, ⟨b,t,ht,rfl⟩, rfl⟩
      exact kernel_product a b s t hs ht
    exact h (Submodule.mul_mem_mul hf hg)

theorem square_separates {p q : Half n} (h : ∀ c, square c p = square c q) : p = q := by
  have ha := h p.1
  have hb := h q.1
  simp [square] at ha hb
  have hn (x y : Space n) : 0 ≤ ∑ i, (x i - y i) ^ 2 :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  have he : (∑ i, (p.1 i - q.1 i) ^ 2) = 0 := by
    linarith [hn p.1 q.1, hn q.1 p.1]
  apply Prod.ext
  · funext i
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp
      ((Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp he i (Finset.mem_univ i)))
  · apply Subtype.ext
    rw [he, add_zero] at hb
    exact (sq_eq_sq₀ p.2.property.le q.2.property.le).mp hb

theorem gaussian_separates (n : ℕ) :
    ((gaussianAlgebra n).map (toContinuousMapStarₐ ℝ)).SeparatesPoints := by
  intro p q hp
  obtain ⟨c,hc⟩ : ∃ c, square c p ≠ square c q := by
    by_contra! he
    exact hp (square_separates he)
  use kernel c 1 zero_le_one
  simp only [StarSubalgebra.coe_toSubalgebra, StarSubalgebra.coe_map, Set.mem_image,
    SetLike.mem_coe, exists_exists_and_eq_and, ne_eq]
  refine ⟨⟨kernel c 1 zero_le_one, kernel_mem _ _ _, rfl⟩, ?_⟩
  simpa [kernel_apply] using hc

/-- One joint measure comparison handles both spatial and radial uniqueness. -/
theorem measures_equal {ν ν' : Measure (Half n)} [IsFiniteMeasure ν] [IsFiniteMeasure ν']
    (h : ∀ c, ν.map (square c) = ν'.map (square c)) : ν = ν' := by
  let : PolishSpace (Set.Ioi (0 : ℝ)) := isOpen_Ioi.polishSpace
  apply ext_of_forall_mem_subalgebra_integral_eq_of_polish (gaussian_separates n)
  intro g hg
  change g ∈ Submodule.span ℝ (generators n) at hg
  induction hg using Submodule.span_induction with
  | mem f hf =>
    obtain ⟨c,s,_,rfl⟩ := hf
    exact gaussian_eq c s (h c)
  | zero => simp
  | add f g _ _ hf hg =>
    simp only [_root_.add_apply, integral_add (f.integrable ν) (g.integrable ν),
      integral_add (f.integrable ν') (g.integrable ν'), hf, hg]
  | smul a f _ hf =>
    simp only [_root_.smul_apply, smul_eq_mul, integral_const_mul, hf]

end
end QBDMathlib.Ch16.Sourced.Balls
