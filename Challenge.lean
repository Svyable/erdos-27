/- Original license: Apache 2.0. Note: This file has been modified. -/
/-
Copyright (c) 2026 Boris Alexeev. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: OpenAI Codex
-/
/-
EXCERPT, MODIFIED. Excerpts of
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos27.lean
(Boris Alexeev's lean-proofs repository, Apache 2.0): the structure and definitions used by the
statement of `Erdos27.erdos_27`, and that statement, verbatim, with their docstrings. Changes:
everything else is left out; the proof of the theorem is replaced by `sorry`; the `module` header, the
import, this notice and the module docstring below are new.
-/

module

public import Mathlib

/-!
# Erdős Problem 27: the statement

Erdős asked whether there is a constant `C > 1` such that, for every `ε > 0` and every `N ≥ 1`, some
system of congruences with distinct moduli in `[N, C N]` covers all integers except a set of density
at most `ε`. Filaseta, Ford, Konyagin, Pomerance and Yu proved that the answer is no; the statement
below is that negative answer.
-/

@[expose] public section

open Filter MeasureTheory ProbabilityTheory Set
open scoped BigOperators ENNReal

namespace Erdos27

noncomputable section

attribute [local instance] Classical.propDecidable

/-- A finite system with one residue class for every member of a finset of
moduli.  Using a finset makes distinctness of the moduli definitional. -/
structure ResidueSystem where
  moduli : Finset ℕ
  residue : (n : ℕ) → ZMod n
  modulus_pos : ∀ n ∈ moduli, 0 < n

/-- The common period of a residue system. -/
def ResidueSystem.period (A : ResidueSystem) : ℕ := A.moduli.lcm id

/-- The integers missed by every congruence in the system. -/
def ResidueSystem.uncovered (A : ResidueSystem) : Set ℤ :=
  {z | ∀ n ∈ A.moduli, (z : ZMod n) ≠ A.residue n}

/-- Natural representatives of the uncovered residue classes in one common
period.  Keeping the representatives in `Finset.range` makes the connection
with the periodic-density lemma definitional. -/
def ResidueSystem.uncoveredMod (A : ResidueSystem) : Finset ℕ :=
  (Finset.range A.period).filter fun x => (x : ℤ) ∈ A.uncovered

/-- The exact rational density of the periodic uncovered set. -/
def ResidueSystem.uncoveredDensity (A : ResidueSystem) : ℝ :=
  (A.uncoveredMod.card : ℝ) / A.period

/-- Bounds saying that every modulus lies in the closed interval
`[N, C * N]`. -/
def ResidueSystem.InWindow (A : ResidueSystem) (C : ℝ) (N : ℕ) : Prop :=
  ∀ n ∈ A.moduli, N ≤ n ∧ (n : ℝ) ≤ C * N

/-- Exact formalization of an `ε`-almost covering system in the requested
multiplicative interval. -/
def IsEpsilonAlmostCovering (C : ℝ) (N : ℕ) (ε : ℝ) : Prop :=
  ∃ A : ResidueSystem, A.InWindow C N ∧ A.uncoveredDensity ≤ ε

/-- The literal positive assertion asked in Erdős Problem 27. -/
def Erdos27Question : Prop :=
  ∃ C : ℝ, 1 < C ∧
    ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, 1 ≤ N →
      IsEpsilonAlmostCovering C N ε

/-- **Erdős Problem 27.** The answer is no. -/
theorem erdos_27 : ¬ Erdos27Question := by
  sorry

end

end Erdos27
