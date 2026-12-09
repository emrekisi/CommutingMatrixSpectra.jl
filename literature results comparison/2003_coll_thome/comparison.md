# Oblique projectors and group involutory matrices

C. Coll, N. Thome. *Appl. Math. Comput. 140, 517–522* (2003). [Published paper](https://doi.org/10.1016/S0096-3003(02)00249-7)

## Theorem 1(a), pp. 518–519

For distinct nonzero commuting idempotents, group involutivity reduces to tripotency of the sum. All four eligible reduced supports are feasible. The ten alternatives of Theorem 1(a) yield all 14 incidences with exactly the same coefficients as the eight alternatives in the 2006 paper ([Baksalary and Baksalary (2006)](../2006_baksalary_baksalary/comparison.md)).

The paper also treats noncommuting projectors. Baksalary and Baksalary ([Baksalary and Baksalary (2006)](../2006_baksalary_baksalary/comparison.md)) subsequently supplied additional noncommuting cases. Those are credited to the 2006 paper. The comparison here concerns the commuting classification.

## Published items and calculated results

### Lemma 1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma 1 (p. 518) | Two idempotents; commuting restriction<br>If PQ=QP then PQ=-QP, PQP+QPQ=0 and tripotency of P+Q are each equivalent to excluding (1,1). | **commuting restriction**<br>The omitted 00 row always gives 0; the common 11 row gives 2. |

### Theorem 1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Theorem 1(a)(I)(i) (p. 518–519) | Distinct nonzero commuting idempotents; PQ=0<br>Only (1,0),(0,1) are required. Coefficients (a,b)=(1,1). | **matched**<br>T1 a.I.1; 1 reduced support/coefficient incidence. |
| Theorem 1(a)(I)(ii) (p. 518–519) | Distinct nonzero commuting idempotents; PQ=0<br>Only (1,0),(0,1) are required. Coefficients (a,b)=(1,-1). | **matched**<br>T1 a.I.2; 1 reduced support/coefficient incidence. |
| Theorem 1(a)(I)(iii) (p. 518–519) | Distinct nonzero commuting idempotents; PQ=0<br>Only (1,0),(0,1) are required. Coefficients (a,b)=(-1,1). | **matched**<br>T1 a.I.3; 1 reduced support/coefficient incidence. |
| Theorem 1(a)(I)(iv) (p. 518–519) | Distinct nonzero commuting idempotents; PQ=0<br>Only (1,0),(0,1) are required. Coefficients (a,b)=(-1,-1). | **matched**<br>T1 a.I.4; 1 reduced support/coefficient incidence. |
| Theorem 1(a)(II)(i) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(1,-1); occupied (1,1) plus (1,0) or (0,1) or both. | **matched**<br>T1 a.II.1; 3 reduced incidence(s). |
| Theorem 1(a)(II)(ii) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(-1,1); occupied (1,1) plus (1,0) or (0,1) or both. | **matched**<br>T1 a.II.2; 3 reduced incidence(s). |
| Theorem 1(a)(II)(iii) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(-1,2); occupied (1,1) plus (1,0) only. | **matched**<br>T1 a.II.3; 1 reduced incidence(s). |
| Theorem 1(a)(II)(iv) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(2,-1); occupied (1,1) plus (0,1) only. | **matched**<br>T1 a.II.4; 1 reduced incidence(s). |
| Theorem 1(a)(II)(v) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(1,-2); occupied (1,1) plus (1,0) only. | **matched**<br>T1 a.II.5; 1 reduced incidence(s). |
| Theorem 1(a)(II)(vi) (p. 519) | Distinct nonzero commuting idempotents; PQ nonzero<br>(a,b)=(-2,1); occupied (1,1) plus (0,1) only. | **matched**<br>T1 a.II.6; 1 reduced incidence(s). |
| Theorem 1(b)(I)(i) (p. 519) | PQ≠QP, PQP=QPQ<br>(a,b)=(1,-1); no joint diagonal support. | **outside joint-support algorithm**<br>Equivalent to R06(b1); R06(c1),(c2) further address unequal triple products. |
| Theorem 1(b)(I)(ii) (p. 519) | PQ≠QP, PQP=QPQ<br>(a,b)=(-1,1); no joint diagonal support. | **outside joint-support algorithm**<br>Equivalent to R06(b2); R06(c1),(c2) further address unequal triple products. |

### Problem 1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Problem 1, solution (a) (p. 521) | Commuting projector pair in canonical coordinates<br>(a,b)=(1,-1); all rows of (E~,B~F~) yield -1,0,1. | **matched on canonical pair**<br>The feedback factorization and two-sided equivalences are separate hypotheses. |
| Problem 1, solution (b) (p. 521) | Noncommuting canonical projector pair with equal triple products<br>No joint support; verify (E~-B~F~)^3=E~-B~F~ using the products. | **outside joint-support algorithm**<br>This is an operator application of Theorem 1(b)(I). |

### Example 1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Example 1 (p. 522) | Commuting exhibited 3x3 canonical pair<br>S={(1,0),(0,1),(0,0)}, (a,b)=(1,-1), output diag(1,-1,0). | **matched**<br>Direct diagonal substitution of the published E and BF. |

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2003-coll-thome/README.md#evidence)
