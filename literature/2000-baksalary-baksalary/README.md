# R01 · Idempotency of linear combinations of two idempotent matrices

J. K. Baksalary, O. M. Baksalary. *Linear Algebra Appl. 321, 3–7* (2000). [Published paper](https://doi.org/10.1016/S0024-3795(00)00225-1)

**Main result recovered over ℂ.** Each of the three complex supports gives exactly the published coefficient pair. Characteristic two has an additional support.

## Main theorem (a)(i)–(iii), p. 4

Let $P,Q$ be distinct, nonzero commuting idempotents and let both coefficients be nonzero. Over the complex numbers there are exactly three possibilities. If $PQ=0$, the pair is $(1,1)$. If $PQ=Q$, it is $(1,-1)$. If $PQ=P$, it is $(-1,1)$. All three occur.

The source also states its theorem over an arbitrary field. Over $\mathbb F_2$, take $P=\operatorname{diag}(1,0,1)$ and $Q=\operatorname{diag}(0,1,1)$. The sum with $(a,b)=(1,1)$ is idempotent and $PQ$ is distinct from $0,P,Q$. This fourth support is a separate field-specific observation.

## Evidence

[Item-by-item comparison (9 records)](items.tsv) · [Julia verification](../../scripts/literature/idempotents/idempotents.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `idempotents/counts.tsv`, `idempotents/boundaries.txt` under the chosen output directory.

Related comparisons include [R02 · Baksalary, Baksalary & Styan (2002)](../2002-baksalary-baksalary-styan/) · [R05 · O. M. Baksalary (2004)](../2004-baksalary-disjoint/) · [R07 · Baksalary & Benítez (2007)](../2007-baksalary-benitez/).

[All 20 publications](../README.md)
