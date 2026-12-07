/-
Copyright (c) 2026 Ying Chen. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ying Chen
-/
module

public import Erdos740
public import Solution

/-!
# Axiom Audit for `Erdos740` and `Solution`

Verifies that the disproof of Erdős Problem 740 (`Erdos740Challenge.erdos_740`) and its
core supporting theorems in `Erdos740.Disproof` depend solely on standard Lean 4 logical
axioms (`[propext, Classical.choice, Quot.sound]`):
- `0 sorryAx`
- `0 Lean.ofReduceBool` / `0 Lean.trustCompiler` (`0 native_decide`)
- `0` custom axioms
-/

@[expose] public section

#print axioms Erdos740.hostGraph_chromaticCardinal
#print axioms Erdos740.subgraph_chromaticCardinal_le_aleph0
#print axioms Erdos740.not_erdos_740
#print axioms Erdos740Challenge.erdos_740
