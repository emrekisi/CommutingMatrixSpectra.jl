# Three quadratic inputs with generic roots

The input roots $x_{j,a}$ and target roots $g_a$ are algebraically independent over $\mathbb Q$. Here $1\le j\le 3$ and $1\le a\le 2$. Each coefficient is nonzero. For specialized roots the rank, compatibility tests and groups may change.

## Statistics

| Quantity | Count |
|---|---:|
| One-row equations | 8 |
| Systems | 255 |
| Feasible systems | 98 |
| Groups | 98 |

## One-row equations

Each row acts on the coefficient vector in input order. The result must belong to the target set $\Gamma=\{g_1,\ldots,g_2\}$.

| ID | Row |
|---:|---|
| 1 | $(x_{1,1},x_{2,1},x_{3,1})$ |
| 2 | $(x_{1,1},x_{2,1},x_{3,2})$ |
| 3 | $(x_{1,1},x_{2,2},x_{3,1})$ |
| 4 | $(x_{1,1},x_{2,2},x_{3,2})$ |
| 5 | $(x_{1,2},x_{2,1},x_{3,1})$ |
| 6 | $(x_{1,2},x_{2,1},x_{3,2})$ |
| 7 | $(x_{1,2},x_{2,2},x_{3,1})$ |
| 8 | $(x_{1,2},x_{2,2},x_{3,2})$ |

## ZMC

Empty. All input roots are nonzero.

## NS

Inclusive ranges of system numbers. The total is 157.

93–106, 108–115, 117–119, 121–134, 136–138, 140–147, 149–255.

## Coefficient sets

The table below gives the full solution of each representative by one formula. Its first system specifies the rows of $A_S$. The string $B$ selects positions in this ordered list, and $P$ selects pivot columns. For example, the string 13 selects positions 1 and 3. Let $J$ consist of the remaining columns, in increasing order. For each word $w$ in the indicated list, take

