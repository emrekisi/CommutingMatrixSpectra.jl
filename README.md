# CommutingMatrixSpectra.jl

Exact coefficient sets for linear combinations of commuting diagonalizable complex matrices with prescribed spectral alphabets. This branch accompanies *Prescribed spectra of linear combinations of commuting diagonalizable matrices*.

| Directory | Contents |
|---|---|
| [julia codes](julia%20codes/README.md) | The RREF and two-parent intersection algorithm, catalogue generation, benchmark data and independent checks. |
| [main results](main%20results/README.md) | Four catalogues with numbered equations, zero-column and infeasible systems, complete representative solutions and member transformations. |
| [literature results comparison](literature%20results%20comparison/README.md) | Twenty publications with theorem and item comparisons under the original hypotheses. |

## Main results

| Inputs and target | Result |
|---|---|
| [Two cubic inputs, cubic target](main%20results/2_cubic/2_cubic.md) | Rank-one and rank-two tests for arbitrary prescribed roots. All 511 labelled supports are indexed. The numerical specialization has 47 feasible groups. |
| [Two quadripotent inputs, quadripotent target](main%20results/2_quadripotent/2_quadripotent.md) | Four groups, including the one-row affine family. |
| [Three tripotent inputs, tripotent target](main%20results/3_tripotent/3_tripotent.md) | 47 groups. Group 44 gives the 14 triples in the intersection for system 551. |
| [Four involutions, tripotent target](main%20results/4_involutive/4_involutive.md) | 14 groups. A support is feasible exactly when it misses at least one of the eight sign directions. |

Remark 3 of the [2021 paper](https://doi.org/10.1515/spma-2020-0138) proposed intersecting square-subsystem solutions. The present implementation completes the enumeration level by level. Its two parents omit the final and penultimate row, respectively. Singular and feasible zero-column systems participate in the intermediate calculations.
