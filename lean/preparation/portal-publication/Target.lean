import Mathlib

/-- For each distinct prime divisor of n, sum its largest power at most n. -/
def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- The second existential question after Theorem 2 on printed page 115. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 0 < n ∧ 2 ≤ n.primeFactors.card ∧ erdos878PrimePowerSum n = n
