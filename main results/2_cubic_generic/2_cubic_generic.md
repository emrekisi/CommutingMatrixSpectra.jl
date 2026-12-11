# Two cubic inputs with generic roots

The input roots $x_{j,a}$ and target roots $g_a$ are algebraically independent over $\mathbb Q$. Here $1\le j\le 2$ and $1\le a\le 3$. Each coefficient is nonzero. For specialized roots the rank, compatibility tests and groups may change.

## Statistics

| Quantity | Count |
|---|---:|
| One-row equations | 9 |
| Systems | 511 |
| Feasible systems | 45 |
| Groups | 45 |

## One-row equations

Each row acts on the coefficient vector in input order. The result must belong to the target set $\Gamma=\{g_1,\ldots,g_3\}$.

| ID | Row |
|---:|---|
| 1 | $(x_{1,1},x_{2,1})$ |
| 2 | $(x_{1,1},x_{2,2})$ |
| 3 | $(x_{1,1},x_{2,3})$ |
| 4 | $(x_{1,2},x_{2,1})$ |
| 5 | $(x_{1,2},x_{2,2})$ |
| 6 | $(x_{1,2},x_{2,3})$ |
| 7 | $(x_{1,3},x_{2,1})$ |
| 8 | $(x_{1,3},x_{2,2})$ |
| 9 | $(x_{1,3},x_{2,3})$ |

## ZMC

Empty. All input roots are nonzero.

## NS

Inclusive ranges of system numbers. The total is 466.

46–511.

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
| 1 | 1, 2, 3 |
| 2 | 12, 13, 21, 23, 31, 32 |
| 3 | 11, 12, 13, 21, 22, 23, 31, 32, 33 |

### Groups

The [calculation](../../julia%20codes/benchmark/stopping_levels.jl) uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

<details>
<summary>Groups 1–45</summary>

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
| 9 | $9_{(9)}$ | 1 | 1 | 1 |
| 10 | $10_{(1,2)}$ | 12 | 12 | 2 |
| 11 | $11_{(1,3)}$ | 12 | 12 | 2 |
| 12 | $12_{(1,4)}$ | 12 | 12 | 2 |
| 13 | $13_{(1,5)}$ | 12 | 12 | 3 |
| 14 | $14_{(1,6)}$ | 12 | 12 | 3 |
| 15 | $15_{(1,7)}$ | 12 | 12 | 2 |
| 16 | $16_{(1,8)}$ | 12 | 12 | 3 |
| 17 | $17_{(1,9)}$ | 12 | 12 | 3 |
| 18 | $18_{(2,3)}$ | 12 | 12 | 2 |
| 19 | $19_{(2,4)}$ | 12 | 12 | 3 |
| 20 | $20_{(2,5)}$ | 12 | 12 | 2 |
| 21 | $21_{(2,6)}$ | 12 | 12 | 3 |
| 22 | $22_{(2,7)}$ | 12 | 12 | 3 |
| 23 | $23_{(2,8)}$ | 12 | 12 | 2 |
| 24 | $24_{(2,9)}$ | 12 | 12 | 3 |
| 25 | $25_{(3,4)}$ | 12 | 12 | 3 |
| 26 | $26_{(3,5)}$ | 12 | 12 | 3 |
| 27 | $27_{(3,6)}$ | 12 | 12 | 2 |
| 28 | $28_{(3,7)}$ | 12 | 12 | 3 |
| 29 | $29_{(3,8)}$ | 12 | 12 | 3 |
| 30 | $30_{(3,9)}$ | 12 | 12 | 2 |
| 31 | $31_{(4,5)}$ | 12 | 12 | 2 |
| 32 | $32_{(4,6)}$ | 12 | 12 | 2 |
| 33 | $33_{(4,7)}$ | 12 | 12 | 2 |
| 34 | $34_{(4,8)}$ | 12 | 12 | 3 |
| 35 | $35_{(4,9)}$ | 12 | 12 | 3 |
| 36 | $36_{(5,6)}$ | 12 | 12 | 2 |
| 37 | $37_{(5,7)}$ | 12 | 12 | 3 |
| 38 | $38_{(5,8)}$ | 12 | 12 | 2 |
| 39 | $39_{(5,9)}$ | 12 | 12 | 3 |
| 40 | $40_{(6,7)}$ | 12 | 12 | 3 |
| 41 | $41_{(6,8)}$ | 12 | 12 | 3 |
| 42 | $42_{(6,9)}$ | 12 | 12 | 2 |
| 43 | $43_{(7,8)}$ | 12 | 12 | 2 |
| 44 | $44_{(7,9)}$ | 12 | 12 | 2 |
| 45 | $45_{(8,9)}$ | 12 | 12 | 2 |

</details>
