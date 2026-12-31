# Julia Implementation

This directory contains the Julia implementations of Algorithms 1 and 2 presented in Section 2 of the paper.

The programs use exact arithmetic and require no additional Julia packages. The computations were performed using Julia 1.12.1.

## 1. Getting started

Download the repository and open a terminal in the `julia codes` directory.

To list the available problems, run

~~~bash
julia run.jl --list
~~~

To generate the solution catalogue for two commuting tripotent matrices, run

~~~bash
julia run.jl 2_tripotent
~~~

The computation gives 12 feasible systems, of which 10 have no zero column. These 10 systems form five groups.

To save the catalogue in Markdown format, specify an output file.

~~~bash
julia run.jl 2_tripotent results.md
~~~

## 2. Available problems

The following table lists the 14 main problems and the commands used to access their results.

| Problem | Name | Mode |
|---|---|---|
| Two cubic matrices, Example 3.5 | `2_cubic_example_3_5` | Catalogue |
| Three cubic matrices | `3_cubic` | Generic |
| Three quadratic matrices | `3_quadratic` | Generic |
| Four quadratic matrices | `4_quadratic` | Generic |
| Two quadripotents | `2_quadripotent` | Catalogue |
| Three quadripotents | `3_quadripotent` | Catalogue |
| Four quadripotents | `4_quadripotent` | Query |
| Five quadripotents | `5_quadripotent` | Query |
| Two tripotents | `2_tripotent` | Catalogue |
| Three tripotents | `3_tripotent` | Catalogue |
| Four tripotents | `4_tripotent` | Query |
| Five tripotents | `5_tripotent` | Query |
| Six tripotents | `6_tripotent` | Query |
| Four involutions | `4_involutive` | Catalogue |

- **Catalogue.** Use `run.jl` to generate the solution catalogue.
- **Generic.** Use `run.jl` to reproduce the computations for the generic case using the integer substitution described in Section 2.5.
- **Query.** Use `query.jl` to determine the solution set of a specified system.

The complete list of equations and the available results for each problem are given in [Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md).

## 3. Solving a specified system

The solutions of a prescribed system can be obtained independently of the enumeration of all feasible systems.

For example, consider rows 1, 2 and 4 of the three-tripotent problem.

~~~bash
julia query.jl 3_tripotent 1 2 4
~~~

The corresponding system is $93_{(1,2,4)}$, and its solution set consists of ten triples.

The example with six tripotent matrices in Section 3.5 can be reproduced by running

~~~bash
julia query.jl 6_tripotent 1 2 3
~~~

The program returns the two parametric families and the restrictions on their parameters.

The row numbers refer to the equations listed in the corresponding problem file.

## 4. Algorithms 1 and 2

[Algorithm 1](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm1.jl) determines the coefficient sets of feasible systems and groups the systems according to the prescribed equivalence relation.

[Algorithm 2](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl) uses closures of row index sets to determine the same groups and count their members by system size without listing all feasible systems.

<details>
<summary>Intersection of solution sets in Algorithm 1</summary>

For overdetermined systems, Kişi and Özdemir ([2018](https://hrcak.srce.hr/file/283364)) and Kişi et al. ([2021, Remark 3](https://doi.org/10.1515/spma-2020-0138)) suggested intersecting the solution sets of square subsystems. Algorithm 1 implements this procedure recursively. For $k>m$, we delete each of the last two rows of the system in turn and intersect the solution sets of the resulting subsystems.

</details>

### Running both algorithms

Start Julia in the `julia codes` directory and enter

~~~julia
include("catalogue.jl")
using .SpectralCatalogue

a = algorithm1("2_tripotent");
z = algorithm2("2_tripotent");

groups = catalogue_groups(z);
~~~

The numbers of groups obtained by the two algorithms can be compared as follows.

~~~julia
count(g -> !g.zmc, a.groups)
length(groups)
~~~

Both commands return `5`.

### Group representatives and transformations

Each entry of `groups` contains the least-numbered representative of the group, its solution set and the numbers of members of each size.

For example, consider Group 2.

~~~julia
g = groups[2];

g.H
g.rows
g.total
~~~

The corresponding results are

| Quantity | Value |
|---|---:|
| Group number | 2 |
| Representative system | 5 |
| Row indices | (1, 2) |
| Number of members | 4 |

To obtain one transformation for each distinct closure in the orbit, use

~~~julia
maps = closure_maps(z, g.index);
~~~

Here, `g.index` is the internal index associated with the group.

## 5. Defining a new problem

The input spectra, the target set and the group of admissible multipliers can also be specified directly in Julia.

For example, consider two commuting idempotent matrices and determine when their linear combination is idempotent.

~~~julia
include("catalogue.jl")
using .SpectralCatalogue

spectra = [[1, 0], [1, 0]]
target = [1, 0]
multipliers = [1]

result = algorithm1(spectra, target, multipliers);
~~~

The computation gives three groups of feasible systems with no zero column.

Alternatively, modify the function `custom_problem` in [problems.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/problems.jl) and run

~~~bash
julia run.jl custom
~~~

## 6. Implementation limits

<details>
<summary>Supported sizes and larger problems</summary>

The current implementation of Algorithm 2 supports the prescribed problems satisfying the following limits.

| Quantity | Maximum |
|---|---:|
| Input matrices | 4 |
| Reduced rows | 127 |
| Right-hand-side orbit representatives per row basis | 127 |
| Rows in a closure | 32 |

The supported problem names are listed in `CASES` in [algorithm2.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl).

For four tripotents and four quadripotents, the complete grouping can be obtained using Algorithm 2.

~~~julia
z = algorithm2("4_tripotent");
~~~

~~~julia
z = algorithm2("4_quadripotent");
~~~

For five tripotents, the counts in Section 3.3 were obtained using a [separate Julia program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/counts/five_tripotent.jl).

</details>

## 7. Source files

<details>
<summary>Julia source files</summary>

| File | Description |
|---|---|
| [algorithm1.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm1.jl) | Algorithm 1 |
| [algorithm2.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl) | Algorithm 2 |
| [catalogue.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/catalogue.jl) | Exact arithmetic, shared routines and catalogue generation |
| [problems.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/problems.jl) | Problem definitions and data for 20 literature comparisons |
| [query.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/query.jl) | Solutions of specified systems |
| [run.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/run.jl) | Command-line interface |

</details>

## Related resources

[Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/) · [Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Literature Comparison](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md) · [Computational Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md)
