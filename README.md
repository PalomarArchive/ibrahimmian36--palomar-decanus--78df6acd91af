# decanus-palomar

Palomar submission surface for one theorem from
[`decanus`](https://github.com/ibrahimmian36/decanus), pinned at
`f477e5c3feea9ba66201653a326c6235041a74e1`.

## The compared theorem

**`Erdos647.erdos647_no_solution_upto_1e8`**

```lean
∀ n : ℕ, 24 < n → n ≤ 100000000 → ¬ (⨆ m : Fin n, ↑m + σ 0 m ≤ n + 2)
```

In plain language: Erdős asked whether any `n > 24` satisfies
`max_{m < n}(m + τ(m)) ≤ n + 2`, where `τ` counts divisors. This theorem says
no such `n` lies in `(24, 10⁸]`. Every `n` in that range has some `m < n` with
`m + τ(m)` exceeding `n + 2`.

**Reading the supremum.** The `⨆` is over the natural-number values
`↑m + σ 0 m`, compared with `n + 2`; it is not a supremum of propositions. The
two readings are not interchangeable, and under the other one this theorem
would be false, since `m = 0` gives `0 + σ 0 0 = 0 ≤ n + 2`. The expression is
written exactly as `google-deepmind/formal-conjectures` writes it, so that the
exclusion refutes the same predicate that repository poses.

## Scope, assumptions and limitations

* **Bounded, not a resolution.** The claim covers `(24, 10⁸]` only. Erdős
  Problem 647 remains open.
* **Permitted axioms.** `propext`, `Classical.choice`, `Quot.sound` — the Lean
  standard three, and nothing else. `decanus` enforces this mechanically in
  `Erdos647/AxiomAudit.lean`, which walks every module under `Erdos647.*`,
  recomputes each axiom closure from the compiled environment, and fails the
  build on anything outside that set. `sorryAx` and the `native_decide` axioms
  lie outside it, so neither can appear.
* **A degenerate case.** Mathlib totalizes `Nat.divisors` with
  `Nat.divisors 0 = ∅`, so `σ 0 0 = 0`. Nothing in the claim turns on that
  convention: the statement is a negation over the whole range, and `m = 0` is
  one of the values the supremum ranges over in every instance.
* **Mismatch with the cited paper.** The paper reports a further rung at `10⁹`,
  resting on 6,685,922 witnesses. That certificate is roughly 260 MB of
  generated Lean and ships as a release asset rather than in git, so it lies
  outside any pinned commit and is **not** part of this entry. What is
  advertised here is strictly the `10⁸` rung.

## What is original, and what is not

The problem is Erdős's. The formal expression of the predicate is taken from
`formal-conjectures` so the two are comparable. Original here: the witness
format and its kernel-evaluable `Bool` checkers, the divisor-count soundness
argument, the chain construction, the bridge from a killed `n` to the negation
of the upstream predicate, and the certificates themselves.

**Relation to previous formalisations.** `formal-conjectures` states
`erdos_647` with `sorry`; it poses the question and does not answer it. We are
not aware of a prior formalization that excludes any range. This entry supplies
one for `(24, 10⁸]` and leaves the question open.

## Production and review

The Lean development was written and proved by the authors. The certificate is
machine-generated: a Python generator emits the witness chain and a separate
pure-Python implementation replays every witness before the chunks are written
out as Lean. No proof step is closed by an automated prover. The development
was verified from source on two independent toolchains, gcc and clang, with the
raw results of both legs archived at the Zenodo DOI below. There has been no
external peer review of the formalization.

## Files

* `Challenge.lean` — the advertised statement, on Mathlib alone.
* `Solution.lean` — import-only; the development is the pinned `decanus`.
* `comparator.json` — one theorem, the three permitted axioms, NanoDa enabled.
* `formalization.yaml` — metadata, sources and disclosures.

## Licence

Apache-2.0, in `LICENSE`, matching `decanus`.

---

Paper: [arXiv:2608.17880](https://arxiv.org/abs/2608.17880) ·
Artifacts: [doi:10.5281/zenodo.21996019](https://doi.org/10.5281/zenodo.21996019)
