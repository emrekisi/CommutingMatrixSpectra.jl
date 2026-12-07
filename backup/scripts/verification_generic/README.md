# Spectral verification

## Indexed minor counts for quadratic and cubic spectra

Let $m$ be the number of input matrices and $k$ the number of labelled roots prescribed for each input and for the target. For each joint eigenvalue pattern $\lambda$ and each target root $s$, the matrix $W$ contains the augmented row $(\lambda,s)$. It also contains the $m$ coordinate rows $(e_i^{\mathsf T},0)$. Thus $W$ has $k^{m+1}+m$ rows and $m+1$ columns.

An indexed minor of order $r$ is specified by a choice of $r$ row indices and $r$ column indices of $W$. Different choices are counted separately even when they give the same determinant polynomial. Summing over the positive orders and applying Vandermonde's identity gives

$$
\sum_{r=1}^{m+1}\binom{k^{m+1}+m}{r}\binom{m+1}{r}
=\binom{k^{m+1}+2m+1}{m+1}-1.
$$

The last column counts the indexed minors whose determinants are nonzero polynomials in the labelled input and target roots.

| Inputs | $(m,k)$ | Indexed minors | Nonzero as polynomials |
|---|---|---:|---:|
| Two cubic matrices | $(2,3)$ | 4,959 | 4,737 |
| Three quadratic matrices | $(3,2)$ | 8,854 | 6,911 |
| Three cubic matrices | $(3,3)$ | 2,331,889 | 2,241,601 |
| Four quadratic matrices | $(4,2)$ | 749,397 | 564,559 |

From the repository root, print the counts by order with

```sh
julia --startup-file=no --project=. -e 'include("scripts/verification_generic/verify.jl"); SpectralCertificates.generic_report(stdout)'
```

The full verification driver writes the counts by order to `generic_minor_counts.tsv` in the specified output directory.

## Quadripotent rank checks modulo 307

For two or three quadripotent inputs and a quadripotent target, the reference calculation uses exact arithmetic in $\mathbb{Q}(\omega)$, where $\omega^2+\omega+1=0$. The supplementary check in [verify.jl](verify.jl) repeats the determinant tests over $\mathbb{F}_{307}$. The reference calculation uses symmetry to skip equivalent row bases. The modular check visits all labelled independent bases and compares the two families of row sets $M(A)$ for equality. Each $M(A)$ records the rows whose values are constant and belong to the target set throughout an admissible affine coefficient space $A$.

### Why the ranks agree

Since $17^2+17+1=307$, the assignment $\omega\mapsto17$ defines a ring homomorphism $\rho:\mathbb{Z}[\omega]\to\mathbb{F}_{307}$. The script uses $35$ for $\sqrt{-3}$ in the `Eis` representation because $\sqrt{-3}=2\omega+1$.

For $m=2$ or $3$ inputs, each augmented matrix has $m+1\le4$ columns and entries in $\{0,1,\omega,\omega^2\}$. The rows of any $k\times k$ submatrix have Euclidean norm at most $\sqrt{k}$. Hadamard's determinant inequality therefore bounds its determinant $d$ by $|d|\le k^{k/2}$. Its Eisenstein norm $N(d)=d\bar d$ is an integer satisfying

$$
0\le N(d)=|d|^2\le k^k\le4^4=256<307.
$$

If $\rho(d)=0$, then $\rho(N(d))=\rho(d)\rho(\bar d)=0$, so $307$ divides $N(d)$. The bound forces $N(d)=0$ and hence $d=0$. Conversely, $d=0$ implies $\rho(d)=0$. Since precisely the same minors vanish, the ranks agree over the two fields.

### Reproduce the check

Run the following command from the repository root to print the comparison.

```sh
julia --startup-file=no --project=. -e 'include("scripts/verification_generic/verify.jl"); SpectralCertificates.modular_report(stdout)'
```

| Quadripotent inputs | Row representatives | Row sets over $\mathbb{F}_{307}$ | Row sets over $\mathbb{Q}(\omega)$ |
|---:|---:|---:|---:|
| 2 | 5 | 16 | 16 |
| 3 | 21 | 2278 | 2278 |

Both counts include the empty row set. Running the full verification driver with an output directory writes this table to `mod307_masks.tsv`.
