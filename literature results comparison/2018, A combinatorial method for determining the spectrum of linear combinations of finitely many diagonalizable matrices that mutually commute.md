# A combinatorial method for determining the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute

E. Kişi, H. Özdemir. *Math. Commun. 23, 61–78* (2018). [Published paper](https://hrcak.srce.hr/file/283364)

## Our solution

All three inputs commute. The first is involutive. V has two further involutions, S one further involution followed by a nonzero singular tripotent, and T two nonzero singular tripotents. Put the involutions first, swapping coefficients with the inputs. For $abc\ne0$ solve $ax+by+cz\in\{0,\pm1\}$ on the normalized support. We obtain 14, 42 and 131 systems, respectively. Each sign on a matrix is applied to its coefficient as well. We evaluate the matrix identity on every row, then compare its coefficient set with the reduced system. For the reverse test a printed alternative must contain a whole branch. A finite union of proper affine subspaces cannot cover an affine space over $\mathbb C$. We exclude the coordinate hyperplanes in both tests. A group marked † has at least one affected member. The foldout specifies the exact systems and branches. A double dagger ‡ marks a complete solution set requiring more rows than inputs. It need not contain any new individual coefficient.

**V · Theorem 1**  
The rows in order are $(1,1,1), (1,1,-1), (1,-1,1), (1,-1,-1)$.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| V1 | $1_{(1)}$ | 4 | $a+b+c\in\{-1,0,1\}$ |
| V2 | $5_{(1,2)}$ | 6 | $(a+b,c)\in\{(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,1),(1/2,-1/2),(1/2,1/2)\}$ |
| V3 | $11_{(1,2,3)}$ | 4 | $\pm (1,-1/2,-1/2), \pm (1,-1,-1), \pm (1/2,-1/2,-1), \pm (1/2,-1,-1/2)$ |

**S · Theorem 2**  
The rows in order are $(1,1,1), (1,1,0), (1,1,-1), (1,-1,1), (1,-1,0), (1,-1,-1)$.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| S2 | $7_{(1,2)}$ | 4 | $(a+b,c)\in\{(-1,1),(-1,2),(0,-1),(0,1),(1,-2),(1,-1)\}$ |
| S5 | $10_{(1,5)}$ | 4 | $(a+1/2c,b+1/2c)\in\{(-1,0),(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,0),(0,1),(1/2,-1/2),(1/2,1/2),(1,0)\}$ |
| S6 | $22_{(1,2,3)}$ | 2 | $(a+b,c)\in\{(0,-1),(0,1)\}$ |
| S7 | $23_{(1,2,4)}$ | 8 | $\pm (2,-1,-2), \pm (3/2,-1/2,-1), \pm (3/2,-1/2,-2), \pm (1,-1,-1), \pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ |
| S8 | $24_{(1,2,5)}$ | 4 | $\pm (1/2,1/2,-1), \pm (1/2,1/2,-2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ |
| S10 | $27_{(1,3,5)}$ | 2 | $\pm (3/4,-1/4,1/2), \pm (3/4,-1/4,-1/2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1), \pm (1/4,1/4,1/2), \pm (1/4,1/4,-1/2), \pm (1/4,-3/4,1/2), \pm (1/4,-3/4,-1/2)$ † |
| S11 | $42_{(1,2,3,4)}$ | 4 | $\pm (1,-1,-1), \pm (1/2,-1/2,-1)$ † ‡ |
| S12 | $43_{(1,2,3,5)}$ | 2 | $\pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ † ‡ |
| S13 | $45_{(1,2,4,5)}$ | 4 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ † ‡ |
| S14 | $46_{(1,2,4,6)}$ | 8 | $\pm (1/2,1/2,-1)$ † ‡ |

**T · Theorem 3**  
The rows in order are $(1,1,1), (1,1,0), (1,1,-1), (1,0,1), (1,0,0), (1,0,-1), (1,-1,1), (1,-1,0), (1,-1,-1)$.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| T4 | $13_{(1,5)}$ | 4 | $(a,b+c)\in\{(-1,0),(-1,1),(-1,2),(1,-2),(1,-1),(1,0)\}$ |
| T7 | $19_{(2,4)}$ | 4 | $(a+c,b-c)\in\{(-1,0),(-1,1),(-1,2),(0,-1),(0,0),(0,1),(1,-2),(1,-1),(1,0)\}$ † |
| T9 | $47_{(1,2,4)}$ | 4 | $\pm (3,-2,-2), \pm (2,-1,-1), \pm (2,-1,-2), \pm (2,-2,-1), \pm (1,-1,-1)$ |
| T10 | $48_{(1,2,5)}$ | 8 | $\pm (1,-1,1), \pm (1,-1,-1), \pm (1,-2,2), \pm (1,-2,1)$ |
| T11 | $49_{(1,2,6)}$ | 8 | $\pm (3,-4,2), \pm (2,-2,1), \pm (2,-3,2), \pm (2,-3,1), \pm (1,-1,1), \pm (1,-2,2), \pm (1,-2,1)$ † |
| T15 | $54_{(1,3,5)}$ | 4 | $\pm (1,-1/2,1/2), \pm (1,-1/2,-1/2), \pm (1,-1,1), \pm (1,-1,-1), \pm (1,-3/2,1/2), \pm (1,-3/2,-1/2)$ |
| T18 | $64_{(1,5,6)}$ | 8 | $\pm (1,-1,1), \pm (1,-2,2), \pm (1,-2,1), \pm (1,-3,2), \pm (1,-3,1), \pm (1,-4,2)$ † |
| T19 | $67_{(1,5,9)}$ | 2 | $(a,b+c)\in\{(-1,0),(1,0)\}$ |
| T20 | $69_{(1,6,8)}$ | 4 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,4/3,-2/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,4/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † |
| T21 | $80_{(2,4,5)}$ | 4 | $\pm (1,-1,-1), \pm (1,-1,-2), \pm (1,-2,-1), \pm (1,-2,-2)$ |
| T22 | $81_{(2,4,6)}$ | 4 | $\pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2), \pm (1/2,-3/2,1/2), \pm (1/2,-3/2,-1/2)$ |
| T23 | $130_{(1,2,3,4)}$ | 8 | $\pm (2,-2,-1), \pm (1,-1,-1)$ † ‡ |
| T24 | $131_{(1,2,3,5)}$ | 4 | $\pm (1,-1,1), \pm (1,-1,-1)$ ‡ |
| T27 | $136_{(1,2,4,5)}$ | 36 | $\pm (1,-1,-1)$ ‡ |
| T28 | $141_{(1,2,5,6)}$ | 8 | $\pm (1,-1,1), \pm (1,-2,2), \pm (1,-2,1)$ ‡ |
| T29 | $144_{(1,2,5,9)}$ | 16 | $\pm (1,-1,1), \pm (1,-2,2)$ ‡ |
| T33 | $157_{(1,3,5,7)}$ | 4 | $\pm (1,-1/2,-1/2), \pm (1,-1,-1)$ † ‡ |
| T34 | $206_{(2,4,6,8)}$ | 1 | $\pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2)$ ‡ |

