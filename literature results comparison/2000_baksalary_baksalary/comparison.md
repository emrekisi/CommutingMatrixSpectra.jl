# Idempotency of linear combinations of two idempotent matrices

J. K. Baksalary, O. M. Baksalary. *Linear Algebra Appl. 321, 3–7* (2000). [Published paper](https://doi.org/10.1016/S0024-3795(00)00225-1)

## Main theorem (a)(i)–(iii), p. 4

Let $P,Q$ be distinct, nonzero commuting idempotents and let both coefficients be nonzero. Over the complex numbers there are exactly three possibilities. If $PQ=0$, the pair is $(1,1)$. If $PQ=Q$, it is $(1,-1)$. If $PQ=P$, it is $(-1,1)$. All three occur.

The source also states its theorem over an arbitrary field. Over $\mathbb F_2$, take $P=\operatorname{diag}(1,0,1)$ and $Q=\operatorname{diag}(0,1,1)$. The sum with $(a,b)=(1,1)$ is idempotent and $PQ$ is distinct from $0,P,Q$. This fourth support is a separate field-specific observation.

## Published items and calculated results

### Main theorem

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Th. (a)(i) (p. 4)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. | $(a,b)=(1,1)$. S ⊆ {01 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a1. |
| Th. (a)(ii) (p. 4)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. | $(a,b)=(1,-1)$. S ⊆ {10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a2. |
| Th. (a)(iii) (p. 4)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. | $(a,b)=(-1,1)$. S ⊆ {01 11}; linear coefficient equations [row]=rhs: 1,0=-1;0,1=1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a3. |
| Th. (b) (p. 4)<br>Noncommuting distinct idempotents. | The nil-square difference condition belongs to the noncommuting sector; no joint-support ID. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Main theorem, unrestricted field statement (p. 3–5)<br>Distinct nonzero commuting matrices over a field of characteristic 2. | S={01,10,11}, c=(1,1); output word 110 in that row order. In characteristic two the general commuting answer is c=(1,1) for each of the four admissible supports. | **verified gap**<br>P1=diag(1,0,1), P2=diag(0,1,1) over F2; product diag(0,0,1) equals none of 0, P1 and P2. Equation (9) loses both scalar prefactors. boundaries.txt plus support proof. |

### Corollary 1

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Cor. 1 (p. 6)<br>Necessary only; commuting restriction. | For r=(x,y), both products have value xy in {0,1}. | **restriction**<br>Every Boolean row independently; no converse is inferred. |

### Corollary 2

| Published item and hypotheses | Corresponding system or solution | Comparison result |
|---|---|---|
| Cor. 2 (i) (p. 6)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. P1-P2 Hermitian; the source proves this removes the noncommuting alternative. | S ⊆ {01 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a1. |
| Cor. 2 (ii) (p. 6)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. P1-P2 Hermitian; the source proves this removes the noncommuting alternative. | S ⊆ {10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a2. |
| Cor. 2 (iii) (p. 6)<br>Over C; distinct nonzero idempotents, both coefficients nonzero; commuting. P1-P2 Hermitian; the source proves this removes the noncommuting alternative. | S ⊆ {01 11}; linear coefficient equations [row]=rhs: 1,0=-1;0,1=1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R01/a3. |

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2000-baksalary-baksalary/README.md#evidence)
