import Mathlib

def wishpool_target_prop : Prop :=
  let h (m : ℕ) : ℝ :=
    ((m.divisors.sum (fun d => d) : ℕ) : ℝ) / (m : ℝ)
  ∀ N : ℕ, ∃ n : ℕ,
    N < n ∧ h (n.factorial + 1) < h ((n + 1).factorial + 1)