**P · the two-idempotent example on p. 76.** Write $P^2=P$, $Q^2=Q$ and take both matrices nonzero. The rows $(1,1),(1,0),(0,1)$ give $a+b,a,b$, respectively.

| Group | System and row indices | All solutions |
| --- | --- | --- |
| P1 | $1_{(1)}$ | $a+b\in\{0,1\}$ |
| P2 | $4_{(1,2)}$ | $(1,-1)$ |
| P2 | $5_{(1,3)}$ | $(-1,1)$ |
| P3 | $6_{(2,3)}$ | $(1,1)$ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 1 (a) · 69, Table 3 nos. 1,2,3,4 | V1 / 1,2,3,4 | The printed test gives the full set on at least one support in this orientation. |
| 1 (b) · 69, Table 3 nos. 10,11,12,18,19,25 | V2 / 5,6,7,8,9,10 | The printed test gives the full set on at least one support in this orientation. |
| 1 (c) · 69, Table 3 nos. 46,47,53,74 | V3 / 11,12,13,14 | The printed test gives the full set on at least one support in this orientation. |
| 2 (a′) · 69–70, Table 3 nos. 13,15,21,23,26,29,32,33 | S2 / 7,12,19,21 | The printed test gives the full set on at least one support in this orientation. |
| 2 (b′) · 69–70, Table 3 nos. 14,20,27,31 | S5 / 10,13,15,17 | No full match in this orientation. Some admitted branches fail the row test. |
| 2 (c′) · 69–70, Table 3 nos. 16,22,28,34 | S5 / 10,13,15,17 | The printed test gives the full set on at least one support in this orientation. |
| 2 (d′) · 69–70, Table 3 nos. 48,49,50,51,95,96,97,98 | S7 / 25,31,32,38 | The printed test gives the full set on at least one support in this orientation. |
| 2 (e′) · 69–70, Table 3 nos. 54,61,78,81 | S6 / 22,41 | The printed test gives the full set on at least one support in this orientation. |
| 2 (f′) · 69–70, Table 3 nos. 55,62,77,80 | S10 / 27,36 | No full match in this orientation. Some admitted branches fail the row test. |
| 2 (g′) · 69–70, Table 3 nos. 56,57,59,60,75,76,82,83 | S7 / 23,29,34,40 | The printed test gives the full set on at least one support in this orientation. Read the unindexed $T$ as the third factor. |
| 2 (h′) · 69–70, Table 3 nos. 64,71,85,92,100,107,110,117 | S8 / 24,33,35,37 | The printed test gives the full set on at least one support in this orientation. |
| 3 (a′′) · 70–72, Table 3 nos. 17,24,30,35 | T4 / 13,26,37,39 | The printed test gives the full set on at least one support in this orientation. |
| 3 (b′′) · 70–72, Table 3 nos. 37,38,40,41 | T7 / 19,21,34,41 | No full match in this orientation. Some admitted branches fail the row test. |
| 3 (c′′) · 70–72, Table 3 nos. 52,99 | T19 / 67,101 | The printed test gives the full set on at least one support in this orientation. |
| 3 (d′′) · 70–72, Table 3 nos. 58,63,79,84 | T15 / 54,65,103,124 | The printed test gives the full set on at least one support in this orientation. |
| 3 (e′′) · 70–72, Table 3 nos. 65,90,102,114 | T9 / 47,76,117,128 | The printed test gives the full set on at least one support in this orientation. |
| 3 (f′′) · 70–72, Table 3 nos. 66,68,87,89,101,105,111,115 | T11 / 49,62,74,82,91,105,119,126 | No full match in this orientation. |
| 3 (g′′) · 70–72, Table 3 nos. 67,72,91,94,103,109,116,118 | T10 / 48,59,75,100,111,122,123,125 | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| 3 (h′′) · 70–72, Table 3 nos. 69,86,104,112 | T20 / 69,84,89,98 | No full match in this orientation. |
| 3 (i′′) · 70–72, Table 3 nos. 70,73,88,93,106,108,113,119 | T18 / 64,66,86,88,95,102,113,120 | No full match in this orientation. |
| 3 (j′′) · 70–72, Table 3 nos. 120,121,123,126 | T22 / 81,83,90,115 | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| 3 (k′′) · 70–72, Table 3 nos. 124,125,127,128 | T21 / 80,85,112,121 | The printed test gives the full set on at least one support in this orientation. Some admitted branches fail the row test. |
| Table 3 · 66–67, remaining 13 systems | Zero input | 5–9, 36, 39, 42–45, 122, 129. |
| Table 4 · 68 | Sign convention | The eight synchronized sign choices occur in opposite pairs. |
| Example (13), 1 · 76 | P1 / 1 | $P=Q$. |
| Example (13), 2 · 76 | Excluded | $Q=0$. |
| Example (13), 3 · 76 | Excluded | $P=0$. |
| Example (13), 4 · 76 | P2 / 4 | $PQ=Q$. |
| Example (13), 5 · 76 | P2 / 5 | $PQ=P$. |
| Example (13), 6 · 76 | P3 / 6 | $PQ=0$. |

