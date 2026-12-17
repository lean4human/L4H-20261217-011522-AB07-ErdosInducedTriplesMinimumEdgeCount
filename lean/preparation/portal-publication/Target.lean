import Mathlib

open scoped Classical in
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    IsLeast
      {m : ℕ | ∃ G : SimpleGraph (Fin n), G.edgeFinset.card = m ∧
        ∀ s : Finset (Fin n), s.card = 3 →
          ∃ v : s, 1 ≤ (G.induce (s : Set (Fin n))).degree v}
      (n.choose 2 - n ^ 2 / 4)
