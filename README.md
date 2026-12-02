# lean-packing-optimization

[![Lean](https://github.com/richardsondx/lean-packing-optimization/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-packing-optimization/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Sphere packing optimization in Lean. The library builds the recorded density class of sphere packing: a packing is recorded by the volume its spheres occupy in one cell and the volume of the cell, and the density is the ratio. It proves the densities of the square packing of circles (pi / 4), the simple cubic packing (pi / 6), and the face centred cubic packing (pi / (3 * sqrt 2)), with the cubic value below the face centred cubic value. It proves that the kissing number in dimension 1 is at most 2, and that, as arithmetic, at most 6 spheres touch in the recorded angular class in the plane. It states the optimal density class, the Cohn-Elkies bound class, the kissing number class, and the tetrahedra packing class as recorded schema forms with named parameters. No optimal density and no bench range kissing number is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded density class: two volumes and their ratio, with the optimal side as recorded schema forms. Mathlib holds no sphere packing density and no kissing number. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files in this field. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: sphere packing 0 files in Physlib, 1 in Mathlib. Kissing 0 and 0. Cohn 0 and 3. Viazovska 0 and 0. Tammes 0 and 0. Spherical code 0 and 0. Tetrahedra 0 and 0. Kelvin 0 and 0. Packing 0 and 4. The Mathlib sphere packing hit is one comment in an Eisenstein series file, that a proof was provided by Gauss to the sphere packing project. The Cohn hits cite the algebra textbook of P. M. Cohn. The packing hits are a packing radius for Delone sets in aperiodic order, packing numbers in metric spaces, and the same Eisenstein file. No Mathlib file holds a sphere packing density, a kissing number, a Cohn-Elkies bound, or a tetrahedra packing. Physlib holds zero files on every audit term.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `density_nonneg` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the density of a packing with nonnegative occupied volume in a cell of nonnegative volume is nonnegative.
- `density_le_one` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the density of a packing whose occupied volume fits in its cell is at most 1. The fit, occupied at most cell, is a hypothesis of the theorem.
- `density_mono` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): density grows with the occupied volume when the cell is fixed.
- `density_scale` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): a common scaling of the occupied volume and the cell volume leaves the density unchanged. The scaling factor is nonzero, a hypothesis of the theorem.
- `square_density` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the square packing of circles of radius r has density pi / 4. The radius is nonzero, a hypothesis of the theorem.
- `cubic_density` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the simple cubic packing of spheres of radius r has density pi / 6. The radius is nonzero, a hypothesis of the theorem.
- `fcc_density` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the face centred cubic packing of spheres of radius r has density pi / (3 * sqrt 2). The radius is positive, a hypothesis of the theorem. This is the Kepler value. The theorem computes the value. It does not prove optimality.
- `cubic_lt_fcc` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): the simple cubic density is below the face centred cubic density, pi / 6 < pi / (3 * sqrt 2).
- `kissing_one_dim` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): a finite set of points on the line, each at distance exactly 2 from the centre, has at most 2 points. The distance fact is a hypothesis of the theorem, one line per point of the set. This is the upper half of the dimension 1 kissing number.
- `kissing_plane_recorded` in [lean/PackingOptimization.lean](lean/PackingOptimization.lean): arithmetic: in the recorded angular class in the plane, at most 6 spheres touch. The angle budget, n times pi / 3 at most 2 * pi, is a hypothesis of the theorem. The geometry that gives the angle bound is a GAP item.

Four statements sit in the same file, stated and not proved:

- `SpherePackingDensityStatement`: a recorded schema form of the sphere packing density class. `IsOptimalDensity` is a parameter that marks the optimal density in each dimension. The schema says an optimal density exists in [0, 1] in each dimension.
- `CohnElkiesBoundStatement`: a recorded schema form of the Cohn-Elkies linear programming bound class, Cohn and Elkies 2003. `AuxBound` is a parameter that marks the bounds an auxiliary function gives. The schema says each such bound is a true upper bound for the optimal density.
- `KissingNumberStatement`: a recorded schema form of the kissing number class, the bench task kissing-numbers. `KissingNumber` is a parameter that marks the kissing number in each dimension. The schema records the known values in dimensions 1, 2, and 3, and says a value exists in each dimension of the bench search range, 5 to 11.
- `TetrahedraPackingStatement`: a recorded schema form of the tetrahedra packing class, the bench task tetrahedra-packing. `IsTetraDensity` is a parameter that marks a tetrahedra packing density. The schema says such a density lies strictly between 0 and 1.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded density class: density as a ratio of two volumes, its sign, its bound of 1, its growth in the occupied volume, and its scaling law.
- The densities of three explicit packings: square, simple cubic, and face centred cubic, and the comparison of the two cubic values.
- The dimension 1 kissing bound, proved from the two points 2 and -2.
- The plane angle budget bound: at most 6 touching spheres in the recorded angular class.
- Recorded schema forms, in Lean, of the optimal density class, the Cohn-Elkies bound class, the kissing number class, and the tetrahedra packing class.

## What this project does not claim

- It does not prove the Kepler conjecture. The face centred cubic value is computed. Its optimality is a GAP item.
- It does not prove any optimal density, in any dimension. The optimal side is stated as recorded schema forms only.
- It does not solve the bench tasks kissing-numbers or tetrahedra-packing. Both are stated as recorded schema forms only.
- It does not build a sphere packing as a set of centres, a lattice, a Cohn-Elkies auxiliary function, or a tetrahedron. GAP.md names those steps.
- It does not state the Kelvin foam problem or the Lennard-Jones and Morse cluster problems of the same bench subfield. GAP.md names them.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build PackingOptimization
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/PackingOptimization.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on sphere packing, kissing numbers, Cohn-Elkies, Viazovska, Tammes, spherical codes, tetrahedra packing, and the Kelvin problem. Mathlib holds no sphere packing density and no kissing number. Its audit hits are a comment about the sphere packing project in an Eisenstein series file, citations of the algebra textbook of P. M. Cohn, a packing radius for Delone sets, and packing numbers for metric spaces. This project builds the recorded density class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-w1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-packing-optimization,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-packing-optimization: Sphere packing and kissing numbers in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-packing-optimization}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
