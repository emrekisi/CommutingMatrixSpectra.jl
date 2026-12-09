# On the idempotency, involution and nilpotency of a linear combination of two matrices

C. Xu. *Linear Multilinear Algebra 63, 1664–1677* (2015). [Published paper](https://doi.org/10.1080/03081087.2014.966646)

## Theorem 2.4, pp. 1670–1671

The two-input calculation takes a nonzero tripotent $P$ and an involution $Q$, with an idempotent target. It gives 38 support–target families on 26 feasible commuting supports. Twelve isolated assignments lie outside all 11 printed alternatives. The item table also identifies sign and coefficient conventions affecting individual clauses.

Take $P=\operatorname{diag}(1,1,-1)$ and $Q=\operatorname{diag}(1,-1,1)$. Their mean is $\operatorname{diag}(1,0,0)$ and is idempotent. At $a=b=1/2$ a denominator used in the proof of (11) vanishes. The same example is covered in [Sarduvan and Özdemir (2008)](../2008_sarduvan_ozdemir/comparison.md) Theorem 2.2(a2) and [Uç, Özdemir and Özban (2015)](../2015_uc_ozdemir_ozban/comparison.md) Corollary 2.8(1)(c).

## Published items and calculated results

### Theorem 2.1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th.2.1 (p. 1668) | Nonzero idempotents P,Q; P+cQ square-zero, c!=0.<br>Commuting slice: B8 or B9 for idempotent coordinates; c=-1, P=Q. | **commuting restriction**<br>Joint diagonalizability makes square-zero equivalent to zero. Off-diagonal block products in the full theorem are invisible here. |

### Theorem 2.2

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th.2.2 first sentence: ker(Q-I)=0 (p. 1669) | P nonzero idempotent, Q nonzero tripotent; P+cQ square-zero.<br>Q=-P, c=1 on commuting inputs. | **matched**<br>x+c y=0 on every row in {0,1} times {-1,0,1}; exact commuting solution, implying the printed necessary condition. |
| Th.2.2 first sentence: ker(Q+I)=0 (p. 1669) | P nonzero idempotent, Q nonzero tripotent; P+cQ square-zero.<br>Q=P, c=-1 on commuting inputs. | **matched**<br>x+c y=0 on every row in {0,1} times {-1,0,1}; exact commuting solution, implying the printed necessary condition. |
| Th.2.2 verbal restatement (p. 1669) | P nonzero idempotent, Q nonzero tripotent; P+cQ square-zero.<br>c=1 corresponds to -Q idempotent; c=-1 corresponds to Q idempotent. | **printed sign reversal**<br>P=Q=diag(1,0), c=-1 disproves the verbal restatement while satisfying its preceding nullspace alternative. |

### Remark 2.3

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Remark 2.3 (p. 1670) | P nonzero idempotent, Q nonzero tripotent; P+cQ square-zero.<br>Combine Th.2.1 with the kernel alternatives of Th.2.2. | **methodological remark**<br>No new independent coefficient branch. |

### Theorem 2.4

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th.2.4(1) (p. 1670) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=1,b=s; S={(-1,s),(0,s)}. | **matched**<br>2 assignments. Here s=±1. |
| Th.2.4(2) (p. 1670–1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=1,b=s; S={(1,-s),(0,s)}, optionally also (-1,s). | **commuting restriction**<br>4 assignments; off-diagonal source blocks vanish upon commutation. Here s=±1. |
| Th.2.4(3) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=-1,b=s; S={(1,s),(0,s)}. | **matched**<br>2 assignments. Here s=±1. |
| Th.2.4(4) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=-1,b=s; S={(-1,-s),(0,s)}, optionally also (1,s). | **commuting restriction**<br>4 assignments; off-diagonal source blocks vanish upon commutation. Here s=±1. |
| Th.2.4(5) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=-2,b=s; S={(-1,-s),(0,s)}. | **matched**<br>2 assignments. Here s=±1. |
| Th.2.4(6) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>a=2,b=s; S={(1,-s),(0,s)}. | **matched**<br>2 assignments. Here s=±1. |
| Th.2.4(7) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>S={(-1,1)}; b-a in {0,1}. | **matched**<br>Two complex affine lines, axes deleted. Here s=±1. |
| Th.2.4(8) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>S={(-1,-1)}; a+b in {0,-1}. | **matched**<br>Two complex affine lines, axes deleted. Here s=±1. |
| Th.2.4(9) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>S={(1,1)}; a+b in {0,1}. | **matched**<br>Two complex affine lines, axes deleted. Here s=±1. |
| Th.2.4(10) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>S={(1,-1)}; a-b in {0,1}. | **matched**<br>Two complex affine lines, axes deleted. Here s=±1. |
| Th.2.4(11) (p. 1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>P has both signs; if Q=s P, the complex coefficient line is a+s b=0. | **printed sign/complex-coefficient issue**<br>The displayed P block on ker(P+I) misses its minus. Even after restoring it, take Q=-P and a=b=i: product ab=-1 selects the contrary source sign, yet the combination is zero. |
| Th.2.4 cases outside (1)–(11) (p. 1670–1671) | Nonzero tripotent P and involution Q; commuting restriction; a,b nonzero, target {0,1}.<br>H3,H11,H22,H30 (2 assignments each); H13,H23,H31,H32 (1 each). | **counterexample to necessity under the printed hypotheses**<br>Twelve real isolated support–target assignments. P=diag(1,1,-1), Q=diag(1,-1,1), a=b=1/2 gives diag(1,0,0). P is invertible and nonscalar; Q is not constant on the +1 eigenspace of P. The twelve isolated assignments occupy eight supports. The witness satisfies R09 Th. 2.2(a2), P+Q=I+PQ, and R16 Cor. 2.8(1)(c). |

### Theorem 2.5

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th.2.5(1) (p. 1673) | Nonzero tripotent P, involution Q, prescribed output involutory; commuting restriction.<br>When 0 occurs in P, b=±1, a=±2, q=-a*p/(2b) at every p!=0. q may take either sign at p=0. | **commuting restriction**<br>36 labelled support–target assignments. Noncommuting blocks require the original matrix criterion. |
| Th.2.5(2) (p. 1673–1674) | Nonzero tripotent P, involution Q, prescribed output involutory; commuting restriction.<br>For P invertible, Q=sP and a+s b=±1, s=±1. | **matched after block sign correction**<br>12 assignments (six supports); the displayed P again has +I on ker(P+I), while the proof uses -I. |

### Remark 2.6

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Remark 2.6, Table 2 (14) (p. 1675) | Commuting idempotent/tripotent, involutory output.<br>Domain R15.Rem2.6 (nonzero inputs) has 13 feasible supports and 32 assignments. | **methodological remark**<br>No exhaustive item list is asserted in this remark; full restricted output supplied. |
| Remark 2.6, Table 2 (17) (p. 1675) | Commutativity not assumed.<br>Joint rows solve its commuting part. | **commuting restriction**<br>Noncommuting pairs have no joint diagonal reduction. |

### Remark 2.7

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Remark 2.7 (p. 1675) | Method can extend to the question in source reference [12].<br>No extra theorem clause or coefficient family is asserted. | **methodological remark**<br>This is a method pointer, not a characterization. |

### Table 2

<details>
<summary>Show 20 comparisons</summary>

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Table 2 problem (1) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.01. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (2) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.02. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (3) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.01. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (4) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.02. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (5) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.05. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (6) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.06. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (7) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.07. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (8) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.08. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (9) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.05. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (10) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.06. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (11) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.07. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (12) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.08. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (13) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.13. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (14) (p. 1667) | Commuting sector.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.14. | **problem-list computation**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (15) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.13. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (16) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.16. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (17) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.14. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (18) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.18. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (19) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.19. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |
| Table 2 problem (20) (p. 1667) | Without a commutativity assumption.<br>All exact row/target assignments in quadratic_families.tsv domain R15.Table2.20. | **commuting restriction**<br>This historical problem list gives no theorem clauses of its own. The permissive table run includes zero inputs when their stated powers allow them; main-theorem runs enforce their nonzero hypotheses. |

</details>

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2015-xu/README.md#evidence)
