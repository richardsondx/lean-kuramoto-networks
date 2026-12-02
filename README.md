# lean-kuramoto-networks

[![Lean](https://github.com/richardsondx/lean-kuramoto-networks/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-kuramoto-networks/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Dense Kuramoto networks that resist synchrony, in Lean. The library builds the recorded problem-level layer of dense Kuramoto networks that do not synchronize: the connectivity value is recorded as delta / (n - 1), the order parameter value as x^2 + y^2 from two recorded components, the old threshold value as 11 / 16, and the recorded bound value from O'Keeffe (2026) as 6929077 / 10000000. It proves connectivity positivity, doubling, and additivity, the connectivity value 1 at delta = n - 1, order parameter positivity and vanishing, and the comparison 11 / 16 below 6929077 / 10000000. It states the dense graph resistance class as a recorded schema form with named parameters. No network dynamics, no equilibrium construction, and no stability result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: connectivity algebra and order parameter algebra, with the dynamics layer as a recorded schema form. Physlib holds zero files on dense Kuramoto networks that resist synchrony. This pilot builds the missing problem-level layer only, which Physlib does not hold. The library lean-nonlinear-dynamics of this program is named as background: it states a schema form of the mean-field synchronization class in its GAP file (its G6). That class is a different class from this dense graph resistance class. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on dense Kuramoto networks that resist synchrony. The expansion recount records the Kuramoto grep at 0 files on both sides. The mean-field synchronization class sits in lean-nonlinear-dynamics as a schema form. This library records the dense graph resistance class. The two classes are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the recount records the Kuramoto grep at 0 files on both sides. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md. No Physlib or Physics in Lean file holds a dense Kuramoto resistance result. The library lean-nonlinear-dynamics states a schema form of the mean-field synchronization class (its GAP G6), a different class from this dense graph resistance class.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `connectivity_pos` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the connectivity value is positive at positive data. The positivity of delta and of n - 1 are hypotheses of the theorem.
- `connectivity_double_delta` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): doubling delta doubles the connectivity value.
- `connectivity_add_delta` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the connectivity value is additive in delta.
- `connectivity_at_full` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the connectivity value at delta = n - 1 equals 1. The value n - 1 is nonzero, a hypothesis of the theorem.
- `orderParameter_pos` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the order parameter value is positive at a nonzero first component. The component being nonzero is a hypothesis of the theorem.
- `orderParameter_zero` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the order parameter value vanishes at zero components.
- `orderParameter_double_x` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): doubling the first component gives the recorded identity for the order parameter value.
- `oldThreshold_pos` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the recorded old threshold value 11 / 16 is positive.
- `oldThreshold_lt_okeeffeBound` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the recorded old threshold value 11 / 16 is below the recorded bound value 6929077 / 10000000. Arithmetic on recorded constants.
- `okeeffeBound_lt_one` in [lean/KuramotoNetworks.lean](lean/KuramotoNetworks.lean): the recorded bound value is below 1. Arithmetic on the recorded constant.

One statement sits in the same file, stated and not proved:

- `KuramotoResistanceStatement`: a recorded schema form of the dense Kuramoto resistance class, bench task kuramoto-dense-graphs. `ResistanceClass` is a parameter that marks a connectivity value as a connectivity at which a nonsynchronous stable equilibrium exists for a dense Kuramoto network in the recorded class. The schema says a connectivity value exists in the recorded class at which a nonsynchronous stable equilibrium exists.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded connectivity class: positivity, doubling, additivity, and the value at delta = n - 1.
- The recorded order parameter class: positivity at a nonzero component, vanishing at zero components, and the doubling identity.
- The recorded threshold values: positivity of 11 / 16, its comparison with the recorded bound value, and the bound value below 1.
- A recorded schema form, in Lean, of the dense Kuramoto resistance class.

## What this project does not claim

- It does not build a Kuramoto network, an oscillator dynamics, or a nonsynchronous equilibrium.
- It does not prove stability of any equilibrium and it does not find the exact critical connectivity.
- It does not restate or prove the mean-field synchronization class. That class sits in lean-nonlinear-dynamics.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build KuramotoNetworks
```

Exit 0, no sorry. The check compiles lean/KuramotoNetworks.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on dense Kuramoto networks that resist synchrony. The expansion recount records the Kuramoto grep at 0 files on both sides. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-kuramoto-networks,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-kuramoto-networks: Dense Kuramoto networks that resist synchrony in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-kuramoto-networks}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