## Verification

The table maps the systems cited in the proof on pp. 72–76. To reproduce the numbering, use rows 1,9,7,3,4,6,2,8,5 of T in that order, and take subsets of sizes one to three in lexicographic order. Restore the types of the two last inputs after forming the subset. The coefficient sets on these supports follow by elimination. In Theorem 2 the proof sometimes uses the singular matrix in the middle position. We use these proof orientations in (b′),(d′),(f′),(h′), with the other order in (a′),(c′),(e′),(g′). The indices in the opening sentence alone would not give all these orientations. The comparison of the printed identities uses this convention. In (i″) we read the malformed negative tuple as the opposite of $(1,-1,1)$.

Theorem 1 agrees in both directions. † In Theorem 2 the point lists on S10 come from solving the proof systems. In the orientation $(x,z,y)$ of (f′) the matrix test becomes $-x+z-y+(x+y)z^2+xyz=0$. Its allowed normalized rows are 4,5,6 of S, not 1,3,5 of system 27. The higher-row systems S11–S14 add exact solution sets omitted from Table 3.

† For (h″) the two consecutive terms contain the same square as printed. The resulting identity vanishes only on row 1 in the displayed orientation. It cannot describe two singular inputs. The four proof systems in T20 give 18 triples each. For (j″), rows 2,4,6,8 all satisfy the matrix identity, but $(1/2,-3/2,1/2)$ gives 2 on row 8. T34 retains exactly eight of the twelve triples after this fourth test. Thus a match with the proof system alone does not imply sufficiency on larger supports. The marked branches use the original identities under the sign and index conventions just stated. For the example on p. 76 evaluate (13) on the three binary rows. All three together would require $a=b=1$ and $a+b$ idempotent, which is impossible.

