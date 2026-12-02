import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-kuramoto-networks, Tier 1 pilot

This library builds the recorded problem-level layer
of dense Kuramoto networks that do not synchronize.
It records a connectivity value, an order parameter
value built from two recorded components, the old
threshold value 11 / 16, and the recorded bound value
6929077 / 10000000 from O'Keeffe (2026). It states
the dense graph resistance class as a recorded schema
form in the same file.

The proved layer is elementary real algebra. The
connectivity value is recorded as delta / (n - 1),
the minimum degree over the graph size minus one,
and this file proves its positivity, its doubling in
delta, its additivity in delta, and its value 1 at
delta = n - 1. The order parameter value is recorded
as x^2 + y^2 from two recorded components, and this
file proves its positivity at a nonzero component,
its value at zero components, and its factor 4
growth when a component doubles. The old threshold
value 11 / 16 is proved below the recorded bound
value 6929077 / 10000000 by norm_num. That comparison
is arithmetic on the recorded values.

The stated layer is the dynamics layer. The dense
Kuramoto resistance class (bench task
kuramoto-dense-graphs) is stated as a recorded schema
form with named parameters. The schema form is
labelled a recorded schema form in its docstring.
No network dynamics, no equilibrium construction, and
no stability result of that layer is proved here.
That layer is the GAP step. The library
lean-nonlinear-dynamics of this program states a
schema form of the mean-field synchronization class
in its GAP file (its G6). That class is a different
class from this dense graph resistance class. This
library records the bench task class.

Physlib holds zero files on dense Kuramoto networks
that resist synchrony. The expansion recount records
the Kuramoto grep at 0 files on both sides. The
recount is in the expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The problem class this library records: dense
Kuramoto networks that do not synchronize, bench
task kuramoto-dense-graphs. The model is Kuramoto
1975. The recorded bound beyond 11 / 16 is O'Keeffe,
Beyond 11/16: dense Kuramoto networks that resist
synchrony, arXiv:2610.21271 (2026). The exact
critical connectivity is open.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the dense network classes. It does not prove
them. GAP.md names each gap.
-/

namespace KuramotoNetworks

/-- The recorded connectivity value: delta / (n - 1),
with minimum degree delta and graph size n, both
recorded as real numbers. -/
noncomputable def connectivity (delta n : ℝ) : ℝ :=
  delta / (n - 1)

/-- The recorded order parameter value: x^2 + y^2,
built from two recorded components x and y of the
mean phase vector. The phase dynamics itself is not
built here. -/
noncomputable def orderParameter (x y : ℝ) : ℝ :=
  x ^ 2 + y ^ 2

/-- The recorded old threshold value: 11 / 16. A
recorded constant of the class. -/
noncomputable def oldThreshold : ℝ := 11 / 16

/-- The recorded bound value from O'Keeffe (2026):
6929077 / 10000000. A recorded constant of the
class. -/
noncomputable def okeeffeBound : ℝ := 6929077 / 10000000

/-- A recorded schema form of the dense Kuramoto
resistance class, bench task kuramoto-dense-graphs.
`ResistanceClass` is a parameter: `ResistanceClass mu`
marks the connectivity value mu as a connectivity at
which a nonsynchronous stable equilibrium exists for
a dense Kuramoto network in the recorded class. The
schema says a connectivity value exists in the
recorded class at which a nonsynchronous stable
equilibrium exists. The network, the equilibrium,
and its stability are not built here. That layer is
the GAP step. This file does not prove this
statement. -/
def KuramotoResistanceStatement
    (ResistanceClass : ℝ → Prop) : Prop :=
  ∃ mu : ℝ, ResistanceClass mu ∧ 0 < mu ∧ mu < 1

/-- The connectivity value is positive at positive
data. The positivity of delta and of n - 1 are
hypotheses of the theorem. -/
theorem connectivity_pos {delta n : ℝ}
    (hdelta : 0 < delta) (hn : 0 < n - 1) :
    0 < connectivity delta n :=
  div_pos hdelta hn

/-- Doubling delta doubles the connectivity
value. -/
theorem connectivity_double_delta (delta n : ℝ) :
    connectivity (2 * delta) n
      = 2 * connectivity delta n := by
  unfold connectivity
  ring

/-- The connectivity value is additive in delta:
the value at a sum of two delta values is the sum
of the two values. -/
theorem connectivity_add_delta (d1 d2 n : ℝ) :
    connectivity (d1 + d2) n
      = connectivity d1 n + connectivity d2 n := by
  unfold connectivity
  ring

/-- The connectivity value at delta = n - 1 equals
1. The value n - 1 is nonzero, a hypothesis
of the theorem. -/
theorem connectivity_at_full {n : ℝ}
    (hn : n - 1 ≠ 0) :
    connectivity (n - 1) n = 1 := by
  unfold connectivity
  exact div_self hn

/-- The order parameter value is positive at a
nonzero first component. The component being
nonzero is a hypothesis of the theorem. -/
theorem orderParameter_pos {x y : ℝ} (hx : x ≠ 0) :
    0 < orderParameter x y := by
  unfold orderParameter
  have h : 0 < x ^ 2 := by
    apply sq_pos_of_ne_zero
    exact hx
  linarith [sq_nonneg y]

/-- The order parameter value vanishes at zero
components. -/
theorem orderParameter_zero :
    orderParameter 0 0 = 0 := by
  unfold orderParameter
  norm_num

/-- Doubling the first component multiplies its
contribution by 4, recorded as an identity on the
combined value plus the correction term. -/
theorem orderParameter_double_x (x y : ℝ) :
    orderParameter (2 * x) y
      = 4 * orderParameter x y - 3 * y ^ 2 := by
  unfold orderParameter
  ring

/-- The recorded old threshold value is
positive. -/
theorem oldThreshold_pos : 0 < oldThreshold := by
  unfold oldThreshold
  norm_num

/-- The recorded old threshold value 11 / 16 is
below the recorded bound value 6929077 / 10000000.
This is arithmetic on the recorded constants. -/
theorem oldThreshold_lt_okeeffeBound :
    oldThreshold < okeeffeBound := by
  unfold oldThreshold okeeffeBound
  norm_num

/-- The recorded bound value is below 1. This is
arithmetic on the recorded constant. -/
theorem okeeffeBound_lt_one : okeeffeBound < 1 := by
  unfold okeeffeBound
  norm_num

end KuramotoNetworks

#print axioms KuramotoNetworks.connectivity_pos
#print axioms KuramotoNetworks.connectivity_double_delta
#print axioms KuramotoNetworks.connectivity_add_delta
#print axioms KuramotoNetworks.connectivity_at_full
#print axioms KuramotoNetworks.orderParameter_pos
#print axioms KuramotoNetworks.orderParameter_zero
#print axioms KuramotoNetworks.orderParameter_double_x
#print axioms KuramotoNetworks.oldThreshold_pos
#print axioms KuramotoNetworks.oldThreshold_lt_okeeffeBound
#print axioms KuramotoNetworks.okeeffeBound_lt_one
