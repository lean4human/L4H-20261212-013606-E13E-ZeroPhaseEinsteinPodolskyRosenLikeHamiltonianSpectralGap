import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n : ℕ, 2 ≤ n → ∀ G : SimpleGraph (Fin n), G.Connected →
      ∀ s : ℝ, 0 ≤ s → s < 1 →
        let amplitude : Fin 2 → Fin 2 → ℂ := fun a b =>
          if a = 0 ∧ b = 0 then 1 else if a = 1 ∧ b = 1 then (s : ℂ) else 0
        let hamiltonian : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ := fun y x =>
          -(Finset.univ.sum fun p : Fin n =>
            Finset.univ.sum fun q : Fin n =>
              if p < q ∧ G.Adj p q ∧
                  (∀ k : Fin n, k ≠ p → k ≠ q → y k = x k) then
                amplitude (y p) (y q) * amplitude (x p) (x q)
              else 0)
        ∃ h : hamiltonian.IsHermitian,
          let eigenvalues := (Finset.univ.val.map h.eigenvalues).sort (· ≤ ·)
          let gap := eigenvalues.getD 1 0 - eigenvalues.getD 0 0
          let isStar : Prop :=
            ∃ center : Fin n, ∀ p q : Fin n,
              G.Adj p q ↔ p ≠ q ∧ (p = center ∨ q = center)
          1 - s ^ 2 ≤ gap ∧ (3 ≤ n → isStar → gap = 1 - s ^ 2)
