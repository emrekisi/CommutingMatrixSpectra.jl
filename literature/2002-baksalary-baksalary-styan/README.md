# R02 · Idempotency of linear combinations of an idempotent matrix and a tripotent matrix

J. K. Baksalary, O. M. Baksalary, G. P. H. Styan. *Linear Algebra Appl. 354, 21–34* (2002). [Published paper](https://doi.org/10.1016/S0024-3795(02)00343-9)

**Main theorem recovered.** The six commuting cases give all eight target assignments on five supports. Coincident inputs add families to the introductory reduction.

## Theorem 1(a), p. 23, and introductory reduction, p. 22

Theorem 1(a) takes a nonzero idempotent and an essentially tripotent input. Requiring the tripotent to attain both signs gives five feasible labelled supports and eight support–target assignments. The six published alternatives cover all eight.

In the preliminary reduction, take the first input to be a nonzero idempotent $P$ and the second to be $P$ or $-P$. Idempotency is equivalent to $a+b\in\{0,1\}$ or $a-b\in\{0,1\}$, respectively. The distinctness assumption from the earlier two-idempotent theorem matters at this step.

## Evidence

[Item-by-item comparison (30 records)](items.tsv) · [Julia verification](../../scripts/literature/idempotents/idempotents.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `idempotents/counts.tsv`, `idempotents/boundaries.txt` under the chosen output directory.

Related comparisons include [R01 · Baksalary & Baksalary (2000)](../2000-baksalary-baksalary/).

[All 20 publications](../README.md)
