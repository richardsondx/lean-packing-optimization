import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# lean-packing-optimization, Tier 1 pilot

This library builds the recorded density class of sphere
packing in Lean, and states the optimal density, the
Cohn-Elkies bound, the kissing number, and the tetrahedra
packing classes as recorded schema forms in the same file.

The proved layer is density algebra for explicit packings.
A packing is recorded by the volume its spheres occupy in
one cell and the volume of the cell, and the density is the
ratio. For this class this file proves that a density is
nonnegative, that a density is at most 1 when the occupied
volume fits in the cell, that density grows with the
occupied volume and is unchanged by a common scaling, and
the densities of three explicit packings: the square
packing of circles in the plane, density pi / 4; the simple
cubic packing of spheres, density pi / 6; and the face
centred cubic packing of spheres, density pi / (3 * sqrt 2),
with the cubic value below the face centred cubic value.
For kissing configurations it proves that the kissing
number in dimension 1 is at most 2, with equality recorded
in the statement layer, and that in the recorded angular
class in the plane, where each touching sphere takes an
angle of at least pi / 3 of the full turn, at most 6 spheres
touch.

The stated layer is the optimal side. The sphere packing
density class, the Cohn-Elkies linear programming bound
class, the kissing number class of the bench task
kissing-numbers, and the tetrahedra packing class of the
bench task tetrahedra-packing are stated as recorded schema
forms with named parameters. Each one is labelled a recorded
schema form in its docstring. No optimal density and no
kissing number in the bench range is proved here. That
layer is the GAP step.

Physlib holds zero files on sphere packing, kissing
numbers, Cohn-Elkies, Viazovska, Tammes, spherical codes,
tetrahedra packing, and the Kelvin problem. Mathlib holds
no sphere packing density and no kissing number. Its hits
on the audit terms are prose and namesakes: a comment in an
Eisenstein series file that a proof was provided by Gauss
to the sphere packing project, citations of the algebra
textbook of P. M. Cohn, and a packing radius for Delone
sets in aperiodic order. The audit is in the expansion run
workspace, file evidence/audit-w1.txt.

The OpenRSI problem class this library records: the
packings bench subfield, 7 problems. This file covers the
sphere packing density side, the kissing side, and the
tetrahedra side at the level above. The Kelvin foam problem
and the Lennard-Jones and Morse cluster problems of the
same subfield are not stated here. GAP.md names each gap.

This file proves the first theorems of the recorded density
class. It states recorded schema forms of the optimal
classes. It does not prove them. GAP.md names each gap.
-/

namespace PackingOptimization

/-- The density of a packing recorded by two volumes: the
volume its spheres occupy inside one cell, and the volume
of the cell. The density is the ratio. -/
noncomputable def density (occupied cell : ℝ) : ℝ := occupied / cell

/-- A recorded schema form of the sphere packing density
class. `IsOptimalDensity` is a parameter: `IsOptimalDensity
d δ` marks δ as the optimal sphere packing density in
dimension d. The schema says an optimal density exists in
[0, 1] in each dimension. The existence proof and the
values, Kepler and Hales in dimension 3, Viazovska in
dimension 8, and Cohn, Kumar, Miller, Radchenko, and
Viazovska in dimension 24, are not built here. That layer
is the GAP step. This file does not prove this statement. -/
def SpherePackingDensityStatement
    (IsOptimalDensity : ℕ → ℝ → Prop) : Prop :=
  ∀ d : ℕ, ∃ δ : ℝ, IsOptimalDensity d δ ∧ 0 ≤ δ ∧ δ ≤ 1

/-- A recorded schema form of the Cohn-Elkies linear
programming bound class. `IsOptimalDensity` is a parameter
as in SpherePackingDensityStatement. `AuxBound` is a
parameter: `AuxBound d δ` marks δ as a density upper bound
in dimension d that an auxiliary function gives, in the
sense of Cohn and Elkies, New upper bounds on sphere
packings I, Annals of Mathematics 157 (2003). The schema
says each such bound is a true upper bound for the optimal
density. The auxiliary function layer itself, a Schwartz
function with sign conditions and its Fourier transform, is
not built here. That layer is the GAP step. This file does
not prove this statement. -/
def CohnElkiesBoundStatement
    (IsOptimalDensity AuxBound : ℕ → ℝ → Prop) : Prop :=
  ∀ d : ℕ, ∀ δ₁ δ₂ : ℝ, IsOptimalDensity d δ₁ →
    AuxBound d δ₂ → δ₁ ≤ δ₂

