# Quadraticity of linear combinations of three commuting quadratic matrices

## Problem

We assume that the input and target roots are algebraically independent over $\mathbb Q$.

Let $A_1,\ldots,A_3\in\mathbb C^{n\times n}$ be nonzero pairwise commuting diagonalizable matrices with $`\sigma(A_i)\subseteq\Lambda_i=\{x_{i,1},x_{i,2}\}`$ for $1\le i\le 3$. We determine all $(c_1,\ldots,c_3)\in(\mathbb C^\times)^3$ for which $`\sigma(c_1A_1+\cdots+c_3A_3)\subseteq\Gamma=\{g_1,g_2\}`$. The prescribed sets may properly contain the corresponding spectra.

## Results

For generic roots, 98 of the 255 systems are feasible. Each feasible system forms a group. Six systems have more than three equations.

## Finding the solutions

For row 1, let $c_j=t_j$ for $2\leq j\leq 3$. The two possible right-hand sides give the two families

```math
c_1=\frac{g_a-\sum_{j=2}^{3}x_{j,1}t_j}{x_{1,1}},\qquad a=1,2.
```

We retain the values of the parameters for which all three coefficients are nonzero.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 3_quadratic 1
~~~

For the generic problem, Julia uses the integer substitution described in Section 2.5. The two families in the output correspond to $a=1$ and $a=2$ in the above formula.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

