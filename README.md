# Formalized Disproof of Erdős Problem 740 in Lean 4

Machine-checked Lean 4 (`v4.36.0` + Mathlib4 `fc4f59e5`) formalization of a negative answer to **Erdős Problem 740**, matching `FormalConjectures/ErdosProblems/740.lean` verbatim with `0 sorry`, `0` custom axioms, and `0 native_decide`.

## Target Statement

In `Challenge.lean` (Mathlib-only imports), `chromaticCardinal` and `NoShortOddCycle` are copied verbatim from `FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean` and `FormalConjectures/ErdosProblems/740.lean` in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures):

```lean
theorem erdos_740.{u} :
    ¬ ∀ (V : Type u) (G : SimpleGraph V),
      (ℵ₀ : Cardinal.{u}) ≤ chromaticCardinal G →
        ∀ (r : ℕ),
          ∃ (H : G.Subgraph), chromaticCardinal H.coe = chromaticCardinal G ∧
            NoShortOddCycle H.coe r
```

## Proof Overview (`Erdos740/Disproof.lean`)

This repository is an independent, streamlined source-based Lean 4 (`v4.36.0`) formalization of **Johan Land's** (6 September 2026) elementary sequence-tree counterexample ([`beetree/math_erdos_740`](https://github.com/beetree/math_erdos_740), which already contains Land's own Lean 4.34.0-rc2 `Type 0` formalization):

1. **Sequence-tree host graph (`SeqTree`, `hostGraph`)**: Vertices are injective sequences `t : α → ℕ` indexed by countable ordinals `α : OmegaOne.{u}` (`(Ordinal.omega 1 : Ordinal.{u}).ToType`, of cardinality `ℵ₁`), padded with `0` for `β ≥ α`. Two vertices are adjacent in `hostGraph` iff one is a strict prefix of the other (`IsPrefix`).
2. **Exact chromatic cardinal (`hostGraph_chromaticCardinal : chromaticCardinal hostGraph = ℵ₁`)**:
   - *Upper bound*: mapping each sequence `t` to its length `t.len : OmegaOne` is a proper coloring (`heightColoring`).
   - *Lower bound*: any proper `ℕ`-coloring `c` induces by well-founded transfinite recursion (`WellFounded.fix wellFounded_lt`) an injective diagonal sequence `diag c : OmegaOne → ℕ`, contradicting `#OmegaOne = ℵ₁ > ℵ₀`.
3. **Countable chromatic number of every triangle-free subgraph (`subgraph_chromaticCardinal_le_aleph0`)**: For any triangle-free subgraph `H : hostGraph.Subgraph`, assigning `t ↦ some (t.val w.len)` for a chosen `H`-adjacent strict prefix `w ≺ t` (or `none` if none exists) yields a proper `Option ℕ` coloring — two adjacent vertices `s ≺ t` receiving the same `some n` force `w_s = w_t` by injectivity of `t`, creating a triangle `{w_s, s, t}` in `H`.
4. **Refutation (`not_erdos_740`)**: Bridging `NoShortOddCycle H.coe 3` to `H.coe.CliqueFree 3` via `SimpleGraph.is3Clique_iff_exists_cycle_length_three` gives `ℵ₁ ≤ ℵ₀`, contradiction.

## Attribution & Context

- **Primary proof & prior formalization**: Johan Land, *A sequence-tree obstruction to preserving uncountable chromatic number* (subtitle: *A counterexample to Erdős Problem 740*, 6 September 2026; manuscript and prior Lean 4.34.0-rc2 `Type 0` formalization at [`github.com/beetree/math_erdos_740`](https://github.com/beetree/math_erdos_740)). No mathematical originality is claimed for the proof; this repository provides an independent Palomar-packaged Lean 4.36.0 formalization uniformly across all universes `u`.
- **Problem statement**: Paul Erdős, *On the combinatorial problems which I would most like to see solved*, Combinatorica 1 (1981), 25–42; [Erdős Problems #740](https://www.erdosproblems.com/740).
- **Related literature**: Nathan Bowler and Max Pitz, *A Note on Uncountably Chromatic Graphs*, Electron. J. Combin. 32(1) (2025), #P1.23 ([`doi:10.37236/13359`](https://doi.org/10.37236/13359)); Péter Komjáth and Saharon Shelah, *Forcing constructions for uncountably chromatic graphs*, J. Symbolic Logic 53(3) (1988), 696–707.

## Build & Verification

```bash
lake --wfail build Erdos740 Solution
lake build Challenge
lake env lean -DwarningAsError=true AxiomAudit.lean
```

All exported theorems depend strictly on Lean 4's three standard axioms `[propext, Classical.choice, Quot.sound]` (recorded in [`AXIOM_AUDIT.log`](AXIOM_AUDIT.log)).

## License

Apache License 2.0 ([`LICENSE`](LICENSE)).
