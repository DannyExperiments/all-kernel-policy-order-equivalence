# Lean certificate

**Two-state kernel reversal**

For the two advantage numerators 2n−d and 3n−d at a positive-denominator rational kernel probability n/d, Lean characterizes the strict reversal region, proves agreement at both endpoints, and checks opposite signs for n/d = 2/5.

The occupancy reduction and the general all-kernel policy-order criterion are proved in the paper.

The principal checked declaration is `DeterministicKernelTest.interior_reversal`. See [Two exact examples](../paper/manuscript.tex#L81) in the manuscript. [Lean source](Q717.lean) · [Verification workflow](../.github/workflows/lean.yml)

Replay with Lean 4.30.0 and its standard library from the repository root.

```sh
lean -DwarningAsError=true formalization/Q717.lean
```
