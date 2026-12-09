# A note on linear combinations of commuting tripotent matrices

J. K. Baksalary, O. M. Baksalary, H. Özdemir. *Linear Algebra Appl. 388, 45–51* (2004). [Published paper](https://doi.org/10.1016/j.laa.2004.01.011)

## Main theorem (a)–(g), p. 47

For nonzero commuting tripotents with $T_1\ne\pm T_2$, the seven alternatives recover 16 distinct ordered pairs of nonzero coefficients. Counting each pair on each admissible support gives 324 incidences across 108 feasible supports. The enumeration finds zero missing or excess incidences.

The same classification is organized differently in Theorem 2.1 of [Özdemir, Sarduvan, Özban and Güler (2009)](../2009_ozdemir_sarduvan_ozban_guler/comparison.md). For example, (g) here corresponds to 2.1(a) there. On every joint row $(x,y)$ the condition is $x^2=y^2$, and the two signs in $(\pm1/2,\pm1/2)$ are independent.

## Published items and calculated results

### Main theorem

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Theorem(a) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(1,−1); x²y=xy² | **matched**<br>tripotent_details.tsv 04T/a: 108 support–coefficient-pair incidences |
| Theorem(b) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(1,−2); x²y=y=xy² | **matched**<br>tripotent_details.tsv 04T/b: 18 support–coefficient-pair incidences |
| Theorem(c) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(2,−1); x²y=x=xy² | **matched**<br>tripotent_details.tsv 04T/c: 18 support–coefficient-pair incidences |
| Theorem(d) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(1,1); x²y=−xy² | **matched**<br>tripotent_details.tsv 04T/d: 108 support–coefficient-pair incidences |
| Theorem(e) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(1,2); x²y=y=−xy² | **matched**<br>tripotent_details.tsv 04T/e: 18 support–coefficient-pair incidences |
| Theorem(f) (p. 47)<br>Nonzero, commuting, T1≠±T2 | ±(2,1); x²y=−x=−xy² | **matched**<br>tripotent_details.tsv 04T/f: 18 support–coefficient-pair incidences |
| Theorem(g) (p. 47)<br>Nonzero, commuting, T1≠±T2 | (±1/2,±1/2) with independent signs; x²=y² | **matched**<br>tripotent_details.tsv 04T/g: 36 support–coefficient-pair incidences For every occupied tripotent row, x²y=y and xy²=x are equivalent to simultaneous vanishing, that is, x²=y². This is R10 Th. 2.1(a). |

### Equations

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Eq. (2.1), branch 1 (p. 46)<br>T2=T1≠0 | c1 + (1)c2 = 0 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output 0T1 |
| Eq. (2.1), branch 2 (p. 46)<br>T2=T1≠0 | c1 + (1)c2 = 1 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output 1T1 |
| Eq. (2.1), branch 3 (p. 46)<br>T2=T1≠0 | c1 + (1)c2 = -1 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output -1T1 |
| Eq. (2.2), branch 1 (p. 46–47)<br>T2=−T1≠0 | c1 + (-1)c2 = 0 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output 0T1 |
| Eq. (2.2), branch 2 (p. 46–47)<br>T2=−T1≠0 | c1 + (-1)c2 = 1 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output 1T1 |
| Eq. (2.2), branch 3 (p. 46–47)<br>T2=−T1≠0 | c1 + (-1)c2 = -1 | **matched**<br>One direction of nonzero support rows; direct scalar reduction, output -1T1 |

### Corollary 1

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Cor. 1(a) (p. 50)<br>xy=0 on every row | (±1,±1), independent signs | **matched**<br>tripotent_details.tsv 04A/a: 36 support–coefficient-pair incidences |
| Cor. 1(b), positive (p. 50)<br>xy=y on every row | coordinate 2 in {0,1}; ±(1,−1); x²y=xy² or ±(1,−2); x²y=y=xy² | **matched**<br>tripotent_details.tsv 04B/positive: 12 support–coefficient-pair incidences |
| Cor. 1(b), negative (p. 50)<br>xy=y on every row | coordinate 2 in {0,−1}; ±(1,1); x²y=−xy² or ±(1,2); x²y=y=−xy² | **matched**<br>tripotent_details.tsv 04B/negative: 12 support–coefficient-pair incidences |
| Cor. 1(b), square (p. 50)<br>xy=y on every row | coordinate 1 is the square of coordinate 2; (±1/2,±1/2) with independent signs; x²=y² | **matched**<br>tripotent_details.tsv 04B/square: 4 support–coefficient-pair incidences |
| Cor. 1(c), positive (p. 50)<br>xy=x on every row | coordinate 1 in {0,1}; ±(1,−1); x²y=xy² or ±(2,−1); x²y=x=xy² | **matched**<br>tripotent_details.tsv 04C/positive: 12 support–coefficient-pair incidences |
| Cor. 1(c), negative (p. 50)<br>xy=x on every row | coordinate 1 in {0,−1}; ±(1,1); x²y=−xy² or ±(2,1); x²y=−x=−xy² | **matched**<br>tripotent_details.tsv 04C/negative: 12 support–coefficient-pair incidences |
| Cor. 1(c), square (p. 50)<br>xy=x on every row | coordinate 2 is the square of coordinate 1; (±1/2,±1/2) with independent signs; x²=y² | **matched**<br>tripotent_details.tsv 04C/square: 4 support–coefficient-pair incidences |

### Corollary 2

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Cor. 2(a) (p. 50)<br>Nonzero distinct commuting idempotents | ±(1,−1); all idempotent-input rows | **matched**<br>tripotent_details.tsv 04I/a: 8 support–coefficient-pair incidences |
| Cor. 2(b) (p. 50)<br>Nonzero distinct commuting idempotents | ±(1,−2); xy=y | **matched**<br>tripotent_details.tsv 04I/b: 2 support–coefficient-pair incidences |
| Cor. 2(c) (p. 51)<br>Nonzero distinct commuting idempotents | ±(2,−1); xy=x | **matched**<br>tripotent_details.tsv 04I/c: 2 support–coefficient-pair incidences |
| Cor. 2(d) (p. 51)<br>Nonzero distinct commuting idempotents | ±(1,1); xy=0 | **matched**<br>tripotent_details.tsv 04I/d: 2 support–coefficient-pair incidences |

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2004-baksalary-baksalary-ozdemir/README.md#evidence)