/-- A recorded schema form of the kissing number class,
the bench task kissing-numbers. `KissingNumber` is a
parameter: `KissingNumber d k` marks k as the kissing
number in dimension d, the most unit spheres that touch one
unit sphere. The schema records the known values in
dimensions 1, 2, and 3, and says a value exists in each
dimension of the bench search range, 5 to 11. The values in
that range are the open search side of the bench task. The
configuration layer itself, arrangements of spheres in
Lean, is not built here. That layer is the GAP step. This
file does not prove this statement. Sources: the dimension
3 value is the Newton and Gregory problem, settled by
Schütte and van der Waerden, Mathematische Annalen 123
(1953); the dimension 4 value is Musin, The kissing number
in four dimensions, Annals of Mathematics 168 (2008). -/
def KissingNumberStatement (KissingNumber : ℕ → ℕ → Prop) :
    Prop :=
  KissingNumber 1 2 ∧ KissingNumber 2 6 ∧ KissingNumber 3 12 ∧
    ∀ d : ℕ, 5 ≤ d → d ≤ 11 → ∃ k : ℕ, KissingNumber d k

/-- A recorded schema form of the tetrahedra packing class,
the bench task tetrahedra-packing. `IsTetraDensity` is a
parameter: `IsTetraDensity δ` marks δ as the density of a
packing of congruent regular tetrahedra. The schema says a
tetrahedra packing density lies strictly between 0 and 1.
The best known lower bound, 0.8563 by Chen, Engel, and
Glotzer (2010), and the open upper bound side are not built
here. That layer is the GAP step. This file does not prove
this statement. -/
def TetrahedraPackingStatement (IsTetraDensity : ℝ → Prop) :
    Prop :=
  ∃ δ : ℝ, IsTetraDensity δ ∧ 0 < δ ∧ δ < 1

/-- The density of a packing with nonnegative occupied
volume in a cell of nonnegative volume is nonnegative. -/
theorem density_nonneg {occupied cell : ℝ}
    (ho : 0 ≤ occupied) (hc : 0 ≤ cell) :
    0 ≤ density occupied cell :=
  div_nonneg ho hc

/-- The density of a packing whose occupied volume fits in
its cell is at most 1. -/
theorem density_le_one {occupied cell : ℝ}
    (h : occupied ≤ cell) (hc : 0 < cell) :
    density occupied cell ≤ 1 := by
  rw [density, div_le_one hc]
  exact h

/-- Density grows with the occupied volume when the cell
is fixed. -/
theorem density_mono {a b cell : ℝ} (hc : 0 < cell)
    (h : a ≤ b) : density a cell ≤ density b cell :=
  (div_le_div_iff_of_pos_right hc).mpr h

/-- A common scaling of the occupied volume and the cell
volume leaves the density unchanged. -/
theorem density_scale {occupied cell k : ℝ} (hk : k ≠ 0) :
    density (k * occupied) (k * cell) = density occupied cell := by
  rw [density, density, mul_div_mul_left _ _ hk]

/-- The density of the square packing of circles of radius
r in the plane: one circle in a square cell of side 2 * r
has density pi / 4. -/
theorem square_density {r : ℝ} (hr : r ≠ 0) :
    density (Real.pi * r ^ 2) ((2 * r) ^ 2) = Real.pi / 4 := by
  rw [density]
  field_simp
  ring

/-- The density of the simple cubic packing of spheres of
radius r: one sphere in a cube cell of side 2 * r has
density pi / 6. -/
theorem cubic_density {r : ℝ} (hr : r ≠ 0) :
    density (4 / 3 * Real.pi * r ^ 3) ((2 * r) ^ 3)
      = Real.pi / 6 := by
  rw [density]
  field_simp
  ring

