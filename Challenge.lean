/-
Copyright (c) 2026 Millennium Research. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Millennium Research (Ibrahim Mian, Shayaan Siddique)
-/

import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.Divisors
import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# Advertised statement — Erdős Problem 647, certified to 10⁸

Erdős asked whether there is any `n > 24` with

  `max_{m < n} (m + τ(m)) ≤ n + 2`,

where `τ` counts divisors. `n = 24` is the one value known to work. The
question is open.

This file advertises a **bounded exclusion**: no such `n` exists in the range
`(24, 10⁸]`. It does not resolve the problem, and it makes no claim about
`n > 10⁸`.

## Reading the statement

The inner expression is written exactly as `google-deepmind/formal-conjectures`
writes it in `FormalConjectures/ErdosProblems/647.lean` (commit
`c252a41054125b5fd9c8356e2137cd9b55337657`), so that this exclusion refutes the
same predicate the upstream repository poses:

  `⨆ m : Fin n, ↑m + σ 0 m ≤ n + 2`

Here `σ 0` is the divisor-counting function and the supremum runs over
`m ∈ {0, …, n-1}`. The supremum is taken over the natural-number values
`↑m + σ 0 m` and then compared with `n + 2`; it is not a supremum of
propositions. The two readings are not interchangeable — under the other one
the statement below would be false, since `m = 0` gives `0 + σ 0 0 = 0 ≤ n + 2`.

## Scope

`σ 0 0 = 0` in Mathlib, since `Nat.divisors 0 = ∅`. Nothing in the statement
depends on that convention: the claim is a negation over the whole range.
-/

namespace Erdos647

open ArithmeticFunction ArithmeticFunction.sigma

/-- No solution to Erdős Problem 647 exists in `(24, 10^8]`: for every `n` in
that range, the maximum of `m + τ(m)` over `m < n` exceeds `n + 2`. -/
theorem erdos647_no_solution_upto_1e8 :
    ∀ n : ℕ, 24 < n → n ≤ 100000000 →
      ¬ (⨆ m : Fin n, ↑m + σ 0 m ≤ n + 2) := by
  sorry

end Erdos647
