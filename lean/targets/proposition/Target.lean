import Mathlib

open scoped Classical in
/-- For each positive edge-density lower bound, all sufficiently large graphs
with no octahedron subgraph have independence number at least a fixed positive
fraction of their vertex count. -/
def wishpool_target_prop : Prop :=
  ∀ δ : ℝ, 0 < δ →
    ∃ (c : ℝ) (N : ℕ), 0 < c ∧
      ∀ n : ℕ, N ≤ n →
        ∀ G : SimpleGraph (Fin n),
          SimpleGraph.Free
            (SimpleGraph.completeMultipartiteGraph (fun _ : Fin 3 => Fin 2)) G →
          δ * (n : ℝ) ^ 2 ≤ (G.edgeFinset.card : ℝ) →
          c * (n : ℝ) ≤ (G.indepNum : ℝ)
