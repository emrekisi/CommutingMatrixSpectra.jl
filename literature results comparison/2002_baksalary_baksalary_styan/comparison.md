# Idempotency of linear combinations of an idempotent matrix and a tripotent matrix

J. K. Baksalary, O. M. Baksalary, G. P. H. Styan. *Linear Algebra Appl. 354, 21–34* (2002). [Published paper](https://doi.org/10.1016/S0024-3795(02)00343-9)

## Theorem 1(a), p. 23, and introductory reduction, p. 22

Theorem 1(a) takes a nonzero idempotent and an essentially tripotent input. Requiring the tripotent to attain both signs gives five feasible labelled supports and eight support–target assignments. The six published alternatives cover all eight.

In the preliminary reduction, take the first input to be a nonzero idempotent $P$ and the second to be $P$ or $-P$. Idempotency is equivalent to $a+b\in\{0,1\}$ or $a-b\in\{0,1\}$, respectively. The distinctness assumption from the earlier two-idempotent theorem matters at this step.

## Published items and calculated results

### Introductory reduction

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Intro., B=B1, (i) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {01 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1. Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02+/a1. |
| Intro., B=B1, (ii) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1. Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02+/a2. |
| Intro., B=B1, (iii) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {01 11}; linear coefficient equations [row]=rhs: 1,0=-1;0,1=1. Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02+/a3. |
| Intro., B=B1, (iv) (p. 22) | The remaining idempotent fails to commute with A.<br>Noncommuting alternative recalled from R01(b). | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Intro., B=B1, equal inputs (p. 22) | Introductory reduction only; the two nonzero idempotents coincide.<br>S={11} in idempotent coordinates; c1+c2 ∈ {0,1}. Taking c1=2 and c2=-2 or -1 gives zero or identity, respectively. | **verified boundary omission**<br>The source cited on p. 22 requires distinct idempotents; this qualification limits the two introductory recalls and leaves Theorem 1 intact. See boundaries.txt. |
| Intro., B=-B2, (i) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {01 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1 (second variable is -c2). Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02-/a1. |
| Intro., B=-B2, (ii) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1 (second variable is -c2). Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02-/a2. |
| Intro., B=-B2, (iii) (p. 22) | Degenerate tripotent; distinct nonzero A and the remaining idempotent; all commute.<br>S ⊆ {01 11}; linear coefficient equations [row]=rhs: 1,0=-1;0,1=1 (second variable is -c2). Coordinates are those of the two idempotents. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02-/a3. |
| Intro., B=-B2, (iv) (p. 22) | The remaining idempotent fails to commute with A.<br>Noncommuting alternative recalled from R01(b). | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Intro., B=-B2, equal inputs (p. 22) | Introductory reduction only; the two nonzero idempotents coincide.<br>S={11} in idempotent coordinates; c1−c2 ∈ {0,1}. Taking c1=2 and c2=2 or 1 gives zero or identity, respectively. | **verified boundary omission**<br>The source cited on p. 22 requires distinct idempotents; this qualification limits the two introductory recalls and leaves Theorem 1 intact. See boundaries.txt. |

### Theorem 1

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th. 1(a1) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {01 1- 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>2 actual support(s); 2 full, 0 partial assigned fiber(s); ledger R02/a1. |
| Th. 1(a2) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {01 1-}; linear coefficient equations [row]=rhs: 1,0=2;0,1=1. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a2. |
| Th. 1(a3) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {0- 10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>2 actual support(s); 2 full, 0 partial assigned fiber(s); ledger R02/a3. |
| Th. 1(a4) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {0- 11}; linear coefficient equations [row]=rhs: 1,0=2;0,1=-1. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a4. |
| Th. 1(a5) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {1- 11}; linear coefficient equations [row]=rhs: 1,0=1/2;0,1=1/2. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a5. |
| Th. 1(a6) (p. 23) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0.<br>S ⊆ {1- 11}; linear coefficient equations [row]=rhs: 1,0=1/2;0,1=-1/2. In the signed coordinate, - denotes the eigenvalue -1. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a6. |
| Th. 1(b1) (p. 23) | A commutes only with B1.<br>At least one spectral projection B1 or B2 fails to commute with A; both are polynomials in B. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Th. 1(b2) (p. 23) | A commutes only with B1.<br>At least one spectral projection B1 or B2 fails to commute with A; both are polynomials in B. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Th. 1(c1) (p. 24) | A commutes only with B2.<br>At least one spectral projection B1 or B2 fails to commute with A; both are polynomials in B. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Th. 1(c2) (p. 24) | A commutes only with B2.<br>At least one spectral projection B1 or B2 fails to commute with A; both are polynomials in B. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |
| Th. 1(d) (p. 24) | A commutes with neither B1 nor B2.<br>The matrix equation for c2 has no joint-support representation. | **outside**<br>A simultaneous scalar support would force every matrix commutator to vanish. |

### Theorem 2

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th. 2 (p. 28) | Necessary condition; commuting restriction.<br>For signed row (a,b), both orders of the product A(B1+B2) have value a b² in {0,1}. | **restriction**<br>Boolean-by-sign evaluation on all six rows. |

### Related statements

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Lemma before Th. 3, forward (p. 29) | Two arbitrary idempotents; commuting restriction.<br>If (x-y)²=1, then xy=0=1-(x-y)². | **restriction**<br>The two possibilities are 01 and 10. |
| Lemma before Th. 3, converse (p. 29) | Two arbitrary idempotents; commuting restriction.<br>If xy=1, then x=y=1 and (x-y)²=0. | **restriction**<br>Single possible row 11. |

### Theorem 3

| Published item and page | Hypotheses and calculated result | Comparison and evidence |
|---|---|---|
| Th. 3(i) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {01 1- 10}; linear coefficient equations [row]=rhs: 1,0=1;0,1=1. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>2 actual support(s); 2 full, 0 partial assigned fiber(s); ledger R02/a1. |
| Th. 3(ii) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {01 1-}; linear coefficient equations [row]=rhs: 1,0=2;0,1=1. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a2. |
| Th. 3(iii) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {0- 10 11}; linear coefficient equations [row]=rhs: 1,0=1;0,1=-1. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>2 actual support(s); 2 full, 0 partial assigned fiber(s); ledger R02/a3. |
| Th. 3(iv) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {0- 11}; linear coefficient equations [row]=rhs: 1,0=2;0,1=-1. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a4. |
| Th. 3(v) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {1- 11}; linear coefficient equations [row]=rhs: 1,0=1/2;0,1=1/2. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a5. |
| Th. 3(vi) (p. 30) | Over C; A nonzero, B has both signs, c1,c2 nonzero; [A,B]=0. The source imposes Hermitian A-B1 and A-B2.<br>S ⊆ {1- 11}; linear coefficient equations [row]=rhs: 1,0=1/2;0,1=-1/2. Diagonal realizations satisfy both Hermitian hypotheses. | **matched**<br>1 actual support(s); 1 full, 0 partial assigned fiber(s); ledger R02/a6. |

[All publications](../README.md) · [Archived calculations and verification files](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/b5d17b2f5de0a53d400b6be38e063779aa4aba2a/backup/literature/2002-baksalary-baksalary-styan/README.md#evidence)