<details>
<summary>Counterexamples in the indicated orientation</summary>

Each row specifies diagonal inputs. Read their diagonals down the columns of the indicated rows of the problem. The coefficients meet the alternative under the sign and index conventions above. The last column gives a value outside the target. The group refers to the actual solution of that system.

| Item | Group / system | Rows | Coefficients | Failing row | Value |
| --- | --- | --- | --- | --- | --- |
| 2 (b′) | S5 / 15 | 2,6 | $(2,-1,1)$ | 6 | $2$ |
| 2 (f′) | S6 / 41 | 4,5,6 | $(3/4,-1/4,1/2)$ | 4 | $3/2$ |
| 3 (b′′) | T7 / 34 | 4,8 | $(-1,-3,2)$ | 8 | $2$ |
| 3 (g′′) | T28 / 168 | 1,4,5,8 | $(1,-1,-1)$ | 8 | $2$ |
| 3 (j′′) | T34 / 206 | 2,4,6,8 | $(1/2,-3/2,1/2)$ | 8 | $2$ |
| 3 (k′′) | T27 / 383 | 1,2,3,4,5,7 | $(1,-1,-2)$ | 1 | $-2$ |

</details>

<details>
<summary>V · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| V1 | $(1,2,3)$ | $1_{(1)}$ |
| V1 | $(-1,-2,3)$ | $2_{(2)}$ |
| V1 | $(1,-2,3)$ | $3_{(3)}$ |
| V1 | $(-1,2,3)$ | $4_{(4)}$ |
| V2 | $(1,2,3)$ | $5_{(1,2)}$ |
| V2 | $(1,3,2)$ | $6_{(1,3)}$ |
| V2 | $(3,1,2)$ | $7_{(1,4)}$ |
| V2 | $(3,-1,2)$ | $8_{(2,3)}$ |
| V2 | $(-1,3,2)$ | $9_{(2,4)}$ |
| V2 | $(-1,2,3)$ | $10_{(3,4)}$ |
| V3 | $(1,2,3)$ | $11_{(1,2,3)}$ |
| V3 | $(-1,-2,3)$ | $12_{(1,2,4)}$ |
| V3 | $(1,-2,3)$ | $13_{(1,3,4)}$ |
| V3 | $(-1,2,3)$ | $14_{(2,3,4)}$ |

</details>

<details>
<summary>† S · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| S10 | 27 | $\pm (3/4,-1/4,1/2), \pm (3/4,-1/4,-1/2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1), \pm (1/4,1/4,1/2), \pm (1/4,1/4,-1/2), \pm (1/4,-3/4,1/2), \pm (1/4,-3/4,-1/2)$ † |
| S10 | 36 | $\pm (3/4,1/4,1/2), \pm (3/4,1/4,-1/2), \pm (1/2,1/2,1), \pm (1/2,1/2,-1), \pm (1/4,3/4,1/2), \pm (1/4,3/4,-1/2), \pm (1/4,-1/4,1/2), \pm (1/4,-1/4,-1/2)$ † |
| S11 | 42 | $\pm (1,-1,-1), \pm (1/2,-1/2,-1)$ † |
| S11 | 44 | $\pm (1,-1,1), \pm (1/2,-1/2,1)$ † |
| S11 | 51 | $\pm (1,1,-1), \pm (1/2,1/2,-1)$ † |
| S11 | 56 | $\pm (1,1,1), \pm (1/2,1/2,1)$ † |
| S12 | 43 | $\pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ † |
| S12 | 55 | $\pm (1/2,1/2,1), \pm (1/2,1/2,-1)$ † |
| S13 | 45 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ † |
| S13 | 47 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,1)$ † |
| S13 | 52 | $\pm (1/2,1/2,1), \pm (1/2,-1/2,-1)$ † |
| S13 | 54 | $\pm (1/2,1/2,1), \pm (1/2,-1/2,1)$ † |
| S14 | 48, 57 | $\pm (1/2,-1/2,-1)$ † |
| S14 | 50, 59 | $\pm (1/2,-1/2,1)$ † |
| S14 | 46, 60 | $\pm (1/2,1/2,-1)$ † |
| S14 | 53, 62 | $\pm (1/2,1/2,1)$ † |

