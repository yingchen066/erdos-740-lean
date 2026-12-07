/-
Copyright (c) 2026 Ying Chen. All rights reserved.
Portions adapted from google-deepmind/formal-conjectures
(Copyright 2025-2026 The Formal Conjectures Authors).
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ying Chen
-/
module

public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
public import Mathlib.Combinatorics.SimpleGraph.Paths
public import Mathlib.Combinatorics.SimpleGraph.Subgraph
public import Mathlib.SetTheory.Cardinal.Order
public import Erdos740

/-!
# Verified Solution for `Challenge.lean` (Erdős Problem 740 Disproof)

Discharges `Erdos740Challenge.erdos_740` from `Erdos740.Disproof` using exclusively
Lean 4's three foundational axioms `[propext, Classical.choice, Quot.sound]`.
-/

@[expose] public section

open scoped Cardinal

namespace Erdos740Challenge

/-- The chromatic cardinal is the minimal number of colors need to color it. In contrast to
`chromaticNumber`, which assigns `⊤ : ℕ∞` to all non-finitely colorable graphs, this definition
returns a `Cardinal` and can therefore distinguish between different infinite chromatic numbers. -/
noncomputable def chromaticCardinal.{u} {V : Type u} (G : SimpleGraph V) : Cardinal :=
  sInf {κ : Cardinal | ∃ (C : Type u) (_ : Cardinal.mk C = κ), Nonempty (G.Coloring C)}

/-- A graph avoids odd cycles of length $\leq r$ if it contains no odd cycles of length at most $r$. -/
def NoShortOddCycle {V : Type*} (G : SimpleGraph V) (r : ℕ) : Prop :=
  ∀ (v : V) (c : G.Walk v v), c.IsCycle → Odd c.length → c.length > r

/--
Disproof of Erdős Problem 740: for every universe `u`, it is NOT the case that every graph `G`
of infinite chromatic cardinal (`ℵ₀ ≤ chromaticCardinal G`) contains, for every `r : ℕ`, a
subgraph `H` of the same chromatic cardinal avoiding all odd cycles of length `≤ r`.
Already at `r = 3` (triangle-free subgraphs), there exists a graph of chromatic cardinal `ℵ₁`
whose every triangle-free subgraph has chromatic cardinal at most `ℵ₀`.
-/
theorem erdos_740.{u} :
    ¬ ∀ (V : Type u) (G : SimpleGraph V),
      (ℵ₀ : Cardinal.{u}) ≤ chromaticCardinal G →
        ∀ (r : ℕ),
          ∃ (H : G.Subgraph), chromaticCardinal H.coe = chromaticCardinal G ∧
            NoShortOddCycle H.coe r :=
  Erdos740.not_erdos_740.{u}

end Erdos740Challenge
