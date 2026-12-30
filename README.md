# CommutingMatrixSpectra.jl

**[Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)** · [Julia Implementation](julia%20codes/README.md) · [Main Results](main%20results/README.md) · [Benchmarks](supplementary%20material/benchmark/README.md)

Find exact coefficients for a prescribed spectrum or target matrix in your browser. Select **View C** to see the matrix for each coefficient vector or family. You can copy the matrix or download it as a CSV file. The [solver guide](docs/README.md) includes the example with six tripotents from Section 3.5.

Exact coefficient sets for linear combinations of commuting diagonalizable complex matrices with prescribed spectral alphabets. This repository accompanies *Prescribed spectra of linear combinations of commuting diagonalizable matrices*.

| Directory | Contents |
|---|---|
| [julia codes](julia%20codes/README.md) | Algorithms 1 and 2, problem definitions, catalogue generation and individual system queries. |
| [supplementary material](supplementary%20material/README.md) | Special counting programs, data tables, coordinate calculations and performance measurements. |
| [main results](main%20results/README.md) | Numbered equations and coefficient sets for all 14 problems, with catalogues and exact Julia queries. |
| [literature results comparison](literature%20results%20comparison/README.md) | Twenty publications with solution sets, theorem-by-theorem comparisons and counterexamples for the commuting problems. |

The [comparison tables](supplementary%20material/benchmark/README.md) cover 15 problems for Algorithms 1 and 2. For four tripotents and four quadripotents, the times for Algorithm 1 are estimates and the storage figures are lower bounds. The coefficient catalogues for six tripotents and five quadripotents were computed without grouping the systems.

## Four principal problems

| Inputs and target | Result |
|---|---|
| [Two cubic inputs, cubic target](main%20results/Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md) | Rank-one and rank-two tests for arbitrary prescribed roots. All 511 labelled supports are indexed. For the roots in Example 3.5, 155 feasible systems form 59 groups. |
| [Two quadripotent inputs, quadripotent target](main%20results/Quadripotency%20of%20linear%20combinations%20of%202%20quadripotent%20matrices.md) | Four groups, including the one-row affine family. |
| [Three tripotent inputs, tripotent target](main%20results/Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md) | 47 groups. Group 44 gives the 14 triples in the intersection for system 551. |
| [Four involutions, tripotent target](main%20results/Tripotency%20of%20linear%20combinations%20of%204%20involutive%20matrices.md) | 14 groups. A support is feasible exactly when it misses at least one of the eight sign directions. |

The [full results index](main%20results/README.md) also covers the generic cubic and quadratic cases, two, four, five and six tripotents, and three, four and five quadripotents. The [Julia query](julia%20codes/query.jl) returns the full coefficient set for specified row numbers, including parameter restrictions. The [six-tripotent](main%20results/Tripotency%20of%20linear%20combinations%20of%206%20tripotent%20matrices.md) and [five-quadripotent](main%20results/Quadripotency%20of%20linear%20combinations%20of%205%20quadripotent%20matrices.md) files give one list of equations each.

Remark 3 of the [2021 paper](https://doi.org/10.1515/spma-2020-0138) proposed intersecting square-subsystem solutions. The present implementation completes the enumeration level by level. In a system with $k$ equations the two subsystems omit rows $k$ and $k-1$, respectively. Singular and feasible zero-column systems participate in the intermediate calculations.

## Signed permutations in the tripotent catalogues

For each member of a group, the signed permutation $\tau$ maps the solution set of the representative onto that of the member. The absolute value of the $j$th entry of $\tau$ gives the index of the coefficient to be placed in position $j$. A negative entry changes the sign of that coefficient.

For example, in Group 2 for two commuting tripotent matrices, the representative is $5_{(1,2)}$. For the member $10_{(3,4)}$, we have $\tau=(-2,1)$. Thus,

$$
(c_1,c_2)\longmapsto(-c_2,c_1).
$$

In particular, the solution $(1,-2)$ of system 5 gives the solution $(2,1)$ of system 10. Applying the same transformation to all four solutions of system 5, we obtain the complete solution set of system 10.
