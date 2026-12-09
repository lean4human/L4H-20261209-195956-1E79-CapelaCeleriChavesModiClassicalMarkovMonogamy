import Mathlib

open scoped BigOperators

/-- Product of the successive transition matrices from position s to position t. -/
noncomputable def ClassicalMarkovMonogamy.composedTransition
    {α : ℕ → Type*} [∀ t, Fintype (α t)]
    (k : ∀ t, α t → α (t + 1) → ℝ) (s t : ℕ) (h : s ≤ t) : α s → α t → ℝ := by
  classical
  exact Nat.leRecOn (C := fun t => α s → α t → ℝ) h
    (fun {t} u a b => ∑ c, u a c * k t c b) (fun a b => if a = b then 1 else 0)

/-- The law at the destination of a transition. -/
noncomputable def ClassicalMarkovMonogamy.mixture {ι κ : Type*} [Fintype ι]
    (w : ι → ℝ) (q : ι → κ → ℝ) (j : κ) : ℝ :=
  ∑ i, w i * q i j

/-- Joint law of the starting state and the destination of a transition. -/
def ClassicalMarkovMonogamy.mixtureJoint {ι κ : Type*}
    (w : ι → ℝ) (q : ι → κ → ℝ) (z : ι × κ) : ℝ :=
  w z.1 * q z.1 z.2

/-- Mutual information in nats of a finite joint probability mass. -/
noncomputable def ClassicalMarkovMonogamy.mutualInformation {ι κ : Type*}
    [Fintype ι] [Fintype κ] (p : ι × κ → ℝ) : ℝ :=
  ∑ z, p z * Real.log (p z / ((∑ j, p (z.1, j)) * (∑ i, p (i, z.2))))

open ClassicalMarkovMonogamy

/-- The finite-alphabet reading of Conjecture 1, with the empty-sum case at n = 0. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (α : ℕ → Type) [∀ t, Fintype (α t)]
    (p : α 0 → ℝ) (k : ∀ t, α t → α (t + 1) → ℝ),
    ((∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1) →
    (∀ t, t + 1 < 2 * n → (∀ a b, 0 ≤ k t a b) ∧ ∀ a, ∑ b, k t a b = 1) →
    ∀ f : Equiv.Perm (Fin n),
      (∑ i : Fin n, mutualInformation
        (mixtureJoint
          (mixture p (composedTransition k 0 (n - 1 - i.val) (Nat.zero_le _)))
          (composedTransition k (n - 1 - i.val) (n + (f i).val) (by omega)))) ≤
      ∑ i : Fin n, mutualInformation
        (mixtureJoint
          (mixture p (composedTransition k 0 (n - 1 - i.val) (Nat.zero_le _)))
          (composedTransition k (n - 1 - i.val) (n + i.val) (by omega)))