/-- The density of the face centred cubic packing of
spheres of radius r: four spheres in a cube cell of side
2 * sqrt 2 * r has density pi / (3 * sqrt 2). This is the
Kepler value in dimension 3. Its optimality is the GAP
step, not a claim of this file. -/
theorem fcc_density {r : ℝ} (hr : 0 < r) :
    density (4 * (4 / 3 * Real.pi * r ^ 3))
        ((2 * Real.sqrt 2 * r) ^ 3)
      = Real.pi / (3 * Real.sqrt 2) := by
  have hr0 : r ≠ 0 := ne_of_gt hr
  have hs : Real.sqrt 2 ≠ 0 :=
    Real.sqrt_ne_zero'.mpr (by norm_num)
  have h3 : (Real.sqrt 2) ^ 3 = 2 * Real.sqrt 2 := by
    rw [pow_succ, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  have e1 : (2 * Real.sqrt 2 * r) ^ 3
      = 8 * (Real.sqrt 2) ^ 3 * r ^ 3 := by ring
  rw [density, e1, h3]
  field_simp
  ring

/-- The simple cubic density is below the face centred
cubic density: pi / 6 < pi / (3 * sqrt 2). -/
theorem cubic_lt_fcc :
    Real.pi / 6 < Real.pi / (3 * Real.sqrt 2) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have h2 : Real.sqrt 2 < 2 := by
    rw [← Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2)]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have h5 : Real.pi * Real.sqrt 2 < Real.pi * 2 :=
    mul_lt_mul_of_pos_left h2 hpi
  have key : Real.pi * (3 * Real.sqrt 2) < Real.pi * 6 := by
    linarith [h5]
  rwa [div_lt_div_iff₀ (by norm_num : (0:ℝ) < 6)
    (by positivity : (0:ℝ) < 3 * Real.sqrt 2)]

/-- The kissing number in dimension 1 is at most 2: a
finite set of points on the line, each at distance exactly
2 from the centre, has at most 2 points, since each of its
points is 2 or -2. The matching lower bound, the two points
2 and -2 themselves, is recorded in KissingNumberStatement. -/
theorem kissing_one_dim {s : Finset ℝ}
    (hs : ∀ x ∈ s, |x| = 2) : s.card ≤ 2 := by
  have hsub : s ⊆ {2, -2} := by
    intro x hx
    have h := hs x hx
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rcases (abs_eq (by norm_num : (0:ℝ) ≤ 2)).mp h with h1 | h1
    · exact Or.inl h1
    · exact Or.inr h1
  calc s.card ≤ ({2, -2} : Finset ℝ).card :=
        Finset.card_le_card hsub
    _ = 2 := Finset.card_pair (by norm_num)

/-- In the recorded angular class in the plane, where each
touching sphere takes an angle of at least pi / 3 of the
full turn 2 * pi around the centre, at most 6 spheres
touch. The hypothesis is the angle budget of the class:
n spheres at pi / 3 each fit in 2 * pi. The geometry that
gives the angle bound, two touching unit spheres seen from
the centre, is the GAP step. -/
theorem kissing_plane_recorded {n : ℕ}
    (h : (n : ℝ) * (Real.pi / 3) ≤ 2 * Real.pi) : n ≤ 6 := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have e : (n : ℝ) * Real.pi = 3 * ((n : ℝ) * (Real.pi / 3)) := by
    ring
  have hle : (n : ℝ) * Real.pi ≤ 6 * Real.pi := by
    rw [e]
    linarith [h]
  have hle6 : (n : ℝ) ≤ 6 := le_of_mul_le_mul_right hle hpi
  exact_mod_cast hle6

end PackingOptimization

#print axioms PackingOptimization.density_nonneg
#print axioms PackingOptimization.density_le_one
#print axioms PackingOptimization.density_mono
#print axioms PackingOptimization.density_scale
#print axioms PackingOptimization.square_density
#print axioms PackingOptimization.cubic_density
#print axioms PackingOptimization.fcc_density
#print axioms PackingOptimization.cubic_lt_fcc
#print axioms PackingOptimization.kissing_one_dim
#print axioms PackingOptimization.kissing_plane_recorded