The following table gives the rows in the prescribed order. Each row corresponds to one joint eigenvalue tuple.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(x_{1,1},x_{2,1},x_{3,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3\in\Gamma$ |
| 2 | $(x_{1,1},x_{2,1},x_{3,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3\in\Gamma$ |
| 3 | $(x_{1,1},x_{2,2},x_{3,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3\in\Gamma$ |
| 4 | $(x_{1,1},x_{2,2},x_{3,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3\in\Gamma$ |
| 5 | $(x_{1,2},x_{2,1},x_{3,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3\in\Gamma$ |
| 6 | $(x_{1,2},x_{2,1},x_{3,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3\in\Gamma$ |
| 7 | $(x_{1,2},x_{2,2},x_{3,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3\in\Gamma$ |
| 8 | $(x_{1,2},x_{2,2},x_{3,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

In Group 1, $B=P=1$ and $L=1$. The words `1` and `2` in list 1 give the two families obtained above.

An asterisk indicates that every system in the group is overdetermined.

For a representative with row index set $S$, let $A$ be the matrix with rows $r_j$, $j\in S$, in increasing order of $j$. The digits of $B$ select independent rows of $A$, and those of $P$ select pivot columns. Thus, `13` selects the first and third positions. Let $J$ consist of the remaining columns in increasing order.

For each word $w$ in list $L$, put

```math
c_J=t,\qquad c_P=(A_{B,P})^{-1}\big((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\big),\qquad r=|B|.
```

The union of these families over the words in $L$ gives $F(S)$. The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single coefficient vector. The transformation for any other member of the group is the identity.

<details>
<summary>Right-hand sides for the representatives</summary>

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

</details>

<details>
<summary>Verification for algebraically independent roots</summary>

The calculation uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

</details>

### Group 1

**Representative** $1_{(1)}$

$B=1,\quad P=1,\quad L=1$.

### Group 2

**Representative** $2_{(2)}$

$B=1,\quad P=1,\quad L=1$.

### Group 3

**Representative** $3_{(3)}$

$B=1,\quad P=1,\quad L=1$.

### Group 4

**Representative** $4_{(4)}$

$B=1,\quad P=1,\quad L=1$.

### Group 5

**Representative** $5_{(5)}$

$B=1,\quad P=1,\quad L=1$.

### Group 6

**Representative** $6_{(6)}$

$B=1,\quad P=1,\quad L=1$.

### Group 7

**Representative** $7_{(7)}$

$B=1,\quad P=1,\quad L=1$.

### Group 8

**Representative** $8_{(8)}$

$B=1,\quad P=1,\quad L=1$.

### Group 9

**Representative** $9_{(1,2)}$

$B=12,\quad P=13,\quad L=2$.

### Group 10

**Representative** $10_{(1,3)}$

$B=12,\quad P=12,\quad L=2$.

### Group 11

**Representative** $11_{(1,4)}$

$B=12,\quad P=12,\quad L=3$.

### Group 12

**Representative** $12_{(1,5)}$

$B=12,\quad P=12,\quad L=2$.

### Group 13

**Representative** $13_{(1,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 14

**Representative** $14_{(1,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 15

**Representative** $15_{(1,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 16

**Representative** $16_{(2,3)}$

$B=12,\quad P=12,\quad L=3$.

### Group 17

**Representative** $17_{(2,4)}$

$B=12,\quad P=12,\quad L=2$.

### Group 18

**Representative** $18_{(2,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 19

**Representative** $19_{(2,6)}$

$B=12,\quad P=12,\quad L=2$.

### Group 20

**Representative** $20_{(2,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 21

**Representative** $21_{(2,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 22

**Representative** $22_{(3,4)}$

$B=12,\quad P=13,\quad L=2$.

### Group 23

**Representative** $23_{(3,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 24

**Representative** $24_{(3,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 25

**Representative** $25_{(3,7)}$

$B=12,\quad P=12,\quad L=2$.

### Group 26

**Representative** $26_{(3,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 27

**Representative** $27_{(4,5)}$

$B=12,\quad P=12,\quad L=3$.

### Group 28

**Representative** $28_{(4,6)}$

$B=12,\quad P=12,\quad L=3$.

### Group 29

**Representative** $29_{(4,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 30

**Representative** $30_{(4,8)}$

$B=12,\quad P=12,\quad L=2$.

### Group 31

**Representative** $31_{(5,6)}$

$B=12,\quad P=13,\quad L=2$.

### Group 32

**Representative** $32_{(5,7)}$

$B=12,\quad P=12,\quad L=2$.

### Group 33

**Representative** $33_{(5,8)}$

$B=12,\quad P=12,\quad L=3$.

### Group 34

**Representative** $34_{(6,7)}$

$B=12,\quad P=12,\quad L=3$.

### Group 35

**Representative** $35_{(6,8)}$

$B=12,\quad P=12,\quad L=2$.

### Group 36

**Representative** $36_{(7,8)}$

$B=12,\quad P=13,\quad L=2$.

### Group 37

**Representative** $37_{(1,2,3)}$

$B=123,\quad P=123,\quad L=4$.

### Group 38

**Representative** $38_{(1,2,4)}$

$B=123,\quad P=123,\quad L=5$.

### Group 39

**Representative** $39_{(1,2,5)}$

$B=123,\quad P=123,\quad L=4$.

### Group 40

**Representative** $40_{(1,2,6)}$

$B=123,\quad P=123,\quad L=5$.

### Group 41

**Representative** $41_{(1,2,7)}$

$B=123,\quad P=123,\quad L=6$.

### Group 42

**Representative** $42_{(1,2,8)}$

$B=123,\quad P=123,\quad L=6$.

### Group 43

**Representative** $43_{(1,3,4)}$

$B=123,\quad P=123,\quad L=5$.

### Group 44

**Representative** $44_{(1,3,5)}$

$B=123,\quad P=123,\quad L=4$.

### Group 45

**Representative** $45_{(1,3,6)}$

$B=123,\quad P=123,\quad L=6$.

### Group 46

**Representative** $46_{(1,3,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 47

**Representative** $47_{(1,3,8)}$

$B=123,\quad P=123,\quad L=6$.

### Group 48

**Representative** $48_{(1,4,5)}$

$B=123,\quad P=123,\quad L=7$.

### Group 49

**Representative** $49_{(1,4,6)}$

$B=123,\quad P=123,\quad L=8$.

### Group 50

**Representative** $50_{(1,4,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 51

**Representative** $51_{(1,4,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 52

**Representative** $52_{(1,5,6)}$

$B=123,\quad P=123,\quad L=5$.

### Group 53

**Representative** $53_{(1,5,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 54

**Representative** $54_{(1,5,8)}$

$B=123,\quad P=123,\quad L=6$.

### Group 55

**Representative** $55_{(1,6,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 56

**Representative** $56_{(1,6,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 57

**Representative** $57_{(1,7,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 58

**Representative** $58_{(2,3,4)}$

$B=123,\quad P=123,\quad L=10$.

### Group 59

**Representative** $59_{(2,3,5)}$

$B=123,\quad P=123,\quad L=8$.

### Group 60

**Representative** $60_{(2,3,6)}$

$B=123,\quad P=123,\quad L=7$.

### Group 61

**Representative** $61_{(2,3,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 62

**Representative** $62_{(2,3,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 63

**Representative** $63_{(2,4,5)}$

$B=123,\quad P=123,\quad L=6$.

### Group 64

**Representative** $64_{(2,4,6)}$

$B=123,\quad P=123,\quad L=4$.

### Group 65

**Representative** $65_{(2,4,7)}$

$B=123,\quad P=123,\quad L=6$.

### Group 66

**Representative** $66_{(2,4,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 67

**Representative** $67_{(2,5,6)}$

$B=123,\quad P=123,\quad L=10$.

### Group 68

**Representative** $68_{(2,5,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 69

**Representative** $69_{(2,5,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 70

**Representative** $70_{(2,6,7)}$

$B=123,\quad P=123,\quad L=6$.

### Group 71

**Representative** $71_{(2,6,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 72

**Representative** $72_{(2,7,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 73

**Representative** $73_{(3,4,5)}$

$B=123,\quad P=123,\quad L=6$.

### Group 74

**Representative** $74_{(3,4,6)}$

$B=123,\quad P=123,\quad L=6$.

### Group 75

**Representative** $75_{(3,4,7)}$

$B=123,\quad P=123,\quad L=4$.

### Group 76

**Representative** $76_{(3,4,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 77

**Representative** $77_{(3,5,6)}$

$B=123,\quad P=123,\quad L=9$.

### Group 78

**Representative** $78_{(3,5,7)}$

$B=123,\quad P=123,\quad L=10$.

### Group 79

**Representative** $79_{(3,5,8)}$

$B=123,\quad P=123,\quad L=8$.

### Group 80

**Representative** $80_{(3,6,7)}$

$B=123,\quad P=123,\quad L=7$.

### Group 81

**Representative** $81_{(3,6,8)}$

$B=123,\quad P=123,\quad L=9$.

### Group 82

**Representative** $82_{(3,7,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 83

**Representative** $83_{(4,5,6)}$

$B=123,\quad P=123,\quad L=9$.

### Group 84

**Representative** $84_{(4,5,7)}$

$B=123,\quad P=123,\quad L=9$.

### Group 85

**Representative** $85_{(4,5,8)}$

$B=123,\quad P=123,\quad L=7$.

### Group 86

**Representative** $86_{(4,6,7)}$

$B=123,\quad P=123,\quad L=8$.

### Group 87

**Representative** $87_{(4,6,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 88

**Representative** $88_{(4,7,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 89

**Representative** $89_{(5,6,7)}$

$B=123,\quad P=123,\quad L=4$.

### Group 90

**Representative** $90_{(5,6,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 91

**Representative** $91_{(5,7,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 92

**Representative** $92_{(6,7,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 93\*

**Representative** $107_{(1,2,7,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 94\*

**Representative** $116_{(1,3,6,8)}$

$B=123,\quad P=123,\quad L=5$.

### Group 95\*

**Representative** $120_{(1,4,5,8)}$

$B=123,\quad P=123,\quad L=10$.

### Group 96\*

**Representative** $135_{(2,3,6,7)}$

$B=123,\quad P=123,\quad L=10$.

### Group 97\*

**Representative** $139_{(2,4,5,7)}$

$B=123,\quad P=123,\quad L=5$.

### Group 98\*

**Representative** $148_{(3,4,5,6)}$

$B=123,\quad P=123,\quad L=5$.

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 8 |
| All systems | 255 |
| Systems solved by RREF | 92 |
| Intersections | 70 |
| Feasible systems | 98 |
| Groups | 98 |
| Groups consisting entirely of overdetermined systems | 6 (6.12%) |
| Groups containing at least one overdetermined system | 6 (6.12%) |

Both percentages refer to all groups. The last count includes the preceding one.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

All input roots are nonzero. Hence $\mathrm{ZMC}=\varnothing$.

### NS

Inclusive ranges of system numbers. The total is 157.

93–106, 108–115, 117–119, 121–134, 136–138, 140–147, 149–255.

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl) · [stopping_levels.jl](../supplementary%20material/benchmark/stopping_levels.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
