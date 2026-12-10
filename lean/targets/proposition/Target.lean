import Mathlib

structure WisemanPartialPartition (n : ℕ) where
  carrier : Set (Fin n)
  blocks : Setoid carrier

def WisemanPartialPartition.SameBlock {n : ℕ}
    (p : WisemanPartialPartition n) (i j : Fin n) : Prop :=
  ∃ (hi : i ∈ p.carrier) (hj : j ∈ p.carrier), p.blocks ⟨i, hi⟩ ⟨j, hj⟩

def wisemanNoConsecutive {n : ℕ} (p : WisemanPartialPartition n) : Prop :=
  ∀ (i : ℕ) (h : i + 1 < n), ¬ p.SameBlock ⟨i, by omega⟩ ⟨i + 1, h⟩

def wisemanTripleCondition {n : ℕ} (s : Setoid (Fin (n + 1))) : Prop :=
  ∀ (i : ℕ) (h : i + 2 < n + 1), s ⟨i, by omega⟩ ⟨i + 2, h⟩ →
    s ⟨i, by omega⟩ ⟨i + 1, by omega⟩

abbrev WisemanLeft (n : ℕ) := {p : WisemanPartialPartition n // wisemanNoConsecutive p}

abbrev WisemanRight (n : ℕ) := {s : Setoid (Fin (n + 1)) // wisemanTripleCondition s}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Nat.card (WisemanLeft n) = Nat.card (WisemanRight n)
