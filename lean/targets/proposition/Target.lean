import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Analysis.Complex.Basic

open Finset Complex
open scoped Classical

/-- Definition 2.1, evaluated at complex arguments. The empty clique contributes 1. -/
noncomputable def faalCliqueEval {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (B : Finset V) (x y : ℂ) : ℂ := by
  exact ∑ K ∈ (Finset.univ : Finset V).powerset.filter (fun (K : Finset V) => G.IsClique (K : Set V)),
    x ^ K.card * y ^ (K ∩ B).card

/-- Bivariate real stability in Definition 2.4. -/
def FaalRealStable (f : ℂ → ℂ → ℂ) : Prop :=
  (∃ x y, f x y ≠ 0) ∧ ∀ x y, 0 < x.im → 0 < y.im → f x y ≠ 0

/-- Vertex deletion connectivity in Definition 4.2. -/
def FaalVertexDeletionConnected {V : Type} [Fintype V] (G : SimpleGraph V) (r : ℕ) : Prop :=
  ∀ S : Finset V, S.card < r → (G.induce {v | v ∉ S}).Connected

/-- An edge between nonconsecutive positions of a cycle, excluding its closing edge. -/
def FaalHasChord {V : Type} {G : SimpleGraph V} {v : V} (p : G.Walk v v) : Prop :=
  ∃ i j : Fin p.length, i.val + 1 < j.val ∧
    ¬(i.val = 0 ∧ j.val + 1 = p.length) ∧ G.Adj (p.getVert i) (p.getVert j)

/-- Every cycle of length at least four has a chord, as in the text on page 9. -/
def FaalChordal {V : Type} (G : SimpleGraph V) : Prop :=
  ∀ v (p : G.Walk v v), p.IsCycle → 4 ≤ p.length → FaalHasChord p

/-- The existence question in Section 7, Open Problem 1, second sentence. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    ∃ (V : Type) (_ : Fintype V) (_ : DecidableEq V) (G : SimpleGraph V) (B : Finset V),
      FaalVertexDeletionConnected G r ∧ G.CliqueFree (r + 3) ∧
        ¬FaalChordal G ∧ ¬FaalRealStable (faalCliqueEval G B)
