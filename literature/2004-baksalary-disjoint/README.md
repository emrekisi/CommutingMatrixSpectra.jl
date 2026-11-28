# R05 · Idempotency of linear combinations of three idempotent matrices, two of which are disjoint

O. M. Baksalary. *Linear Algebra Appl. 388, 67–78* (2004). [Published paper](https://doi.org/10.1016/S0024-3795(02)00545-1)

**Complete agreement in scope.** All ten commuting alternatives cover 19 target assignments on 12 feasible supports.

## Theorem 1(a1)–(a10)

The three idempotents are nonzero, commute pairwise, and satisfy $P_2P_3=0$. Enumerating occupied Boolean joint rows and solving for an idempotent target gives 12 feasible supports and 19 support–target assignments. All 19 occur in the ten lettered cases of Theorem 1(a).

Some lettered cases have two alternatives. Expanding their disjunctions gives 17 branches. The 19 assignments count a target value at every occupied row for a given support, so these two counts have different units. The other parts of the theorem allow noncommuting inputs.

## Evidence

[Item-by-item comparison (44 records)](items.tsv) · [Julia verification](../../scripts/literature/idempotents/idempotents.jl)

The [verification driver](../../scripts/literature/verify.jl) generates `idempotents/counts.tsv`, `idempotents/branch_results.tsv` under the chosen output directory.

Related comparisons include [R07 · Baksalary & Benítez (2007)](../2007-baksalary-benitez/).

[All 20 publications](../README.md)
