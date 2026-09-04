# decanus-palomar

Palomar submission surface for one theorem from
[`decanus`](https://github.com/ibrahimmian36/decanus):

> **`Erdos647.erdos647_no_solution_upto_1e8`** — no solution to Erdős Problem
> 647 exists in `(24, 10^8]`.

Erdős asked whether any `n > 24` satisfies `max_{m < n}(m + τ(m)) ≤ n + 2`.
`n = 24` works; the question is open. This is a **bounded exclusion** over
`(24, 10^8]`. It does not resolve the problem.

* `Challenge.lean` — the statement, on Mathlib alone.
* `Solution.lean` — import-only; the development is `decanus`, pinned at
  `f477e5c3feea9ba66201653a326c6235041a74e1`.
* `comparator.json` — permitted axioms are `propext`, `Quot.sound`,
  `Classical.choice`, with NanoDa replay enabled.

The paper reports a further rung at `10^9`. That certificate is roughly 260 MB
of generated Lean and ships as a release asset rather than in git, so it lies
outside the pinned commit and is deliberately **not** part of this entry.

Paper: [arXiv:2608.17880](https://arxiv.org/abs/2608.17880) ·
Artifacts: [doi:10.5281/zenodo.21996019](https://doi.org/10.5281/zenodo.21996019)
