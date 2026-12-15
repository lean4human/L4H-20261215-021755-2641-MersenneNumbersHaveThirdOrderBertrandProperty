import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k →
    ∃ partition : (Fin k × Fin 3) ≃ Fin (3 * k),
      ∀ group : Fin k,
        Nat.Prime (Finset.univ.sum fun slot : Fin 3 =>
          (2 : ℕ) ^ ((partition (group, slot)).val + 1) - 1)
