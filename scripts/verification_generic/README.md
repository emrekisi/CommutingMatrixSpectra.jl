# Quadripotent rank checks modulo 307

For two or three quadripotent inputs and a quadripotent target, the reference calculation uses exact arithmetic in $\mathbb{Q}(\omega)$, where $\omega^2+\omega+1=0$. The supplementary check in [verify.jl](verify.jl) repeats the determinant tests over $\mathbb{F}_{307}$. The reference calculation uses symmetry to skip equivalent row bases. The modular check visits all labelled independent bases and compares the two families of row sets $M(A)$ for equality. Each $M(A)$ records the rows whose values are constant and belong to the target set throughout an admissible affine coefficient space $A$.

## Why the ranks agree

Since $17^2+17+1=307$, the assignment $\omega\mapsto17$ defines a ring homomorphism $\rho:\mathbb{Z}[\omega]\to\mathbb{F}_{307}$. The script uses $35$ for $\sqrt{-3}$ in the `Eis` representation because $\sqrt{-3}=2\omega+1$.

For $m=2$ or $3$ inputs, each augmented matrix has $m+1\le4$ columns and entries in $\{0,1,\omega,\omega^2\}$. The rows of any $k\times k$ submatrix have Euclidean norm at most $\sqrt{k}$. Hadamard's determinant inequality therefore bounds its determinant $d$ by $|d|\le k^{k/2}$. Its Eisenstein norm $N(d)=d\bar d$ is an integer satisfying

$$
0\le N(d)=|d|^2\le k^k\le4^4=256<307.
$$

If $\rho(d)=0$, then $\rho(N(d))=\rho(d)\rho(\bar d)=0$, so $307$ divides $N(d)$. The bound forces $N(d)=0$ and hence $d=0$. Conversely, $d=0$ implies $\rho(d)=0$. Since precisely the same minors vanish, the ranks agree over the two fields.

## Reproduce the check

Run the following command from the repository root to print the comparison.

```sh
julia --startup-file=no --project=. -e 'include("scripts/verification_generic/verify.jl"); SpectralCertificates.modular_report(stdout)'
```

| Quadripotent inputs | Row representatives | Row sets over $\mathbb{F}_{307}$ | Row sets over $\mathbb{Q}(\omega)$ |
|---:|---:|---:|---:|
| 2 | 5 | 16 | 16 |
| 3 | 21 | 2278 | 2278 |

Both counts include the empty row set. Running the full verification driver with an output directory writes this table to `mod307_masks.tsv`.