$$
c_J=t,\qquad c_P=(A_{B,P})^{-1}\big((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\big),\qquad r=|B|.
$$

Here the subscripts on $A$ refer to the matrix of the representative. The parameters range over all nonzero complex values for which each entry of $c_P$ is nonzero. When $J$ is empty the word gives a single vector. Thus a word specifies the entire component, including the parameter conditions. All subsequent members of the group have the same coefficient set. Their transformation is the identity because the prescribed input sets are distinct and the only common multiplier is 1.

### Right-hand sides

A digit $a$ stands for $g_a$. Read each word in the order of $B$.

| List | Words |
|---:|---|
| 1 | 1, 2 |
| 2 | 12, 21 |
| 3 | 11, 12, 21, 22 |
| 4 | 122, 211 |
| 5 | 121, 212 |
| 6 | 121, 122, 211, 212 |
| 7 | 112, 122, 211, 221 |
| 8 | 111, 112, 121, 122, 211, 212, 221, 222 |
| 9 | 112, 121, 212, 221 |
| 10 | 112, 221 |

### Groups

The [calculation](../../julia%20codes/benchmark/stopping_levels.jl) uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

<details>
<summary>Groups 1–98</summary>

| Group | Representative and members | B | P | List |
|---:|---|---|---|---:|
| 1 | $1_{(1)}$ | 1 | 1 | 1 |
| 2 | $2_{(2)}$ | 1 | 1 | 1 |
| 3 | $3_{(3)}$ | 1 | 1 | 1 |
| 4 | $4_{(4)}$ | 1 | 1 | 1 |
| 5 | $5_{(5)}$ | 1 | 1 | 1 |
| 6 | $6_{(6)}$ | 1 | 1 | 1 |
| 7 | $7_{(7)}$ | 1 | 1 | 1 |
| 8 | $8_{(8)}$ | 1 | 1 | 1 |
| 9 | $9_{(1,2)}$ | 12 | 13 | 2 |
| 10 | $10_{(1,3)}$ | 12 | 12 | 2 |
| 11 | $11_{(1,4)}$ | 12 | 12 | 3 |
| 12 | $12_{(1,5)}$ | 12 | 12 | 2 |
| 13 | $13_{(1,6)}$ | 12 | 12 | 3 |
| 14 | $14_{(1,7)}$ | 12 | 12 | 3 |
| 15 | $15_{(1,8)}$ | 12 | 12 | 3 |
| 16 | $16_{(2,3)}$ | 12 | 12 | 3 |
| 17 | $17_{(2,4)}$ | 12 | 12 | 2 |
| 18 | $18_{(2,5)}$ | 12 | 12 | 3 |
| 19 | $19_{(2,6)}$ | 12 | 12 | 2 |
| 20 | $20_{(2,7)}$ | 12 | 12 | 3 |
| 21 | $21_{(2,8)}$ | 12 | 12 | 3 |
| 22 | $22_{(3,4)}$ | 12 | 13 | 2 |
| 23 | $23_{(3,5)}$ | 12 | 12 | 3 |
| 24 | $24_{(3,6)}$ | 12 | 12 | 3 |
| 25 | $25_{(3,7)}$ | 12 | 12 | 2 |
| 26 | $26_{(3,8)}$ | 12 | 12 | 3 |
| 27 | $27_{(4,5)}$ | 12 | 12 | 3 |
| 28 | $28_{(4,6)}$ | 12 | 12 | 3 |
| 29 | $29_{(4,7)}$ | 12 | 12 | 3 |
| 30 | $30_{(4,8)}$ | 12 | 12 | 2 |
| 31 | $31_{(5,6)}$ | 12 | 13 | 2 |
| 32 | $32_{(5,7)}$ | 12 | 12 | 2 |
| 33 | $33_{(5,8)}$ | 12 | 12 | 3 |
| 34 | $34_{(6,7)}$ | 12 | 12 | 3 |
| 35 | $35_{(6,8)}$ | 12 | 12 | 2 |
| 36 | $36_{(7,8)}$ | 12 | 13 | 2 |
| 37 | $37_{(1,2,3)}$ | 123 | 123 | 4 |
| 38 | $38_{(1,2,4)}$ | 123 | 123 | 5 |
| 39 | $39_{(1,2,5)}$ | 123 | 123 | 4 |
| 40 | $40_{(1,2,6)}$ | 123 | 123 | 5 |
| 41 | $41_{(1,2,7)}$ | 123 | 123 | 6 |
| 42 | $42_{(1,2,8)}$ | 123 | 123 | 6 |
| 43 | $43_{(1,3,4)}$ | 123 | 123 | 5 |
| 44 | $44_{(1,3,5)}$ | 123 | 123 | 4 |
| 45 | $45_{(1,3,6)}$ | 123 | 123 | 6 |
| 46 | $46_{(1,3,7)}$ | 123 | 123 | 5 |
| 47 | $47_{(1,3,8)}$ | 123 | 123 | 6 |
| 48 | $48_{(1,4,5)}$ | 123 | 123 | 7 |
| 49 | $49_{(1,4,6)}$ | 123 | 123 | 8 |
| 50 | $50_{(1,4,7)}$ | 123 | 123 | 8 |
| 51 | $51_{(1,4,8)}$ | 123 | 123 | 9 |
| 52 | $52_{(1,5,6)}$ | 123 | 123 | 5 |
| 53 | $53_{(1,5,7)}$ | 123 | 123 | 5 |
| 54 | $54_{(1,5,8)}$ | 123 | 123 | 6 |
| 55 | $55_{(1,6,7)}$ | 123 | 123 | 8 |
| 56 | $56_{(1,6,8)}$ | 123 | 123 | 9 |
| 57 | $57_{(1,7,8)}$ | 123 | 123 | 9 |
| 58 | $58_{(2,3,4)}$ | 123 | 123 | 10 |
| 59 | $59_{(2,3,5)}$ | 123 | 123 | 8 |
| 60 | $60_{(2,3,6)}$ | 123 | 123 | 7 |
| 61 | $61_{(2,3,7)}$ | 123 | 123 | 9 |
| 62 | $62_{(2,3,8)}$ | 123 | 123 | 8 |
| 63 | $63_{(2,4,5)}$ | 123 | 123 | 6 |
| 64 | $64_{(2,4,6)}$ | 123 | 123 | 4 |
| 65 | $65_{(2,4,7)}$ | 123 | 123 | 6 |
| 66 | $66_{(2,4,8)}$ | 123 | 123 | 5 |
| 67 | $67_{(2,5,6)}$ | 123 | 123 | 10 |
| 68 | $68_{(2,5,7)}$ | 123 | 123 | 9 |
| 69 | $69_{(2,5,8)}$ | 123 | 123 | 8 |
| 70 | $70_{(2,6,7)}$ | 123 | 123 | 6 |
| 71 | $71_{(2,6,8)}$ | 123 | 123 | 5 |
| 72 | $72_{(2,7,8)}$ | 123 | 123 | 9 |
| 73 | $73_{(3,4,5)}$ | 123 | 123 | 6 |
| 74 | $74_{(3,4,6)}$ | 123 | 123 | 6 |
| 75 | $75_{(3,4,7)}$ | 123 | 123 | 4 |
| 76 | $76_{(3,4,8)}$ | 123 | 123 | 5 |
| 77 | $77_{(3,5,6)}$ | 123 | 123 | 9 |
| 78 | $78_{(3,5,7)}$ | 123 | 123 | 10 |
| 79 | $79_{(3,5,8)}$ | 123 | 123 | 8 |
| 80 | $80_{(3,6,7)}$ | 123 | 123 | 7 |
| 81 | $81_{(3,6,8)}$ | 123 | 123 | 9 |
| 82 | $82_{(3,7,8)}$ | 123 | 123 | 5 |
| 83 | $83_{(4,5,6)}$ | 123 | 123 | 9 |
| 84 | $84_{(4,5,7)}$ | 123 | 123 | 9 |
| 85 | $85_{(4,5,8)}$ | 123 | 123 | 7 |
| 86 | $86_{(4,6,7)}$ | 123 | 123 | 8 |
| 87 | $87_{(4,6,8)}$ | 123 | 123 | 10 |
| 88 | $88_{(4,7,8)}$ | 123 | 123 | 10 |
| 89 | $89_{(5,6,7)}$ | 123 | 123 | 4 |
| 90 | $90_{(5,6,8)}$ | 123 | 123 | 5 |
| 91 | $91_{(5,7,8)}$ | 123 | 123 | 5 |
| 92 | $92_{(6,7,8)}$ | 123 | 123 | 10 |
| 93 | $107_{(1,2,7,8)}$ | 123 | 123 | 5 |
| 94 | $116_{(1,3,6,8)}$ | 123 | 123 | 5 |
| 95 | $120_{(1,4,5,8)}$ | 123 | 123 | 10 |
| 96 | $135_{(2,3,6,7)}$ | 123 | 123 | 10 |
| 97 | $139_{(2,4,5,7)}$ | 123 | 123 | 5 |
| 98 | $148_{(3,4,5,6)}$ | 123 | 123 | 5 |

</details>
