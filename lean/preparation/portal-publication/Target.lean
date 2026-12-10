import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped Classical

/- Grid count definitions adapted from TrureTuring, revision 1161e97e2525bf5f234321685d4420c8c52f30a4.
   D5/S1/Words/Patterns/GridNoLeafSubgraphRecurrence.lean -/

/-- Canonical labels for the unordered nearest-neighbour edges of a `3 x n` grid. -/
abbrev A301976Recurrence.Edge (n : ℕ) :=
  {p : Fin n × Fin 5 // p.2.val < 2 ∨ p.1.val + 1 < n}

noncomputable instance A301976Recurrence.instFintypeEdge (n : ℕ) :
    Fintype (A301976Recurrence.Edge n) :=
  Fintype.ofFinset (p := {p : Fin n × Fin 5 | p.2.val < 2 ∨ p.1.val + 1 < n})
    ((Finset.univ : Finset (Fin n × Fin 5)).filter
      (fun p ↦ p.2.val < 2 ∨ p.1.val + 1 < n))
    (by intro p; simp)

/-- Every canonical grid-edge label occurs exactly once. -/
noncomputable def A301976Recurrence.gridEdges (n : ℕ) :
    Finset (A301976Recurrence.Edge n) := Finset.univ

/-- The number of selected grid edges incident to a vertex. -/
noncomputable def A301976Recurrence.degree {n : ℕ}
    (H : Finset (A301976Recurrence.Edge n)) (x : Fin 3 × Fin n) : ℕ :=
  (H.filter fun e ↦
    if hk : e.1.2.val < 2 then
      x = (⟨e.1.2.val, by omega⟩, e.1.1) ∨
        x = (⟨e.1.2.val + 1, by omega⟩, e.1.1)
    else
      x = (⟨e.1.2.val - 2, by omega⟩, e.1.1) ∨
        x = (⟨e.1.2.val - 2, by omega⟩, ⟨e.1.1.val + 1, by omega⟩)).card

/-- A spanning edge-subgraph has no leaf; isolated vertices are allowed. -/
def A301976Recurrence.NoLeaf {n : ℕ} (H : Finset (A301976Recurrence.Edge n)) : Prop :=
  ∀ x : Fin 3 × Fin n, A301976Recurrence.degree H x ≠ 1

/-- The literal number of no-leaf spanning edge-subgraphs of the `3 x n` grid. -/
noncomputable def A301976Recurrence.a (n : ℕ) : ℕ :=
  ((A301976Recurrence.gridEdges n).powerset.filter (A301976Recurrence.NoLeaf (n := n))).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 < n →
    (A301976Recurrence.a n : ℤ) =
      12 * A301976Recurrence.a (n - 1) - 6 * A301976Recurrence.a (n - 2) -
        20 * A301976Recurrence.a (n - 3) - 5 * A301976Recurrence.a (n - 4)