</details>

<details>
<summary>S · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| S2 | $(1,2,3)$ | $7_{(1,2)}$ |
| S2 | $(-1,-2,3)$ | $12_{(2,3)}$ |
| S2 | $(1,-2,3)$ | $19_{(4,5)}$ |
| S2 | $(-1,2,3)$ | $21_{(5,6)}$ |
| S5 | $(1,2,3)$ | $10_{(1,5)}$ |
| S5 | $(1,-2,3)$ | $13_{(2,4)}$ |
| S5 | $(-1,2,3)$ | $15_{(2,6)}$ |
| S5 | $(-1,-2,3)$ | $17_{(3,5)}$ |
| S6 | $(1,2,3)$ | $22_{(1,2,3)}$ |
| S6 | $(-1,2,3)$ | $41_{(4,5,6)}$ |
| S7 | $(1,2,3)$ | $23_{(1,2,4)}$ |
| S7 | $(2,1,3)$ | $25_{(1,2,6)}$ |
| S7 | $(1,-2,3)$ | $29_{(1,4,5)}$ |
| S7 | $(-2,1,3)$ | $31_{(1,5,6)}$ |
| S7 | $(-2,-1,3)$ | $32_{(2,3,4)}$ |
| S7 | $(-1,-2,3)$ | $34_{(2,3,6)}$ |
| S7 | $(2,-1,3)$ | $38_{(3,4,5)}$ |
| S7 | $(-1,2,3)$ | $40_{(3,5,6)}$ |
| S8 | $(1,2,3)$ | $24_{(1,2,5)}$ |
| S8 | $(-1,-2,3)$ | $33_{(2,3,5)}$ |
| S8 | $(1,-2,3)$ | $35_{(2,4,5)}$ |
| S8 | $(-1,2,3)$ | $37_{(2,5,6)}$ |
| S10 | $(1,2,3)$ | $27_{(1,3,5)}$ |
| S10 | $(-1,2,3)$ | $36_{(2,4,6)}$ |
| S11 | $(1,2,3)$ | $42_{(1,2,3,4)}$ |
| S11 | $(-1,-2,3)$ | $44_{(1,2,3,6)}$ |
| S11 | $(1,-2,3)$ | $51_{(1,4,5,6)}$ |
| S11 | $(-1,2,3)$ | $56_{(3,4,5,6)}$ |
| S12 | $(1,2,3)$ | $43_{(1,2,3,5)}$ |
| S12 | $(-1,2,3)$ | $55_{(2,4,5,6)}$ |
| S13 | $(1,2,3)$ | $45_{(1,2,4,5)}$ |
| S13 | $(2,1,3)$ | $47_{(1,2,5,6)}$ |
| S13 | $(2,-1,3)$ | $52_{(2,3,4,5)}$ |
| S13 | $(-1,2,3)$ | $54_{(2,3,5,6)}$ |
| S14 | $(1,2,3)$ | $46_{(1,2,4,6)}, 60_{(1,2,4,5,6)}$ |
| S14 | $(1,-2,3)$ | $48_{(1,3,4,5)}, 57_{(1,2,3,4,5)}$ |
| S14 | $(-1,2,3)$ | $50_{(1,3,5,6)}, 59_{(1,2,3,5,6)}$ |
| S14 | $(-1,-2,3)$ | $53_{(2,3,4,6)}, 62_{(2,3,4,5,6)}$ |

</details>

