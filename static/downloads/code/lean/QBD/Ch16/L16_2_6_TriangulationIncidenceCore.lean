module
public import QBD.Ch16.Defs
@[expose] public section

namespace QBD.Ch16

theorem triangulation_incidence (faces : List F) (edges : List E) (inc : F → E → Bool)
    (hf : ∀ f ∈ faces, edges.countP (inc f) = 3)
    (he : ∀ e ∈ edges, faces.countP (fun f => inc f e) = 2) :
    3 * faces.length = 2 * edges.length := by
  have h := sumOver_swap faces edges (fun f e => if inc f e then 1 else 0)
  simp only [sumOver_countP] at h
  rw [sumOver_congr faces hf, sumOver_congr edges he, sumOver_const, sumOver_const] at h
  omega

theorem sphere_vertex_count {V E F : Nat} (hInc : 3 * F = 2 * E)
    (hEuler : V + F = E + 2) : 2 * V = F + 4 ∧ F % 2 = 0 ∧ V = F / 2 + 2 := by
  omega

end QBD.Ch16
