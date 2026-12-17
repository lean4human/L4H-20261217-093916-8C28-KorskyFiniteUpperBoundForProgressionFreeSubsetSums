import Mathlib

/-- No positive-step progression of length `k` lies in the subset sums of `A`.
Each term may come from any subset, including the empty subset. -/
def erdosSarkozySubsetSumsAPFree (k : ℕ) (A : Finset ℕ) : Prop :=
  ¬ ∃ start step : ℕ, 0 < step ∧
    ∀ i : ℕ, i < k → ∃ B : Finset ℕ, B ⊆ A ∧ B.sum id = start + i * step

/-- The least upper endpoint allowing `n` distinct positive generators whose
subset sums avoid a nonconstant `k`-term arithmetic progression. -/
noncomputable def erdosSarkozyAPThreshold (k n : ℕ) : ℕ :=
  sInf {N : ℕ | ∃ A : Finset ℕ,
    A.card = n ∧ A ⊆ Finset.Icc 1 N ∧ erdosSarkozySubsetSumsAPFree k A}

/-- Samuel Korsky, arXiv:2606.24139v1, Theorem 1.3, inequality (1.9). -/
def wishpool_target_prop : Prop :=
  ∀ k p n : ℕ, 3 ≤ k → 3 ≤ p → Nat.Prime p → 1 ≤ n →
    let q := min p k - 1
    let rho := max (q - 1) ((2 * n + q - 1) / q)
    erdosSarkozyAPThreshold k n < 2 * p ^ (rho - 1)