<details>
<summary>† T · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| T7 | 34 | $(a+c,b+c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}$ † |
| T7 | 19 | $(a+c,b-c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}$ † |
| T7 | 21 | $(a-c,b+c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}$ † |
| T7 | 41 | $(a-c,b-c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}$ † |
| T11 | 82 | $\pm (3,-2,-4), \pm (2,-1,-2), \pm (2,-1,-3), \pm (2,-2,-3)$ † |
| T11 | 91 | $\pm (3,-2,4), \pm (2,-1,3), \pm (2,-1,2), \pm (2,-2,3)$ † |
| T11 | 74 | $\pm (3,-4,-2), \pm (2,-2,-1), \pm (2,-3,-1), \pm (2,-3,-2)$ † |
| T11 | 49 | $\pm (3,-4,2), \pm (2,-2,1), \pm (2,-3,2), \pm (2,-3,1)$ † |
| T11 | 62 | $\pm (3,2,-4), \pm (2,2,-3), \pm (2,1,-2), \pm (2,1,-3)$ † |
| T11 | 105 | $\pm (3,2,4), \pm (2,2,3), \pm (2,1,3), \pm (2,1,2)$ † |
| T11 | 119 | $\pm (3,4,-2), \pm (2,3,-1), \pm (2,3,-2), \pm (2,2,-1)$ † |
| T11 | 126 | $\pm (3,4,2), \pm (2,3,2), \pm (2,3,1), \pm (2,2,1)$ † |
| T18 | 86 | $\pm (1,-1,-3), \pm (1,-2,-3), \pm (1,-2,-4)$ † |
| T18 | 88 | $\pm (1,-1,3), \pm (1,-2,4), \pm (1,-2,3)$ † |
| T18 | 95 | $\pm (1,-3,-1), \pm (1,-3,-2), \pm (1,-4,-2)$ † |
| T18 | 64 | $\pm (1,-3,2), \pm (1,-3,1), \pm (1,-4,2)$ † |
| T18 | 66 | $\pm (1,2,-3), \pm (1,2,-4), \pm (1,1,-3)$ † |
| T18 | 102 | $\pm (1,2,4), \pm (1,2,3), \pm (1,1,3)$ † |
| T18 | 113 | $\pm (1,4,-2), \pm (1,3,-1), \pm (1,3,-2)$ † |
| T18 | 120 | $\pm (1,4,2), \pm (1,3,2), \pm (1,3,1)$ † |
| T20 | 84 | $\pm (2/3,1/3,1/3), \pm (2/3,1/3,-2/3), \pm (2/3,-2/3,1/3), \pm (1/3,2/3,2/3), \pm (1/3,2/3,-1/3), \pm (1/3,2/3,-4/3), \pm (1/3,-1/3,2/3), \pm (1/3,-1/3,-1/3), \pm (1/3,-4/3,2/3)$ † |
| T20 | 89 | $\pm (2/3,1/3,2/3), \pm (2/3,1/3,-1/3), \pm (2/3,-2/3,-1/3), \pm (1/3,2/3,4/3), \pm (1/3,2/3,1/3), \pm (1/3,2/3,-2/3), \pm (1/3,-1/3,1/3), \pm (1/3,-1/3,-2/3), \pm (1/3,-4/3,-2/3)$ † |
| T20 | 69 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,4/3,-2/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,4/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † |
| T20 | 98 | $\pm (2/3,2/3,1/3), \pm (2/3,-1/3,1/3), \pm (2/3,-1/3,-2/3), \pm (1/3,4/3,2/3), \pm (1/3,1/3,2/3), \pm (1/3,1/3,-1/3), \pm (1/3,-2/3,2/3), \pm (1/3,-2/3,-1/3), \pm (1/3,-2/3,-4/3)$ † |
| T23 | 138 | $\pm (2,-1,-2)$ † |
| T23 | 197 | $\pm (2,-1,2)$ † |
| T23 | 130 | $\pm (2,-2,-1)$ † |
| T23 | 132 | $\pm (2,-2,1)$ † |
| T23 | 173 | $\pm (2,1,-2)$ † |
| T23 | 239 | $\pm (2,1,2)$ † |
| T23 | 250 | $\pm (2,2,-1)$ † |
| T23 | 255 | $\pm (2,2,1)$ † |
| T33 | 157 | $\pm (1,-1/2,-1/2)$ † |
| T33 | 159 | $\pm (1,-1/2,1/2)$ † |
| T33 | 180 | $\pm (1,1/2,-1/2)$ † |
| T33 | 235 | $\pm (1,1/2,1/2)$ † |

</details>

