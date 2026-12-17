import Mathlib

def wishpool_target_prop : Prop :=
  let κ : Ordinal.{0} := Cardinal.continuum.ord
  ∀ (β : Ordinal.{0}) (n : ℕ), β.card ≤ Cardinal.aleph0 → 2 ≤ n →
    ∀ (color : {triple : Finset κ.ToType // triple.card = 3} → Bool),
      (∃ embed : β.ToType ↪o κ.ToType,
        ∀ triple, (triple.val : Set κ.ToType) ⊆ Set.range embed → color triple = false) ∨
      (∃ blue : Finset κ.ToType, blue.card = n ∧
        ∀ triple, triple.val ⊆ blue → color triple = true)
