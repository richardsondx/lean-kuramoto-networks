# GAP, lean-kuramoto-networks

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Kuramoto model on a graph: coupled phase oscillators with graph connectivity. Source: Kuramoto 1975, for the model. Status: the model frames the recorded class in this file. No oscillator dynamics is defined in Lean here.
- G2: Dense Kuramoto networks that resist synchrony, bench task kuramoto-dense-graphs: nonsynchronous stable equilibria at high connectivity, with the recorded lower bound value 6929077 / 10000000 beyond the old threshold 11 / 16. Source: O'Keeffe, Beyond 11/16: dense Kuramoto networks that resist synchrony, arXiv:2610.21271 (2026), for the recorded bound. Status: stated in Lean as a recorded schema form, KuramotoResistanceStatement, with `ResistanceClass` as a parameter. The statement is not proved. No network, no equilibrium, and no stability argument is defined in this file. The comparison of the two recorded constants is proved as arithmetic only.
- G3: The exact critical connectivity for synchrony in dense Kuramoto networks. Source: open. Status: not built here.
- G4: The dynamics link: from the recorded connectivity and order parameter values of this file to phase dynamics on a graph, equilibria, and stability. Source: open in Lean. The recorded class is proved in this file. The dynamics layer is not built here. The mean-field synchronization class stated in lean-nonlinear-dynamics (its GAP G6) is a different class from this dense graph resistance class.

## Non-claims

- This library proves recorded algebra in the problem-level class: connectivity positivity, doubling, additivity, and the value at full delta, order parameter positivity, vanishing, and the doubling identity, and the comparison of the two recorded threshold values.
- It states the dense Kuramoto resistance class as a recorded schema form. It does not prove it.
- It does not solve the bench task kuramoto-dense-graphs.
- It does not build a network, a phase dynamics, an equilibrium, or a stability proof.
