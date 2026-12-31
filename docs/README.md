# Interactive Solver — User Guide

**[Open the interactive solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)**

The solver determines the admissible coefficients for a prescribed set of allowed eigenvalues or a given target matrix. It runs in a web browser and requires no installation or GitHub account.

In both cases, all coefficients must be nonzero.

## 1. Joint Eigenvalue Rows

Let $B$ be a $k\times m$ matrix whose rows are the joint eigenvalue tuples of the input matrices. For a finite set $\Gamma$, we determine all vectors $c$ satisfying

$$
Bc\in\Gamma^k,\qquad c_j\ne0,\quad j=1,\ldots,m.
$$

1. Select **Joint Eigenvalue Rows**.
2. Enter one joint eigenvalue row per line.
3. Enter the allowed eigenvalues separated by commas.
4. Select **Solve**.

The allowed eigenvalues need not all occur.

### Example 1. Six tripotent matrices

Select **Load Example** to reproduce the example in Section 3.5 of the paper.

**Joint eigenvalue rows**

~~~text
1  1  1  1  1   1
1  1  1  1  1   0
1  1  1  1  1  -1
~~~

**Allowed eigenvalues**

~~~text
0, 1, -1
~~~

The solver gives two families of solutions,

$$
c=(-t_1-t_2-t_3-t_4,t_1,t_2,t_3,t_4,\varepsilon)^{\mathsf T},
$$

where $`\varepsilon\in\{-1,1\}`$ and

$$
t_1,t_2,t_3,t_4\in\mathbb C^\times,\qquad t_1+t_2+t_3+t_4\ne0.
$$

The corresponding diagonal matrices are

$$
\mathrm{diag}(1,0,-1)\quad\text{and}\quad\mathrm{diag}(-1,0,1).
$$

## 2. Matrix Equality

For given square matrices $X_1,\ldots,X_m$ and $Y$ of the same order, we determine all coefficients satisfying

$$
c_1X_1+\cdots+c_mX_m=Y,\qquad c_j\ne0.
$$

1. Select **Matrix Equality**.
2. Enter the input matrices, leaving one blank line between consecutive matrices.
3. Enter the target matrix.
4. Select **Solve**.

### Example 2. Two input matrices

Select **Load Example** or enter the following matrices.

**Input matrices**

~~~text
1  2
0  1

0  1
1  0
~~~

**Target matrix**

~~~text
 1  1
-1  1
~~~

The unique solution is $c_1=1$ and $c_2=-1$, since

$$
\begin{bmatrix}
1&2\\
0&1
\end{bmatrix}
-
\begin{bmatrix}
0&1\\
1&0
\end{bmatrix}
=
\begin{bmatrix}
1&1\\
-1&1
\end{bmatrix}.
$$

## 3. Entering numbers

The following notation can be used in both modes.

| Number | Input |
|---|---|
| $-3$ | `-3` |
| $\frac79$ | `7/9` |
| $i$ | `i` |
| $2+3i$ | `2+3i` |
| $\sqrt{11}$ | `sqrt(11)` |
| $\frac1{\sqrt{11}}$ | `1/sqrt(11)` |
| $\omega=\frac{-1+i\sqrt3}{2}$ | `w` |

Use **Align** to align the columns and **Clear** to remove the entries.

## 4. Viewing and saving the results

The solver returns coefficient vectors or parametric families together with the restrictions on the parameters.

For each vector or family, select **View C** to display the coefficients, the linear combination and the resulting matrix.

- **Joint Eigenvalue Rows.** The displayed matrix is $C_{\mathrm{diag}}=\mathrm{diag}(Bc)$. The order and repetitions of the entered rows are preserved. If $Q$ is the corresponding common eigenbasis matrix, then $C=QC_{\mathrm{diag}}Q^{-1}$.
- **Matrix Equality.** The solver displays the linear combination of the input matrices and verifies that $C=Y$.

Every admissible choice of the parameters in a given family yields the same matrix.

| Option | Function |
|---|---|
| View C | Displays the resulting matrix. |
| Copy matrix | Copies the matrix entries. |
| Matrix CSV | Downloads the displayed matrix. |
| CSV | Downloads the coefficient vectors or families and their restrictions. |
| JSON | Downloads the solution set in JSON format. |
| Page CSV | Downloads only the current page of results. |
| Full JSON | Downloads the complete solution set in compact form. |

If column $j$ of $B$ is zero, then $c_j$ may take any nonzero value whenever the system is feasible. If the entered rows constitute the full joint support, then $A_j=0$.

## 5. Input and search limits

| Mode | Input limit |
|---|---|
| Joint Eigenvalue Rows | 512 rows and 64 columns |
| Matrix Equality | 64 input matrices of order at most 22 and one target matrix |

The computational cost of solving a prescribed system depends on its rank. Reaching a computational limit does not imply that the system has no solution.

<details>
<summary>Technical details</summary>

The input and target fields allow up to 131,072 and 65,536 characters, respectively.

Let $r=\mathrm{rank}(B)$. The number of candidate right-hand sides on a row basis is $|\Gamma|^r$. The general spectral search allows up to 67,108,864 assignments and checks a 45-second time limit every 8,192 search nodes.

For the full tripotent and quadripotent targets, separate symmetry-based searches are used when all entries are recognized in the corresponding set and $\min(k,m)$ is at most 16 and 13, respectively. The general search budget does not apply to these searches.

A prescribed matrix equality has only one right-hand side.

</details>

## Related resources

[Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Computational Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md)
