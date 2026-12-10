import Mathlib

/-- Binary weight, OEIS A000120. -/
def A358612.wt (n : Nat) : Nat := (Nat.digits 2 n).sum

/-- OEIS A284005. The successor clause also gives the value at one. -/
def A358612.a : ℕ → ℕ
  | 0 => 1
  | n + 1 => (1 + A358612.wt (n + 1)) * A358612.a ((n + 1) / 2)

/-- The scalar rational recurrence with the extra column zero set to zero. -/
def A358612.T (n k : ℕ) : ℚ :=
  if k = 0 then 0 else
  if k = 1 then 1 else
  if n = 0 then (if k = 2 then 1 else 0) else
  (k : ℚ) * A358612.T (n / 2) k + A358612.T (n / 2) (k - 1) -
    if n % 2 = 0 then
      (A358612.T n (k - 1) + A358612.T (n / 2) (k - 1)) / ((k : ℚ) - 1)
    else 0
termination_by (n, k)
decreasing_by
  all_goals omega

/-- Kurkov's row-edge identity, including row zero. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, A358612.T n (A358612.wt n + 2) =
    (A358612.a n : ℚ) / ((1 + A358612.wt n).factorial : ℚ)