<details>
<summary>T · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| T4 | $(1,2,3)$ | $13_{(1,5)}$ |
| T4 | $(-1,-2,3)$ | $26_{(3,5)}$ |
| T4 | $(1,-2,3)$ | $37_{(5,7)}$ |
| T4 | $(-1,2,3)$ | $39_{(5,9)}$ |
| T7 | $(1,2,3)$ | $19_{(2,4)}$ |
| T7 | $(-1,-2,3)$ | $21_{(2,6)}$ |
| T7 | $(1,-2,3)$ | $34_{(4,8)}$ |
| T7 | $(-1,2,3)$ | $41_{(6,8)}$ |
| T9 | $(1,2,3)$ | $47_{(1,2,4)}$ |
| T9 | $(-1,-2,3)$ | $76_{(2,3,6)}$ |
| T9 | $(1,-2,3)$ | $117_{(4,7,8)}$ |
| T9 | $(-1,2,3)$ | $128_{(6,8,9)}$ |
| T10 | $(1,2,3)$ | $48_{(1,2,5)}$ |
| T10 | $(1,3,2)$ | $59_{(1,4,5)}$ |
| T10 | $(-1,-2,3)$ | $75_{(2,3,5)}$ |
| T10 | $(-1,-3,2)$ | $100_{(3,5,6)}$ |
| T10 | $(1,-3,2)$ | $111_{(4,5,7)}$ |
| T10 | $(-1,3,2)$ | $122_{(5,6,9)}$ |
| T10 | $(1,-2,3)$ | $123_{(5,7,8)}$ |
| T10 | $(-1,2,3)$ | $125_{(5,8,9)}$ |
| T11 | $(1,2,3)$ | $49_{(1,2,6)}$ |
| T11 | $(1,3,2)$ | $62_{(1,4,8)}$ |
| T11 | $(-1,-2,3)$ | $74_{(2,3,4)}$ |
| T11 | $(1,-3,2)$ | $82_{(2,4,7)}$ |
| T11 | $(-1,3,2)$ | $91_{(2,6,9)}$ |
| T11 | $(-1,-3,2)$ | $105_{(3,6,8)}$ |
| T11 | $(-1,2,3)$ | $119_{(4,8,9)}$ |
| T11 | $(1,-2,3)$ | $126_{(6,7,8)}$ |
| T15 | $(1,2,3)$ | $54_{(1,3,5)}$ |
| T15 | $(1,3,2)$ | $65_{(1,5,7)}$ |
| T15 | $(-1,3,2)$ | $103_{(3,5,9)}$ |
| T15 | $(-1,2,3)$ | $124_{(5,7,9)}$ |
| T18 | $(1,2,3)$ | $64_{(1,5,6)}$ |
| T18 | $(1,3,2)$ | $66_{(1,5,8)}$ |
| T18 | $(1,-3,2)$ | $86_{(2,5,7)}$ |
| T18 | $(-1,3,2)$ | $88_{(2,5,9)}$ |
| T18 | $(-1,-2,3)$ | $95_{(3,4,5)}$ |
| T18 | $(-1,-3,2)$ | $102_{(3,5,8)}$ |
| T18 | $(-1,2,3)$ | $113_{(4,5,9)}$ |
| T18 | $(1,-2,3)$ | $120_{(5,6,7)}$ |
| T19 | $(1,2,3)$ | $67_{(1,5,9)}$ |
| T19 | $(1,-2,3)$ | $101_{(3,5,7)}$ |
| T20 | $(1,2,3)$ | $69_{(1,6,8)}$ |
| T20 | $(-1,2,3)$ | $84_{(2,4,9)}$ |
| T20 | $(1,-2,3)$ | $89_{(2,6,7)}$ |
| T20 | $(-1,-2,3)$ | $98_{(3,4,8)}$ |
| T21 | $(1,2,3)$ | $80_{(2,4,5)}$ |
| T21 | $(-1,-2,3)$ | $85_{(2,5,6)}$ |
| T21 | $(1,-2,3)$ | $112_{(4,5,8)}$ |
| T21 | $(-1,2,3)$ | $121_{(5,6,8)}$ |
| T22 | $(1,2,3)$ | $81_{(2,4,6)}$ |
| T22 | $(1,3,2)$ | $83_{(2,4,8)}$ |
| T22 | $(-1,3,2)$ | $90_{(2,6,8)}$ |
| T22 | $(-1,2,3)$ | $115_{(4,6,8)}$ |
| T23 | $(1,2,3)$ | $130_{(1,2,3,4)}$ |
| T23 | $(-1,-2,3)$ | $132_{(1,2,3,6)}$ |
| T23 | $(1,3,2)$ | $138_{(1,2,4,7)}$ |
| T23 | $(1,-3,2)$ | $173_{(1,4,7,8)}$ |
| T23 | $(-1,-3,2)$ | $197_{(2,3,6,9)}$ |
| T23 | $(-1,3,2)$ | $239_{(3,6,8,9)}$ |
| T23 | $(1,-2,3)$ | $250_{(4,7,8,9)}$ |
| T23 | $(-1,2,3)$ | $255_{(6,7,8,9)}$ |
| T24 | $(1,2,3)$ | $131_{(1,2,3,5)}$ |
| T24 | $(1,3,2)$ | $167_{(1,4,5,7)}$ |
| T24 | $(-1,3,2)$ | $233_{(3,5,6,9)}$ |
| T24 | $(-1,2,3)$ | $254_{(5,7,8,9)}$ |
| T27 | $(1,2,3)$ | $136_{(1,2,4,5)}, 142_{(1,2,5,7)}, 151_{(1,3,4,5)}, 256_{(1,2,3,4,5)}, 258_{(1,2,3,4,7)}, 262_{(1,2,3,5,7)}, 272_{(1,2,4,5,7)}, 292_{(1,3,4,5,7)}$ |
| T27 | $(1,2,3)$ | $383_{(1,2,3,4,5,7)}$ |
| T27 | $(-1,-2,3)$ | $156_{(1,3,5,6)}, 191_{(2,3,5,6)}, 194_{(2,3,5,9)}, 261_{(1,2,3,5,6)}, 264_{(1,2,3,5,9)}, 267_{(1,2,3,6,9)}, 303_{(1,3,5,6,9)}, 338_{(2,3,5,6,9)}$ |
| T27 | $(-1,-2,3)$ | $394_{(1,2,3,5,6,9)}$ |
| T27 | $(1,-2,3)$ | $179_{(1,5,7,8)}, 244_{(4,5,7,8)}, 245_{(4,5,7,9)}, 314_{(1,4,5,7,8)}, 315_{(1,4,5,7,9)}, 320_{(1,4,7,8,9)}, 324_{(1,5,7,8,9)}, 379_{(4,5,7,8,9)}$ |
| T27 | $(1,-2,3)$ | $435_{(1,4,5,7,8,9)}$ |
| T27 | $(-1,2,3)$ | $236_{(3,5,8,9)}, 252_{(5,6,7,9)}, 253_{(5,6,8,9)}, 372_{(3,5,6,7,9)}, 373_{(3,5,6,8,9)}, 374_{(3,5,7,8,9)}, 375_{(3,6,7,8,9)}, 381_{(5,6,7,8,9)}$ |
| T27 | $(-1,2,3)$ | $464_{(3,5,6,7,8,9)}$ |
| T28 | $(1,2,3)$ | $141_{(1,2,5,6)}$ |
| T28 | $(1,3,2)$ | $168_{(1,4,5,8)}$ |
| T28 | $(-1,-2,3)$ | $186_{(2,3,4,5)}$ |
| T28 | $(1,-3,2)$ | $202_{(2,4,5,7)}$ |
| T28 | $(-1,3,2)$ | $213_{(2,5,6,9)}$ |
| T28 | $(-1,-3,2)$ | $232_{(3,5,6,8)}$ |
| T28 | $(-1,2,3)$ | $246_{(4,5,8,9)}$ |
| T28 | $(1,-2,3)$ | $251_{(5,6,7,8)}$ |
| T29 | $(1,2,3)$ | $144_{(1,2,5,9)}, 147_{(1,2,6,9)}, 178_{(1,5,6,9)}, 283_{(1,2,5,6,9)}$ |
| T29 | $(-1,2,3)$ | $169_{(1,4,5,9)}, 175_{(1,4,8,9)}, 181_{(1,5,8,9)}, 316_{(1,4,5,8,9)}$ |
| T29 | $(-1,-2,3)$ | $188_{(2,3,4,7)}, 192_{(2,3,5,7)}, 222_{(3,4,5,7)}, 327_{(2,3,4,5,7)}$ |
| T29 | $(1,-2,3)$ | $231_{(3,5,6,7)}, 234_{(3,5,7,8)}, 237_{(3,6,7,8)}, 371_{(3,5,6,7,8)}$ |
| T33 | $(1,2,3)$ | $157_{(1,3,5,7)}$ |
| T33 | $(-1,-2,3)$ | $159_{(1,3,5,9)}$ |
| T33 | $(1,-2,3)$ | $180_{(1,5,7,9)}$ |
| T33 | $(-1,2,3)$ | $235_{(3,5,7,9)}$ |

</details>

[Comparison index](README.md)
