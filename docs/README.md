# CommutingMatrixSpectra.jl

**[Interactive solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)**

Find all nonzero coefficients for a prescribed spectrum or target matrix. The solver runs in your browser and requires no installation or GitHub account.

## Viewing the resulting matrix

Select **View C** beside a coefficient vector or a family to inspect the coefficients, their linear combination and the resulting matrix. For a family, every admissible choice of the parameters yields the same matrix. Use the arrows to move between solutions, **Copy matrix** to copy the entries or **Matrix CSV** to save them.

- **Joint eigenvalue rows.** Enter one row per line and list the allowed eigenvalues under **Target**. The solver displays the diagonal representative in the order of the entered rows, including repetitions. Recovering the matrix in the original basis also requires a common eigenbasis and the corresponding multiplicities.
- **Matrix equality.** Enter square matrices of the same size, separated by a blank line. Paste the target matrix under **Target**. The solver computes the linear combination in the original basis and checks it against the target.

For the six tripotents in Section 3.5, enter the following rows and set **Target** to `0, 1, -1`.

```text
1 1 1 1 1  1
1 1 1 1 1  0
1 1 1 1 1 -1
```

The two families give `diag(1, 0, -1)` and `diag(-1, 0, 1)`.

## Manuscript resources

[Julia implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Main results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Benchmarks](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md)
