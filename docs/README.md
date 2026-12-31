# CommutingMatrixSpectra.jl

**[Interactive solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)**

Find all nonzero coefficients for a prescribed spectrum or target matrix. The solver runs in your browser and requires no installation or GitHub account.

## Viewing the resulting matrix

Select **View C** beside a coefficient vector or a family to inspect the coefficients, their linear combination and the resulting matrix. For a family, every admissible choice of the parameters yields the same matrix. Use the arrows to move between solutions, **Copy matrix** to copy the entries or **Matrix CSV** to save them.

- **Joint eigenvalue rows.** Enter one row per line and list the allowed eigenvalues under **Target**. Let $B$ be the matrix of the entered rows, in order and with repetitions. For each coefficient vector $c$, **View C** displays $C_{\mathrm{diag}}=\operatorname{diag}(Bc)$. If the rows of $B$ correspond in order to the columns of a common eigenbasis matrix $Q$, the linear combination in the original basis is $C=QC_{\mathrm{diag}}Q^{-1}$.
- **Matrix equality.** Enter square matrices of the same size, separated by a blank line. Paste the target matrix under **Target**. The solver computes the linear combination in the original basis and checks it against the target.

## Six tripotents in Section 3.5

For the example in the paper, enter the following rows and set **Target** to `0, 1, -1`.

```text
1 1 1 1 1  1
1 1 1 1 1  0
1 1 1 1 1 -1
```

The two families have the form

$$
c=(-t_1-t_2-t_3-t_4,t_1,t_2,t_3,t_4,\varepsilon)^{\mathsf T},
\qquad \varepsilon\in\{-1,1\}.
$$

All four parameters and their sum must be nonzero. Since $Bc=(\varepsilon,0,-\varepsilon)^{\mathsf T}$, the two choices of sign give `diag(1, 0, -1)` and `diag(-1, 0, 1)`, independently of the parameters.

## Input and search limits

| Mode | Input limit |
|---|---|
| Joint eigenvalue rows | Up to 512 rows and 64 columns |
| Matrix equality | Up to 64 input matrices of the same order, at most 22, and one target matrix |

The input and target fields allow up to 131,072 and 65,536 characters, respectively. These limits apply to the current web implementation.

For a $k\times m$ matrix $B$ of rank $r$ and an allowed set $\Gamma$, there are $|\Gamma|^r$ candidate right-hand sides on a row basis. The general spectral search allows up to 67,108,864 such assignments and checks a 45-second time budget every 8,192 search nodes. It can discard partial assignments before reaching the last row. A prescribed matrix equality has only one right-hand side.

For the full tripotent or quadripotent target, the solver uses a separate symmetry-based search when all entries are recognized in the same alphabet and $\min(k,m)$ is at most 16 or 13, respectively. The general search budget does not apply to these two specialized searches. The solver handles one prescribed system independently of the enumeration of all feasible systems.

## Manuscript resources

[Julia implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Main results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Benchmarks](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md)
