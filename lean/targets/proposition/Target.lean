import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset

private theorem kurkovA396981UpperExists (q : ℕ) : ∃ s : ℕ, 2 * q ≤ s * (s + 1) := by
  refine ⟨2 * q, ?_⟩
  nlinarith

-- OEIS A002024 at positive indices, with the least triangular bound as its definition.
private def kurkovA396981Index (q : ℕ) : ℕ := Nat.find (kurkovA396981UpperExists q)

private def kurkovA396981IsArray (A : ℕ → ℕ → ℕ) : Prop :=
  (∀ q, A 0 q = 1) ∧
  (∀ n, 1 ≤ n → A n 0 = 0) ∧
  ∀ n q, 1 ≤ n → 1 ≤ q →
    A n q = A n (q - kurkovA396981Index q) +
      (n + kurkovA396981Index q - 1) * A (n - 1) q

def wishpool_target_prop : Prop :=
  (∃ A : ℕ → ℕ → ℕ, kurkovA396981IsArray A) ∧
  ∀ A : ℕ → ℕ → ℕ, kurkovA396981IsArray A → ∀ n k : ℕ, 1 ≤ k →
    (A n (k + kurkovA396981Index k + 1) : ℚ) =
      ∑ j ∈ range (n + 1), (A j k : ℚ) *
        ((n + kurkovA396981Index k).factorial : ℚ) /
        ((kurkovA396981Index k + j).factorial : ℚ)
