-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.KimberlingArrayFirstOccurrence

private theorem lucas_eq (n : ℕ) :
    KimberlingFirstOccurrence.lucas n = D5.S1.Recurrence.KimberlingArray.lucas n := by
  cases n with
  | zero => exact D5.S1.Recurrence.KimberlingArray.lucas_zero.symm
  | succ n => exact (D5.S1.Recurrence.KimberlingArray.lucas_succ n).symm

theorem wishpool_solution : wishpool_target_prop := by
  intro v hv
  change D5.S1.Recurrence.KimberlingArray.a (KimberlingFirstOccurrence.lucas (4 * v - 5)) = v ∧
    ∀ N : ℕ, 1 ≤ N → N < KimberlingFirstOccurrence.lucas (4 * v - 5) →
      D5.S1.Recurrence.KimberlingArray.a N ≠ v
  rw [lucas_eq]
  exact D5.S1.Recurrence.KimberlingArray.result v hv
