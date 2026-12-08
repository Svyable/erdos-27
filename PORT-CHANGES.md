# Build changes made in the port

The files under `Solution/` are copies of Boris Alexeev's lean-proofs repository at commit
8822f7ddef30fadbd92e1c6ab4ed897af356af5e (Lean and Mathlib v4.33.0), given the `module` header and
renamed under `Solution.` by `scripts/` (see each file's notice). To build against Mathlib
v4.35.0-rc2, the lines below were changed. Every change swaps a lemma for its renamed equivalent
in the newer Mathlib; no statement, definition or proof strategy changed.

In Mathlib v4.35.0-rc2 the unprimed `Finset` product lemmas (`prod_le_prod`, `one_le_prod`,
`prod_le_one`, and the `subset` variants) are the ordered-monoid versions; the ordered-semiring
versions used on `ℝ` are the `₀` lemmas. `measurable_pi_lambda` became `Measurable.of_eval`.

| File | Line | Change |
|---|---|---|
| Solution/UnitFractions/ForMathlib/Misc.lean | 125 | `one_le_prod`: proof `simpa using Finset.one_le_prod …` replaced by `Finset.prod_induction` with `one_le_mul_of_one_le_of_one_le` (the lemma's statement is unchanged) |
| Solution/UnitFractions/ForMathlib/BasicEstimates.lean | 122 | `Finset.one_le_prod` → `Finset.one_le_prod₀` |
| Solution/UnitFractions/ForMathlib/BasicEstimates.lean | 986 | `Finset.prod_le_prod_of_subset_of_one_le` → `…_one_le₀` |
| Solution/UnitFractions/ForMathlib/BasicEstimates.lean | 1000 | `Finset.prod_le_prod_of_subset_of_le_one` → `…_le_one₀` |
| Solution/UnitFractions/ForMathlib/BasicEstimates.lean | 1012 | `Finset.prod_le_prod` → `Finset.prod_le_prod₀` |
| Solution/UnitFractions/ForMathlib/BasicEstimates.lean | 2911 | `Finset.prod_le_prod` → `Finset.prod_le_prod₀` |
| Solution/ErdosProblems/Erdos277.lean | 329 | `measurable_pi_lambda _` → `Measurable.of_eval` |
| Solution/ErdosProblems/Erdos277.lean | 616 | `Finset.prod_le_one` → `Finset.prod_le_one₀` |
| Solution/ErdosProblems/Erdos277.lean | 1008 | `Finset.prod_le_prod` → `Finset.prod_le_prod₀` |
| Solution/ErdosProblems/Erdos27.lean | 1109 | `Finset.prod_le_prod` → `Finset.prod_le_prod₀` |

Deprecation warnings (for example `if_pos`, `push_neg`) were left as they are.
