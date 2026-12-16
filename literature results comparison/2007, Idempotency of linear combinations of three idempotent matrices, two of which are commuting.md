# Idempotency of linear combinations of three idempotent matrices, two of which are commuting

O. M. Baksalary, J. Benítez. *Linear Algebra Appl. 424, 320–337* (2007). [Published paper](https://doi.org/10.1016/j.laa.2007.02.016)

## Our solution

Let $P_1,P_2,P_3$ be nonzero commuting idempotents and $abc\ne0$. Each occurring row $(x,y,z)$ requires $ax+by+cz\in\{0,1\}$. The rows in order are $(1,1,1), (1,1,0), (1,0,1), (1,0,0), (0,1,1), (0,1,0), (0,0,1)$. There are 63 feasible systems with 97 affine branches, including points.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| G1 | $1_{(1)}$ | 1 | $a+b+c\in\{0,1\}$ |
| G2 | $8_{(1,2)}$ | 3 | $(a+b,c)\in\{(0,1),(1,-1)\}$ |
| G3 | $10_{(1,4)}$ | 3 | $(a,b+c)\in\{(1,-1),(1,0)\}$ |
| G4 | $14_{(2,3)}$ | 3 | $(a+c,b-c)\in\{(0,0),(0,1),(1,-1),(1,0)\}$ |
| G5 | $18_{(2,7)}$ | 3 | $(a+b,c)\in\{(0,1),(1,1)\}$ |
| G6 | $29_{(1,2,3)}$ | 3 | $(2,-1,-1), (-1,1,1)$ |
| G7 | $30_{(1,2,4)}$ | 30 | $(1,-1,1)$ |
| G8 | $33_{(1,2,7)}$ | 3 | $(a+b,c)=(0,1)$ |
| G9 | $39_{(1,4,6)}$ | 3 | $(1,1,-1), (1,1,-2)$ |
| G10 | $44_{(2,3,4)}$ | 3 | $(1,-1,-1)$ |
| G11 | $45_{(2,3,5)}$ | 1 | $(1/2,1/2,1/2), (1/2,1/2,-1/2), (1/2,-1/2,1/2), (-1/2,1/2,1/2)$ |
| G12 | $46_{(2,3,6)}$ | 6 | $(-1,1,2), (-1,1,1)$ |
| G13 | $62_{(4,6,7)}$ | 1 | $(1,1,1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| Theorem 1 (a) · 322–323 | G1, G2, G3, G4, G5, G6, G7, G8, G9, G12 / 58 systems | $(-1,1,1)$ |
| Theorem 1 (b) · 322–323 | G4, G5, G12 / 14,16,18,20,21,23,46,47,48,52,54,57 | $(-1,2,1)$ |
| Theorem 1 (c) · 322–323 | G4, G11 / 14,16,20,45 | $(\pm1/2,1/2,1/2)$ |
| Theorem 1 (d) · 322–323 | G4, G10 / 14,16,20,44,51,58 | $(1,-1,-1)$ |
| Theorem 1 (e) · 322–323 | G1, G3, G9 / 1,10,12,13,39,40,43 | $(1,-2,1)$ |
| Theorem 1 (f) · 322–323 | G1, G2, G4, G6 / 1,8,9,11,14,16,20,29,31,35 | $(2,-1,-1)$ |
| Theorem 1 (g) · 322–323 | G1, G3 / 1,10,12,13 | $a=1,\ b+c=-1$ |
| Theorem 1 (h) · 322–323 | G1, G2, G3, G5, G8 / 1,8,9,10,11,12,13,18,21,23,33,36,38 | $a+c=0,\ b=1$ |
| Theorem 1 (i) · 322–323 | G1, G2 / 1,8,9,11 | $a+c=1,\ b=-1$ |
| Theorem 1 (j) · 322–323 | G5 / 18,21,23 | $a=1,\ b+c=1$ |
| Theorem 1 (k) · 322–323 | G4 / 14,16,20 | $a+b,a+c\in\{0,1\}$ |
| Theorem 1 (l) · 322–323 | G13 / 62 | $(1,1,1)$ |
| Theorem 1 (m) · 322–323 | G1 / 1 | $a+b+c\in\{0,1\}$ |
| Theorem 2 · 328 (a) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (b) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (c) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (d) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (e) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (f) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (g) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (h) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (i) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (j) | Outside scope | A noncommuting pair is required. |
| Theorem 2 · 328 (k) | Outside scope | A noncommuting pair is required. |
| Theorem 3 · 332 (a) | Outside scope | A noncommuting pair is required. |
| Theorem 3 · 332 (b) | Outside scope | A noncommuting pair is required. |
| Theorem 3 · 332 (c) | Outside scope | A noncommuting pair is required. |
| Theorem 3 · 332 (d) | Outside scope | A noncommuting pair is required. |
| Theorem 4 · 335 (a) | Outside scope | A noncommuting pair is required. |
| Theorem 4 · 335 (b) | Outside scope | A noncommuting pair is required. |
| Theorem 4 · 335 (c) | Outside scope | A noncommuting pair is required. |
| Theorem 4 · 335 (d) | Outside scope | A noncommuting pair is required. |
| Theorem 4 · 335 (e) | Outside scope | A noncommuting pair is required. |
| Theorem 5 · 336 (a) | Outside scope | A noncommuting pair is required. |
| Theorem 5 · 336 (b) | Outside scope | A noncommuting pair is required. |

## Verification

For (a)–(k) the coefficients in the last column are in the order $i,j,k$. Use all permutations. In particular, switching $j,k$ in (k) supplies $(a+b,a+c)=(1,0)$. Substitute the three zero-one entries of each row in the published identities. Retain an alternative only if every row satisfies it. Reduce its coefficient equations and discard forced zero coefficients. In the forward direction each resulting affine set is contained in one of the displayed branches. In the reverse direction every branch occurs in full in the union of the alternatives. This check includes supports with no admissible solution. For example, the identity in (a) becomes $x+yz=xy+xz$, which is equivalent on binary rows to $-x+y+z\in\{0,1\}$. Theorem 1 covers the 13 groups. The other theorems assume at least one noncommuting pair.

<details>
<summary>G · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| G2 | $(1,2,3)$ | $8_{(1,2)}$ |
| G2 | $(1,3,2)$ | $9_{(1,3)}$ |
| G2 | $(3,1,2)$ | $11_{(1,5)}$ |
| G3 | $(1,2,3)$ | $10_{(1,4)}$ |
| G3 | $(2,1,3)$ | $12_{(1,6)}$ |
| G3 | $(2,3,1)$ | $13_{(1,7)}$ |
| G4 | $(1,2,3)$ | $14_{(2,3)}$ |
| G4 | $(2,1,3)$ | $16_{(2,5)}$ |
| G4 | $(2,3,1)$ | $20_{(3,5)}$ |
| G5 | $(1,2,3)$ | $18_{(2,7)}$ |
| G5 | $(1,3,2)$ | $21_{(3,6)}$ |
| G5 | $(3,1,2)$ | $23_{(4,5)}$ |
| G6 | $(1,2,3)$ | $29_{(1,2,3)}$ |
| G6 | $(2,1,3)$ | $31_{(1,2,5)}$ |
| G6 | $(2,3,1)$ | $35_{(1,3,5)}$ |
| G7 | $(1,2,3)$ | $30_{(1,2,4)}, 42_{(1,5,7)}, 50_{(2,4,7)}, 61_{(4,5,7)}, 68_{(1,2,4,5)}, 70_{(1,2,4,7)}, 72_{(1,2,5,7)}, 81_{(1,4,5,7)}$ |
| G7 | $(1,2,3)$ | $91_{(2,4,5,7)}, 106_{(1,2,4,5,7)}$ |
| G7 | $(2,1,3)$ | $32_{(1,2,6)}, 37_{(1,3,7)}, 53_{(2,6,7)}, 59_{(3,6,7)}, 66_{(1,2,3,6)}, 67_{(1,2,3,7)}, 73_{(1,2,6,7)}, 79_{(1,3,6,7)}$ |
| G7 | $(2,1,3)$ | $89_{(2,3,6,7)}, 104_{(1,2,3,6,7)}$ |
| G7 | $(1,3,2)$ | $34_{(1,3,4)}, 41_{(1,5,6)}, 55_{(3,4,6)}, 60_{(4,5,6)}, 74_{(1,3,4,5)}, 75_{(1,3,4,6)}, 77_{(1,3,5,6)}, 80_{(1,4,5,6)}$ |
| G7 | $(1,3,2)$ | $94_{(3,4,5,6)}, 109_{(1,3,4,5,6)}$ |
| G8 | $(1,2,3)$ | $33_{(1,2,7)}$ |
| G8 | $(1,3,2)$ | $36_{(1,3,6)}$ |
| G8 | $(3,1,2)$ | $38_{(1,4,5)}$ |
| G9 | $(1,2,3)$ | $39_{(1,4,6)}$ |
| G9 | $(1,3,2)$ | $40_{(1,4,7)}$ |
| G9 | $(3,1,2)$ | $43_{(1,6,7)}$ |
| G10 | $(1,2,3)$ | $44_{(2,3,4)}$ |
| G10 | $(2,1,3)$ | $51_{(2,5,6)}$ |
| G10 | $(2,3,1)$ | $58_{(3,5,7)}$ |
| G12 | $(1,2,3)$ | $46_{(2,3,6)}$ |
| G12 | $(1,3,2)$ | $47_{(2,3,7)}$ |
| G12 | $(2,1,3)$ | $48_{(2,4,5)}$ |
| G12 | $(3,1,2)$ | $52_{(2,5,7)}$ |
| G12 | $(2,3,1)$ | $54_{(3,4,5)}$ |
| G12 | $(3,2,1)$ | $57_{(3,5,6)}$ |

</details>

[Comparison index](README.md)
