# CommutingMatrixSpectra.jl

**[Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)** · [Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Literature Comparison](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md)

This repository accompanies the paper *Algorithms for determining admissible coefficients in linear combinations of commuting diagonalizable matrices*.

Let $A_1,\ldots,A_m$ be pairwise commuting diagonalizable complex matrices and let $\Gamma$ be a finite subset of $\mathbb C$. We determine all nonzero coefficients $c_1,\ldots,c_m$ for which

$$
\sigma(c_1A_1+\cdots+c_mA_m)\subseteq\Gamma.
$$

## Interactive solver

The [interactive solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/) determines the admissible coefficients for a prescribed spectrum or target matrix. It runs in a web browser and requires no installation.

The [user guide](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/docs/README.md) includes the example with six tripotent matrices in Section 3.5.

## Repository contents

| Resource | Description | Paper |
|---|---|---|
| [Julia implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) | Algorithms 1 and 2, problem definitions and instructions for running the programs. | Section 2 |
| [Main results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) | Equations, solution catalogues and individual system queries for 14 problems. | Sections 3.1–3.3 |
| [Literature comparison](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md) | Comparisons with the results of 20 papers. | Section 3.4 |
| [Computational results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md) | Running times, memory usage and computational limitations. | Section 3.5 |
| [Coefficient values in isolated solutions](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/coordinate-patterns/README.md) | Verification programs, data and computational records. | Section 4 |
| [Supplementary material](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/README.md) | Additional programs, tables and examples. | Sections 2–4 |
| [Earlier implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/README.md) | Earlier Julia programs, coefficient catalogues and data used in Section 4. | Sections 3.5 and 4 |

## A simple example in Julia

The following command generates the solution catalogue for two commuting tripotent matrices. Run it from the repository root.

~~~bash
julia "julia codes/run.jl" 2_tripotent
~~~

The computation gives 12 feasible systems and five groups. The complete results are available [here](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%202%20tripotent%20matrices.md).

## Citation

E. Kişi, *CommutingMatrixSpectra.jl*, Version 1.0.0, Zenodo, 2026.

[https://doi.org/10.5281/zenodo.25820646](https://doi.org/10.5281/zenodo.25820646)
