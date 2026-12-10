import Mathlib

/-- The entries in row i of Kimberling's array. -/
def KimberlingFirstOccurrence.row (i : ℕ) : Set ℕ :=
  {N | ∃ k : ℕ, 1 ≤ k ∧ N = ⌊(k : ℝ) * Real.goldenRatio ^ i⌋₊}

/-- The Lucas numbers with initial values 2 and 1. -/
def KimberlingFirstOccurrence.lucas : ℕ → ℕ
  | 0 => 2
  | n + 1 => Nat.fib n + Nat.fib (n + 2)

/-- Each row containing N has index at most N. -/
noncomputable def KimberlingFirstOccurrence.occurrences (N : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 N).filter (fun i => N ∈ KimberlingFirstOccurrence.row i)).card

/-- Ashburn, arXiv:2610.05776v1, Conjecture 15. -/
def wishpool_target_prop : Prop :=
  ∀ v : ℕ, 2 ≤ v →
    KimberlingFirstOccurrence.occurrences (KimberlingFirstOccurrence.lucas (4 * v - 5)) = v ∧
    ∀ N : ℕ, 1 ≤ N → N < KimberlingFirstOccurrence.lucas (4 * v - 5) →
      KimberlingFirstOccurrence.occurrences N ≠ v
