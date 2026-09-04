/-
Copyright (c) 2026 Millennium Research. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Millennium Research (Ibrahim Mian, Shayaan Siddique)
-/

import Erdos647

/-!
# Proved solution — Erdős Problem 647, certified to 10⁸

This module is import-only. The substantive formalization is the `decanus`
project, pinned in `lakefile.toml` at revision
`f477e5c3feea9ba66201653a326c6235041a74e1`, and the advertised declaration is

  `Erdos647.erdos647_no_solution_upto_1e8`   (`Erdos647/Headline.lean`)

## How the proof is structured

* `Erdos647/Defs.lean` — the witness format and its `Bool` checkers. A witness
  for cover position `C` is an offset `d` and a list of prime-power pairs
  dividing `m = C - d`, certifying `τ(m) ≥ ∏ (e + 1)`. Every prime in a pair is
  below `1024` and is checked prime by eleven trial divisions, so no primality
  certificates are needed.
* `Erdos647/TauLower.lean` — soundness of that divisor-count lower bound.
* `Erdos647/Chain.lean` — a chain of witnesses covers an interval: a witness
  with certified bound `t` kills every `n ∈ [m+1, m+t-3]`.
* `Erdos647/Cert.lean`, `Erdos647/Cert1E8.lean` — the generated certificates,
  each chunk discharged by a single `decide` against `chainOk`.
* `Erdos647/Bridge.lean` — converts a killed `n` into the negation of the
  upstream predicate.

## Axioms

The `decanus` repository carries its own whole-library audit in
`Erdos647/AxiomAudit.lean`, which walks every module under `Erdos647.*`,
recomputes each axiom closure from the compiled environment, and refuses to
compile unless every theorem depends on at most `propext`, `Classical.choice`
and `Quot.sound`. `sorryAx` and the `native_decide` axioms lie outside that
set, so either would fail the file by construction.
-/
