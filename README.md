# Erdős Problem 27: no fixed ratio C admits ε-almost covering systems with moduli in [N, CN]

**Label: unconditional classical formalization (port) — not novel mathematics,
not statement-only, not conditional, not a reduction.**

Erdős Problem 27 asks whether there is a constant C > 1 such that for every ε > 0 and every N >= 1 there is a system of congruences with distinct moduli in [N, CN] covering all integers except a set of density at most ε. Filaseta, Ford, Konyagin, Pomerance and Yu proved that the answer is no. This project contains a Lean proof of that negative answer. The Lean proof is Boris Alexeev's formalisation from his lean-proofs repository, ported without mathematical change to a current Lean and Mathlib.

## Scope

Formalized: the negation of the positive assertion of Erdős Problem 27, as the theorem Erdos27.erdos_27. Not formalized: the other results of the source paper.

The registered theorem is `Erdos27.erdos_27` (see `comparator.json`).
`Challenge.lean` is the statement and its definitions verbatim from Boris
Alexeev's [plby/lean-proofs](https://github.com/plby/lean-proofs) formalisation
at commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`, with the proof replaced
by `sorry` as the Palomar comparator layout requires; `Solution/` is the port
of that proof to Lean/Mathlib `v4.35.0-rc2`, with every build change listed in
`PORT-CHANGES.md`. No statement and no definition was changed in the port.

Note: `google-deepmind/formal-conjectures` has no
`FormalConjectures/ErdosProblems/27.lean` file (checked against upstream
`main`, December 2026), so there is no formal-conjectures statement to
byte-match; the statement here is Alexeev's, for
[Erdős Problem 27](https://www.erdosproblems.com/27).

Attribution and provenance are recorded in `formalization.yaml`: the Lean
proof is Boris Alexeev's (AI-generated, as recorded there), the underlying
mathematics is the cited literature result, and this repository is only the
port and packaging. License: Apache-2.0 (see `LICENSE`).

## Verify

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build Solution
```

CI (`.github/workflows/ci.yml`) builds `Solution` and audits
`#print axioms Erdos27.erdos_27`, requiring only the standard axioms
`propext`, `Classical.choice`, `Quot.sound` and no `sorry`.
