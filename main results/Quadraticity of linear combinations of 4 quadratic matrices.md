# Quadraticity of linear combinations of four commuting quadratic matrices

## Problem

We assume that the input and target roots are algebraically independent over $\mathbb Q$.

Let $A_1,\ldots,A_4\in\mathbb C^{n\times n}$ be nonzero pairwise commuting diagonalizable matrices with $`\sigma(A_i)\subseteq\Lambda_i=\{x_{i,1},x_{i,2}\}`$ for $1\le i\le 4$. We determine all $(c_1,\ldots,c_4)\in(\mathbb C^\times)^4$ for which $`\sigma(c_1A_1+\cdots+c_4A_4)\subseteq\Gamma=\{g_1,g_2\}`$. The prescribed sets may properly contain the corresponding spectra.

## Results

For generic roots, the 3,572 feasible systems form 2,612 groups. In 376 of these groups, every system has more than four equations.

## Finding the solutions

For row 1, let $c_j=t_j$ for $2\leq j\leq 4$. The two possible right-hand sides give the two families

```math
c_1=\frac{g_a-\sum_{j=2}^{4}x_{j,1}t_j}{x_{1,1}},\qquad a=1,2.
```

We retain the values of the parameters for which all four coefficients are nonzero.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 4_quadratic 1
~~~

For the generic problem, Julia uses the integer substitution described in Section 2.5. The two families in the output correspond to $a=1$ and $a=2$ in the above formula.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

The following table gives the rows in the prescribed order. Each row corresponds to one joint eigenvalue tuple.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(x_{1,1},x_{2,1},x_{3,1},x_{4,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 2 | $(x_{1,1},x_{2,1},x_{3,1},x_{4,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 3 | $(x_{1,1},x_{2,1},x_{3,2},x_{4,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 4 | $(x_{1,1},x_{2,1},x_{3,2},x_{4,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 5 | $(x_{1,1},x_{2,2},x_{3,1},x_{4,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 6 | $(x_{1,1},x_{2,2},x_{3,1},x_{4,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 7 | $(x_{1,1},x_{2,2},x_{3,2},x_{4,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 8 | $(x_{1,1},x_{2,2},x_{3,2},x_{4,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 9 | $(x_{1,2},x_{2,1},x_{3,1},x_{4,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 10 | $(x_{1,2},x_{2,1},x_{3,1},x_{4,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 11 | $(x_{1,2},x_{2,1},x_{3,2},x_{4,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 12 | $(x_{1,2},x_{2,1},x_{3,2},x_{4,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |
| 13 | $(x_{1,2},x_{2,2},x_{3,1},x_{4,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,1}c_4\in\Gamma$ |
| 14 | $(x_{1,2},x_{2,2},x_{3,1},x_{4,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3+x_{4,2}c_4\in\Gamma$ |
| 15 | $(x_{1,2},x_{2,2},x_{3,2},x_{4,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,1}c_4\in\Gamma$ |
| 16 | $(x_{1,2},x_{2,2},x_{3,2},x_{4,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3+x_{4,2}c_4\in\Gamma$ |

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
| 11 | 1222, 2111 |
| 12 | 1221, 2112 |
| 13 | 1221, 1222, 2111, 2112 |
| 14 | 1212, 2121 |
| 15 | 1211, 2122 |
| 16 | 1211, 1212, 2121, 2122 |
| 17 | 1212, 1222, 2111, 2121 |
| 18 | 1211, 1221, 2112, 2122 |
| 19 | 1211, 1212, 1221, 1222, 2111, 2112, 2121, 2122 |
| 20 | 1212, 1221, 2112, 2121 |
| 21 | 1211, 1221, 1222, 2111, 2112, 2122 |
| 22 | 1211, 1212, 1222, 2111, 2121, 2122 |
| 23 | 1121, 1221, 2112, 2212 |
| 24 | 1122, 1222, 2111, 2211 |
| 25 | 1121, 1122, 1221, 1222, 2111, 2112, 2211, 2212 |
| 26 | 1122, 1221, 2112, 2211 |
| 27 | 1121, 1221, 1222, 2111, 2112, 2212 |
| 28 | 1112, 1121, 1211, 1222, 2111, 2122, 2212, 2221 |
| 29 | 1112, 1221, 2112, 2221 |
| 30 | 1112, 1122, 1212, 1222, 2111, 2121, 2211, 2221 |
| 31 | 1111, 1112, 1121, 1122, 1211, 1212, 1221, 1222, 2111, 2112, 2121, 2122, 2211, 2212, 2221, 2222 |
| 32 | 1112, 1122, 1211, 1221, 2112, 2122, 2211, 2221 |
| 33 | 1112, 1121, 1212, 1221, 2112, 2121, 2212, 2221 |
| 34 | 1122, 1212, 2121, 2211 |
| 35 | 1121, 1122, 1211, 1212, 2121, 2122, 2211, 2212 |
| 36 | 1122, 1211, 2122, 2211 |
| 37 | 1121, 1211, 1212, 2121, 2122, 2212 |
| 38 | 1121, 1212, 2121, 2212 |
| 39 | 1112, 1121, 1221, 2112, 2212, 2221 |
| 40 | 111, 112, 121, 212, 221, 222 |
| 41 | 1112, 1211, 1221, 2112, 2122, 2221 |
| 42 | 1121, 1122, 2211, 2212 |
| 43 | 1122, 2211 |
| 44 | 1121, 2212 |
| 45 | 1112, 1212, 2121, 2221 |
| 46 | 1112, 1121, 1212, 2121, 2212, 2221 |
| 47 | 1121, 1122, 1211, 2122, 2211, 2212 |
| 48 | 1121, 1122, 1222, 2111, 2211, 2212 |
| 49 | 1112, 1212, 1222, 2111, 2121, 2221 |
| 50 | 1112, 2221 |
| 51 | 1112, 1122, 1211, 2122, 2211, 2221 |
| 52 | 1112, 1122, 2211, 2221 |
| 53 | 1111, 1112, 1121, 1212, 1221, 1222, 2111, 2112, 2121, 2212, 2221, 2222 |
| 54 | 1111, 1112, 1121, 1211, 1212, 1221, 2112, 2121, 2122, 2212, 2221, 2222 |
| 55 | 1111, 1112, 1121, 1122, 1211, 1221, 2112, 2122, 2211, 2212, 2221, 2222 |
| 56 | 1111, 1112, 1121, 1122, 1211, 1212, 2121, 2122, 2211, 2212, 2221, 2222 |
| 57 | 1111, 1112, 1121, 1212, 1221, 2112, 2121, 2212, 2221, 2222 |

</details>

<details>
<summary>Verification for algebraically independent roots</summary>

The calculation uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

</details>

<details>
<summary>Groups 1–100</summary>

### Group 1

**Representative** 1<sub>(1)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 2

**Representative** 2<sub>(2)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 3

**Representative** 3<sub>(3)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 4

**Representative** 4<sub>(4)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 5

**Representative** 5<sub>(5)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 6

**Representative** 6<sub>(6)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 7

**Representative** 7<sub>(7)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 8

**Representative** 8<sub>(8)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 9

**Representative** 9<sub>(9)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 10

**Representative** 10<sub>(10)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 11

**Representative** 11<sub>(11)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 12

**Representative** 12<sub>(12)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 13

**Representative** 13<sub>(13)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 14

**Representative** 14<sub>(14)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 15

**Representative** 15<sub>(15)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 16

**Representative** 16<sub>(16)</sub>

*B* = 1, *P* = 1, *L* = 1.

### Group 17

**Representative** 17<sub>(1,2)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 18

**Representative** 18<sub>(1,3)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 19

**Representative** 19<sub>(1,4)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 20

**Representative** 20<sub>(1,5)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 21

**Representative** 21<sub>(1,6)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 22

**Representative** 22<sub>(1,7)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 23

**Representative** 23<sub>(1,8)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 24

**Representative** 24<sub>(1,9)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 25

**Representative** 25<sub>(1,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 26

**Representative** 26<sub>(1,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 27

**Representative** 27<sub>(1,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 28

**Representative** 28<sub>(1,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 29

**Representative** 29<sub>(1,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 30

**Representative** 30<sub>(1,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 31

**Representative** 31<sub>(1,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 32

**Representative** 32<sub>(2,3)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 33

**Representative** 33<sub>(2,4)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 34

**Representative** 34<sub>(2,5)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 35

**Representative** 35<sub>(2,6)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 36

**Representative** 36<sub>(2,7)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 37

**Representative** 37<sub>(2,8)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 38

**Representative** 38<sub>(2,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 39

**Representative** 39<sub>(2,10)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 40

**Representative** 40<sub>(2,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 41

**Representative** 41<sub>(2,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 42

**Representative** 42<sub>(2,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 43

**Representative** 43<sub>(2,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 44

**Representative** 44<sub>(2,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 45

**Representative** 45<sub>(2,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 46

**Representative** 46<sub>(3,4)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 47

**Representative** 47<sub>(3,5)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 48

**Representative** 48<sub>(3,6)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 49

**Representative** 49<sub>(3,7)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 50

**Representative** 50<sub>(3,8)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 51

**Representative** 51<sub>(3,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 52

**Representative** 52<sub>(3,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 53

**Representative** 53<sub>(3,11)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 54

**Representative** 54<sub>(3,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 55

**Representative** 55<sub>(3,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 56

**Representative** 56<sub>(3,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 57

**Representative** 57<sub>(3,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 58

**Representative** 58<sub>(3,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 59

**Representative** 59<sub>(4,5)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 60

**Representative** 60<sub>(4,6)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 61

**Representative** 61<sub>(4,7)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 62

**Representative** 62<sub>(4,8)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 63

**Representative** 63<sub>(4,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 64

**Representative** 64<sub>(4,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 65

**Representative** 65<sub>(4,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 66

**Representative** 66<sub>(4,12)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 67

**Representative** 67<sub>(4,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 68

**Representative** 68<sub>(4,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 69

**Representative** 69<sub>(4,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 70

**Representative** 70<sub>(4,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 71

**Representative** 71<sub>(5,6)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 72

**Representative** 72<sub>(5,7)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 73

**Representative** 73<sub>(5,8)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 74

**Representative** 74<sub>(5,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 75

**Representative** 75<sub>(5,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 76

**Representative** 76<sub>(5,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 77

**Representative** 77<sub>(5,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 78

**Representative** 78<sub>(5,13)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 79

**Representative** 79<sub>(5,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 80

**Representative** 80<sub>(5,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 81

**Representative** 81<sub>(5,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 82

**Representative** 82<sub>(6,7)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 83

**Representative** 83<sub>(6,8)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 84

**Representative** 84<sub>(6,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 85

**Representative** 85<sub>(6,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 86

**Representative** 86<sub>(6,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 87

**Representative** 87<sub>(6,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 88

**Representative** 88<sub>(6,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 89

**Representative** 89<sub>(6,14)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 90

**Representative** 90<sub>(6,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 91

**Representative** 91<sub>(6,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 92

**Representative** 92<sub>(7,8)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 93

**Representative** 93<sub>(7,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 94

**Representative** 94<sub>(7,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 95

**Representative** 95<sub>(7,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 96

**Representative** 96<sub>(7,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 97

**Representative** 97<sub>(7,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 98

**Representative** 98<sub>(7,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 99

**Representative** 99<sub>(7,15)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 100

**Representative** 100<sub>(7,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

</details>

<details>
<summary>Groups 101–200</summary>

### Group 101

**Representative** 101<sub>(8,9)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 102

**Representative** 102<sub>(8,10)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 103

**Representative** 103<sub>(8,11)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 104

**Representative** 104<sub>(8,12)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 105

**Representative** 105<sub>(8,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 106

**Representative** 106<sub>(8,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 107

**Representative** 107<sub>(8,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 108

**Representative** 108<sub>(8,16)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 109

**Representative** 109<sub>(9,10)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 110

**Representative** 110<sub>(9,11)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 111

**Representative** 111<sub>(9,12)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 112

**Representative** 112<sub>(9,13)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 113

**Representative** 113<sub>(9,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 114

**Representative** 114<sub>(9,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 115

**Representative** 115<sub>(9,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 116

**Representative** 116<sub>(10,11)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 117

**Representative** 117<sub>(10,12)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 118

**Representative** 118<sub>(10,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 119

**Representative** 119<sub>(10,14)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 120

**Representative** 120<sub>(10,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 121

**Representative** 121<sub>(10,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 122

**Representative** 122<sub>(11,12)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 123

**Representative** 123<sub>(11,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 124

**Representative** 124<sub>(11,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 125

**Representative** 125<sub>(11,15)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 126

**Representative** 126<sub>(11,16)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 127

**Representative** 127<sub>(12,13)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 128

**Representative** 128<sub>(12,14)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 129

**Representative** 129<sub>(12,15)</sub>

*B* = 12, *P* = 12, *L* = 3.

### Group 130

**Representative** 130<sub>(12,16)</sub>

*B* = 12, *P* = 12, *L* = 2.

### Group 131

**Representative** 131<sub>(13,14)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 132

**Representative** 132<sub>(13,15)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 133

**Representative** 133<sub>(13,16)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 134

**Representative** 134<sub>(14,15)</sub>

*B* = 12, *P* = 13, *L* = 3.

### Group 135

**Representative** 135<sub>(14,16)</sub>

*B* = 12, *P* = 13, *L* = 2.

### Group 136

**Representative** 136<sub>(15,16)</sub>

*B* = 12, *P* = 14, *L* = 2.

### Group 137

**Representative** 137<sub>(1,2,3)</sub>

*B* = 123, *P* = 134, *L* = 4.

### Group 138

**Representative** 138<sub>(1,2,4)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 139

**Representative** 139<sub>(1,2,5)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 140

**Representative** 140<sub>(1,2,6)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 141

**Representative** 141<sub>(1,2,7)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 142

**Representative** 142<sub>(1,2,8)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 143

**Representative** 143<sub>(1,2,9)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 144

**Representative** 144<sub>(1,2,10)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 145

**Representative** 145<sub>(1,2,11)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 146

**Representative** 146<sub>(1,2,12)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 147

**Representative** 147<sub>(1,2,13)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 148

**Representative** 148<sub>(1,2,14)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 149

**Representative** 149<sub>(1,2,15)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 150

**Representative** 150<sub>(1,2,16)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 151

**Representative** 151<sub>(1,3,4)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 152

**Representative** 152<sub>(1,3,5)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 153

**Representative** 153<sub>(1,3,6)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 154

**Representative** 154<sub>(1,3,7)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 155

**Representative** 155<sub>(1,3,8)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 156

**Representative** 156<sub>(1,3,9)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 157

**Representative** 157<sub>(1,3,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 158

**Representative** 158<sub>(1,3,11)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 159

**Representative** 159<sub>(1,3,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 160

**Representative** 160<sub>(1,3,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 161

**Representative** 161<sub>(1,3,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 162

**Representative** 162<sub>(1,3,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 163

**Representative** 163<sub>(1,3,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 164

**Representative** 164<sub>(1,4,5)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 165

**Representative** 165<sub>(1,4,6)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 166

**Representative** 166<sub>(1,4,7)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 167

**Representative** 167<sub>(1,4,8)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 168

**Representative** 168<sub>(1,4,9)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 169

**Representative** 169<sub>(1,4,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 170

**Representative** 170<sub>(1,4,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 171

**Representative** 171<sub>(1,4,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 172

**Representative** 172<sub>(1,4,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 173

**Representative** 173<sub>(1,4,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 174

**Representative** 174<sub>(1,4,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 175

**Representative** 175<sub>(1,4,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 176

**Representative** 176<sub>(1,5,6)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 177

**Representative** 177<sub>(1,5,7)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 178

**Representative** 178<sub>(1,5,8)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 179

**Representative** 179<sub>(1,5,9)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 180

**Representative** 180<sub>(1,5,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 181

**Representative** 181<sub>(1,5,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 182

**Representative** 182<sub>(1,5,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 183

**Representative** 183<sub>(1,5,13)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 184

**Representative** 184<sub>(1,5,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 185

**Representative** 185<sub>(1,5,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 186

**Representative** 186<sub>(1,5,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 187

**Representative** 187<sub>(1,6,7)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 188

**Representative** 188<sub>(1,6,8)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 189

**Representative** 189<sub>(1,6,9)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 190

**Representative** 190<sub>(1,6,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 191

**Representative** 191<sub>(1,6,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 192

**Representative** 192<sub>(1,6,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 193

**Representative** 193<sub>(1,6,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 194

**Representative** 194<sub>(1,6,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 195

**Representative** 195<sub>(1,6,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 196

**Representative** 196<sub>(1,6,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 197

**Representative** 197<sub>(1,7,8)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 198

**Representative** 198<sub>(1,7,9)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 199

**Representative** 199<sub>(1,7,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 200

**Representative** 200<sub>(1,7,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

</details>

<details>
<summary>Groups 201–300</summary>

### Group 201

**Representative** 201<sub>(1,7,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 202

**Representative** 202<sub>(1,7,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 203

**Representative** 203<sub>(1,7,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 204

**Representative** 204<sub>(1,7,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 205

**Representative** 205<sub>(1,7,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 206

**Representative** 206<sub>(1,8,9)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 207

**Representative** 207<sub>(1,8,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 208

**Representative** 208<sub>(1,8,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 209

**Representative** 209<sub>(1,8,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 210

**Representative** 210<sub>(1,8,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 211

**Representative** 211<sub>(1,8,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 212

**Representative** 212<sub>(1,8,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 213

**Representative** 213<sub>(1,8,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 214

**Representative** 214<sub>(1,9,10)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 215

**Representative** 215<sub>(1,9,11)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 216

**Representative** 216<sub>(1,9,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 217

**Representative** 217<sub>(1,9,13)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 218

**Representative** 218<sub>(1,9,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 219

**Representative** 219<sub>(1,9,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 220

**Representative** 220<sub>(1,9,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 221

**Representative** 221<sub>(1,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 222

**Representative** 222<sub>(1,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 223

**Representative** 223<sub>(1,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 224

**Representative** 224<sub>(1,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 225

**Representative** 225<sub>(1,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 226

**Representative** 226<sub>(1,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 227

**Representative** 227<sub>(1,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 228

**Representative** 228<sub>(1,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 229

**Representative** 229<sub>(1,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 230

**Representative** 230<sub>(1,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 231

**Representative** 231<sub>(1,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 232

**Representative** 232<sub>(1,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 233

**Representative** 233<sub>(1,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 234

**Representative** 234<sub>(1,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 235

**Representative** 235<sub>(1,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 236

**Representative** 236<sub>(1,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 237

**Representative** 237<sub>(1,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 238

**Representative** 238<sub>(1,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 239

**Representative** 239<sub>(1,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 240

**Representative** 240<sub>(1,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 241

**Representative** 241<sub>(1,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 242

**Representative** 242<sub>(2,3,4)</sub>

*B* = 123, *P* = 134, *L* = 10.

### Group 243

**Representative** 243<sub>(2,3,5)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 244

**Representative** 244<sub>(2,3,6)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 245

**Representative** 245<sub>(2,3,7)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 246

**Representative** 246<sub>(2,3,8)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 247

**Representative** 247<sub>(2,3,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 248

**Representative** 248<sub>(2,3,10)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 249

**Representative** 249<sub>(2,3,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 250

**Representative** 250<sub>(2,3,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 251

**Representative** 251<sub>(2,3,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 252

**Representative** 252<sub>(2,3,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 253

**Representative** 253<sub>(2,3,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 254

**Representative** 254<sub>(2,3,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 255

**Representative** 255<sub>(2,4,5)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 256

**Representative** 256<sub>(2,4,6)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 257

**Representative** 257<sub>(2,4,7)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 258

**Representative** 258<sub>(2,4,8)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 259

**Representative** 259<sub>(2,4,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 260

**Representative** 260<sub>(2,4,10)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 261

**Representative** 261<sub>(2,4,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 262

**Representative** 262<sub>(2,4,12)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 263

**Representative** 263<sub>(2,4,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 264

**Representative** 264<sub>(2,4,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 265

**Representative** 265<sub>(2,4,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 266

**Representative** 266<sub>(2,4,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 267

**Representative** 267<sub>(2,5,6)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 268

**Representative** 268<sub>(2,5,7)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 269

**Representative** 269<sub>(2,5,8)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 270

**Representative** 270<sub>(2,5,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 271

**Representative** 271<sub>(2,5,10)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 272

**Representative** 272<sub>(2,5,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 273

**Representative** 273<sub>(2,5,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 274

**Representative** 274<sub>(2,5,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 275

**Representative** 275<sub>(2,5,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 276

**Representative** 276<sub>(2,5,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 277

**Representative** 277<sub>(2,5,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 278

**Representative** 278<sub>(2,6,7)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 279

**Representative** 279<sub>(2,6,8)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 280

**Representative** 280<sub>(2,6,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 281

**Representative** 281<sub>(2,6,10)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 282

**Representative** 282<sub>(2,6,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 283

**Representative** 283<sub>(2,6,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 284

**Representative** 284<sub>(2,6,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 285

**Representative** 285<sub>(2,6,14)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 286

**Representative** 286<sub>(2,6,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 287

**Representative** 287<sub>(2,6,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 288

**Representative** 288<sub>(2,7,8)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 289

**Representative** 289<sub>(2,7,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 290

**Representative** 290<sub>(2,7,10)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 291

**Representative** 291<sub>(2,7,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 292

**Representative** 292<sub>(2,7,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 293

**Representative** 293<sub>(2,7,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 294

**Representative** 294<sub>(2,7,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 295

**Representative** 295<sub>(2,7,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 296

**Representative** 296<sub>(2,7,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 297

**Representative** 297<sub>(2,8,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 298

**Representative** 298<sub>(2,8,10)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 299

**Representative** 299<sub>(2,8,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 300

**Representative** 300<sub>(2,8,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

</details>

<details>
<summary>Groups 301–400</summary>

### Group 301

**Representative** 301<sub>(2,8,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 302

**Representative** 302<sub>(2,8,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 303

**Representative** 303<sub>(2,8,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 304

**Representative** 304<sub>(2,8,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 305

**Representative** 305<sub>(2,9,10)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 306

**Representative** 306<sub>(2,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 307

**Representative** 307<sub>(2,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 308

**Representative** 308<sub>(2,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 309

**Representative** 309<sub>(2,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 310

**Representative** 310<sub>(2,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 311

**Representative** 311<sub>(2,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 312

**Representative** 312<sub>(2,10,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 313

**Representative** 313<sub>(2,10,12)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 314

**Representative** 314<sub>(2,10,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 315

**Representative** 315<sub>(2,10,14)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 316

**Representative** 316<sub>(2,10,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 317

**Representative** 317<sub>(2,10,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 318

**Representative** 318<sub>(2,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 319

**Representative** 319<sub>(2,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 320

**Representative** 320<sub>(2,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 321

**Representative** 321<sub>(2,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 322

**Representative** 322<sub>(2,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 323

**Representative** 323<sub>(2,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 324

**Representative** 324<sub>(2,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 325

**Representative** 325<sub>(2,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 326

**Representative** 326<sub>(2,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 327

**Representative** 327<sub>(2,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 328

**Representative** 328<sub>(2,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 329

**Representative** 329<sub>(2,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 330

**Representative** 330<sub>(2,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 331

**Representative** 331<sub>(2,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 332

**Representative** 332<sub>(2,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 333

**Representative** 333<sub>(3,4,5)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 334

**Representative** 334<sub>(3,4,6)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 335

**Representative** 335<sub>(3,4,7)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 336

**Representative** 336<sub>(3,4,8)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 337

**Representative** 337<sub>(3,4,9)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 338

**Representative** 338<sub>(3,4,10)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 339

**Representative** 339<sub>(3,4,11)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 340

**Representative** 340<sub>(3,4,12)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 341

**Representative** 341<sub>(3,4,13)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 342

**Representative** 342<sub>(3,4,14)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 343

**Representative** 343<sub>(3,4,15)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 344

**Representative** 344<sub>(3,4,16)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 345

**Representative** 345<sub>(3,5,6)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 346

**Representative** 346<sub>(3,5,7)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 347

**Representative** 347<sub>(3,5,8)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 348

**Representative** 348<sub>(3,5,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 349

**Representative** 349<sub>(3,5,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 350

**Representative** 350<sub>(3,5,11)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 351

**Representative** 351<sub>(3,5,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 352

**Representative** 352<sub>(3,5,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 353

**Representative** 353<sub>(3,5,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 354

**Representative** 354<sub>(3,5,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 355

**Representative** 355<sub>(3,5,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 356

**Representative** 356<sub>(3,6,7)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 357

**Representative** 357<sub>(3,6,8)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 358

**Representative** 358<sub>(3,6,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 359

**Representative** 359<sub>(3,6,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 360

**Representative** 360<sub>(3,6,11)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 361

**Representative** 361<sub>(3,6,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 362

**Representative** 362<sub>(3,6,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 363

**Representative** 363<sub>(3,6,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 364

**Representative** 364<sub>(3,6,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 365

**Representative** 365<sub>(3,6,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 366

**Representative** 366<sub>(3,7,8)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 367

**Representative** 367<sub>(3,7,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 368

**Representative** 368<sub>(3,7,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 369

**Representative** 369<sub>(3,7,11)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 370

**Representative** 370<sub>(3,7,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 371

**Representative** 371<sub>(3,7,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 372

**Representative** 372<sub>(3,7,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 373

**Representative** 373<sub>(3,7,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 374

**Representative** 374<sub>(3,7,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 375

**Representative** 375<sub>(3,8,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 376

**Representative** 376<sub>(3,8,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 377

**Representative** 377<sub>(3,8,11)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 378

**Representative** 378<sub>(3,8,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 379

**Representative** 379<sub>(3,8,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 380

**Representative** 380<sub>(3,8,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 381

**Representative** 381<sub>(3,8,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 382

**Representative** 382<sub>(3,8,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 383

**Representative** 383<sub>(3,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 384

**Representative** 384<sub>(3,9,11)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 385

**Representative** 385<sub>(3,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 386

**Representative** 386<sub>(3,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 387

**Representative** 387<sub>(3,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 388

**Representative** 388<sub>(3,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 389

**Representative** 389<sub>(3,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 390

**Representative** 390<sub>(3,10,11)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 391

**Representative** 391<sub>(3,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 392

**Representative** 392<sub>(3,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 393

**Representative** 393<sub>(3,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 394

**Representative** 394<sub>(3,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 395

**Representative** 395<sub>(3,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 396

**Representative** 396<sub>(3,11,12)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 397

**Representative** 397<sub>(3,11,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 398

**Representative** 398<sub>(3,11,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 399

**Representative** 399<sub>(3,11,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 400

**Representative** 400<sub>(3,11,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

</details>

<details>
<summary>Groups 401–500</summary>

### Group 401

**Representative** 401<sub>(3,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 402

**Representative** 402<sub>(3,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 403

**Representative** 403<sub>(3,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 404

**Representative** 404<sub>(3,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 405

**Representative** 405<sub>(3,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 406

**Representative** 406<sub>(3,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 407

**Representative** 407<sub>(3,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 408

**Representative** 408<sub>(3,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 409

**Representative** 409<sub>(3,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 410

**Representative** 410<sub>(3,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 411

**Representative** 411<sub>(4,5,6)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 412

**Representative** 412<sub>(4,5,7)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 413

**Representative** 413<sub>(4,5,8)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 414

**Representative** 414<sub>(4,5,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 415

**Representative** 415<sub>(4,5,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 416

**Representative** 416<sub>(4,5,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 417

**Representative** 417<sub>(4,5,12)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 418

**Representative** 418<sub>(4,5,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 419

**Representative** 419<sub>(4,5,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 420

**Representative** 420<sub>(4,5,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 421

**Representative** 421<sub>(4,5,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 422

**Representative** 422<sub>(4,6,7)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 423

**Representative** 423<sub>(4,6,8)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 424

**Representative** 424<sub>(4,6,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 425

**Representative** 425<sub>(4,6,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 426

**Representative** 426<sub>(4,6,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 427

**Representative** 427<sub>(4,6,12)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 428

**Representative** 428<sub>(4,6,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 429

**Representative** 429<sub>(4,6,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 430

**Representative** 430<sub>(4,6,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 431

**Representative** 431<sub>(4,6,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 432

**Representative** 432<sub>(4,7,8)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 433

**Representative** 433<sub>(4,7,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 434

**Representative** 434<sub>(4,7,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 435

**Representative** 435<sub>(4,7,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 436

**Representative** 436<sub>(4,7,12)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 437

**Representative** 437<sub>(4,7,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 438

**Representative** 438<sub>(4,7,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 439

**Representative** 439<sub>(4,7,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 440

**Representative** 440<sub>(4,7,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 441

**Representative** 441<sub>(4,8,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 442

**Representative** 442<sub>(4,8,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 443

**Representative** 443<sub>(4,8,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 444

**Representative** 444<sub>(4,8,12)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 445

**Representative** 445<sub>(4,8,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 446

**Representative** 446<sub>(4,8,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 447

**Representative** 447<sub>(4,8,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 448

**Representative** 448<sub>(4,8,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 449

**Representative** 449<sub>(4,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 450

**Representative** 450<sub>(4,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 451

**Representative** 451<sub>(4,9,12)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 452

**Representative** 452<sub>(4,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 453

**Representative** 453<sub>(4,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 454

**Representative** 454<sub>(4,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 455

**Representative** 455<sub>(4,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 456

**Representative** 456<sub>(4,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 457

**Representative** 457<sub>(4,10,12)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 458

**Representative** 458<sub>(4,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 459

**Representative** 459<sub>(4,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 460

**Representative** 460<sub>(4,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 461

**Representative** 461<sub>(4,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 462

**Representative** 462<sub>(4,11,12)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 463

**Representative** 463<sub>(4,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 464

**Representative** 464<sub>(4,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 465

**Representative** 465<sub>(4,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 466

**Representative** 466<sub>(4,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 467

**Representative** 467<sub>(4,12,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 468

**Representative** 468<sub>(4,12,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 469

**Representative** 469<sub>(4,12,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 470

**Representative** 470<sub>(4,12,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 471

**Representative** 471<sub>(4,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 472

**Representative** 472<sub>(4,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 473

**Representative** 473<sub>(4,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 474

**Representative** 474<sub>(4,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 475

**Representative** 475<sub>(4,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 476

**Representative** 476<sub>(4,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 477

**Representative** 477<sub>(5,6,7)</sub>

*B* = 123, *P* = 134, *L* = 4.

### Group 478

**Representative** 478<sub>(5,6,8)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 479

**Representative** 479<sub>(5,6,9)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 480

**Representative** 480<sub>(5,6,10)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 481

**Representative** 481<sub>(5,6,11)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 482

**Representative** 482<sub>(5,6,12)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 483

**Representative** 483<sub>(5,6,13)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 484

**Representative** 484<sub>(5,6,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 485

**Representative** 485<sub>(5,6,15)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 486

**Representative** 486<sub>(5,6,16)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 487

**Representative** 487<sub>(5,7,8)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 488

**Representative** 488<sub>(5,7,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 489

**Representative** 489<sub>(5,7,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 490

**Representative** 490<sub>(5,7,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 491

**Representative** 491<sub>(5,7,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 492

**Representative** 492<sub>(5,7,13)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 493

**Representative** 493<sub>(5,7,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 494

**Representative** 494<sub>(5,7,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 495

**Representative** 495<sub>(5,7,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 496

**Representative** 496<sub>(5,8,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 497

**Representative** 497<sub>(5,8,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 498

**Representative** 498<sub>(5,8,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 499

**Representative** 499<sub>(5,8,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 500

**Representative** 500<sub>(5,8,13)</sub>

*B* = 123, *P* = 123, *L* = 7.

</details>

<details>
<summary>Groups 501–600</summary>

### Group 501

**Representative** 501<sub>(5,8,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 502

**Representative** 502<sub>(5,8,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 503

**Representative** 503<sub>(5,8,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 504

**Representative** 504<sub>(5,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 505

**Representative** 505<sub>(5,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 506

**Representative** 506<sub>(5,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 507

**Representative** 507<sub>(5,9,13)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 508

**Representative** 508<sub>(5,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 509

**Representative** 509<sub>(5,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 510

**Representative** 510<sub>(5,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 511

**Representative** 511<sub>(5,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 512

**Representative** 512<sub>(5,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 513

**Representative** 513<sub>(5,10,13)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 514

**Representative** 514<sub>(5,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 515

**Representative** 515<sub>(5,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 516

**Representative** 516<sub>(5,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 517

**Representative** 517<sub>(5,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 518

**Representative** 518<sub>(5,11,13)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 519

**Representative** 519<sub>(5,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 520

**Representative** 520<sub>(5,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 521

**Representative** 521<sub>(5,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 522

**Representative** 522<sub>(5,12,13)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 523

**Representative** 523<sub>(5,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 524

**Representative** 524<sub>(5,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 525

**Representative** 525<sub>(5,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 526

**Representative** 526<sub>(5,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 527

**Representative** 527<sub>(5,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 528

**Representative** 528<sub>(5,13,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 529

**Representative** 529<sub>(5,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 530

**Representative** 530<sub>(5,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 531

**Representative** 531<sub>(5,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 532

**Representative** 532<sub>(6,7,8)</sub>

*B* = 123, *P* = 134, *L* = 10.

### Group 533

**Representative** 533<sub>(6,7,9)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 534

**Representative** 534<sub>(6,7,10)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 535

**Representative** 535<sub>(6,7,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 536

**Representative** 536<sub>(6,7,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 537

**Representative** 537<sub>(6,7,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 538

**Representative** 538<sub>(6,7,14)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 539

**Representative** 539<sub>(6,7,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 540

**Representative** 540<sub>(6,7,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 541

**Representative** 541<sub>(6,8,9)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 542

**Representative** 542<sub>(6,8,10)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 543

**Representative** 543<sub>(6,8,11)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 544

**Representative** 544<sub>(6,8,12)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 545

**Representative** 545<sub>(6,8,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 546

**Representative** 546<sub>(6,8,14)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 547

**Representative** 547<sub>(6,8,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 548

**Representative** 548<sub>(6,8,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 549

**Representative** 549<sub>(6,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 550

**Representative** 550<sub>(6,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 551

**Representative** 551<sub>(6,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 552

**Representative** 552<sub>(6,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 553

**Representative** 553<sub>(6,9,14)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 554

**Representative** 554<sub>(6,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 555

**Representative** 555<sub>(6,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 556

**Representative** 556<sub>(6,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 557

**Representative** 557<sub>(6,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 558

**Representative** 558<sub>(6,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 559

**Representative** 559<sub>(6,10,14)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 560

**Representative** 560<sub>(6,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 561

**Representative** 561<sub>(6,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 562

**Representative** 562<sub>(6,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 563

**Representative** 563<sub>(6,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 564

**Representative** 564<sub>(6,11,14)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 565

**Representative** 565<sub>(6,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 566

**Representative** 566<sub>(6,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 567

**Representative** 567<sub>(6,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 568

**Representative** 568<sub>(6,12,14)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 569

**Representative** 569<sub>(6,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 570

**Representative** 570<sub>(6,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 571

**Representative** 571<sub>(6,13,14)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 572

**Representative** 572<sub>(6,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 573

**Representative** 573<sub>(6,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 574

**Representative** 574<sub>(6,14,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 575

**Representative** 575<sub>(6,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 576

**Representative** 576<sub>(6,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 577

**Representative** 577<sub>(7,8,9)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 578

**Representative** 578<sub>(7,8,10)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 579

**Representative** 579<sub>(7,8,11)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 580

**Representative** 580<sub>(7,8,12)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 581

**Representative** 581<sub>(7,8,13)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 582

**Representative** 582<sub>(7,8,14)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 583

**Representative** 583<sub>(7,8,15)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 584

**Representative** 584<sub>(7,8,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 585

**Representative** 585<sub>(7,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 586

**Representative** 586<sub>(7,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 587

**Representative** 587<sub>(7,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 588

**Representative** 588<sub>(7,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 589

**Representative** 589<sub>(7,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 590

**Representative** 590<sub>(7,9,15)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 591

**Representative** 591<sub>(7,9,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 592

**Representative** 592<sub>(7,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 593

**Representative** 593<sub>(7,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 594

**Representative** 594<sub>(7,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 595

**Representative** 595<sub>(7,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 596

**Representative** 596<sub>(7,10,15)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 597

**Representative** 597<sub>(7,10,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 598

**Representative** 598<sub>(7,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 599

**Representative** 599<sub>(7,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 600

**Representative** 600<sub>(7,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

</details>

<details>
<summary>Groups 601–700</summary>

### Group 601

**Representative** 601<sub>(7,11,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 602

**Representative** 602<sub>(7,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 603

**Representative** 603<sub>(7,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 604

**Representative** 604<sub>(7,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 605

**Representative** 605<sub>(7,12,15)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 606

**Representative** 606<sub>(7,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 607

**Representative** 607<sub>(7,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 608

**Representative** 608<sub>(7,13,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 609

**Representative** 609<sub>(7,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 610

**Representative** 610<sub>(7,14,15)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 611

**Representative** 611<sub>(7,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 612

**Representative** 612<sub>(7,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 613

**Representative** 613<sub>(8,9,10)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 614

**Representative** 614<sub>(8,9,11)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 615

**Representative** 615<sub>(8,9,12)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 616

**Representative** 616<sub>(8,9,13)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 617

**Representative** 617<sub>(8,9,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 618

**Representative** 618<sub>(8,9,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 619

**Representative** 619<sub>(8,9,16)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 620

**Representative** 620<sub>(8,10,11)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 621

**Representative** 621<sub>(8,10,12)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 622

**Representative** 622<sub>(8,10,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 623

**Representative** 623<sub>(8,10,14)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 624

**Representative** 624<sub>(8,10,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 625

**Representative** 625<sub>(8,10,16)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 626

**Representative** 626<sub>(8,11,12)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 627

**Representative** 627<sub>(8,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 628

**Representative** 628<sub>(8,11,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 629

**Representative** 629<sub>(8,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 630

**Representative** 630<sub>(8,11,16)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 631

**Representative** 631<sub>(8,12,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 632

**Representative** 632<sub>(8,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 633

**Representative** 633<sub>(8,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 634

**Representative** 634<sub>(8,12,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 635

**Representative** 635<sub>(8,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 636

**Representative** 636<sub>(8,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 637

**Representative** 637<sub>(8,13,16)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 638

**Representative** 638<sub>(8,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 639

**Representative** 639<sub>(8,14,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 640

**Representative** 640<sub>(8,15,16)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 641

**Representative** 641<sub>(9,10,11)</sub>

*B* = 123, *P* = 134, *L* = 4.

### Group 642

**Representative** 642<sub>(9,10,12)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 643

**Representative** 643<sub>(9,10,13)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 644

**Representative** 644<sub>(9,10,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 645

**Representative** 645<sub>(9,10,15)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 646

**Representative** 646<sub>(9,10,16)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 647

**Representative** 647<sub>(9,11,12)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 648

**Representative** 648<sub>(9,11,13)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 649

**Representative** 649<sub>(9,11,14)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 650

**Representative** 650<sub>(9,11,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 651

**Representative** 651<sub>(9,11,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 652

**Representative** 652<sub>(9,12,13)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 653

**Representative** 653<sub>(9,12,14)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 654

**Representative** 654<sub>(9,12,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 655

**Representative** 655<sub>(9,12,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 656

**Representative** 656<sub>(9,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 657

**Representative** 657<sub>(9,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 658

**Representative** 658<sub>(9,13,16)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 659

**Representative** 659<sub>(9,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 660

**Representative** 660<sub>(9,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 661

**Representative** 661<sub>(9,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 662

**Representative** 662<sub>(10,11,12)</sub>

*B* = 123, *P* = 134, *L* = 10.

### Group 663

**Representative** 663<sub>(10,11,13)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 664

**Representative** 664<sub>(10,11,14)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 665

**Representative** 665<sub>(10,11,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 666

**Representative** 666<sub>(10,11,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 667

**Representative** 667<sub>(10,12,13)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 668

**Representative** 668<sub>(10,12,14)</sub>

*B* = 123, *P* = 123, *L* = 4.

### Group 669

**Representative** 669<sub>(10,12,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 670

**Representative** 670<sub>(10,12,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 671

**Representative** 671<sub>(10,13,14)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 672

**Representative** 672<sub>(10,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 673

**Representative** 673<sub>(10,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 674

**Representative** 674<sub>(10,14,15)</sub>

*B* = 123, *P* = 123, *L* = 6.

### Group 675

**Representative** 675<sub>(10,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 676

**Representative** 676<sub>(10,15,16)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 677

**Representative** 677<sub>(11,12,13)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 678

**Representative** 678<sub>(11,12,14)</sub>

*B* = 123, *P* = 124, *L* = 6.

### Group 679

**Representative** 679<sub>(11,12,15)</sub>

*B* = 123, *P* = 124, *L* = 4.

### Group 680

**Representative** 680<sub>(11,12,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 681

**Representative** 681<sub>(11,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 682

**Representative** 682<sub>(11,13,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 683

**Representative** 683<sub>(11,13,16)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 684

**Representative** 684<sub>(11,14,15)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 685

**Representative** 685<sub>(11,14,16)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 686

**Representative** 686<sub>(11,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 687

**Representative** 687<sub>(12,13,14)</sub>

*B* = 123, *P* = 124, *L* = 9.

### Group 688

**Representative** 688<sub>(12,13,15)</sub>

*B* = 123, *P* = 123, *L* = 9.

### Group 689

**Representative** 689<sub>(12,13,16)</sub>

*B* = 123, *P* = 123, *L* = 7.

### Group 690

**Representative** 690<sub>(12,14,15)</sub>

*B* = 123, *P* = 123, *L* = 8.

### Group 691

**Representative** 691<sub>(12,14,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 692

**Representative** 692<sub>(12,15,16)</sub>

*B* = 123, *P* = 124, *L* = 10.

### Group 693

**Representative** 693<sub>(13,14,15)</sub>

*B* = 123, *P* = 134, *L* = 4.

### Group 694

**Representative** 694<sub>(13,14,16)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 695

**Representative** 695<sub>(13,15,16)</sub>

*B* = 123, *P* = 134, *L* = 5.

### Group 696

**Representative** 696<sub>(14,15,16)</sub>

*B* = 123, *P* = 134, *L* = 10.

### Group 697

**Representative** 698<sub>(1,2,3,5)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 698

**Representative** 699<sub>(1,2,3,6)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 700<sub>(1,2,3,7)</sub> | (1,2,3,4) |
| 734<sub>(1,2,6,8)</sub> | (1,2,3,4) |
| 821<sub>(1,3,7,8)</sub> | (1,2,3,4) |
| 1351<sub>(2,6,7,8)</sub> | (1,2,3,4) |
| 1637<sub>(3,6,7,8)</sub> | (1,2,3,4) |
| 2540<sub>(1,2,3,6,7)</sub> | (1,2,3,4) |
| 2541<sub>(1,2,3,6,8)</sub> | (1,2,3,4) |
| 2550<sub>(1,2,3,7,8)</sub> | (1,2,3,4) |
| 2716<sub>(1,2,6,7,8)</sub> | (1,2,3,4) |
| 3002<sub>(1,3,6,7,8)</sub> | (1,2,3,4) |
| 4003<sub>(2,3,6,7,8)</sub> | (1,2,3,4) |
| 7006<sub>(1,2,3,6,7,8)</sub> | (1,2,3,4) |

### Group 699

**Representative** 701<sub>(1,2,3,8)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 700

**Representative** 702<sub>(1,2,3,9)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

</details>

<details>
<summary>Groups 701–800</summary>

### Group 701

**Representative** 703<sub>(1,2,3,10)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 704<sub>(1,2,3,11)</sub> | (1,2,3,4) |
| 768<sub>(1,2,10,12)</sub> | (1,2,3,4) |
| 851<sub>(1,3,11,12)</sub> | (1,2,3,4) |
| 1481<sub>(2,10,11,12)</sub> | (1,2,3,4) |
| 1767<sub>(3,10,11,12)</sub> | (1,2,3,4) |
| 2574<sub>(1,2,3,10,11)</sub> | (1,2,3,4) |
| 2575<sub>(1,2,3,10,12)</sub> | (1,2,3,4) |
| 2580<sub>(1,2,3,11,12)</sub> | (1,2,3,4) |
| 2846<sub>(1,2,10,11,12)</sub> | (1,2,3,4) |
| 3132<sub>(1,3,10,11,12)</sub> | (1,2,3,4) |
| 4133<sub>(2,3,10,11,12)</sub> | (1,2,3,4) |
| 7136<sub>(1,2,3,10,11,12)</sub> | (1,2,3,4) |

### Group 702

**Representative** 705<sub>(1,2,3,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 703

**Representative** 706<sub>(1,2,3,13)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 704

**Representative** 707<sub>(1,2,3,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 708<sub>(1,2,3,15)</sub> | (1,2,3,4) |
| 2592<sub>(1,2,3,14,15)</sub> | (1,2,3,4) |

### Group 705

**Representative** 709<sub>(1,2,3,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 706

**Representative** 710<sub>(1,2,4,5)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 713<sub>(1,2,4,8)</sub> | (1,2,3,4) |
| 723<sub>(1,2,5,7)</sub> | (1,2,3,4) |
| 942<sub>(1,5,7,8)</sub> | (1,2,3,4) |
| 1251<sub>(2,4,7,8)</sub> | (1,2,3,4) |
| 1812<sub>(4,5,7,8)</sub> | (1,2,3,4) |
| 2596<sub>(1,2,4,5,7)</sub> | (1,2,3,4) |
| 2597<sub>(1,2,4,5,8)</sub> | (1,2,3,4) |
| 2616<sub>(1,2,4,7,8)</sub> | (1,2,3,4) |
| 2671<sub>(1,2,5,7,8)</sub> | (1,2,3,4) |
| 3177<sub>(1,4,5,7,8)</sub> | (1,2,3,4) |
| 4178<sub>(2,4,5,7,8)</sub> | (1,2,3,4) |
| 7181<sub>(1,2,4,5,7,8)</sub> | (1,2,3,4) |

### Group 707

**Representative** 711<sub>(1,2,4,6)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 708

**Representative** 712<sub>(1,2,4,7)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 709

**Representative** 714<sub>(1,2,4,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 717<sub>(1,2,4,12)</sub> | (1,2,3,4) |
| 761<sub>(1,2,9,11)</sub> | (1,2,3,4) |
| 1102<sub>(1,9,11,12)</sub> | (1,2,3,4) |
| 1281<sub>(2,4,11,12)</sub> | (1,2,3,4) |
| 1972<sub>(4,9,11,12)</sub> | (1,2,3,4) |
| 2634<sub>(1,2,4,9,11)</sub> | (1,2,3,4) |
| 2635<sub>(1,2,4,9,12)</sub> | (1,2,3,4) |
| 2646<sub>(1,2,4,11,12)</sub> | (1,2,3,4) |
| 2831<sub>(1,2,9,11,12)</sub> | (1,2,3,4) |
| 3337<sub>(1,4,9,11,12)</sub> | (1,2,3,4) |
| 4338<sub>(2,4,9,11,12)</sub> | (1,2,3,4) |
| 7341<sub>(1,2,4,9,11,12)</sub> | (1,2,3,4) |

### Group 710

**Representative** 715<sub>(1,2,4,10)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 711

**Representative** 716<sub>(1,2,4,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 712

**Representative** 718<sub>(1,2,4,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 721<sub>(1,2,4,16)</sub> | (1,2,3,4) |
| 2657<sub>(1,2,4,13,16)</sub> | (1,2,3,4) |

### Group 713

**Representative** 719<sub>(1,2,4,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 714

**Representative** 720<sub>(1,2,4,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 715

**Representative** 724<sub>(1,2,5,8)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 716

**Representative** 725<sub>(1,2,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 717

**Representative** 726<sub>(1,2,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 729<sub>(1,2,5,13)</sub> | (1,2,3,4) |
| 770<sub>(1,2,10,14)</sub> | (1,2,3,4) |
| 981<sub>(1,5,13,14)</sub> | (1,2,3,4) |
| 1490<sub>(2,10,13,14)</sub> | (1,2,3,4) |
| 2161<sub>(5,10,13,14)</sub> | (1,2,3,4) |
| 2697<sub>(1,2,5,10,13)</sub> | (1,2,3,4) |
| 2698<sub>(1,2,5,10,14)</sub> | (1,2,3,4) |
| 2710<sub>(1,2,5,13,14)</sub> | (1,2,3,4) |
| 2855<sub>(1,2,10,13,14)</sub> | (1,2,3,4) |
| 3526<sub>(1,5,10,13,14)</sub> | (1,2,3,4) |
| 4527<sub>(2,5,10,13,14)</sub> | (1,2,3,4) |
| 7530<sub>(1,2,5,10,13,14)</sub> | (1,2,3,4) |

### Group 718

**Representative** 727<sub>(1,2,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 719

**Representative** 728<sub>(1,2,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 731<sub>(1,2,5,15)</sub> | (1,2,3,4) |
| 2708<sub>(1,2,5,12,15)</sub> | (1,2,3,4) |

### Group 720

**Representative** 730<sub>(1,2,5,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 721

**Representative** 732<sub>(1,2,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 722

**Representative** 733<sub>(1,2,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 723

**Representative** 735<sub>(1,2,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 740<sub>(1,2,6,14)</sub> | (1,2,3,4) |
| 763<sub>(1,2,9,13)</sub> | (1,2,3,4) |
| 1111<sub>(1,9,13,14)</sub> | (1,2,3,4) |
| 1390<sub>(2,6,13,14)</sub> | (1,2,3,4) |
| 2266<sub>(6,9,13,14)</sub> | (1,2,3,4) |
| 2736<sub>(1,2,6,9,13)</sub> | (1,2,3,4) |
| 2737<sub>(1,2,6,9,14)</sub> | (1,2,3,4) |
| 2755<sub>(1,2,6,13,14)</sub> | (1,2,3,4) |
| 2840<sub>(1,2,9,13,14)</sub> | (1,2,3,4) |
| 3631<sub>(1,6,9,13,14)</sub> | (1,2,3,4) |
| 4632<sub>(2,6,9,13,14)</sub> | (1,2,3,4) |
| 7635<sub>(1,2,6,9,13,14)</sub> | (1,2,3,4) |

### Group 724

**Representative** 736<sub>(1,2,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 725

**Representative** 737<sub>(1,2,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 742<sub>(1,2,6,16)</sub> | (1,2,3,4) |
| 2750<sub>(1,2,6,11,16)</sub> | (1,2,3,4) |

### Group 726

**Representative** 738<sub>(1,2,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 727

**Representative** 739<sub>(1,2,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 728

**Representative** 741<sub>(1,2,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 729

**Representative** 743<sub>(1,2,7,8)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 730

**Representative** 744<sub>(1,2,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 731

**Representative** 745<sub>(1,2,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

| Member | $\tau$ |
|:---|:---:|
| 772<sub>(1,2,10,16)</sub> | (1,2,3,4) |
| 2781<sub>(1,2,7,10,16)</sub> | (1,2,3,4) |

### Group 732

**Representative** 746<sub>(1,2,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 733

**Representative** 747<sub>(1,2,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 734

**Representative** 748<sub>(1,2,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 735

**Representative** 749<sub>(1,2,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 736

**Representative** 750<sub>(1,2,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 737

**Representative** 751<sub>(1,2,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 738

**Representative** 752<sub>(1,2,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 765<sub>(1,2,9,15)</sub> | (1,2,3,4) |
| 2802<sub>(1,2,8,9,15)</sub> | (1,2,3,4) |

### Group 739

**Representative** 753<sub>(1,2,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 740

**Representative** 754<sub>(1,2,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 741

**Representative** 755<sub>(1,2,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 742

**Representative** 756<sub>(1,2,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 743

**Representative** 757<sub>(1,2,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 744

**Representative** 758<sub>(1,2,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 745

**Representative** 759<sub>(1,2,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 746

**Representative** 762<sub>(1,2,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 747

**Representative** 764<sub>(1,2,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 748

**Representative** 766<sub>(1,2,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 749

**Representative** 767<sub>(1,2,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 750

**Representative** 769<sub>(1,2,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 751

**Representative** 771<sub>(1,2,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 752

**Representative** 773<sub>(1,2,11,12)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 753

**Representative** 774<sub>(1,2,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 754

**Representative** 775<sub>(1,2,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 755

**Representative** 776<sub>(1,2,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 756

**Representative** 777<sub>(1,2,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 757

**Representative** 778<sub>(1,2,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 758

**Representative** 779<sub>(1,2,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 759

**Representative** 780<sub>(1,2,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 760

**Representative** 781<sub>(1,2,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 761

**Representative** 782<sub>(1,2,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 762

**Representative** 783<sub>(1,2,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 763

**Representative** 784<sub>(1,2,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 764

**Representative** 785<sub>(1,2,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 765

**Representative** 786<sub>(1,2,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 766

**Representative** 787<sub>(1,2,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 767

**Representative** 788<sub>(1,3,4,5)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 791<sub>(1,3,4,8)</sub> | (1,2,3,4) |
| 800<sub>(1,3,5,6)</sub> | (1,2,3,4) |
| 933<sub>(1,5,6,8)</sub> | (1,2,3,4) |
| 1528<sub>(3,4,6,8)</sub> | (1,2,3,4) |
| 1803<sub>(4,5,6,8)</sub> | (1,2,3,4) |
| 2881<sub>(1,3,4,5,6)</sub> | (1,2,3,4) |
| 2883<sub>(1,3,4,5,8)</sub> | (1,2,3,4) |
| 2893<sub>(1,3,4,6,8)</sub> | (1,2,3,4) |
| 2948<sub>(1,3,5,6,8)</sub> | (1,2,3,4) |
| 3168<sub>(1,4,5,6,8)</sub> | (1,2,3,4) |
| 4884<sub>(3,4,5,6,8)</sub> | (1,2,3,4) |
| 7887<sub>(1,3,4,5,6,8)</sub> | (1,2,3,4) |

### Group 768

**Representative** 789<sub>(1,3,4,6)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 769

**Representative** 790<sub>(1,3,4,7)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 770

**Representative** 792<sub>(1,3,4,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 795<sub>(1,3,4,12)</sub> | (1,2,3,4) |
| 838<sub>(1,3,9,10)</sub> | (1,2,3,4) |
| 1097<sub>(1,9,10,12)</sub> | (1,2,3,4) |
| 1562<sub>(3,4,10,12)</sub> | (1,2,3,4) |
| 1967<sub>(4,9,10,12)</sub> | (1,2,3,4) |
| 2919<sub>(1,3,4,9,10)</sub> | (1,2,3,4) |
| 2921<sub>(1,3,4,9,12)</sub> | (1,2,3,4) |
| 2927<sub>(1,3,4,10,12)</sub> | (1,2,3,4) |
| 3112<sub>(1,3,9,10,12)</sub> | (1,2,3,4) |
| 3332<sub>(1,4,9,10,12)</sub> | (1,2,3,4) |
| 5048<sub>(3,4,9,10,12)</sub> | (1,2,3,4) |
| 8051<sub>(1,3,4,9,10,12)</sub> | (1,2,3,4) |

### Group 771

**Representative** 793<sub>(1,3,4,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 772

**Representative** 794<sub>(1,3,4,11)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 773

**Representative** 796<sub>(1,3,4,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 799<sub>(1,3,4,16)</sub> | (1,2,3,4) |
| 2943<sub>(1,3,4,13,16)</sub> | (1,2,3,4) |

### Group 774

**Representative** 797<sub>(1,3,4,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 775

**Representative** 798<sub>(1,3,4,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 776

**Representative** 802<sub>(1,3,5,8)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 777

**Representative** 803<sub>(1,3,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 778

**Representative** 804<sub>(1,3,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 779

**Representative** 805<sub>(1,3,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 807<sub>(1,3,5,13)</sub> | (1,2,3,4) |
| 854<sub>(1,3,11,15)</sub> | (1,2,3,4) |
| 982<sub>(1,5,13,15)</sub> | (1,2,3,4) |
| 1787<sub>(3,11,13,15)</sub> | (1,2,3,4) |
| 2172<sub>(5,11,13,15)</sub> | (1,2,3,4) |
| 2988<sub>(1,3,5,11,13)</sub> | (1,2,3,4) |
| 2990<sub>(1,3,5,11,15)</sub> | (1,2,3,4) |
| 2997<sub>(1,3,5,13,15)</sub> | (1,2,3,4) |
| 3152<sub>(1,3,11,13,15)</sub> | (1,2,3,4) |
| 3537<sub>(1,5,11,13,15)</sub> | (1,2,3,4) |
| 5253<sub>(3,5,11,13,15)</sub> | (1,2,3,4) |
| 8256<sub>(1,3,5,11,13,15)</sub> | (1,2,3,4) |

### Group 780

**Representative** 806<sub>(1,3,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 808<sub>(1,3,5,14)</sub> | (1,2,3,4) |
| 2993<sub>(1,3,5,12,14)</sub> | (1,2,3,4) |

### Group 781

**Representative** 809<sub>(1,3,5,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 782

**Representative** 810<sub>(1,3,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 783

**Representative** 811<sub>(1,3,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 784

**Representative** 812<sub>(1,3,6,8)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 785

**Representative** 813<sub>(1,3,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 786

**Representative** 814<sub>(1,3,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 787

**Representative** 815<sub>(1,3,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

| Member | $\tau$ |
|:---|:---:|
| 855<sub>(1,3,11,16)</sub> | (1,2,3,4) |
| 3036<sub>(1,3,6,11,16)</sub> | (1,2,3,4) |

### Group 788

**Representative** 816<sub>(1,3,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 789

**Representative** 817<sub>(1,3,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 790

**Representative** 818<sub>(1,3,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 791

**Representative** 819<sub>(1,3,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 792

**Representative** 820<sub>(1,3,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 793

**Representative** 822<sub>(1,3,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 828<sub>(1,3,7,15)</sub> | (1,2,3,4) |
| 841<sub>(1,3,9,13)</sub> | (1,2,3,4) |
| 1112<sub>(1,9,13,15)</sub> | (1,2,3,4) |
| 1713<sub>(3,7,13,15)</sub> | (1,2,3,4) |
| 2351<sub>(7,9,13,15)</sub> | (1,2,3,4) |
| 3058<sub>(1,3,7,9,13)</sub> | (1,2,3,4) |
| 3060<sub>(1,3,7,9,15)</sub> | (1,2,3,4) |
| 3078<sub>(1,3,7,13,15)</sub> | (1,2,3,4) |
| 3127<sub>(1,3,9,13,15)</sub> | (1,2,3,4) |
| 3716<sub>(1,7,9,13,15)</sub> | (1,2,3,4) |
| 5432<sub>(3,7,9,13,15)</sub> | (1,2,3,4) |
| 8435<sub>(1,3,7,9,13,15)</sub> | (1,2,3,4) |

### Group 794

**Representative** 823<sub>(1,3,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 829<sub>(1,3,7,16)</sub> | (1,2,3,4) |
| 3067<sub>(1,3,7,10,16)</sub> | (1,2,3,4) |

### Group 795

**Representative** 824<sub>(1,3,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 796

**Representative** 825<sub>(1,3,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 797

**Representative** 826<sub>(1,3,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 798

**Representative** 827<sub>(1,3,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 799

**Representative** 830<sub>(1,3,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 842<sub>(1,3,9,14)</sub> | (1,2,3,4) |
| 3087<sub>(1,3,8,9,14)</sub> | (1,2,3,4) |

### Group 800

**Representative** 831<sub>(1,3,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

</details>

<details>
<summary>Groups 801–900</summary>

### Group 801

**Representative** 832<sub>(1,3,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 802

**Representative** 833<sub>(1,3,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 803

**Representative** 834<sub>(1,3,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 804

**Representative** 835<sub>(1,3,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 805

**Representative** 836<sub>(1,3,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 806

**Representative** 837<sub>(1,3,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 807

**Representative** 840<sub>(1,3,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 808

**Representative** 843<sub>(1,3,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 809

**Representative** 844<sub>(1,3,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 810

**Representative** 845<sub>(1,3,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 811

**Representative** 846<sub>(1,3,10,12)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 812

**Representative** 847<sub>(1,3,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 813

**Representative** 848<sub>(1,3,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 814

**Representative** 849<sub>(1,3,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 815

**Representative** 850<sub>(1,3,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 816

**Representative** 852<sub>(1,3,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 817

**Representative** 853<sub>(1,3,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 818

**Representative** 856<sub>(1,3,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 819

**Representative** 857<sub>(1,3,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 820

**Representative** 858<sub>(1,3,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 821

**Representative** 859<sub>(1,3,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 822

**Representative** 860<sub>(1,3,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 823

**Representative** 861<sub>(1,3,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 824

**Representative** 862<sub>(1,3,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 825

**Representative** 863<sub>(1,3,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 826

**Representative** 864<sub>(1,3,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 827

**Representative** 865<sub>(1,3,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 828

**Representative** 866<sub>(1,4,5,6)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 829

**Representative** 867<sub>(1,4,5,7)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 830

**Representative** 868<sub>(1,4,5,8)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 831

**Representative** 869<sub>(1,4,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 24.

### Group 832

**Representative** 870<sub>(1,4,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 833

**Representative** 871<sub>(1,4,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 834

**Representative** 872<sub>(1,4,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 835

**Representative** 873<sub>(1,4,5,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 983<sub>(1,5,13,16)</sub> | (1,2,3,4) |
| 3218<sub>(1,4,5,13,16)</sub> | (1,2,3,4) |

### Group 836

**Representative** 874<sub>(1,4,5,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 837

**Representative** 875<sub>(1,4,5,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 838

**Representative** 876<sub>(1,4,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 839

**Representative** 877<sub>(1,4,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 840

**Representative** 878<sub>(1,4,6,8)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 841

**Representative** 879<sub>(1,4,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 842

**Representative** 880<sub>(1,4,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 843

**Representative** 881<sub>(1,4,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 844

**Representative** 882<sub>(1,4,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 845

**Representative** 883<sub>(1,4,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 846

**Representative** 884<sub>(1,4,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 847

**Representative** 885<sub>(1,4,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 848

**Representative** 886<sub>(1,4,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 849

**Representative** 887<sub>(1,4,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 850

**Representative** 888<sub>(1,4,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 851

**Representative** 889<sub>(1,4,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 852

**Representative** 890<sub>(1,4,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 853

**Representative** 891<sub>(1,4,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 854

**Representative** 892<sub>(1,4,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 855

**Representative** 893<sub>(1,4,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 856

**Representative** 894<sub>(1,4,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 857

**Representative** 895<sub>(1,4,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 858

**Representative** 896<sub>(1,4,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 859

**Representative** 897<sub>(1,4,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 860

**Representative** 898<sub>(1,4,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 861

**Representative** 899<sub>(1,4,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 862

**Representative** 900<sub>(1,4,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 863

**Representative** 901<sub>(1,4,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 864

**Representative** 902<sub>(1,4,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 865

**Representative** 903<sub>(1,4,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 1962<sub>(4,8,13,16)</sub> | (1,2,3,4) |
| 3327<sub>(1,4,8,13,16)</sub> | (1,2,3,4) |

### Group 866

**Representative** 904<sub>(1,4,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 867

**Representative** 905<sub>(1,4,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 868

**Representative** 906<sub>(1,4,9,12)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 869

**Representative** 907<sub>(1,4,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1113<sub>(1,9,13,16)</sub> | (1,2,3,4) |
| 3348<sub>(1,4,9,13,16)</sub> | (1,2,3,4) |

### Group 870

**Representative** 908<sub>(1,4,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 871

**Representative** 909<sub>(1,4,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 872

**Representative** 910<sub>(1,4,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 873

**Representative** 911<sub>(1,4,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 874

**Representative** 912<sub>(1,4,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 875

**Representative** 913<sub>(1,4,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 876

**Representative** 914<sub>(1,4,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 877

**Representative** 915<sub>(1,4,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 878

**Representative** 916<sub>(1,4,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 879

**Representative** 917<sub>(1,4,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 880

**Representative** 918<sub>(1,4,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 881

**Representative** 919<sub>(1,4,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 882

**Representative** 920<sub>(1,4,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 883

**Representative** 921<sub>(1,4,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 884

**Representative** 922<sub>(1,4,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 885

**Representative** 923<sub>(1,4,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 886

**Representative** 924<sub>(1,4,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 887

**Representative** 925<sub>(1,4,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2014<sub>(4,12,13,16)</sub> | (1,2,3,4) |
| 3379<sub>(1,4,12,13,16)</sub> | (1,2,3,4) |

### Group 888

**Representative** 926<sub>(1,4,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 889

**Representative** 927<sub>(1,4,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 890

**Representative** 928<sub>(1,4,13,16)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 891

**Representative** 929<sub>(1,4,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 892

**Representative** 930<sub>(1,4,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 893

**Representative** 931<sub>(1,4,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 894

**Representative** 932<sub>(1,5,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 895

**Representative** 934<sub>(1,5,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 939<sub>(1,5,6,14)</sub> | (1,2,3,4) |
| 959<sub>(1,5,9,10)</sub> | (1,2,3,4) |
| 1099<sub>(1,9,10,14)</sub> | (1,2,3,4) |
| 2049<sub>(5,6,10,14)</sub> | (1,2,3,4) |
| 2254<sub>(6,9,10,14)</sub> | (1,2,3,4) |
| 3404<sub>(1,5,6,9,10)</sub> | (1,2,3,4) |
| 3408<sub>(1,5,6,9,14)</sub> | (1,2,3,4) |
| 3414<sub>(1,5,6,10,14)</sub> | (1,2,3,4) |
| 3499<sub>(1,5,9,10,14)</sub> | (1,2,3,4) |
| 3619<sub>(1,6,9,10,14)</sub> | (1,2,3,4) |
| 6160<sub>(5,6,9,10,14)</sub> | (1,2,3,4) |
| 9163<sub>(1,5,6,9,10,14)</sub> | (1,2,3,4) |

### Group 896

**Representative** 935<sub>(1,5,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 897

**Representative** 936<sub>(1,5,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 941<sub>(1,5,6,16)</sub> | (1,2,3,4) |
| 3421<sub>(1,5,6,11,16)</sub> | (1,2,3,4) |

### Group 898

**Representative** 937<sub>(1,5,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 899

**Representative** 938<sub>(1,5,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 900

**Representative** 940<sub>(1,5,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

</details>

<details>
<summary>Groups 901–1,000</summary>

### Group 901

**Representative** 943<sub>(1,5,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 949<sub>(1,5,7,15)</sub> | (1,2,3,4) |
| 960<sub>(1,5,9,11)</sub> | (1,2,3,4) |
| 1105<sub>(1,9,11,15)</sub> | (1,2,3,4) |
| 2091<sub>(5,7,11,15)</sub> | (1,2,3,4) |
| 2344<sub>(7,9,11,15)</sub> | (1,2,3,4) |
| 3441<sub>(1,5,7,9,11)</sub> | (1,2,3,4) |
| 3445<sub>(1,5,7,9,15)</sub> | (1,2,3,4) |
| 3456<sub>(1,5,7,11,15)</sub> | (1,2,3,4) |
| 3505<sub>(1,5,9,11,15)</sub> | (1,2,3,4) |
| 3709<sub>(1,7,9,11,15)</sub> | (1,2,3,4) |
| 6250<sub>(5,7,9,11,15)</sub> | (1,2,3,4) |
| 9253<sub>(1,5,7,9,11,15)</sub> | (1,2,3,4) |

### Group 902

**Representative** 944<sub>(1,5,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 950<sub>(1,5,7,16)</sub> | (1,2,3,4) |
| 3452<sub>(1,5,7,10,16)</sub> | (1,2,3,4) |

### Group 903

**Representative** 945<sub>(1,5,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 904

**Representative** 946<sub>(1,5,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 905

**Representative** 947<sub>(1,5,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 906

**Representative** 948<sub>(1,5,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 907

**Representative** 951<sub>(1,5,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 961<sub>(1,5,9,12)</sub> | (1,2,3,4) |
| 3470<sub>(1,5,8,9,12)</sub> | (1,2,3,4) |

### Group 908

**Representative** 952<sub>(1,5,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 909

**Representative** 953<sub>(1,5,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 910

**Representative** 954<sub>(1,5,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 911

**Representative** 955<sub>(1,5,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 912

**Representative** 956<sub>(1,5,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 913

**Representative** 957<sub>(1,5,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 914

**Representative** 958<sub>(1,5,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 915

**Representative** 963<sub>(1,5,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 916

**Representative** 964<sub>(1,5,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 917

**Representative** 965<sub>(1,5,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 918

**Representative** 966<sub>(1,5,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 919

**Representative** 967<sub>(1,5,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 920

**Representative** 968<sub>(1,5,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 921

**Representative** 969<sub>(1,5,10,14)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 922

**Representative** 970<sub>(1,5,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 923

**Representative** 971<sub>(1,5,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 924

**Representative** 972<sub>(1,5,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 925

**Representative** 973<sub>(1,5,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 926

**Representative** 974<sub>(1,5,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 927

**Representative** 975<sub>(1,5,11,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 928

**Representative** 976<sub>(1,5,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 929

**Representative** 977<sub>(1,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 930

**Representative** 978<sub>(1,5,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 931

**Representative** 979<sub>(1,5,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 932

**Representative** 980<sub>(1,5,12,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 933

**Representative** 984<sub>(1,5,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 934

**Representative** 985<sub>(1,5,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 935

**Representative** 986<sub>(1,5,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 936

**Representative** 987<sub>(1,6,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 937

**Representative** 988<sub>(1,6,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 938

**Representative** 989<sub>(1,6,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 939

**Representative** 990<sub>(1,6,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 940

**Representative** 991<sub>(1,6,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 941

**Representative** 992<sub>(1,6,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 942

**Representative** 993<sub>(1,6,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 943

**Representative** 994<sub>(1,6,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 944

**Representative** 995<sub>(1,6,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 945

**Representative** 996<sub>(1,6,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 946

**Representative** 997<sub>(1,6,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 947

**Representative** 998<sub>(1,6,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 948

**Representative** 999<sub>(1,6,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 949

**Representative** 1000<sub>(1,6,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 950

**Representative** 1001<sub>(1,6,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 951

**Representative** 1002<sub>(1,6,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 952

**Representative** 1003<sub>(1,6,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2240<sub>(6,8,11,16)</sub> | (1,2,3,4) |
| 3605<sub>(1,6,8,11,16)</sub> | (1,2,3,4) |

### Group 953

**Representative** 1004<sub>(1,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 954

**Representative** 1005<sub>(1,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1106<sub>(1,9,11,16)</sub> | (1,2,3,4) |
| 3626<sub>(1,6,9,11,16)</sub> | (1,2,3,4) |

### Group 955

**Representative** 1006<sub>(1,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 956

**Representative** 1007<sub>(1,6,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 957

**Representative** 1008<sub>(1,6,9,14)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 958

**Representative** 1009<sub>(1,6,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 959

**Representative** 1010<sub>(1,6,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 960

**Representative** 1011<sub>(1,6,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 961

**Representative** 1012<sub>(1,6,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 962

**Representative** 1013<sub>(1,6,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 963

**Representative** 1014<sub>(1,6,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 964

**Representative** 1015<sub>(1,6,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 965

**Representative** 1016<sub>(1,6,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 966

**Representative** 1017<sub>(1,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 967

**Representative** 1018<sub>(1,6,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 968

**Representative** 1019<sub>(1,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 969

**Representative** 1020<sub>(1,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 970

**Representative** 1021<sub>(1,6,11,16)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 971

**Representative** 1022<sub>(1,6,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 972

**Representative** 1023<sub>(1,6,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 973

**Representative** 1024<sub>(1,6,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 974

**Representative** 1025<sub>(1,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 975

**Representative** 1026<sub>(1,6,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 976

**Representative** 1027<sub>(1,6,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 977

**Representative** 1028<sub>(1,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 978

**Representative** 1029<sub>(1,6,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 979

**Representative** 1030<sub>(1,6,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2295<sub>(6,11,14,16)</sub> | (1,2,3,4) |
| 3660<sub>(1,6,11,14,16)</sub> | (1,2,3,4) |

### Group 980

**Representative** 1031<sub>(1,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 981

**Representative** 1032<sub>(1,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 982

**Representative** 1033<sub>(1,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 983

**Representative** 1034<sub>(1,7,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 984

**Representative** 1035<sub>(1,7,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 985

**Representative** 1036<sub>(1,7,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 986

**Representative** 1037<sub>(1,7,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 987

**Representative** 1038<sub>(1,7,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 988

**Representative** 1039<sub>(1,7,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2319<sub>(7,8,10,16)</sub> | (1,2,3,4) |
| 3684<sub>(1,7,8,10,16)</sub> | (1,2,3,4) |

### Group 989

**Representative** 1040<sub>(1,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1101<sub>(1,9,10,16)</sub> | (1,2,3,4) |
| 3705<sub>(1,7,9,10,16)</sub> | (1,2,3,4) |

### Group 990

**Representative** 1041<sub>(1,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 991

**Representative** 1042<sub>(1,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 992

**Representative** 1043<sub>(1,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 993

**Representative** 1044<sub>(1,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 994

**Representative** 1045<sub>(1,7,9,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 995

**Representative** 1046<sub>(1,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 996

**Representative** 1047<sub>(1,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 997

**Representative** 1048<sub>(1,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 998

**Representative** 1049<sub>(1,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 999

**Representative** 1050<sub>(1,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1000

**Representative** 1051<sub>(1,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

</details>

<details>
<summary>Groups 1,001–1,100</summary>

### Group 1001

**Representative** 1052<sub>(1,7,10,16)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1002

**Representative** 1053<sub>(1,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1003

**Representative** 1054<sub>(1,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1004

**Representative** 1055<sub>(1,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1005

**Representative** 1056<sub>(1,7,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1006

**Representative** 1057<sub>(1,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1007

**Representative** 1058<sub>(1,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1008

**Representative** 1059<sub>(1,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1009

**Representative** 1060<sub>(1,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1010

**Representative** 1061<sub>(1,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1011

**Representative** 1062<sub>(1,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1012

**Representative** 1063<sub>(1,7,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1013

**Representative** 1064<sub>(1,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1014

**Representative** 1065<sub>(1,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1015

**Representative** 1066<sub>(1,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1016

**Representative** 1067<sub>(1,7,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2370<sub>(7,10,15,16)</sub> | (1,2,3,4) |
| 3735<sub>(1,7,10,15,16)</sub> | (1,2,3,4) |

### Group 1017

**Representative** 1068<sub>(1,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1018

**Representative** 1069<sub>(1,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1019

**Representative** 1070<sub>(1,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1020

**Representative** 1071<sub>(1,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1021

**Representative** 1072<sub>(1,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1022

**Representative** 1073<sub>(1,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1023

**Representative** 1074<sub>(1,8,9,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1024

**Representative** 1075<sub>(1,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1025

**Representative** 1076<sub>(1,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1026

**Representative** 1077<sub>(1,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1027

**Representative** 1078<sub>(1,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1028

**Representative** 1079<sub>(1,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1029

**Representative** 1080<sub>(1,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1030

**Representative** 1081<sub>(1,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1031

**Representative** 1082<sub>(1,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1032

**Representative** 1083<sub>(1,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1033

**Representative** 1084<sub>(1,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1034

**Representative** 1085<sub>(1,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1035

**Representative** 1086<sub>(1,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1036

**Representative** 1087<sub>(1,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1037

**Representative** 1088<sub>(1,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1038

**Representative** 1089<sub>(1,8,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1039

**Representative** 1090<sub>(1,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1040

**Representative** 1091<sub>(1,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1041

**Representative** 1092<sub>(1,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1042

**Representative** 1093<sub>(1,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1043

**Representative** 1094<sub>(1,8,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1044

**Representative** 1095<sub>(1,8,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1045

**Representative** 1096<sub>(1,9,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1046

**Representative** 1098<sub>(1,9,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1047

**Representative** 1100<sub>(1,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1048

**Representative** 1103<sub>(1,9,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1049

**Representative** 1104<sub>(1,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1050

**Representative** 1107<sub>(1,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1051

**Representative** 1108<sub>(1,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1052

**Representative** 1109<sub>(1,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1053

**Representative** 1110<sub>(1,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1054

**Representative** 1114<sub>(1,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1055

**Representative** 1115<sub>(1,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1056

**Representative** 1116<sub>(1,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1057

**Representative** 1117<sub>(1,10,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1058

**Representative** 1118<sub>(1,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1059

**Representative** 1119<sub>(1,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1060

**Representative** 1120<sub>(1,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1061

**Representative** 1121<sub>(1,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1062

**Representative** 1122<sub>(1,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1063

**Representative** 1123<sub>(1,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1064

**Representative** 1124<sub>(1,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1065

**Representative** 1125<sub>(1,10,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2364<sub>(7,10,12,16)</sub> | (1,2,3,4) |
| 3729<sub>(1,7,10,12,16)</sub> | (1,2,3,4) |

### Group 1066

**Representative** 1126<sub>(1,10,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1067

**Representative** 1127<sub>(1,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1068

**Representative** 1128<sub>(1,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1069

**Representative** 1129<sub>(1,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1070

**Representative** 1130<sub>(1,10,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2369<sub>(7,10,14,16)</sub> | (1,2,3,4) |
| 3734<sub>(1,7,10,14,16)</sub> | (1,2,3,4) |

### Group 1071

**Representative** 1131<sub>(1,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1072

**Representative** 1132<sub>(1,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1073

**Representative** 1133<sub>(1,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1074

**Representative** 1134<sub>(1,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1075

**Representative** 1135<sub>(1,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2290<sub>(6,11,12,16)</sub> | (1,2,3,4) |
| 3655<sub>(1,6,11,12,16)</sub> | (1,2,3,4) |

### Group 1076

**Representative** 1136<sub>(1,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1077

**Representative** 1137<sub>(1,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1078

**Representative** 1138<sub>(1,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1079

**Representative** 1139<sub>(1,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1080

**Representative** 1140<sub>(1,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1081

**Representative** 1141<sub>(1,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2296<sub>(6,11,15,16)</sub> | (1,2,3,4) |
| 3661<sub>(1,6,11,15,16)</sub> | (1,2,3,4) |

### Group 1082

**Representative** 1142<sub>(1,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1083

**Representative** 1143<sub>(1,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1084

**Representative** 1144<sub>(1,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1085

**Representative** 1145<sub>(1,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1086

**Representative** 1146<sub>(1,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1087

**Representative** 1147<sub>(1,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1088

**Representative** 1148<sub>(1,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1089

**Representative** 1149<sub>(1,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2019<sub>(4,13,14,16)</sub> | (1,2,3,4) |
| 3384<sub>(1,4,13,14,16)</sub> | (1,2,3,4) |

### Group 1090

**Representative** 1150<sub>(1,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2020<sub>(4,13,15,16)</sub> | (1,2,3,4) |
| 3385<sub>(1,4,13,15,16)</sub> | (1,2,3,4) |

### Group 1091

**Representative** 1151<sub>(1,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1092

**Representative** 1152<sub>(2,3,4,5)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1093

**Representative** 1153<sub>(2,3,4,6)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1154<sub>(2,3,4,7)</sub> | (1,2,3,4) |
| 1230<sub>(2,4,5,6)</sub> | (1,2,3,4) |
| 1296<sub>(2,5,6,7)</sub> | (1,2,3,4) |
| 1517<sub>(3,4,5,7)</sub> | (1,2,3,4) |
| 1582<sub>(3,5,6,7)</sub> | (1,2,3,4) |
| 3882<sub>(2,3,4,5,6)</sub> | (1,2,3,4) |
| 3883<sub>(2,3,4,5,7)</sub> | (1,2,3,4) |
| 3893<sub>(2,3,4,6,7)</sub> | (1,2,3,4) |
| 3948<sub>(2,3,5,6,7)</sub> | (1,2,3,4) |
| 4168<sub>(2,4,5,6,7)</sub> | (1,2,3,4) |
| 4883<sub>(3,4,5,6,7)</sub> | (1,2,3,4) |
| 9888<sub>(2,3,4,5,6,7)</sub> | (1,2,3,4) |

### Group 1094

**Representative** 1155<sub>(2,3,4,8)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1095

**Representative** 1156<sub>(2,3,4,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1096

**Representative** 1157<sub>(2,3,4,10)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1158<sub>(2,3,4,11)</sub> | (1,2,3,4) |
| 1268<sub>(2,4,9,10)</sub> | (1,2,3,4) |
| 1460<sub>(2,9,10,11)</sub> | (1,2,3,4) |
| 1555<sub>(3,4,9,11)</sub> | (1,2,3,4) |
| 1746<sub>(3,9,10,11)</sub> | (1,2,3,4) |
| 3920<sub>(2,3,4,9,10)</sub> | (1,2,3,4) |
| 3921<sub>(2,3,4,9,11)</sub> | (1,2,3,4) |
| 3927<sub>(2,3,4,10,11)</sub> | (1,2,3,4) |
| 4112<sub>(2,3,9,10,11)</sub> | (1,2,3,4) |
| 4332<sub>(2,4,9,10,11)</sub> | (1,2,3,4) |
| 5047<sub>(3,4,9,10,11)</sub> | (1,2,3,4) |
| 10052<sub>(2,3,4,9,10,11)</sub> | (1,2,3,4) |

### Group 1097

**Representative** 1159<sub>(2,3,4,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1098

**Representative** 1160<sub>(2,3,4,13)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1099

**Representative** 1161<sub>(2,3,4,14)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 1162<sub>(2,3,4,15)</sub> | (1,2,3,4) |
| 3945<sub>(2,3,4,14,15)</sub> | (1,2,3,4) |

### Group 1100

**Representative** 1163<sub>(2,3,4,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

</details>

<details>
<summary>Groups 1,101–1,200</summary>

### Group 1101

**Representative** 1164<sub>(2,3,5,6)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1102

**Representative** 1165<sub>(2,3,5,7)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1103

**Representative** 1166<sub>(2,3,5,8)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1104

**Representative** 1167<sub>(2,3,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1105

**Representative** 1168<sub>(2,3,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1106

**Representative** 1169<sub>(2,3,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1107

**Representative** 1170<sub>(2,3,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1108

**Representative** 1171<sub>(2,3,5,13)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1109

**Representative** 1172<sub>(2,3,5,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1110

**Representative** 1173<sub>(2,3,5,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1111

**Representative** 1174<sub>(2,3,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1112

**Representative** 1175<sub>(2,3,6,7)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1113

**Representative** 1176<sub>(2,3,6,8)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1114

**Representative** 1177<sub>(2,3,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1115

**Representative** 1178<sub>(2,3,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 24.

### Group 1116

**Representative** 1179<sub>(2,3,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1117

**Representative** 1180<sub>(2,3,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1118

**Representative** 1181<sub>(2,3,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1119

**Representative** 1182<sub>(2,3,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1393<sub>(2,6,14,15)</sub> | (1,2,3,4) |
| 4045<sub>(2,3,6,14,15)</sub> | (1,2,3,4) |

### Group 1120

**Representative** 1183<sub>(2,3,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1121

**Representative** 1184<sub>(2,3,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1122

**Representative** 1185<sub>(2,3,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1123

**Representative** 1186<sub>(2,3,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1124

**Representative** 1187<sub>(2,3,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1125

**Representative** 1188<sub>(2,3,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1126

**Representative** 1189<sub>(2,3,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1127

**Representative** 1190<sub>(2,3,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1128

**Representative** 1191<sub>(2,3,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1129

**Representative** 1192<sub>(2,3,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 1715<sub>(3,7,14,15)</sub> | (1,2,3,4) |
| 4081<sub>(2,3,7,14,15)</sub> | (1,2,3,4) |

### Group 1130

**Representative** 1193<sub>(2,3,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1131

**Representative** 1194<sub>(2,3,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1132

**Representative** 1195<sub>(2,3,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1133

**Representative** 1196<sub>(2,3,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1134

**Representative** 1197<sub>(2,3,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1135

**Representative** 1198<sub>(2,3,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1136

**Representative** 1199<sub>(2,3,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1137

**Representative** 1200<sub>(2,3,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1138

**Representative** 1201<sub>(2,3,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1139

**Representative** 1202<sub>(2,3,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1140

**Representative** 1203<sub>(2,3,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1141

**Representative** 1204<sub>(2,3,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1142

**Representative** 1205<sub>(2,3,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1143

**Representative** 1206<sub>(2,3,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1144

**Representative** 1207<sub>(2,3,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1145

**Representative** 1208<sub>(2,3,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1146

**Representative** 1209<sub>(2,3,10,11)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1147

**Representative** 1210<sub>(2,3,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1148

**Representative** 1211<sub>(2,3,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1149

**Representative** 1212<sub>(2,3,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1493<sub>(2,10,14,15)</sub> | (1,2,3,4) |
| 4145<sub>(2,3,10,14,15)</sub> | (1,2,3,4) |

### Group 1150

**Representative** 1213<sub>(2,3,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1151

**Representative** 1214<sub>(2,3,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1152

**Representative** 1215<sub>(2,3,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1153

**Representative** 1216<sub>(2,3,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1154

**Representative** 1217<sub>(2,3,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1155

**Representative** 1218<sub>(2,3,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 1789<sub>(3,11,14,15)</sub> | (1,2,3,4) |
| 4155<sub>(2,3,11,14,15)</sub> | (1,2,3,4) |

### Group 1156

**Representative** 1219<sub>(2,3,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1157

**Representative** 1220<sub>(2,3,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1158

**Representative** 1221<sub>(2,3,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1159

**Representative** 1222<sub>(2,3,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1160

**Representative** 1223<sub>(2,3,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1161

**Representative** 1224<sub>(2,3,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1162

**Representative** 1225<sub>(2,3,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1163

**Representative** 1226<sub>(2,3,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1164

**Representative** 1227<sub>(2,3,14,15)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1165

**Representative** 1228<sub>(2,3,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1166

**Representative** 1229<sub>(2,3,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1167

**Representative** 1231<sub>(2,4,5,7)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1168

**Representative** 1232<sub>(2,4,5,8)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1169

**Representative** 1233<sub>(2,4,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1170

**Representative** 1234<sub>(2,4,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1171

**Representative** 1235<sub>(2,4,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1172

**Representative** 1236<sub>(2,4,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

| Member | $\tau$ |
|:---|:---:|
| 1288<sub>(2,4,12,15)</sub> | (1,2,3,4) |
| 4215<sub>(2,4,5,12,15)</sub> | (1,2,3,4) |

### Group 1173

**Representative** 1237<sub>(2,4,5,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1174

**Representative** 1238<sub>(2,4,5,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1175

**Representative** 1239<sub>(2,4,5,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1176

**Representative** 1240<sub>(2,4,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1177

**Representative** 1241<sub>(2,4,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1178

**Representative** 1243<sub>(2,4,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1179

**Representative** 1244<sub>(2,4,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 1180

**Representative** 1245<sub>(2,4,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 1247<sub>(2,4,6,13)</sub> | (1,2,3,4) |
| 4254<sub>(2,4,6,11,13)</sub> | (1,2,3,4) |

### Group 1181

**Representative** 1246<sub>(2,4,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 1248<sub>(2,4,6,14)</sub> | (1,2,3,4) |
| 1289<sub>(2,4,12,16)</sub> | (1,2,3,4) |
| 1394<sub>(2,6,14,16)</sub> | (1,2,3,4) |
| 2016<sub>(4,12,14,16)</sub> | (1,2,3,4) |
| 2301<sub>(6,12,14,16)</sub> | (1,2,3,4) |
| 4259<sub>(2,4,6,12,14)</sub> | (1,2,3,4) |
| 4261<sub>(2,4,6,12,16)</sub> | (1,2,3,4) |
| 4266<sub>(2,4,6,14,16)</sub> | (1,2,3,4) |
| 4382<sub>(2,4,12,14,16)</sub> | (1,2,3,4) |
| 4667<sub>(2,6,12,14,16)</sub> | (1,2,3,4) |
| 5877<sub>(4,6,12,14,16)</sub> | (1,2,3,4) |
| 10882<sub>(2,4,6,12,14,16)</sub> | (1,2,3,4) |

### Group 1182

**Representative** 1249<sub>(2,4,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1183

**Representative** 1250<sub>(2,4,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1184

**Representative** 1252<sub>(2,4,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1185

**Representative** 1253<sub>(2,4,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 1277<sub>(2,4,10,13)</sub> | (1,2,3,4) |
| 4285<sub>(2,4,7,10,13)</sub> | (1,2,3,4) |

### Group 1186

**Representative** 1254<sub>(2,4,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1187

**Representative** 1255<sub>(2,4,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1188

**Representative** 1256<sub>(2,4,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1189

**Representative** 1257<sub>(2,4,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1190

**Representative** 1258<sub>(2,4,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1191

**Representative** 1259<sub>(2,4,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1192

**Representative** 1260<sub>(2,4,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 1266<sub>(2,4,8,15)</sub> | (1,2,3,4) |
| 4309<sub>(2,4,8,9,15)</sub> | (1,2,3,4) |

### Group 1193

**Representative** 1261<sub>(2,4,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 1267<sub>(2,4,8,16)</sub> | (1,2,3,4) |
| 1278<sub>(2,4,10,14)</sub> | (1,2,3,4) |
| 1494<sub>(2,10,14,16)</sub> | (1,2,3,4) |
| 1964<sub>(4,8,14,16)</sub> | (1,2,3,4) |
| 2425<sub>(8,10,14,16)</sub> | (1,2,3,4) |
| 4314<sub>(2,4,8,10,14)</sub> | (1,2,3,4) |
| 4316<sub>(2,4,8,10,16)</sub> | (1,2,3,4) |
| 4330<sub>(2,4,8,14,16)</sub> | (1,2,3,4) |
| 4366<sub>(2,4,10,14,16)</sub> | (1,2,3,4) |
| 4791<sub>(2,8,10,14,16)</sub> | (1,2,3,4) |
| 6001<sub>(4,8,10,14,16)</sub> | (1,2,3,4) |
| 11006<sub>(2,4,8,10,14,16)</sub> | (1,2,3,4) |

### Group 1194

**Representative** 1262<sub>(2,4,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1195

**Representative** 1263<sub>(2,4,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1196

**Representative** 1264<sub>(2,4,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1197

**Representative** 1265<sub>(2,4,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1198

**Representative** 1269<sub>(2,4,9,11)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1199

**Representative** 1270<sub>(2,4,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1200

**Representative** 1271<sub>(2,4,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

</details>

<details>
<summary>Groups 1,201–1,300</summary>

### Group 1201

**Representative** 1272<sub>(2,4,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1202

**Representative** 1273<sub>(2,4,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1203

**Representative** 1274<sub>(2,4,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1204

**Representative** 1275<sub>(2,4,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1205

**Representative** 1279<sub>(2,4,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1206

**Representative** 1280<sub>(2,4,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1207

**Representative** 1282<sub>(2,4,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1208

**Representative** 1283<sub>(2,4,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1209

**Representative** 1284<sub>(2,4,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1210

**Representative** 1285<sub>(2,4,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1211

**Representative** 1286<sub>(2,4,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1212

**Representative** 1287<sub>(2,4,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1213

**Representative** 1290<sub>(2,4,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1214

**Representative** 1291<sub>(2,4,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1215

**Representative** 1292<sub>(2,4,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1216

**Representative** 1293<sub>(2,4,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1217

**Representative** 1294<sub>(2,4,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1218

**Representative** 1295<sub>(2,4,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1219

**Representative** 1297<sub>(2,5,6,8)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1220

**Representative** 1298<sub>(2,5,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1221

**Representative** 1299<sub>(2,5,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1302<sub>(2,5,6,13)</sub> | (1,2,3,4) |
| 1368<sub>(2,6,9,10)</sub> | (1,2,3,4) |
| 1462<sub>(2,9,10,13)</sub> | (1,2,3,4) |
| 2042<sub>(5,6,9,13)</sub> | (1,2,3,4) |
| 2133<sub>(5,9,10,13)</sub> | (1,2,3,4) |
| 4405<sub>(2,5,6,9,10)</sub> | (1,2,3,4) |
| 4408<sub>(2,5,6,9,13)</sub> | (1,2,3,4) |
| 4414<sub>(2,5,6,10,13)</sub> | (1,2,3,4) |
| 4499<sub>(2,5,9,10,13)</sub> | (1,2,3,4) |
| 4619<sub>(2,6,9,10,13)</sub> | (1,2,3,4) |
| 6159<sub>(5,6,9,10,13)</sub> | (1,2,3,4) |
| 11164<sub>(2,5,6,9,10,13)</sub> | (1,2,3,4) |

### Group 1222

**Representative** 1300<sub>(2,5,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1223

**Representative** 1301<sub>(2,5,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 1304<sub>(2,5,6,15)</sub> | (1,2,3,4) |
| 4425<sub>(2,5,6,12,15)</sub> | (1,2,3,4) |

### Group 1224

**Representative** 1303<sub>(2,5,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1225

**Representative** 1305<sub>(2,5,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1226

**Representative** 1306<sub>(2,5,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1227

**Representative** 1307<sub>(2,5,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1228

**Representative** 1308<sub>(2,5,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1229

**Representative** 1309<sub>(2,5,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1230

**Representative** 1310<sub>(2,5,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1231

**Representative** 1311<sub>(2,5,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1232

**Representative** 1312<sub>(2,5,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1233

**Representative** 1313<sub>(2,5,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2095<sub>(5,7,12,15)</sub> | (1,2,3,4) |
| 4461<sub>(2,5,7,12,15)</sub> | (1,2,3,4) |

### Group 1234

**Representative** 1314<sub>(2,5,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1235

**Representative** 1315<sub>(2,5,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1236

**Representative** 1316<sub>(2,5,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1237

**Representative** 1317<sub>(2,5,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1238

**Representative** 1318<sub>(2,5,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1239

**Representative** 1319<sub>(2,5,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1240

**Representative** 1320<sub>(2,5,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1241

**Representative** 1321<sub>(2,5,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1242

**Representative** 1322<sub>(2,5,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1243

**Representative** 1323<sub>(2,5,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1244

**Representative** 1324<sub>(2,5,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1245

**Representative** 1325<sub>(2,5,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1246

**Representative** 1326<sub>(2,5,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1247

**Representative** 1327<sub>(2,5,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1248

**Representative** 1328<sub>(2,5,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1249

**Representative** 1329<sub>(2,5,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1250

**Representative** 1330<sub>(2,5,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1251

**Representative** 1331<sub>(2,5,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1488<sub>(2,10,12,15)</sub> | (1,2,3,4) |
| 4525<sub>(2,5,10,12,15)</sub> | (1,2,3,4) |

### Group 1252

**Representative** 1332<sub>(2,5,10,13)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1253

**Representative** 1333<sub>(2,5,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1254

**Representative** 1334<sub>(2,5,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1255

**Representative** 1335<sub>(2,5,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1256

**Representative** 1336<sub>(2,5,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1257

**Representative** 1337<sub>(2,5,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1258

**Representative** 1338<sub>(2,5,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1259

**Representative** 1339<sub>(2,5,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1260

**Representative** 1340<sub>(2,5,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1261

**Representative** 1341<sub>(2,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1262

**Representative** 1342<sub>(2,5,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1263

**Representative** 1343<sub>(2,5,12,15)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1264

**Representative** 1344<sub>(2,5,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1265

**Representative** 1345<sub>(2,5,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1266

**Representative** 1346<sub>(2,5,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2178<sub>(5,12,13,15)</sub> | (1,2,3,4) |
| 4544<sub>(2,5,12,13,15)</sub> | (1,2,3,4) |

### Group 1267

**Representative** 1347<sub>(2,5,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1268

**Representative** 1348<sub>(2,5,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1269

**Representative** 1349<sub>(2,5,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1270

**Representative** 1350<sub>(2,5,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1271

**Representative** 1352<sub>(2,6,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1272

**Representative** 1353<sub>(2,6,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 1375<sub>(2,6,10,11)</sub> | (1,2,3,4) |
| 4568<sub>(2,6,7,10,11)</sub> | (1,2,3,4) |

### Group 1273

**Representative** 1354<sub>(2,6,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1274

**Representative** 1355<sub>(2,6,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1275

**Representative** 1356<sub>(2,6,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1276

**Representative** 1357<sub>(2,6,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1277

**Representative** 1358<sub>(2,6,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1278

**Representative** 1359<sub>(2,6,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1279

**Representative** 1360<sub>(2,6,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 1366<sub>(2,6,8,15)</sub> | (1,2,3,4) |
| 4594<sub>(2,6,8,9,15)</sub> | (1,2,3,4) |

### Group 1280

**Representative** 1361<sub>(2,6,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 1367<sub>(2,6,8,16)</sub> | (1,2,3,4) |
| 1376<sub>(2,6,10,12)</sub> | (1,2,3,4) |
| 1489<sub>(2,10,12,16)</sub> | (1,2,3,4) |
| 2244<sub>(6,8,12,16)</sub> | (1,2,3,4) |
| 2420<sub>(8,10,12,16)</sub> | (1,2,3,4) |
| 4597<sub>(2,6,8,10,12)</sub> | (1,2,3,4) |
| 4601<sub>(2,6,8,10,16)</sub> | (1,2,3,4) |
| 4610<sub>(2,6,8,12,16)</sub> | (1,2,3,4) |
| 4646<sub>(2,6,10,12,16)</sub> | (1,2,3,4) |
| 4786<sub>(2,8,10,12,16)</sub> | (1,2,3,4) |
| 6536<sub>(6,8,10,12,16)</sub> | (1,2,3,4) |
| 11541<sub>(2,6,8,10,12,16)</sub> | (1,2,3,4) |

### Group 1281

**Representative** 1362<sub>(2,6,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1282

**Representative** 1363<sub>(2,6,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1283

**Representative** 1364<sub>(2,6,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1284

**Representative** 1365<sub>(2,6,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1285

**Representative** 1369<sub>(2,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1286

**Representative** 1370<sub>(2,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1287

**Representative** 1371<sub>(2,6,9,13)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1288

**Representative** 1372<sub>(2,6,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1289

**Representative** 1373<sub>(2,6,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1290

**Representative** 1374<sub>(2,6,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1291

**Representative** 1377<sub>(2,6,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1292

**Representative** 1379<sub>(2,6,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1293

**Representative** 1380<sub>(2,6,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1294

**Representative** 1381<sub>(2,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1295

**Representative** 1382<sub>(2,6,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1296

**Representative** 1383<sub>(2,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1297

**Representative** 1384<sub>(2,6,11,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1298

**Representative** 1385<sub>(2,6,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1299

**Representative** 1386<sub>(2,6,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1300

**Representative** 1387<sub>(2,6,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

</details>

<details>
<summary>Groups 1,301–1,400</summary>

### Group 1301

**Representative** 1388<sub>(2,6,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1302

**Representative** 1389<sub>(2,6,12,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1303

**Representative** 1391<sub>(2,6,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1304

**Representative** 1392<sub>(2,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1305

**Representative** 1395<sub>(2,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1306

**Representative** 1396<sub>(2,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 1307

**Representative** 1397<sub>(2,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1308

**Representative** 1398<sub>(2,7,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1309

**Representative** 1399<sub>(2,7,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1310

**Representative** 1400<sub>(2,7,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1311

**Representative** 1401<sub>(2,7,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1312

**Representative** 1402<sub>(2,7,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2312<sub>(7,8,9,15)</sub> | (1,2,3,4) |
| 4678<sub>(2,7,8,9,15)</sub> | (1,2,3,4) |

### Group 1313

**Representative** 1403<sub>(2,7,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1314

**Representative** 1404<sub>(2,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1315

**Representative** 1405<sub>(2,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1316

**Representative** 1406<sub>(2,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1317

**Representative** 1407<sub>(2,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1318

**Representative** 1408<sub>(2,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1319

**Representative** 1409<sub>(2,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1320

**Representative** 1410<sub>(2,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1321

**Representative** 1411<sub>(2,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1322

**Representative** 1412<sub>(2,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1323

**Representative** 1413<sub>(2,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1324

**Representative** 1414<sub>(2,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1325

**Representative** 1415<sub>(2,7,10,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1326

**Representative** 1416<sub>(2,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1327

**Representative** 1417<sub>(2,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1328

**Representative** 1418<sub>(2,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1329

**Representative** 1419<sub>(2,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1330

**Representative** 1420<sub>(2,7,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1331

**Representative** 1421<sub>(2,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1332

**Representative** 1422<sub>(2,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1333

**Representative** 1423<sub>(2,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1334

**Representative** 1424<sub>(2,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1335

**Representative** 1425<sub>(2,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1336

**Representative** 1426<sub>(2,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1337

**Representative** 1427<sub>(2,7,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1338

**Representative** 1428<sub>(2,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1339

**Representative** 1429<sub>(2,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1340

**Representative** 1430<sub>(2,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1341

**Representative** 1431<sub>(2,7,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1342

**Representative** 1432<sub>(2,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 1464<sub>(2,9,10,15)</sub> | (1,2,3,4) |
| 4761<sub>(2,8,9,10,15)</sub> | (1,2,3,4) |

### Group 1343

**Representative** 1433<sub>(2,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1344

**Representative** 1434<sub>(2,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1345

**Representative** 1435<sub>(2,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1346

**Representative** 1436<sub>(2,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1347

**Representative** 1437<sub>(2,8,9,15)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1348

**Representative** 1438<sub>(2,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1349

**Representative** 1439<sub>(2,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1350

**Representative** 1440<sub>(2,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1351

**Representative** 1441<sub>(2,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1352

**Representative** 1442<sub>(2,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1353

**Representative** 1443<sub>(2,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1354

**Representative** 1444<sub>(2,8,10,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1355

**Representative** 1445<sub>(2,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1356

**Representative** 1446<sub>(2,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1357

**Representative** 1447<sub>(2,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1358

**Representative** 1448<sub>(2,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1359

**Representative** 1449<sub>(2,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1360

**Representative** 1450<sub>(2,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1361

**Representative** 1451<sub>(2,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1362

**Representative** 1452<sub>(2,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1363

**Representative** 1453<sub>(2,8,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1364

**Representative** 1454<sub>(2,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1365

**Representative** 1455<sub>(2,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1366

**Representative** 1456<sub>(2,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1367

**Representative** 1457<sub>(2,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1368

**Representative** 1458<sub>(2,8,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1369

**Representative** 1459<sub>(2,8,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2411<sub>(8,9,15,16)</sub> | (1,2,3,4) |
| 4777<sub>(2,8,9,15,16)</sub> | (1,2,3,4) |

### Group 1370

**Representative** 1461<sub>(2,9,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1371

**Representative** 1463<sub>(2,9,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1372

**Representative** 1465<sub>(2,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1373

**Representative** 1466<sub>(2,9,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1374

**Representative** 1467<sub>(2,9,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1375

**Representative** 1468<sub>(2,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1376

**Representative** 1469<sub>(2,9,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2400<sub>(8,9,11,15)</sub> | (1,2,3,4) |
| 4766<sub>(2,8,9,11,15)</sub> | (1,2,3,4) |

### Group 1377

**Representative** 1470<sub>(2,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1378

**Representative** 1471<sub>(2,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1379

**Representative** 1472<sub>(2,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1380

**Representative** 1473<sub>(2,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1381

**Representative** 1474<sub>(2,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1382

**Representative** 1475<sub>(2,9,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1383

**Representative** 1476<sub>(2,9,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2407<sub>(8,9,13,15)</sub> | (1,2,3,4) |
| 4773<sub>(2,8,9,13,15)</sub> | (1,2,3,4) |

### Group 1384

**Representative** 1477<sub>(2,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1385

**Representative** 1478<sub>(2,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1386

**Representative** 1479<sub>(2,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1387

**Representative** 1480<sub>(2,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1388

**Representative** 1482<sub>(2,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1389

**Representative** 1483<sub>(2,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1390

**Representative** 1484<sub>(2,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1391

**Representative** 1485<sub>(2,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1392

**Representative** 1486<sub>(2,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1393

**Representative** 1487<sub>(2,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1394

**Representative** 1491<sub>(2,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1395

**Representative** 1492<sub>(2,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1396

**Representative** 1495<sub>(2,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1397

**Representative** 1496<sub>(2,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1398

**Representative** 1497<sub>(2,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1399

**Representative** 1498<sub>(2,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2169<sub>(5,11,12,15)</sub> | (1,2,3,4) |
| 4535<sub>(2,5,11,12,15)</sub> | (1,2,3,4) |

### Group 1400

**Representative** 1499<sub>(2,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

</details>

<details>
<summary>Groups 1,401–1,500</summary>

### Group 1401

**Representative** 1500<sub>(2,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1402

**Representative** 1501<sub>(2,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1403

**Representative** 1502<sub>(2,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1404

**Representative** 1503<sub>(2,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1405

**Representative** 1504<sub>(2,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1406

**Representative** 1505<sub>(2,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1407

**Representative** 1506<sub>(2,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1408

**Representative** 1507<sub>(2,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1409

**Representative** 1508<sub>(2,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1410

**Representative** 1509<sub>(2,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1411

**Representative** 1510<sub>(2,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1412

**Representative** 1511<sub>(2,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2182<sub>(5,12,15,16)</sub> | (1,2,3,4) |
| 4548<sub>(2,5,12,15,16)</sub> | (1,2,3,4) |

### Group 1413

**Representative** 1512<sub>(2,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 1798<sub>(3,13,14,15)</sub> | (1,2,3,4) |
| 4164<sub>(2,3,13,14,15)</sub> | (1,2,3,4) |

### Group 1414

**Representative** 1513<sub>(2,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1415

**Representative** 1514<sub>(2,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1416

**Representative** 1515<sub>(2,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 1801<sub>(3,14,15,16)</sub> | (1,2,3,4) |
| 4167<sub>(2,3,14,15,16)</sub> | (1,2,3,4) |

### Group 1417

**Representative** 1516<sub>(3,4,5,6)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1418

**Representative** 1518<sub>(3,4,5,8)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1419

**Representative** 1519<sub>(3,4,5,9)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1420

**Representative** 1520<sub>(3,4,5,10)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1421

**Representative** 1521<sub>(3,4,5,11)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1422

**Representative** 1522<sub>(3,4,5,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

| Member | $\tau$ |
|:---|:---:|
| 1573<sub>(3,4,12,14)</sub> | (1,2,3,4) |
| 4929<sub>(3,4,5,12,14)</sub> | (1,2,3,4) |

### Group 1423

**Representative** 1523<sub>(3,4,5,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1424

**Representative** 1524<sub>(3,4,5,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1425

**Representative** 1525<sub>(3,4,5,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1426

**Representative** 1526<sub>(3,4,5,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1427

**Representative** 1527<sub>(3,4,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1428

**Representative** 1529<sub>(3,4,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1429

**Representative** 1530<sub>(3,4,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1430

**Representative** 1531<sub>(3,4,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

| Member | $\tau$ |
|:---|:---:|
| 1568<sub>(3,4,11,13)</sub> | (1,2,3,4) |
| 4969<sub>(3,4,6,11,13)</sub> | (1,2,3,4) |

### Group 1431

**Representative** 1532<sub>(3,4,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1432

**Representative** 1533<sub>(3,4,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1433

**Representative** 1534<sub>(3,4,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1434

**Representative** 1535<sub>(3,4,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1435

**Representative** 1536<sub>(3,4,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1436

**Representative** 1538<sub>(3,4,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1437

**Representative** 1539<sub>(3,4,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 1542<sub>(3,4,7,13)</sub> | (1,2,3,4) |
| 5000<sub>(3,4,7,10,13)</sub> | (1,2,3,4) |

### Group 1438

**Representative** 1540<sub>(3,4,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 1439

**Representative** 1541<sub>(3,4,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 1544<sub>(3,4,7,15)</sub> | (1,2,3,4) |
| 1575<sub>(3,4,12,16)</sub> | (1,2,3,4) |
| 1717<sub>(3,7,15,16)</sub> | (1,2,3,4) |
| 2017<sub>(4,12,15,16)</sub> | (1,2,3,4) |
| 2386<sub>(7,12,15,16)</sub> | (1,2,3,4) |
| 5011<sub>(3,4,7,12,15)</sub> | (1,2,3,4) |
| 5012<sub>(3,4,7,12,16)</sub> | (1,2,3,4) |
| 5018<sub>(3,4,7,15,16)</sub> | (1,2,3,4) |
| 5098<sub>(3,4,12,15,16)</sub> | (1,2,3,4) |
| 5467<sub>(3,7,12,15,16)</sub> | (1,2,3,4) |
| 5962<sub>(4,7,12,15,16)</sub> | (1,2,3,4) |
| 12254<sub>(3,4,7,12,15,16)</sub> | (1,2,3,4) |

### Group 1440

**Representative** 1543<sub>(3,4,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1441

**Representative** 1545<sub>(3,4,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1442

**Representative** 1546<sub>(3,4,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 1551<sub>(3,4,8,14)</sub> | (1,2,3,4) |
| 5023<sub>(3,4,8,9,14)</sub> | (1,2,3,4) |

### Group 1443

**Representative** 1547<sub>(3,4,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1444

**Representative** 1548<sub>(3,4,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 1553<sub>(3,4,8,16)</sub> | (1,2,3,4) |
| 1570<sub>(3,4,11,15)</sub> | (1,2,3,4) |
| 1791<sub>(3,11,15,16)</sub> | (1,2,3,4) |
| 1965<sub>(4,8,15,16)</sub> | (1,2,3,4) |
| 2436<sub>(8,11,15,16)</sub> | (1,2,3,4) |
| 5035<sub>(3,4,8,11,15)</sub> | (1,2,3,4) |
| 5036<sub>(3,4,8,11,16)</sub> | (1,2,3,4) |
| 5046<sub>(3,4,8,15,16)</sub> | (1,2,3,4) |
| 5092<sub>(3,4,11,15,16)</sub> | (1,2,3,4) |
| 5517<sub>(3,8,11,15,16)</sub> | (1,2,3,4) |
| 6012<sub>(4,8,11,15,16)</sub> | (1,2,3,4) |
| 12304<sub>(3,4,8,11,15,16)</sub> | (1,2,3,4) |

### Group 1445

**Representative** 1549<sub>(3,4,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1446

**Representative** 1550<sub>(3,4,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1447

**Representative** 1552<sub>(3,4,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1448

**Representative** 1554<sub>(3,4,9,10)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1449

**Representative** 1556<sub>(3,4,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1450

**Representative** 1557<sub>(3,4,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1451

**Representative** 1558<sub>(3,4,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1452

**Representative** 1559<sub>(3,4,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1453

**Representative** 1560<sub>(3,4,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1454

**Representative** 1561<sub>(3,4,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1455

**Representative** 1563<sub>(3,4,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1456

**Representative** 1564<sub>(3,4,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1457

**Representative** 1565<sub>(3,4,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1458

**Representative** 1566<sub>(3,4,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1459

**Representative** 1569<sub>(3,4,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1460

**Representative** 1571<sub>(3,4,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1461

**Representative** 1572<sub>(3,4,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1462

**Representative** 1574<sub>(3,4,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1463

**Representative** 1576<sub>(3,4,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1464

**Representative** 1577<sub>(3,4,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1465

**Representative** 1578<sub>(3,4,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1466

**Representative** 1579<sub>(3,4,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1467

**Representative** 1580<sub>(3,4,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1468

**Representative** 1581<sub>(3,4,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1469

**Representative** 1583<sub>(3,5,6,8)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1470

**Representative** 1584<sub>(3,5,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1471

**Representative** 1585<sub>(3,5,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1472

**Representative** 1586<sub>(3,5,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1473

**Representative** 1587<sub>(3,5,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1474

**Representative** 1588<sub>(3,5,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1475

**Representative** 1589<sub>(3,5,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2058<sub>(5,6,12,14)</sub> | (1,2,3,4) |
| 5139<sub>(3,5,6,12,14)</sub> | (1,2,3,4) |

### Group 1476

**Representative** 1590<sub>(3,5,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1477

**Representative** 1591<sub>(3,5,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1478

**Representative** 1592<sub>(3,5,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1479

**Representative** 1593<sub>(3,5,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1480

**Representative** 1594<sub>(3,5,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1481

**Representative** 1595<sub>(3,5,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1597<sub>(3,5,7,13)</sub> | (1,2,3,4) |
| 1691<sub>(3,7,9,11)</sub> | (1,2,3,4) |
| 1753<sub>(3,9,11,13)</sub> | (1,2,3,4) |
| 2078<sub>(5,7,9,13)</sub> | (1,2,3,4) |
| 2138<sub>(5,9,11,13)</sub> | (1,2,3,4) |
| 5157<sub>(3,5,7,9,11)</sub> | (1,2,3,4) |
| 5159<sub>(3,5,7,9,13)</sub> | (1,2,3,4) |
| 5170<sub>(3,5,7,11,13)</sub> | (1,2,3,4) |
| 5219<sub>(3,5,9,11,13)</sub> | (1,2,3,4) |
| 5423<sub>(3,7,9,11,13)</sub> | (1,2,3,4) |
| 6248<sub>(5,7,9,11,13)</sub> | (1,2,3,4) |
| 12540<sub>(3,5,7,9,11,13)</sub> | (1,2,3,4) |

### Group 1482

**Representative** 1596<sub>(3,5,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 1598<sub>(3,5,7,14)</sub> | (1,2,3,4) |
| 5175<sub>(3,5,7,12,14)</sub> | (1,2,3,4) |

### Group 1483

**Representative** 1599<sub>(3,5,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1484

**Representative** 1600<sub>(3,5,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1485

**Representative** 1601<sub>(3,5,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1486

**Representative** 1602<sub>(3,5,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1487

**Representative** 1603<sub>(3,5,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1488

**Representative** 1604<sub>(3,5,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1489

**Representative** 1605<sub>(3,5,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1490

**Representative** 1606<sub>(3,5,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1491

**Representative** 1607<sub>(3,5,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1492

**Representative** 1608<sub>(3,5,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1493

**Representative** 1609<sub>(3,5,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1494

**Representative** 1610<sub>(3,5,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1495

**Representative** 1611<sub>(3,5,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1496

**Representative** 1612<sub>(3,5,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1497

**Representative** 1613<sub>(3,5,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1498

**Representative** 1614<sub>(3,5,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1499

**Representative** 1615<sub>(3,5,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1500

**Representative** 1616<sub>(3,5,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

</details>

<details>
<summary>Groups 1,501–1,600</summary>

### Group 1501

**Representative** 1617<sub>(3,5,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1502

**Representative** 1618<sub>(3,5,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1503

**Representative** 1619<sub>(3,5,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1504

**Representative** 1620<sub>(3,5,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1505

**Representative** 1621<sub>(3,5,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1506

**Representative** 1622<sub>(3,5,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

| Member | $\tau$ |
|:---|:---:|
| 1783<sub>(3,11,12,14)</sub> | (1,2,3,4) |
| 5249<sub>(3,5,11,12,14)</sub> | (1,2,3,4) |

### Group 1507

**Representative** 1623<sub>(3,5,11,13)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1508

**Representative** 1624<sub>(3,5,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1509

**Representative** 1625<sub>(3,5,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1510

**Representative** 1626<sub>(3,5,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1511

**Representative** 1627<sub>(3,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1512

**Representative** 1628<sub>(3,5,12,14)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1513

**Representative** 1629<sub>(3,5,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1514

**Representative** 1630<sub>(3,5,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1515

**Representative** 1631<sub>(3,5,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2177<sub>(5,12,13,14)</sub> | (1,2,3,4) |
| 5258<sub>(3,5,12,13,14)</sub> | (1,2,3,4) |

### Group 1516

**Representative** 1632<sub>(3,5,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1517

**Representative** 1633<sub>(3,5,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1518

**Representative** 1634<sub>(3,5,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1519

**Representative** 1635<sub>(3,5,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1520

**Representative** 1636<sub>(3,5,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1521

**Representative** 1638<sub>(3,6,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1522

**Representative** 1639<sub>(3,6,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 48.

### Group 1523

**Representative** 1640<sub>(3,6,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 24.

| Member | $\tau$ |
|:---|:---:|
| 1697<sub>(3,7,10,11)</sub> | (1,2,3,4) |
| 5283<sub>(3,6,7,10,11)</sub> | (1,2,3,4) |

### Group 1524

**Representative** 1641<sub>(3,6,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1525

**Representative** 1642<sub>(3,6,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1526

**Representative** 1643<sub>(3,6,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1527

**Representative** 1644<sub>(3,6,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1528

**Representative** 1645<sub>(3,6,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1529

**Representative** 1646<sub>(3,6,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 1530

**Representative** 1647<sub>(3,6,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1531

**Representative** 1648<sub>(3,6,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1532

**Representative** 1649<sub>(3,6,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1533

**Representative** 1650<sub>(3,6,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1534

**Representative** 1651<sub>(3,6,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2227<sub>(6,8,9,14)</sub> | (1,2,3,4) |
| 5308<sub>(3,6,8,9,14)</sub> | (1,2,3,4) |

### Group 1535

**Representative** 1652<sub>(3,6,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1536

**Representative** 1653<sub>(3,6,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1537

**Representative** 1654<sub>(3,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1538

**Representative** 1655<sub>(3,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1539

**Representative** 1656<sub>(3,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1540

**Representative** 1657<sub>(3,6,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1541

**Representative** 1658<sub>(3,6,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1542

**Representative** 1659<sub>(3,6,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1543

**Representative** 1660<sub>(3,6,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1544

**Representative** 1661<sub>(3,6,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 49.

### Group 1545

**Representative** 1662<sub>(3,6,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1546

**Representative** 1663<sub>(3,6,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1547

**Representative** 1664<sub>(3,6,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1548

**Representative** 1665<sub>(3,6,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1549

**Representative** 1666<sub>(3,6,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1550

**Representative** 1667<sub>(3,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1551

**Representative** 1668<sub>(3,6,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1552

**Representative** 1669<sub>(3,6,11,14)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1553

**Representative** 1670<sub>(3,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1554

**Representative** 1671<sub>(3,6,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1555

**Representative** 1672<sub>(3,6,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1556

**Representative** 1673<sub>(3,6,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1557

**Representative** 1674<sub>(3,6,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1558

**Representative** 1675<sub>(3,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1559

**Representative** 1676<sub>(3,6,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1560

**Representative** 1677<sub>(3,6,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1561

**Representative** 1678<sub>(3,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1562

**Representative** 1679<sub>(3,6,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1563

**Representative** 1680<sub>(3,6,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1564

**Representative** 1681<sub>(3,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1565

**Representative** 1682<sub>(3,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 1687<sub>(3,7,8,14)</sub> | (1,2,3,4) |
| 5392<sub>(3,7,8,9,14)</sub> | (1,2,3,4) |

### Group 1566

**Representative** 1683<sub>(3,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1567

**Representative** 1684<sub>(3,7,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 1689<sub>(3,7,8,16)</sub> | (1,2,3,4) |
| 1703<sub>(3,7,11,12)</sub> | (1,2,3,4) |
| 1785<sub>(3,11,12,16)</sub> | (1,2,3,4) |
| 2328<sub>(7,8,12,16)</sub> | (1,2,3,4) |
| 2430<sub>(8,11,12,16)</sub> | (1,2,3,4) |
| 5401<sub>(3,7,8,11,12)</sub> | (1,2,3,4) |
| 5405<sub>(3,7,8,11,16)</sub> | (1,2,3,4) |
| 5409<sub>(3,7,8,12,16)</sub> | (1,2,3,4) |
| 5455<sub>(3,7,11,12,16)</sub> | (1,2,3,4) |
| 5511<sub>(3,8,11,12,16)</sub> | (1,2,3,4) |
| 6672<sub>(7,8,11,12,16)</sub> | (1,2,3,4) |
| 12964<sub>(3,7,8,11,12,16)</sub> | (1,2,3,4) |

### Group 1568

**Representative** 1685<sub>(3,7,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1569

**Representative** 1686<sub>(3,7,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1570

**Representative** 1688<sub>(3,7,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1571

**Representative** 1690<sub>(3,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1572

**Representative** 1692<sub>(3,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1573

**Representative** 1693<sub>(3,7,9,13)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1574

**Representative** 1694<sub>(3,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1575

**Representative** 1695<sub>(3,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1576

**Representative** 1696<sub>(3,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1577

**Representative** 1698<sub>(3,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1578

**Representative** 1699<sub>(3,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1579

**Representative** 1700<sub>(3,7,10,14)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1580

**Representative** 1701<sub>(3,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1581

**Representative** 1702<sub>(3,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1582

**Representative** 1704<sub>(3,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1583

**Representative** 1705<sub>(3,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1584

**Representative** 1707<sub>(3,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1585

**Representative** 1708<sub>(3,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1586

**Representative** 1709<sub>(3,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1587

**Representative** 1710<sub>(3,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1588

**Representative** 1711<sub>(3,7,12,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1589

**Representative** 1712<sub>(3,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1590

**Representative** 1714<sub>(3,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1591

**Representative** 1716<sub>(3,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1592

**Representative** 1718<sub>(3,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1593

**Representative** 1719<sub>(3,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 1754<sub>(3,9,11,14)</sub> | (1,2,3,4) |
| 5480<sub>(3,8,9,11,14)</sub> | (1,2,3,4) |

### Group 1594

**Representative** 1720<sub>(3,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1595

**Representative** 1721<sub>(3,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1596

**Representative** 1722<sub>(3,8,9,14)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1597

**Representative** 1723<sub>(3,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1598

**Representative** 1724<sub>(3,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1599

**Representative** 1725<sub>(3,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1600

**Representative** 1726<sub>(3,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

</details>

<details>
<summary>Groups 1,601–1,700</summary>

### Group 1601

**Representative** 1727<sub>(3,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1602

**Representative** 1728<sub>(3,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1603

**Representative** 1729<sub>(3,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1604

**Representative** 1730<sub>(3,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1605

**Representative** 1731<sub>(3,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1606

**Representative** 1732<sub>(3,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1607

**Representative** 1733<sub>(3,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1608

**Representative** 1734<sub>(3,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1609

**Representative** 1735<sub>(3,8,11,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1610

**Representative** 1736<sub>(3,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1611

**Representative** 1737<sub>(3,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1612

**Representative** 1738<sub>(3,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1613

**Representative** 1739<sub>(3,8,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1614

**Representative** 1740<sub>(3,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1615

**Representative** 1741<sub>(3,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1616

**Representative** 1742<sub>(3,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1617

**Representative** 1743<sub>(3,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1618

**Representative** 1744<sub>(3,8,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2410<sub>(8,9,14,16)</sub> | (1,2,3,4) |
| 5491<sub>(3,8,9,14,16)</sub> | (1,2,3,4) |

### Group 1619

**Representative** 1745<sub>(3,8,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1620

**Representative** 1747<sub>(3,9,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1621

**Representative** 1748<sub>(3,9,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1622

**Representative** 1749<sub>(3,9,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2394<sub>(8,9,10,14)</sub> | (1,2,3,4) |
| 5475<sub>(3,8,9,10,14)</sub> | (1,2,3,4) |

### Group 1623

**Representative** 1750<sub>(3,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1624

**Representative** 1751<sub>(3,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1625

**Representative** 1752<sub>(3,9,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1626

**Representative** 1755<sub>(3,9,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1627

**Representative** 1756<sub>(3,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1628

**Representative** 1757<sub>(3,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1629

**Representative** 1758<sub>(3,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1630

**Representative** 1759<sub>(3,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1631

**Representative** 1760<sub>(3,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1632

**Representative** 1761<sub>(3,9,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2406<sub>(8,9,13,14)</sub> | (1,2,3,4) |
| 5487<sub>(3,8,9,13,14)</sub> | (1,2,3,4) |

### Group 1633

**Representative** 1762<sub>(3,9,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1634

**Representative** 1763<sub>(3,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1635

**Representative** 1764<sub>(3,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1636

**Representative** 1765<sub>(3,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1637

**Representative** 1766<sub>(3,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1638

**Representative** 1768<sub>(3,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1639

**Representative** 1769<sub>(3,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1640

**Representative** 1770<sub>(3,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1641

**Representative** 1771<sub>(3,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1642

**Representative** 1772<sub>(3,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1643

**Representative** 1773<sub>(3,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2158<sub>(5,10,12,14)</sub> | (1,2,3,4) |
| 5239<sub>(3,5,10,12,14)</sub> | (1,2,3,4) |

### Group 1644

**Representative** 1774<sub>(3,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1645

**Representative** 1775<sub>(3,10,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1646

**Representative** 1776<sub>(3,10,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1647

**Representative** 1777<sub>(3,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1648

**Representative** 1778<sub>(3,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1649

**Representative** 1779<sub>(3,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1650

**Representative** 1780<sub>(3,10,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1651

**Representative** 1781<sub>(3,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1652

**Representative** 1782<sub>(3,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1653

**Representative** 1784<sub>(3,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1654

**Representative** 1786<sub>(3,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1655

**Representative** 1788<sub>(3,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1656

**Representative** 1790<sub>(3,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1657

**Representative** 1792<sub>(3,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1658

**Representative** 1793<sub>(3,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1659

**Representative** 1794<sub>(3,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1660

**Representative** 1795<sub>(3,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1661

**Representative** 1796<sub>(3,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2181<sub>(5,12,14,16)</sub> | (1,2,3,4) |
| 5262<sub>(3,5,12,14,16)</sub> | (1,2,3,4) |

### Group 1662

**Representative** 1797<sub>(3,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1663

**Representative** 1799<sub>(3,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1664

**Representative** 1800<sub>(3,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1665

**Representative** 1802<sub>(4,5,6,7)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1666

**Representative** 1804<sub>(4,5,6,9)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1667

**Representative** 1805<sub>(4,5,6,10)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1668

**Representative** 1806<sub>(4,5,6,11)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 1669

**Representative** 1807<sub>(4,5,6,12)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1670

**Representative** 1808<sub>(4,5,6,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2053<sub>(5,6,11,13)</sub> | (1,2,3,4) |
| 5629<sub>(4,5,6,11,13)</sub> | (1,2,3,4) |

### Group 1671

**Representative** 1809<sub>(4,5,6,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1672

**Representative** 1810<sub>(4,5,6,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1673

**Representative** 1811<sub>(4,5,6,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1674

**Representative** 1813<sub>(4,5,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1675

**Representative** 1814<sub>(4,5,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 1676

**Representative** 1815<sub>(4,5,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1677

**Representative** 1816<sub>(4,5,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1678

**Representative** 1817<sub>(4,5,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2084<sub>(5,7,10,13)</sub> | (1,2,3,4) |
| 5660<sub>(4,5,7,10,13)</sub> | (1,2,3,4) |

### Group 1679

**Representative** 1818<sub>(4,5,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1680

**Representative** 1819<sub>(4,5,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1681

**Representative** 1820<sub>(4,5,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1682

**Representative** 1821<sub>(4,5,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 48.

### Group 1683

**Representative** 1822<sub>(4,5,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1684

**Representative** 1823<sub>(4,5,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1685

**Representative** 1824<sub>(4,5,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 24.

| Member | $\tau$ |
|:---|:---:|
| 1940<sub>(4,8,9,12)</sub> | (1,2,3,4) |
| 5681<sub>(4,5,8,9,12)</sub> | (1,2,3,4) |

### Group 1686

**Representative** 1825<sub>(4,5,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1687

**Representative** 1826<sub>(4,5,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1688

**Representative** 1827<sub>(4,5,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1689

**Representative** 1828<sub>(4,5,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1690

**Representative** 1829<sub>(4,5,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1691

**Representative** 1830<sub>(4,5,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1692

**Representative** 1831<sub>(4,5,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 49.

### Group 1693

**Representative** 1832<sub>(4,5,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1694

**Representative** 1833<sub>(4,5,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1695

**Representative** 1834<sub>(4,5,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1696

**Representative** 1835<sub>(4,5,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1697

**Representative** 1836<sub>(4,5,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1698

**Representative** 1837<sub>(4,5,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1699

**Representative** 1838<sub>(4,5,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1700

**Representative** 1839<sub>(4,5,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

</details>

<details>
<summary>Groups 1,701–1,800</summary>

### Group 1701

**Representative** 1840<sub>(4,5,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1702

**Representative** 1841<sub>(4,5,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1703

**Representative** 1842<sub>(4,5,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1704

**Representative** 1843<sub>(4,5,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1705

**Representative** 1844<sub>(4,5,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1706

**Representative** 1845<sub>(4,5,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1707

**Representative** 1846<sub>(4,5,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1708

**Representative** 1847<sub>(4,5,12,13)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1709

**Representative** 1848<sub>(4,5,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1710

**Representative** 1849<sub>(4,5,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1711

**Representative** 1850<sub>(4,5,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1712

**Representative** 1851<sub>(4,5,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1713

**Representative** 1852<sub>(4,5,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1714

**Representative** 1853<sub>(4,5,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1715

**Representative** 1854<sub>(4,5,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1716

**Representative** 1855<sub>(4,5,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1717

**Representative** 1856<sub>(4,5,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1718

**Representative** 1857<sub>(4,6,7,8)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 1719

**Representative** 1858<sub>(4,6,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1720

**Representative** 1859<sub>(4,6,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1721

**Representative** 1860<sub>(4,6,7,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1722

**Representative** 1861<sub>(4,6,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1723

**Representative** 1862<sub>(4,6,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1724

**Representative** 1863<sub>(4,6,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1725

**Representative** 1864<sub>(4,6,7,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1726

**Representative** 1865<sub>(4,6,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1727

**Representative** 1866<sub>(4,6,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1728

**Representative** 1867<sub>(4,6,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1729

**Representative** 1868<sub>(4,6,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 1870<sub>(4,6,8,13)</sub> | (1,2,3,4) |
| 5813<sub>(4,6,8,11,13)</sub> | (1,2,3,4) |

### Group 1730

**Representative** 1869<sub>(4,6,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1871<sub>(4,6,8,14)</sub> | (1,2,3,4) |
| 1946<sub>(4,8,10,12)</sub> | (1,2,3,4) |
| 1993<sub>(4,10,12,14)</sub> | (1,2,3,4) |
| 2233<sub>(6,8,10,14)</sub> | (1,2,3,4) |
| 2278<sub>(6,10,12,14)</sub> | (1,2,3,4) |
| 5807<sub>(4,6,8,10,12)</sub> | (1,2,3,4) |
| 5809<sub>(4,6,8,10,14)</sub> | (1,2,3,4) |
| 5818<sub>(4,6,8,12,14)</sub> | (1,2,3,4) |
| 5854<sub>(4,6,10,12,14)</sub> | (1,2,3,4) |
| 5994<sub>(4,8,10,12,14)</sub> | (1,2,3,4) |
| 6534<sub>(6,8,10,12,14)</sub> | (1,2,3,4) |
| 13618<sub>(4,6,8,10,12,14)</sub> | (1,2,3,4) |

### Group 1731

**Representative** 1872<sub>(4,6,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1732

**Representative** 1873<sub>(4,6,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1733

**Representative** 1874<sub>(4,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1734

**Representative** 1875<sub>(4,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1735

**Representative** 1876<sub>(4,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1736

**Representative** 1877<sub>(4,6,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1737

**Representative** 1878<sub>(4,6,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1738

**Representative** 1879<sub>(4,6,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1739

**Representative** 1880<sub>(4,6,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1740

**Representative** 1881<sub>(4,6,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1741

**Representative** 1882<sub>(4,6,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1742

**Representative** 1883<sub>(4,6,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1743

**Representative** 1884<sub>(4,6,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1744

**Representative** 1885<sub>(4,6,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1745

**Representative** 1886<sub>(4,6,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1746

**Representative** 1887<sub>(4,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 2002<sub>(4,11,12,13)</sub> | (1,2,3,4) |
| 5863<sub>(4,6,11,12,13)</sub> | (1,2,3,4) |

### Group 1747

**Representative** 1888<sub>(4,6,11,13)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1748

**Representative** 1889<sub>(4,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1749

**Representative** 1890<sub>(4,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1750

**Representative** 1891<sub>(4,6,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1751

**Representative** 1892<sub>(4,6,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1752

**Representative** 1893<sub>(4,6,12,14)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1753

**Representative** 1894<sub>(4,6,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1754

**Representative** 1895<sub>(4,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1755

**Representative** 1896<sub>(4,6,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2291<sub>(6,11,13,14)</sub> | (1,2,3,4) |
| 5867<sub>(4,6,11,13,14)</sub> | (1,2,3,4) |

### Group 1756

**Representative** 1897<sub>(4,6,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1757

**Representative** 1898<sub>(4,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1758

**Representative** 1899<sub>(4,6,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1759

**Representative** 1900<sub>(4,6,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1760

**Representative** 1901<sub>(4,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1761

**Representative** 1902<sub>(4,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1762

**Representative** 1903<sub>(4,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 1906<sub>(4,7,8,13)</sub> | (1,2,3,4) |
| 5892<sub>(4,7,8,10,13)</sub> | (1,2,3,4) |

### Group 1763

**Representative** 1904<sub>(4,7,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1764

**Representative** 1905<sub>(4,7,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 1908<sub>(4,7,8,15)</sub> | (1,2,3,4) |
| 1951<sub>(4,8,11,12)</sub> | (1,2,3,4) |
| 2004<sub>(4,11,12,15)</sub> | (1,2,3,4) |
| 2323<sub>(7,8,11,15)</sub> | (1,2,3,4) |
| 2373<sub>(7,11,12,15)</sub> | (1,2,3,4) |
| 5896<sub>(4,7,8,11,12)</sub> | (1,2,3,4) |
| 5899<sub>(4,7,8,11,15)</sub> | (1,2,3,4) |
| 5903<sub>(4,7,8,12,15)</sub> | (1,2,3,4) |
| 5949<sub>(4,7,11,12,15)</sub> | (1,2,3,4) |
| 6005<sub>(4,8,11,12,15)</sub> | (1,2,3,4) |
| 6671<sub>(7,8,11,12,15)</sub> | (1,2,3,4) |
| 13755<sub>(4,7,8,11,12,15)</sub> | (1,2,3,4) |

### Group 1765

**Representative** 1907<sub>(4,7,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1766

**Representative** 1909<sub>(4,7,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1767

**Representative** 1910<sub>(4,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1768

**Representative** 1911<sub>(4,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1769

**Representative** 1912<sub>(4,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1770

**Representative** 1913<sub>(4,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1771

**Representative** 1914<sub>(4,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1772

**Representative** 1915<sub>(4,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1773

**Representative** 1916<sub>(4,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1774

**Representative** 1917<sub>(4,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1775

**Representative** 1918<sub>(4,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 1992<sub>(4,10,12,13)</sub> | (1,2,3,4) |
| 5937<sub>(4,7,10,12,13)</sub> | (1,2,3,4) |

### Group 1776

**Representative** 1919<sub>(4,7,10,13)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1777

**Representative** 1920<sub>(4,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1778

**Representative** 1921<sub>(4,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1779

**Representative** 1922<sub>(4,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1780

**Representative** 1923<sub>(4,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 1781

**Representative** 1924<sub>(4,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1782

**Representative** 1925<sub>(4,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1783

**Representative** 1926<sub>(4,7,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1784

**Representative** 1927<sub>(4,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1785

**Representative** 1928<sub>(4,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 27.

### Group 1786

**Representative** 1929<sub>(4,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1787

**Representative** 1930<sub>(4,7,12,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1788

**Representative** 1931<sub>(4,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1789

**Representative** 1932<sub>(4,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1790

**Representative** 1933<sub>(4,7,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2366<sub>(7,10,13,15)</sub> | (1,2,3,4) |
| 5942<sub>(4,7,10,13,15)</sub> | (1,2,3,4) |

### Group 1791

**Representative** 1934<sub>(4,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1792

**Representative** 1935<sub>(4,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1793

**Representative** 1936<sub>(4,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1794

**Representative** 1937<sub>(4,7,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1795

**Representative** 1938<sub>(4,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1796

**Representative** 1939<sub>(4,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1797

**Representative** 1941<sub>(4,8,9,13)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1798

**Representative** 1942<sub>(4,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1799

**Representative** 1943<sub>(4,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1800

**Representative** 1944<sub>(4,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

</details>

<details>
<summary>Groups 1,801–1,900</summary>

### Group 1801

**Representative** 1945<sub>(4,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1802

**Representative** 1947<sub>(4,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1803

**Representative** 1948<sub>(4,8,10,14)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1804

**Representative** 1949<sub>(4,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1805

**Representative** 1950<sub>(4,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1806

**Representative** 1952<sub>(4,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1807

**Representative** 1953<sub>(4,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1808

**Representative** 1954<sub>(4,8,11,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1809

**Representative** 1955<sub>(4,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1810

**Representative** 1956<sub>(4,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1811

**Representative** 1957<sub>(4,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1812

**Representative** 1958<sub>(4,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1813

**Representative** 1960<sub>(4,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1814

**Representative** 1961<sub>(4,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1815

**Representative** 1963<sub>(4,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1816

**Representative** 1966<sub>(4,9,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1817

**Representative** 1968<sub>(4,9,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2337<sub>(7,9,10,13)</sub> | (1,2,3,4) |
| 5913<sub>(4,7,9,10,13)</sub> | (1,2,3,4) |

### Group 1818

**Representative** 1969<sub>(4,9,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1819

**Representative** 1970<sub>(4,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1820

**Representative** 1971<sub>(4,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1821

**Representative** 1973<sub>(4,9,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2258<sub>(6,9,11,13)</sub> | (1,2,3,4) |
| 5834<sub>(4,6,9,11,13)</sub> | (1,2,3,4) |

### Group 1822

**Representative** 1974<sub>(4,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1823

**Representative** 1975<sub>(4,9,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1824

**Representative** 1976<sub>(4,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1825

**Representative** 1977<sub>(4,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1826

**Representative** 1978<sub>(4,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1827

**Representative** 1979<sub>(4,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1828

**Representative** 1980<sub>(4,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1829

**Representative** 1981<sub>(4,9,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1830

**Representative** 1982<sub>(4,9,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1831

**Representative** 1983<sub>(4,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1832

**Representative** 1984<sub>(4,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1833

**Representative** 1985<sub>(4,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1834

**Representative** 1986<sub>(4,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1835

**Representative** 1987<sub>(4,10,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 1836

**Representative** 1988<sub>(4,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1837

**Representative** 1989<sub>(4,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1838

**Representative** 1990<sub>(4,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1839

**Representative** 1991<sub>(4,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1840

**Representative** 1994<sub>(4,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1841

**Representative** 1995<sub>(4,10,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1842

**Representative** 1996<sub>(4,10,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2365<sub>(7,10,13,14)</sub> | (1,2,3,4) |
| 5941<sub>(4,7,10,13,14)</sub> | (1,2,3,4) |

### Group 1843

**Representative** 1997<sub>(4,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1844

**Representative** 1998<sub>(4,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1845

**Representative** 1999<sub>(4,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1846

**Representative** 2000<sub>(4,10,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1847

**Representative** 2001<sub>(4,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1848

**Representative** 2003<sub>(4,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1849

**Representative** 2005<sub>(4,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1850

**Representative** 2006<sub>(4,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1851

**Representative** 2007<sub>(4,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2292<sub>(6,11,13,15)</sub> | (1,2,3,4) |
| 5868<sub>(4,6,11,13,15)</sub> | (1,2,3,4) |

### Group 1852

**Representative** 2008<sub>(4,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1853

**Representative** 2009<sub>(4,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1854

**Representative** 2010<sub>(4,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1855

**Representative** 2011<sub>(4,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1856

**Representative** 2012<sub>(4,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1857

**Representative** 2013<sub>(4,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1858

**Representative** 2015<sub>(4,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1859

**Representative** 2018<sub>(4,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1860

**Representative** 2021<sub>(4,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1861

**Representative** 2023<sub>(5,6,7,9)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1862

**Representative** 2024<sub>(5,6,7,10)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

| Member | $\tau$ |
|:---|:---:|
| 2025<sub>(5,6,7,11)</sub> | (1,2,3,4) |
| 6108<sub>(5,6,7,10,11)</sub> | (1,2,3,4) |

### Group 1863

**Representative** 2026<sub>(5,6,7,12)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1864

**Representative** 2027<sub>(5,6,7,13)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 1865

**Representative** 2028<sub>(5,6,7,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2029<sub>(5,6,7,15)</sub> | (1,2,3,4) |
| 2065<sub>(5,6,14,16)</sub> | (1,2,3,4) |
| 2102<sub>(5,7,15,16)</sub> | (1,2,3,4) |
| 2306<sub>(6,14,15,16)</sub> | (1,2,3,4) |
| 2390<sub>(7,14,15,16)</sub> | (1,2,3,4) |
| 6126<sub>(5,6,7,14,15)</sub> | (1,2,3,4) |
| 6127<sub>(5,6,7,14,16)</sub> | (1,2,3,4) |
| 6128<sub>(5,6,7,15,16)</sub> | (1,2,3,4) |
| 6212<sub>(5,6,14,15,16)</sub> | (1,2,3,4) |
| 6296<sub>(5,7,14,15,16)</sub> | (1,2,3,4) |
| 6506<sub>(6,7,14,15,16)</sub> | (1,2,3,4) |
| 14052<sub>(5,6,7,14,15,16)</sub> | (1,2,3,4) |

### Group 1866

**Representative** 2030<sub>(5,6,7,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1867

**Representative** 2031<sub>(5,6,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 2034<sub>(5,6,8,12)</sub> | (1,2,3,4) |
| 6131<sub>(5,6,8,9,12)</sub> | (1,2,3,4) |

### Group 1868

**Representative** 2032<sub>(5,6,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1869

**Representative** 2033<sub>(5,6,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1870

**Representative** 2035<sub>(5,6,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2038<sub>(5,6,8,16)</sub> | (1,2,3,4) |
| 2062<sub>(5,6,13,15)</sub> | (1,2,3,4) |
| 2185<sub>(5,13,15,16)</sub> | (1,2,3,4) |
| 2250<sub>(6,8,15,16)</sub> | (1,2,3,4) |
| 2445<sub>(8,13,15,16)</sub> | (1,2,3,4) |
| 6152<sub>(5,6,8,13,15)</sub> | (1,2,3,4) |
| 6153<sub>(5,6,8,13,16)</sub> | (1,2,3,4) |
| 6156<sub>(5,6,8,15,16)</sub> | (1,2,3,4) |
| 6211<sub>(5,6,13,15,16)</sub> | (1,2,3,4) |
| 6351<sub>(5,8,13,15,16)</sub> | (1,2,3,4) |
| 6561<sub>(6,8,13,15,16)</sub> | (1,2,3,4) |
| 14107<sub>(5,6,8,13,15,16)</sub> | (1,2,3,4) |

### Group 1871

**Representative** 2036<sub>(5,6,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1872

**Representative** 2037<sub>(5,6,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1873

**Representative** 2039<sub>(5,6,9,10)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1874

**Representative** 2040<sub>(5,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1875

**Representative** 2041<sub>(5,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1876

**Representative** 2043<sub>(5,6,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1877

**Representative** 2044<sub>(5,6,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1878

**Representative** 2045<sub>(5,6,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1879

**Representative** 2046<sub>(5,6,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1880

**Representative** 2047<sub>(5,6,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1881

**Representative** 2048<sub>(5,6,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1882

**Representative** 2050<sub>(5,6,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1883

**Representative** 2051<sub>(5,6,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1884

**Representative** 2052<sub>(5,6,11,12)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1885

**Representative** 2054<sub>(5,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1886

**Representative** 2055<sub>(5,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1887

**Representative** 2056<sub>(5,6,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1888

**Representative** 2057<sub>(5,6,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1889

**Representative** 2059<sub>(5,6,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1890

**Representative** 2060<sub>(5,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1891

**Representative** 2063<sub>(5,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1892

**Representative** 2064<sub>(5,6,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1893

**Representative** 2066<sub>(5,6,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 1894

**Representative** 2067<sub>(5,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

| Member | $\tau$ |
|:---|:---:|
| 2070<sub>(5,7,8,12)</sub> | (1,2,3,4) |
| 6215<sub>(5,7,8,9,12)</sub> | (1,2,3,4) |

### Group 1895

**Representative** 2068<sub>(5,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1896

**Representative** 2069<sub>(5,7,8,11)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1897

**Representative** 2071<sub>(5,7,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2074<sub>(5,7,8,16)</sub> | (1,2,3,4) |
| 2097<sub>(5,7,13,14)</sub> | (1,2,3,4) |
| 2184<sub>(5,13,14,16)</sub> | (1,2,3,4) |
| 2333<sub>(7,8,14,16)</sub> | (1,2,3,4) |
| 2444<sub>(8,13,14,16)</sub> | (1,2,3,4) |
| 6235<sub>(5,7,8,13,14)</sub> | (1,2,3,4) |
| 6237<sub>(5,7,8,13,16)</sub> | (1,2,3,4) |
| 6239<sub>(5,7,8,14,16)</sub> | (1,2,3,4) |
| 6294<sub>(5,7,13,14,16)</sub> | (1,2,3,4) |
| 6350<sub>(5,8,13,14,16)</sub> | (1,2,3,4) |
| 6686<sub>(7,8,13,14,16)</sub> | (1,2,3,4) |
| 14232<sub>(5,7,8,13,14,16)</sub> | (1,2,3,4) |

### Group 1898

**Representative** 2072<sub>(5,7,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 1899

**Representative** 2073<sub>(5,7,8,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1900

**Representative** 2075<sub>(5,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

</details>

<details>
<summary>Groups 1,901–2,000</summary>

### Group 1901

**Representative** 2076<sub>(5,7,9,11)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1902

**Representative** 2077<sub>(5,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1903

**Representative** 2079<sub>(5,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1904

**Representative** 2080<sub>(5,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1905

**Representative** 2081<sub>(5,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1906

**Representative** 2082<sub>(5,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1907

**Representative** 2083<sub>(5,7,10,12)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1908

**Representative** 2085<sub>(5,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1909

**Representative** 2086<sub>(5,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1910

**Representative** 2087<sub>(5,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 1911

**Representative** 2088<sub>(5,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1912

**Representative** 2089<sub>(5,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1913

**Representative** 2090<sub>(5,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1914

**Representative** 2092<sub>(5,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 1915

**Representative** 2093<sub>(5,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 1916

**Representative** 2094<sub>(5,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 1917

**Representative** 2096<sub>(5,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 1918

**Representative** 2099<sub>(5,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 1919

**Representative** 2100<sub>(5,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 1920

**Representative** 2101<sub>(5,7,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 1921

**Representative** 2103<sub>(5,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1922

**Representative** 2104<sub>(5,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1923

**Representative** 2105<sub>(5,8,9,12)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 1924

**Representative** 2106<sub>(5,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 2142<sub>(5,9,12,13)</sub> | (1,2,3,4) |
| 6308<sub>(5,8,9,12,13)</sub> | (1,2,3,4) |

### Group 1925

**Representative** 2107<sub>(5,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1926

**Representative** 2108<sub>(5,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1927

**Representative** 2109<sub>(5,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 1928

**Representative** 2110<sub>(5,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1929

**Representative** 2111<sub>(5,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1930

**Representative** 2112<sub>(5,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1931

**Representative** 2113<sub>(5,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1932

**Representative** 2114<sub>(5,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1933

**Representative** 2115<sub>(5,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1934

**Representative** 2116<sub>(5,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 1935

**Representative** 2117<sub>(5,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1936

**Representative** 2118<sub>(5,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1937

**Representative** 2119<sub>(5,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1938

**Representative** 2120<sub>(5,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1939

**Representative** 2121<sub>(5,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 49.

### Group 1940

**Representative** 2122<sub>(5,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1941

**Representative** 2123<sub>(5,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1942

**Representative** 2124<sub>(5,8,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2405<sub>(8,9,12,16)</sub> | (1,2,3,4) |
| 6311<sub>(5,8,9,12,16)</sub> | (1,2,3,4) |

### Group 1943

**Representative** 2125<sub>(5,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1944

**Representative** 2126<sub>(5,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1945

**Representative** 2127<sub>(5,8,13,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 1946

**Representative** 2128<sub>(5,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 1947

**Representative** 2129<sub>(5,8,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1948

**Representative** 2130<sub>(5,8,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1949

**Representative** 2131<sub>(5,9,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 1950

**Representative** 2132<sub>(5,9,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2392<sub>(8,9,10,12)</sub> | (1,2,3,4) |
| 6298<sub>(5,8,9,10,12)</sub> | (1,2,3,4) |

### Group 1951

**Representative** 2134<sub>(5,9,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1952

**Representative** 2135<sub>(5,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1953

**Representative** 2136<sub>(5,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1954

**Representative** 2137<sub>(5,9,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

| Member | $\tau$ |
|:---|:---:|
| 2397<sub>(8,9,11,12)</sub> | (1,2,3,4) |
| 6303<sub>(5,8,9,11,12)</sub> | (1,2,3,4) |

### Group 1955

**Representative** 2139<sub>(5,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1956

**Representative** 2140<sub>(5,9,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1957

**Representative** 2141<sub>(5,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1958

**Representative** 2143<sub>(5,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1959

**Representative** 2144<sub>(5,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1960

**Representative** 2145<sub>(5,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1961

**Representative** 2146<sub>(5,9,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1962

**Representative** 2147<sub>(5,9,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1963

**Representative** 2148<sub>(5,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1964

**Representative** 2149<sub>(5,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1965

**Representative** 2150<sub>(5,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1966

**Representative** 2151<sub>(5,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1967

**Representative** 2152<sub>(5,10,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1968

**Representative** 2153<sub>(5,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 1969

**Representative** 2154<sub>(5,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1970

**Representative** 2155<sub>(5,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1971

**Representative** 2156<sub>(5,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1972

**Representative** 2157<sub>(5,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1973

**Representative** 2159<sub>(5,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1974

**Representative** 2160<sub>(5,10,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1975

**Representative** 2162<sub>(5,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1976

**Representative** 2163<sub>(5,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1977

**Representative** 2164<sub>(5,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 1978

**Representative** 2165<sub>(5,10,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1979

**Representative** 2166<sub>(5,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1980

**Representative** 2167<sub>(5,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 1981

**Representative** 2168<sub>(5,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 1982

**Representative** 2170<sub>(5,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1983

**Representative** 2171<sub>(5,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 1984

**Representative** 2173<sub>(5,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 1985

**Representative** 2174<sub>(5,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 1986

**Representative** 2175<sub>(5,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 1987

**Representative** 2176<sub>(5,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 1988

**Representative** 2179<sub>(5,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 1989

**Representative** 2180<sub>(5,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 1990

**Representative** 2183<sub>(5,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 1991

**Representative** 2186<sub>(5,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 1992

**Representative** 2187<sub>(6,7,8,9)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1993

**Representative** 2188<sub>(6,7,8,10)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

| Member | $\tau$ |
|:---|:---:|
| 2189<sub>(6,7,8,11)</sub> | (1,2,3,4) |
| 6430<sub>(6,7,8,10,11)</sub> | (1,2,3,4) |

### Group 1994

**Representative** 2190<sub>(6,7,8,12)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1995

**Representative** 2191<sub>(6,7,8,13)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 1996

**Representative** 2192<sub>(6,7,8,14)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 2193<sub>(6,7,8,15)</sub> | (1,2,3,4) |
| 2245<sub>(6,8,13,14)</sub> | (1,2,3,4) |
| 2303<sub>(6,13,14,15)</sub> | (1,2,3,4) |
| 2330<sub>(7,8,13,15)</sub> | (1,2,3,4) |
| 2387<sub>(7,13,14,15)</sub> | (1,2,3,4) |
| 6445<sub>(6,7,8,13,14)</sub> | (1,2,3,4) |
| 6446<sub>(6,7,8,13,15)</sub> | (1,2,3,4) |
| 6448<sub>(6,7,8,14,15)</sub> | (1,2,3,4) |
| 6503<sub>(6,7,13,14,15)</sub> | (1,2,3,4) |
| 6559<sub>(6,8,13,14,15)</sub> | (1,2,3,4) |
| 6685<sub>(7,8,13,14,15)</sub> | (1,2,3,4) |
| 14483<sub>(6,7,8,13,14,15)</sub> | (1,2,3,4) |

### Group 1997

**Representative** 2194<sub>(6,7,8,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 1998

**Representative** 2195<sub>(6,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 1999

**Representative** 2196<sub>(6,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 2000

**Representative** 2197<sub>(6,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

</details>

<details>
<summary>Groups 2,001–2,100</summary>

### Group 2001

**Representative** 2198<sub>(6,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2002

**Representative** 2199<sub>(6,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2003

**Representative** 2200<sub>(6,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2004

**Representative** 2201<sub>(6,7,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2005

**Representative** 2202<sub>(6,7,10,11)</sub>

*B* = 123, *P* = 123, *L* = 40.

### Group 2006

**Representative** 2203<sub>(6,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 39.

### Group 2007

**Representative** 2204<sub>(6,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2008

**Representative** 2205<sub>(6,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

| Member | $\tau$ |
|:---|:---:|
| 2274<sub>(6,10,11,14)</sub> | (1,2,3,4) |
| 6474<sub>(6,7,10,11,14)</sub> | (1,2,3,4) |

### Group 2009

**Representative** 2206<sub>(6,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 41.

### Group 2010

**Representative** 2207<sub>(6,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2011

**Representative** 2208<sub>(6,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 2012

**Representative** 2209<sub>(6,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2013

**Representative** 2210<sub>(6,7,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 49.

### Group 2014

**Representative** 2211<sub>(6,7,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2359<sub>(7,10,11,15)</sub> | (1,2,3,4) |
| 6475<sub>(6,7,10,11,15)</sub> | (1,2,3,4) |

### Group 2015

**Representative** 2212<sub>(6,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2016

**Representative** 2213<sub>(6,7,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2017

**Representative** 2214<sub>(6,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2018

**Representative** 2215<sub>(6,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2019

**Representative** 2216<sub>(6,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2020

**Representative** 2217<sub>(6,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2021

**Representative** 2218<sub>(6,7,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2022

**Representative** 2219<sub>(6,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 2023

**Representative** 2220<sub>(6,7,14,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 2024

**Representative** 2221<sub>(6,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2025

**Representative** 2222<sub>(6,7,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2026

**Representative** 2223<sub>(6,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2027

**Representative** 2224<sub>(6,8,9,11)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 2028

**Representative** 2225<sub>(6,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 2029

**Representative** 2226<sub>(6,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2030

**Representative** 2228<sub>(6,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 2031

**Representative** 2229<sub>(6,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2032

**Representative** 2230<sub>(6,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 2033

**Representative** 2231<sub>(6,8,10,12)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 2034

**Representative** 2232<sub>(6,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2035

**Representative** 2234<sub>(6,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2036

**Representative** 2235<sub>(6,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2037

**Representative** 2236<sub>(6,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2038

**Representative** 2237<sub>(6,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 2039

**Representative** 2238<sub>(6,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 2040

**Representative** 2239<sub>(6,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2041

**Representative** 2241<sub>(6,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2042

**Representative** 2242<sub>(6,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 2043

**Representative** 2243<sub>(6,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2044

**Representative** 2246<sub>(6,8,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 2045

**Representative** 2247<sub>(6,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2046

**Representative** 2248<sub>(6,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 2047

**Representative** 2251<sub>(6,9,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

| Member | $\tau$ |
|:---|:---:|
| 2335<sub>(7,9,10,11)</sub> | (1,2,3,4) |
| 6451<sub>(6,7,9,10,11)</sub> | (1,2,3,4) |

### Group 2048

**Representative** 2252<sub>(6,9,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2049

**Representative** 2253<sub>(6,9,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2050

**Representative** 2255<sub>(6,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2051

**Representative** 2256<sub>(6,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2052

**Representative** 2257<sub>(6,9,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2053

**Representative** 2259<sub>(6,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2054

**Representative** 2260<sub>(6,9,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2055

**Representative** 2261<sub>(6,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 2056

**Representative** 2262<sub>(6,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2057

**Representative** 2263<sub>(6,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2058

**Representative** 2264<sub>(6,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2059

**Representative** 2265<sub>(6,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2060

**Representative** 2267<sub>(6,9,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2061

**Representative** 2268<sub>(6,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2062

**Representative** 2269<sub>(6,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 2063

**Representative** 2270<sub>(6,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2064

**Representative** 2271<sub>(6,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2065

**Representative** 2272<sub>(6,10,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

| Member | $\tau$ |
|:---|:---:|
| 2356<sub>(7,10,11,12)</sub> | (1,2,3,4) |
| 6472<sub>(6,7,10,11,12)</sub> | (1,2,3,4) |

### Group 2066

**Representative** 2273<sub>(6,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2067

**Representative** 2275<sub>(6,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 46.

### Group 2068

**Representative** 2276<sub>(6,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2069

**Representative** 2277<sub>(6,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2070

**Representative** 2279<sub>(6,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2071

**Representative** 2280<sub>(6,10,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2072

**Representative** 2281<sub>(6,10,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2073

**Representative** 2282<sub>(6,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2074

**Representative** 2283<sub>(6,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2075

**Representative** 2284<sub>(6,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2076

**Representative** 2285<sub>(6,10,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2077

**Representative** 2286<sub>(6,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2078

**Representative** 2287<sub>(6,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 2079

**Representative** 2288<sub>(6,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2080

**Representative** 2289<sub>(6,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2081

**Representative** 2293<sub>(6,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2082

**Representative** 2294<sub>(6,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 26.

### Group 2083

**Representative** 2297<sub>(6,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2084

**Representative** 2298<sub>(6,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2085

**Representative** 2299<sub>(6,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2086

**Representative** 2300<sub>(6,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 25.

### Group 2087

**Representative** 2302<sub>(6,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2088

**Representative** 2304<sub>(6,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2089

**Representative** 2305<sub>(6,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2090

**Representative** 2307<sub>(7,8,9,10)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 2091

**Representative** 2308<sub>(7,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2092

**Representative** 2309<sub>(7,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 2093

**Representative** 2310<sub>(7,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2094

**Representative** 2311<sub>(7,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 21.

### Group 2095

**Representative** 2313<sub>(7,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2096

**Representative** 2314<sub>(7,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 2097

**Representative** 2315<sub>(7,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2098

**Representative** 2316<sub>(7,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 22.

### Group 2099

**Representative** 2317<sub>(7,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 20.

### Group 2100

**Representative** 2318<sub>(7,8,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

</details>

<details>
<summary>Groups 2,101–2,200</summary>

### Group 2101

**Representative** 2320<sub>(7,8,11,12)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 2102

**Representative** 2321<sub>(7,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2103

**Representative** 2322<sub>(7,8,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2104

**Representative** 2324<sub>(7,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2105

**Representative** 2325<sub>(7,8,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2106

**Representative** 2326<sub>(7,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 19.

### Group 2107

**Representative** 2327<sub>(7,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 2108

**Representative** 2329<sub>(7,8,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 2109

**Representative** 2331<sub>(7,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2110

**Representative** 2332<sub>(7,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 2111

**Representative** 2336<sub>(7,9,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2112

**Representative** 2338<sub>(7,9,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2113

**Representative** 2339<sub>(7,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2114

**Representative** 2340<sub>(7,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 37.

### Group 2115

**Representative** 2341<sub>(7,9,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2116

**Representative** 2342<sub>(7,9,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2117

**Representative** 2343<sub>(7,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2118

**Representative** 2345<sub>(7,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2119

**Representative** 2346<sub>(7,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2120

**Representative** 2347<sub>(7,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2121

**Representative** 2348<sub>(7,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2122

**Representative** 2349<sub>(7,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2123

**Representative** 2350<sub>(7,9,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2124

**Representative** 2352<sub>(7,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2125

**Representative** 2353<sub>(7,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2126

**Representative** 2354<sub>(7,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2127

**Representative** 2355<sub>(7,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2128

**Representative** 2357<sub>(7,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2129

**Representative** 2358<sub>(7,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 51.

### Group 2130

**Representative** 2360<sub>(7,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2131

**Representative** 2361<sub>(7,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 2132

**Representative** 2362<sub>(7,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2133

**Representative** 2363<sub>(7,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2134

**Representative** 2367<sub>(7,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2135

**Representative** 2368<sub>(7,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2136

**Representative** 2371<sub>(7,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2137

**Representative** 2372<sub>(7,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2138

**Representative** 2374<sub>(7,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2139

**Representative** 2375<sub>(7,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2140

**Representative** 2376<sub>(7,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2141

**Representative** 2377<sub>(7,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2142

**Representative** 2378<sub>(7,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2143

**Representative** 2379<sub>(7,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2144

**Representative** 2380<sub>(7,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2145

**Representative** 2381<sub>(7,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2146

**Representative** 2382<sub>(7,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2147

**Representative** 2383<sub>(7,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2148

**Representative** 2384<sub>(7,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2149

**Representative** 2385<sub>(7,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2150

**Representative** 2388<sub>(7,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2151

**Representative** 2389<sub>(7,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2152

**Representative** 2391<sub>(8,9,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2153

**Representative** 2393<sub>(8,9,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2154

**Representative** 2395<sub>(8,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 2155

**Representative** 2396<sub>(8,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2156

**Representative** 2398<sub>(8,9,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2157

**Representative** 2399<sub>(8,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 47.

### Group 2158

**Representative** 2401<sub>(8,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2159

**Representative** 2402<sub>(8,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 51.

### Group 2160

**Representative** 2403<sub>(8,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2161

**Representative** 2404<sub>(8,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2162

**Representative** 2408<sub>(8,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 34.

### Group 2163

**Representative** 2409<sub>(8,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2164

**Representative** 2412<sub>(8,10,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2165

**Representative** 2413<sub>(8,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2166

**Representative** 2414<sub>(8,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2167

**Representative** 2415<sub>(8,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2168

**Representative** 2416<sub>(8,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2169

**Representative** 2417<sub>(8,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2170

**Representative** 2418<sub>(8,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2171

**Representative** 2419<sub>(8,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2172

**Representative** 2421<sub>(8,10,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2173

**Representative** 2422<sub>(8,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2174

**Representative** 2423<sub>(8,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2175

**Representative** 2424<sub>(8,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2176

**Representative** 2426<sub>(8,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2177

**Representative** 2427<sub>(8,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2178

**Representative** 2428<sub>(8,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 35.

### Group 2179

**Representative** 2429<sub>(8,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2180

**Representative** 2431<sub>(8,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2181

**Representative** 2432<sub>(8,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2182

**Representative** 2433<sub>(8,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 30.

### Group 2183

**Representative** 2434<sub>(8,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 32.

### Group 2184

**Representative** 2435<sub>(8,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2185

**Representative** 2437<sub>(8,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2186

**Representative** 2438<sub>(8,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 33.

### Group 2187

**Representative** 2439<sub>(8,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2188

**Representative** 2440<sub>(8,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 31.

### Group 2189

**Representative** 2441<sub>(8,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2190

**Representative** 2442<sub>(8,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2191

**Representative** 2443<sub>(8,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2192

**Representative** 2446<sub>(8,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2193

**Representative** 2448<sub>(9,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 11.

### Group 2194

**Representative** 2449<sub>(9,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2450<sub>(9,10,11,15)</sub> | (1,2,3,4) |
| 2460<sub>(9,10,14,16)</sub> | (1,2,3,4) |
| 2471<sub>(9,11,15,16)</sub> | (1,2,3,4) |
| 2501<sub>(10,14,15,16)</sub> | (1,2,3,4) |
| 2511<sub>(11,14,15,16)</sub> | (1,2,3,4) |
| 6836<sub>(9,10,11,14,15)</sub> | (1,2,3,4) |
| 6837<sub>(9,10,11,14,16)</sub> | (1,2,3,4) |
| 6838<sub>(9,10,11,15,16)</sub> | (1,2,3,4) |
| 6848<sub>(9,10,14,15,16)</sub> | (1,2,3,4) |
| 6858<sub>(9,11,14,15,16)</sub> | (1,2,3,4) |
| 6873<sub>(10,11,14,15,16)</sub> | (1,2,3,4) |
| 14874<sub>(9,10,11,14,15,16)</sub> | (1,2,3,4) |

### Group 2195

**Representative** 2451<sub>(9,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 2196

**Representative** 2452<sub>(9,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2455<sub>(9,10,12,16)</sub> | (1,2,3,4) |
| 2457<sub>(9,10,13,15)</sub> | (1,2,3,4) |
| 2480<sub>(9,13,15,16)</sub> | (1,2,3,4) |
| 2497<sub>(10,12,15,16)</sub> | (1,2,3,4) |
| 2514<sub>(12,13,15,16)</sub> | (1,2,3,4) |
| 6840<sub>(9,10,12,13,15)</sub> | (1,2,3,4) |
| 6841<sub>(9,10,12,13,16)</sub> | (1,2,3,4) |
| 6844<sub>(9,10,12,15,16)</sub> | (1,2,3,4) |
| 6847<sub>(9,10,13,15,16)</sub> | (1,2,3,4) |
| 6861<sub>(9,12,13,15,16)</sub> | (1,2,3,4) |
| 6876<sub>(10,12,13,15,16)</sub> | (1,2,3,4) |
| 14877<sub>(9,10,12,13,15,16)</sub> | (1,2,3,4) |

### Group 2197

**Representative** 2453<sub>(9,10,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2198

**Representative** 2454<sub>(9,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2199

**Representative** 2458<sub>(9,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 2200

**Representative** 2459<sub>(9,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

</details>

<details>
<summary>Groups 2,201–2,300</summary>

### Group 2201

**Representative** 2461<sub>(9,10,15,16)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 2202

**Representative** 2462<sub>(9,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2465<sub>(9,11,12,16)</sub> | (1,2,3,4) |
| 2466<sub>(9,11,13,14)</sub> | (1,2,3,4) |
| 2479<sub>(9,13,14,16)</sub> | (1,2,3,4) |
| 2506<sub>(11,12,14,16)</sub> | (1,2,3,4) |
| 2513<sub>(12,13,14,16)</sub> | (1,2,3,4) |
| 6849<sub>(9,11,12,13,14)</sub> | (1,2,3,4) |
| 6851<sub>(9,11,12,13,16)</sub> | (1,2,3,4) |
| 6853<sub>(9,11,12,14,16)</sub> | (1,2,3,4) |
| 6856<sub>(9,11,13,14,16)</sub> | (1,2,3,4) |
| 6860<sub>(9,12,13,14,16)</sub> | (1,2,3,4) |
| 6880<sub>(11,12,13,14,16)</sub> | (1,2,3,4) |
| 14881<sub>(9,11,12,13,14,16)</sub> | (1,2,3,4) |

### Group 2203

**Representative** 2463<sub>(9,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2204

**Representative** 2464<sub>(9,11,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2205

**Representative** 2468<sub>(9,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 2206

**Representative** 2469<sub>(9,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2207

**Representative** 2470<sub>(9,11,14,16)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 2208

**Representative** 2472<sub>(9,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2209

**Representative** 2473<sub>(9,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2210

**Representative** 2474<sub>(9,12,13,16)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 2211

**Representative** 2475<sub>(9,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 2212

**Representative** 2476<sub>(9,12,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2213

**Representative** 2477<sub>(9,12,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2214

**Representative** 2478<sub>(9,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2215

**Representative** 2481<sub>(9,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2216

**Representative** 2482<sub>(10,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2217

**Representative** 2483<sub>(10,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 2484<sub>(10,11,12,15)</sub> | (1,2,3,4) |
| 2492<sub>(10,12,13,14)</sub> | (1,2,3,4) |
| 2498<sub>(10,13,14,15)</sub> | (1,2,3,4) |
| 2503<sub>(11,12,13,15)</sub> | (1,2,3,4) |
| 2508<sub>(11,13,14,15)</sub> | (1,2,3,4) |
| 6864<sub>(10,11,12,13,14)</sub> | (1,2,3,4) |
| 6865<sub>(10,11,12,13,15)</sub> | (1,2,3,4) |
| 6867<sub>(10,11,12,14,15)</sub> | (1,2,3,4) |
| 6870<sub>(10,11,13,14,15)</sub> | (1,2,3,4) |
| 6874<sub>(10,12,13,14,15)</sub> | (1,2,3,4) |
| 6879<sub>(11,12,13,14,15)</sub> | (1,2,3,4) |
| 14886<sub>(10,11,12,13,14,15)</sub> | (1,2,3,4) |

### Group 2218

**Representative** 2485<sub>(10,11,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2219

**Representative** 2486<sub>(10,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2220

**Representative** 2487<sub>(10,11,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2221

**Representative** 2488<sub>(10,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 28.

### Group 2222

**Representative** 2489<sub>(10,11,14,15)</sub>

*B* = 123, *P* = 123, *L* = 10.

### Group 2223

**Representative** 2490<sub>(10,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2224

**Representative** 2491<sub>(10,11,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2225

**Representative** 2493<sub>(10,12,13,15)</sub>

*B* = 123, *P* = 123, *L* = 5.

### Group 2226

**Representative** 2494<sub>(10,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2227

**Representative** 2495<sub>(10,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 13.

### Group 2228

**Representative** 2499<sub>(10,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2229

**Representative** 2500<sub>(10,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2230

**Representative** 2502<sub>(11,12,13,14)</sub>

*B* = 123, *P* = 124, *L* = 5.

### Group 2231

**Representative** 2504<sub>(11,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2232

**Representative** 2505<sub>(11,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 17.

### Group 2233

**Representative** 2509<sub>(11,13,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2234

**Representative** 2510<sub>(11,13,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

### Group 2235

**Representative** 2512<sub>(12,13,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 36.

### Group 2236

**Representative** 2515<sub>(12,14,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2237\*

**Representative** 2589<sub>(1,2,3,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2590<sub>(1,2,3,13,15)</sub> | (1,2,3,4) |
| 2877<sub>(1,2,13,14,15)</sub> | (1,2,3,4) |
| 3163<sub>(1,3,13,14,15)</sub> | (1,2,3,4) |
| 7167<sub>(1,2,3,13,14,15)</sub> | (1,2,3,4) |

### Group 2238\*

**Representative** 2593<sub>(1,2,3,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2594<sub>(1,2,3,15,16)</sub> | (1,2,3,4) |
| 2880<sub>(1,2,14,15,16)</sub> | (1,2,3,4) |
| 3166<sub>(1,3,14,15,16)</sub> | (1,2,3,4) |
| 7170<sub>(1,2,3,14,15,16)</sub> | (1,2,3,4) |

### Group 2239\*

**Representative** 2655<sub>(1,2,4,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 2659<sub>(1,2,4,14,16)</sub> | (1,2,3,4) |
| 2878<sub>(1,2,13,14,16)</sub> | (1,2,3,4) |
| 4385<sub>(2,4,13,14,16)</sub> | (1,2,3,4) |
| 7388<sub>(1,2,4,13,14,16)</sub> | (1,2,3,4) |

### Group 2240\*

**Representative** 2656<sub>(1,2,4,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2660<sub>(1,2,4,15,16)</sub> | (1,2,3,4) |
| 2879<sub>(1,2,13,15,16)</sub> | (1,2,3,4) |
| 4386<sub>(2,4,13,15,16)</sub> | (1,2,3,4) |
| 7389<sub>(1,2,4,13,15,16)</sub> | (1,2,3,4) |

### Group 2241\*

**Representative** 2701<sub>(1,2,5,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2704<sub>(1,2,5,11,15)</sub> | (1,2,3,4) |
| 2863<sub>(1,2,11,12,15)</sub> | (1,2,3,4) |
| 3534<sub>(1,5,11,12,15)</sub> | (1,2,3,4) |
| 7538<sub>(1,2,5,11,12,15)</sub> | (1,2,3,4) |

### Group 2242\*

**Representative** 2709<sub>(1,2,5,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2715<sub>(1,2,5,15,16)</sub> | (1,2,3,4) |
| 2876<sub>(1,2,12,15,16)</sub> | (1,2,3,4) |
| 3547<sub>(1,5,12,15,16)</sub> | (1,2,3,4) |
| 7551<sub>(1,2,5,12,15,16)</sub> | (1,2,3,4) |

### Group 2243\*

**Representative** 2746<sub>(1,2,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 2754<sub>(1,2,6,12,16)</sub> | (1,2,3,4) |
| 2864<sub>(1,2,11,12,16)</sub> | (1,2,3,4) |
| 4656<sub>(2,6,11,12,16)</sub> | (1,2,3,4) |
| 7659<sub>(1,2,6,11,12,16)</sub> | (1,2,3,4) |

### Group 2244\*

**Representative** 2749<sub>(1,2,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2760<sub>(1,2,6,15,16)</sub> | (1,2,3,4) |
| 2870<sub>(1,2,11,15,16)</sub> | (1,2,3,4) |
| 4662<sub>(2,6,11,15,16)</sub> | (1,2,3,4) |
| 7665<sub>(1,2,6,11,15,16)</sub> | (1,2,3,4) |

### Group 2245\*

**Representative** 2761<sub>(1,2,7,8,9)</sub>

*B* = 1235, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2767<sub>(1,2,7,8,15)</sub> | (1,2,3,4) |
| 2774<sub>(1,2,7,9,15)</sub> | (1,2,3,4) |
| 3677<sub>(1,7,8,9,15)</sub> | (1,2,3,4) |
| 7681<sub>(1,2,7,8,9,15)</sub> | (1,2,3,4) |

### Group 2246\*

**Representative** 2762<sub>(1,2,7,8,10)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 2768<sub>(1,2,7,8,16)</sub> | (1,2,3,4) |
| 2809<sub>(1,2,8,10,16)</sub> | (1,2,3,4) |
| 4685<sub>(2,7,8,10,16)</sub> | (1,2,3,4) |
| 7688<sub>(1,2,7,8,10,16)</sub> | (1,2,3,4) |

### Group 2247\*

**Representative** 2763<sub>(1,2,7,8,11)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2248\*

**Representative** 2764<sub>(1,2,7,8,12)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2249\*

**Representative** 2765<sub>(1,2,7,8,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2250\*

**Representative** 2766<sub>(1,2,7,8,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2251\*

**Representative** 2780<sub>(1,2,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2796<sub>(1,2,7,15,16)</sub> | (1,2,3,4) |
| 2860<sub>(1,2,10,15,16)</sub> | (1,2,3,4) |
| 4736<sub>(2,7,10,15,16)</sub> | (1,2,3,4) |
| 7739<sub>(1,2,7,10,15,16)</sub> | (1,2,3,4) |

### Group 2252\*

**Representative** 2782<sub>(1,2,7,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2253\*

**Representative** 2791<sub>(1,2,7,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2254\*

**Representative** 2803<sub>(1,2,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2824<sub>(1,2,8,15,16)</sub> | (1,2,3,4) |
| 2845<sub>(1,2,9,15,16)</sub> | (1,2,3,4) |
| 3776<sub>(1,8,9,15,16)</sub> | (1,2,3,4) |
| 7780<sub>(1,2,8,9,15,16)</sub> | (1,2,3,4) |

### Group 2255\*

**Representative** 2810<sub>(1,2,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2256\*

**Representative** 2819<sub>(1,2,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2257\*

**Representative** 2861<sub>(1,2,11,12,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2258\*

**Representative** 2862<sub>(1,2,11,12,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2259\*

**Representative** 2865<sub>(1,2,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2260\*

**Representative** 2871<sub>(1,2,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2261\*

**Representative** 2941<sub>(1,3,4,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 2945<sub>(1,3,4,14,16)</sub> | (1,2,3,4) |
| 3164<sub>(1,3,13,14,16)</sub> | (1,2,3,4) |
| 5100<sub>(3,4,13,14,16)</sub> | (1,2,3,4) |
| 8103<sub>(1,3,4,13,14,16)</sub> | (1,2,3,4) |

### Group 2262\*

**Representative** 2942<sub>(1,3,4,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 2946<sub>(1,3,4,15,16)</sub> | (1,2,3,4) |
| 3165<sub>(1,3,13,15,16)</sub> | (1,2,3,4) |
| 5101<sub>(3,4,13,15,16)</sub> | (1,2,3,4) |
| 8104<sub>(1,3,4,13,15,16)</sub> | (1,2,3,4) |

### Group 2263\*

**Representative** 2982<sub>(1,3,5,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 2984<sub>(1,3,5,10,14)</sub> | (1,2,3,4) |
| 3138<sub>(1,3,10,12,14)</sub> | (1,2,3,4) |
| 3523<sub>(1,5,10,12,14)</sub> | (1,2,3,4) |
| 8242<sub>(1,3,5,10,12,14)</sub> | (1,2,3,4) |

### Group 2264\*

**Representative** 2995<sub>(1,3,5,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 3000<sub>(1,3,5,14,16)</sub> | (1,2,3,4) |
| 3161<sub>(1,3,12,14,16)</sub> | (1,2,3,4) |
| 3546<sub>(1,5,12,14,16)</sub> | (1,2,3,4) |
| 8265<sub>(1,3,5,12,14,16)</sub> | (1,2,3,4) |

### Group 2265\*

**Representative** 3011<sub>(1,3,6,8,9)</sub>

*B* = 1235, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3016<sub>(1,3,6,8,14)</sub> | (1,2,3,4) |
| 3023<sub>(1,3,6,9,14)</sub> | (1,2,3,4) |
| 3592<sub>(1,6,8,9,14)</sub> | (1,2,3,4) |
| 8311<sub>(1,3,6,8,9,14)</sub> | (1,2,3,4) |

### Group 2266\*

**Representative** 3012<sub>(1,3,6,8,10)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2267\*

**Representative** 3013<sub>(1,3,6,8,11)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 3018<sub>(1,3,6,8,16)</sub> | (1,2,3,4) |
| 3100<sub>(1,3,8,11,16)</sub> | (1,2,3,4) |
| 5321<sub>(3,6,8,11,16)</sub> | (1,2,3,4) |
| 8324<sub>(1,3,6,8,11,16)</sub> | (1,2,3,4) |

### Group 2268\*

**Representative** 3014<sub>(1,3,6,8,12)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2269\*

**Representative** 3015<sub>(1,3,6,8,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2270\*

**Representative** 3017<sub>(1,3,6,8,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2271\*

**Representative** 3027<sub>(1,3,6,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2272\*

**Representative** 3034<sub>(1,3,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 3045<sub>(1,3,6,14,16)</sub> | (1,2,3,4) |
| 3155<sub>(1,3,11,14,16)</sub> | (1,2,3,4) |
| 5376<sub>(3,6,11,14,16)</sub> | (1,2,3,4) |
| 8379<sub>(1,3,6,11,14,16)</sub> | (1,2,3,4) |

### Group 2273\*

**Representative** 3042<sub>(1,3,6,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2274\*

**Representative** 3063<sub>(1,3,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 3076<sub>(1,3,7,12,16)</sub> | (1,2,3,4) |
| 3140<sub>(1,3,10,12,16)</sub> | (1,2,3,4) |
| 5445<sub>(3,7,10,12,16)</sub> | (1,2,3,4) |
| 8448<sub>(1,3,7,10,12,16)</sub> | (1,2,3,4) |

### Group 2275\*

**Representative** 3065<sub>(1,3,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3081<sub>(1,3,7,14,16)</sub> | (1,2,3,4) |
| 3145<sub>(1,3,10,14,16)</sub> | (1,2,3,4) |
| 5450<sub>(3,7,10,14,16)</sub> | (1,2,3,4) |
| 8453<sub>(1,3,7,10,14,16)</sub> | (1,2,3,4) |

### Group 2276\*

**Representative** 3089<sub>(1,3,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3109<sub>(1,3,8,14,16)</sub> | (1,2,3,4) |
| 3130<sub>(1,3,9,14,16)</sub> | (1,2,3,4) |
| 3775<sub>(1,8,9,14,16)</sub> | (1,2,3,4) |
| 8494<sub>(1,3,8,9,14,16)</sub> | (1,2,3,4) |

### Group 2277\*

**Representative** 3091<sub>(1,3,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2278\*

**Representative** 3106<sub>(1,3,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2279\*

**Representative** 3137<sub>(1,3,10,12,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2280\*

**Representative** 3139<sub>(1,3,10,12,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2281\*

**Representative** 3142<sub>(1,3,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2282\*

**Representative** 3158<sub>(1,3,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2283\*

**Representative** 3186<sub>(1,4,5,8,9)</sub>

*B* = 1235, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 3189<sub>(1,4,5,8,12)</sub> | (1,2,3,4) |
| 3196<sub>(1,4,5,9,12)</sub> | (1,2,3,4) |
| 3305<sub>(1,4,8,9,12)</sub> | (1,2,3,4) |
| 8684<sub>(1,4,5,8,9,12)</sub> | (1,2,3,4) |

### Group 2284\*

**Representative** 3187<sub>(1,4,5,8,10)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2285\*

**Representative** 3188<sub>(1,4,5,8,11)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2286\*

**Representative** 3190<sub>(1,4,5,8,13)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3193<sub>(1,4,5,8,16)</sub> | (1,2,3,4) |
| 3492<sub>(1,5,8,13,16)</sub> | (1,2,3,4) |
| 5703<sub>(4,5,8,13,16)</sub> | (1,2,3,4) |
| 8706<sub>(1,4,5,8,13,16)</sub> | (1,2,3,4) |

### Group 2287\*

**Representative** 3191<sub>(1,4,5,8,14)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2288\*

**Representative** 3192<sub>(1,4,5,8,15)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2289\*

**Representative** 3204<sub>(1,4,5,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2290\*

**Representative** 3210<sub>(1,4,5,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2291\*

**Representative** 3212<sub>(1,4,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 3215<sub>(1,4,5,12,16)</sub> | (1,2,3,4) |
| 3544<sub>(1,5,12,13,16)</sub> | (1,2,3,4) |
| 5755<sub>(4,5,12,13,16)</sub> | (1,2,3,4) |
| 8758<sub>(1,4,5,12,13,16)</sub> | (1,2,3,4) |

### Group 2292\*

**Representative** 3241<sub>(1,4,6,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2293\*

**Representative** 3243<sub>(1,4,6,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2294\*

**Representative** 3253<sub>(1,4,6,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2295\*

**Representative** 3256<sub>(1,4,6,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2296\*

**Representative** 3258<sub>(1,4,6,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2297\*

**Representative** 3263<sub>(1,4,6,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2298\*

**Representative** 3277<sub>(1,4,7,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2299\*

**Representative** 3280<sub>(1,4,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2300\*

**Representative** 3284<sub>(1,4,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

</details>

<details>
<summary>Groups 2,301–2,400</summary>

### Group 2301\*

**Representative** 3287<sub>(1,4,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2302\*

**Representative** 3295<sub>(1,4,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2303\*

**Representative** 3299<sub>(1,4,7,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2304\*

**Representative** 3306<sub>(1,4,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3309<sub>(1,4,8,9,16)</sub> | (1,2,3,4) |
| 3773<sub>(1,8,9,13,16)</sub> | (1,2,3,4) |
| 5984<sub>(4,8,9,13,16)</sub> | (1,2,3,4) |
| 8987<sub>(1,4,8,9,13,16)</sub> | (1,2,3,4) |

### Group 2305\*

**Representative** 3313<sub>(1,4,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2306\*

**Representative** 3319<sub>(1,4,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2307\*

**Representative** 3342<sub>(1,4,9,12,13)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3345<sub>(1,4,9,12,16)</sub> | (1,2,3,4) |
| 3839<sub>(1,9,12,13,16)</sub> | (1,2,3,4) |
| 6050<sub>(4,9,12,13,16)</sub> | (1,2,3,4) |
| 9053<sub>(1,4,9,12,13,16)</sub> | (1,2,3,4) |

### Group 2308\*

**Representative** 3343<sub>(1,4,9,12,14)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2309\*

**Representative** 3344<sub>(1,4,9,12,15)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2310\*

**Representative** 3363<sub>(1,4,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2311\*

**Representative** 3373<sub>(1,4,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2312\*

**Representative** 3417<sub>(1,5,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3425<sub>(1,5,6,12,16)</sub> | (1,2,3,4) |
| 3535<sub>(1,5,11,12,16)</sub> | (1,2,3,4) |
| 6196<sub>(5,6,11,12,16)</sub> | (1,2,3,4) |
| 9199<sub>(1,5,6,11,12,16)</sub> | (1,2,3,4) |

### Group 2313\*

**Representative** 3420<sub>(1,5,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 3431<sub>(1,5,6,15,16)</sub> | (1,2,3,4) |
| 3541<sub>(1,5,11,15,16)</sub> | (1,2,3,4) |
| 6202<sub>(5,6,11,15,16)</sub> | (1,2,3,4) |
| 9205<sub>(1,5,6,11,15,16)</sub> | (1,2,3,4) |

### Group 2314\*

**Representative** 3448<sub>(1,5,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3461<sub>(1,5,7,12,16)</sub> | (1,2,3,4) |
| 3525<sub>(1,5,10,12,16)</sub> | (1,2,3,4) |
| 6270<sub>(5,7,10,12,16)</sub> | (1,2,3,4) |
| 9273<sub>(1,5,7,10,12,16)</sub> | (1,2,3,4) |

### Group 2315\*

**Representative** 3450<sub>(1,5,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 3466<sub>(1,5,7,14,16)</sub> | (1,2,3,4) |
| 3530<sub>(1,5,10,14,16)</sub> | (1,2,3,4) |
| 6275<sub>(5,7,10,14,16)</sub> | (1,2,3,4) |
| 9278<sub>(1,5,7,10,14,16)</sub> | (1,2,3,4) |

### Group 2316\*

**Representative** 3474<sub>(1,5,8,9,16)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3489<sub>(1,5,8,12,16)</sub> | (1,2,3,4) |
| 3510<sub>(1,5,9,12,16)</sub> | (1,2,3,4) |
| 3770<sub>(1,8,9,12,16)</sub> | (1,2,3,4) |
| 9314<sub>(1,5,8,9,12,16)</sub> | (1,2,3,4) |

### Group 2317\*

**Representative** 3478<sub>(1,5,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2318\*

**Representative** 3484<sub>(1,5,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2319\*

**Representative** 3519<sub>(1,5,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2320\*

**Representative** 3520<sub>(1,5,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2321\*

**Representative** 3529<sub>(1,5,10,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2322\*

**Representative** 3539<sub>(1,5,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2323\*

**Representative** 3564<sub>(1,6,7,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2324\*

**Representative** 3565<sub>(1,6,7,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2325\*

**Representative** 3567<sub>(1,6,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2326\*

**Representative** 3572<sub>(1,6,7,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2327\*

**Representative** 3577<sub>(1,6,7,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2328\*

**Representative** 3585<sub>(1,6,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2329\*

**Representative** 3589<sub>(1,6,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3594<sub>(1,6,8,9,16)</sub> | (1,2,3,4) |
| 3766<sub>(1,8,9,11,16)</sub> | (1,2,3,4) |
| 6517<sub>(6,8,9,11,16)</sub> | (1,2,3,4) |
| 9520<sub>(1,6,8,9,11,16)</sub> | (1,2,3,4) |

### Group 2330\*

**Representative** 3596<sub>(1,6,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2331\*

**Representative** 3611<sub>(1,6,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2332\*

**Representative** 3624<sub>(1,6,9,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3635<sub>(1,6,9,14,16)</sub> | (1,2,3,4) |
| 3835<sub>(1,9,11,14,16)</sub> | (1,2,3,4) |
| 6586<sub>(6,9,11,14,16)</sub> | (1,2,3,4) |
| 9589<sub>(1,6,9,11,14,16)</sub> | (1,2,3,4) |

### Group 2333\*

**Representative** 3628<sub>(1,6,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2334\*

**Representative** 3634<sub>(1,6,9,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2335\*

**Representative** 3641<sub>(1,6,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2336\*

**Representative** 3658<sub>(1,6,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2337\*

**Representative** 3672<sub>(1,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 3678<sub>(1,7,8,9,16)</sub> | (1,2,3,4) |
| 3761<sub>(1,8,9,10,16)</sub> | (1,2,3,4) |
| 6638<sub>(7,8,9,10,16)</sub> | (1,2,3,4) |
| 9641<sub>(1,7,8,9,10,16)</sub> | (1,2,3,4) |

### Group 2338\*

**Representative** 3685<sub>(1,7,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2339\*

**Representative** 3694<sub>(1,7,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2340\*

**Representative** 3704<sub>(1,7,9,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3720<sub>(1,7,9,15,16)</sub> | (1,2,3,4) |
| 3826<sub>(1,9,10,15,16)</sub> | (1,2,3,4) |
| 6703<sub>(7,9,10,15,16)</sub> | (1,2,3,4) |
| 9706<sub>(1,7,9,10,15,16)</sub> | (1,2,3,4) |

### Group 2341\*

**Representative** 3713<sub>(1,7,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2342\*

**Representative** 3718<sub>(1,7,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2343\*

**Representative** 3725<sub>(1,7,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2344\*

**Representative** 3732<sub>(1,7,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2345\*

**Representative** 3854<sub>(1,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2346\*

**Representative** 3858<sub>(1,10,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2347\*

**Representative** 3867<sub>(1,11,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2348\*

**Representative** 3942<sub>(2,3,4,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3943<sub>(2,3,4,13,15)</sub> | (1,2,3,4) |
| 4384<sub>(2,4,13,14,15)</sub> | (1,2,3,4) |
| 5099<sub>(3,4,13,14,15)</sub> | (1,2,3,4) |
| 10104<sub>(2,3,4,13,14,15)</sub> | (1,2,3,4) |

### Group 2349\*

**Representative** 3946<sub>(2,3,4,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 3947<sub>(2,3,4,15,16)</sub> | (1,2,3,4) |
| 4387<sub>(2,4,14,15,16)</sub> | (1,2,3,4) |
| 5102<sub>(3,4,14,15,16)</sub> | (1,2,3,4) |
| 10107<sub>(2,3,4,14,15,16)</sub> | (1,2,3,4) |

### Group 2350\*

**Representative** 3982<sub>(2,3,5,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2351\*

**Representative** 3984<sub>(2,3,5,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2352\*

**Representative** 3989<sub>(2,3,5,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2353\*

**Representative** 3994<sub>(2,3,5,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2354\*

**Representative** 3995<sub>(2,3,5,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2355\*

**Representative** 4000<sub>(2,3,5,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2356\*

**Representative** 4004<sub>(2,3,6,7,9)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2357\*

**Representative** 4005<sub>(2,3,6,7,10)</sub>

*B* = 1235, *P* = 1234, *L* = 43.

| Member | $\tau$ |
|:---|:---:|
| 4006<sub>(2,3,6,7,11)</sub> | (1,2,3,4) |
| 4027<sub>(2,3,6,10,11)</sub> | (1,2,3,4) |
| 4063<sub>(2,3,7,10,11)</sub> | (1,2,3,4) |
| 10288<sub>(2,3,6,7,10,11)</sub> | (1,2,3,4) |

### Group 2358\*

**Representative** 4007<sub>(2,3,6,7,12)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2359\*

**Representative** 4008<sub>(2,3,6,7,13)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2360\*

**Representative** 4009<sub>(2,3,6,7,14)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4010<sub>(2,3,6,7,15)</sub> | (1,2,3,4) |
| 4586<sub>(2,6,7,14,15)</sub> | (1,2,3,4) |
| 5301<sub>(3,6,7,14,15)</sub> | (1,2,3,4) |
| 10306<sub>(2,3,6,7,14,15)</sub> | (1,2,3,4) |

### Group 2361\*

**Representative** 4011<sub>(2,3,6,7,16)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2362\*

**Representative** 4023<sub>(2,3,6,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2363\*

**Representative** 4035<sub>(2,3,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4036<sub>(2,3,6,11,15)</sub> | (1,2,3,4) |
| 4660<sub>(2,6,11,14,15)</sub> | (1,2,3,4) |
| 5375<sub>(3,6,11,14,15)</sub> | (1,2,3,4) |
| 10380<sub>(2,3,6,11,14,15)</sub> | (1,2,3,4) |

### Group 2364\*

**Representative** 4041<sub>(2,3,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2365\*

**Representative** 4059<sub>(2,3,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2366\*

**Representative** 4066<sub>(2,3,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4067<sub>(2,3,7,10,15)</sub> | (1,2,3,4) |
| 4734<sub>(2,7,10,14,15)</sub> | (1,2,3,4) |
| 5449<sub>(3,7,10,14,15)</sub> | (1,2,3,4) |
| 10454<sub>(2,3,7,10,14,15)</sub> | (1,2,3,4) |

### Group 2367\*

**Representative** 4077<sub>(2,3,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2368\*

**Representative** 4088<sub>(2,3,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2369\*

**Representative** 4089<sub>(2,3,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2370\*

**Representative** 4091<sub>(2,3,8,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2371\*

**Representative** 4096<sub>(2,3,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2372\*

**Representative** 4101<sub>(2,3,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2373\*

**Representative** 4109<sub>(2,3,8,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2374\*

**Representative** 4130<sub>(2,3,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2375\*

**Representative** 4134<sub>(2,3,10,11,13)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2376\*

**Representative** 4135<sub>(2,3,10,11,14)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4136<sub>(2,3,10,11,15)</sub> | (1,2,3,4) |
| 4855<sub>(2,10,11,14,15)</sub> | (1,2,3,4) |
| 5570<sub>(3,10,11,14,15)</sub> | (1,2,3,4) |
| 10575<sub>(2,3,10,11,14,15)</sub> | (1,2,3,4) |

### Group 2377\*

**Representative** 4137<sub>(2,3,10,11,16)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2378\*

**Representative** 4161<sub>(2,3,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2379\*

**Representative** 4179<sub>(2,4,5,7,9)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2380\*

**Representative** 4180<sub>(2,4,5,7,10)</sub>

*B* = 1235, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4183<sub>(2,4,5,7,13)</sub> | (1,2,3,4) |
| 4204<sub>(2,4,5,10,13)</sub> | (1,2,3,4) |
| 4450<sub>(2,5,7,10,13)</sub> | (1,2,3,4) |
| 10665<sub>(2,4,5,7,10,13)</sub> | (1,2,3,4) |

### Group 2381\*

**Representative** 4181<sub>(2,4,5,7,11)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2382\*

**Representative** 4182<sub>(2,4,5,7,12)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 4185<sub>(2,4,5,7,15)</sub> | (1,2,3,4) |
| 4296<sub>(2,4,7,12,15)</sub> | (1,2,3,4) |
| 5671<sub>(4,5,7,12,15)</sub> | (1,2,3,4) |
| 10676<sub>(2,4,5,7,12,15)</sub> | (1,2,3,4) |

### Group 2383\*

**Representative** 4184<sub>(2,4,5,7,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2384\*

**Representative** 4186<sub>(2,4,5,7,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2385\*

**Representative** 4196<sub>(2,4,5,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2386\*

**Representative** 4213<sub>(2,4,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4218<sub>(2,4,5,13,15)</sub> | (1,2,3,4) |
| 4379<sub>(2,4,12,13,15)</sub> | (1,2,3,4) |
| 5754<sub>(4,5,12,13,15)</sub> | (1,2,3,4) |
| 10759<sub>(2,4,5,12,13,15)</sub> | (1,2,3,4) |

### Group 2387\*

**Representative** 4221<sub>(2,4,5,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2388\*

**Representative** 4241<sub>(2,4,6,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4243<sub>(2,4,6,9,13)</sub> | (1,2,3,4) |
| 4339<sub>(2,4,9,11,13)</sub> | (1,2,3,4) |
| 4624<sub>(2,6,9,11,13)</sub> | (1,2,3,4) |
| 10839<sub>(2,4,6,9,11,13)</sub> | (1,2,3,4) |

### Group 2389\*

**Representative** 4256<sub>(2,4,6,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4263<sub>(2,4,6,13,15)</sub> | (1,2,3,4) |
| 4373<sub>(2,4,11,13,15)</sub> | (1,2,3,4) |
| 4658<sub>(2,6,11,13,15)</sub> | (1,2,3,4) |
| 10873<sub>(2,4,6,11,13,15)</sub> | (1,2,3,4) |

### Group 2390\*

**Representative** 4277<sub>(2,4,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2391\*

**Representative** 4287<sub>(2,4,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4299<sub>(2,4,7,13,15)</sub> | (1,2,3,4) |
| 4363<sub>(2,4,10,13,15)</sub> | (1,2,3,4) |
| 4732<sub>(2,7,10,13,15)</sub> | (1,2,3,4) |
| 10947<sub>(2,4,7,10,13,15)</sub> | (1,2,3,4) |

### Group 2392\*

**Representative** 4302<sub>(2,4,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2393\*

**Representative** 4305<sub>(2,4,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 4320<sub>(2,4,8,11,15)</sub> | (1,2,3,4) |
| 4341<sub>(2,4,9,11,15)</sub> | (1,2,3,4) |
| 5976<sub>(4,8,9,11,15)</sub> | (1,2,3,4) |
| 10981<sub>(2,4,8,9,11,15)</sub> | (1,2,3,4) |

### Group 2394\*

**Representative** 4307<sub>(2,4,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4327<sub>(2,4,8,13,15)</sub> | (1,2,3,4) |
| 4348<sub>(2,4,9,13,15)</sub> | (1,2,3,4) |
| 5983<sub>(4,8,9,13,15)</sub> | (1,2,3,4) |
| 10988<sub>(2,4,8,9,13,15)</sub> | (1,2,3,4) |

### Group 2395\*

**Representative** 4340<sub>(2,4,9,11,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2396\*

**Representative** 4342<sub>(2,4,9,11,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2397\*

**Representative** 4351<sub>(2,4,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2398\*

**Representative** 4376<sub>(2,4,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2399\*

**Representative** 4418<sub>(2,5,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4421<sub>(2,5,6,11,15)</sub> | (1,2,3,4) |
| 4655<sub>(2,6,11,12,15)</sub> | (1,2,3,4) |
| 6195<sub>(5,6,11,12,15)</sub> | (1,2,3,4) |
| 11200<sub>(2,5,6,11,12,15)</sub> | (1,2,3,4) |

### Group 2400\*

**Representative** 4426<sub>(2,5,6,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4432<sub>(2,5,6,15,16)</sub> | (1,2,3,4) |
| 4668<sub>(2,6,12,15,16)</sub> | (1,2,3,4) |
| 6208<sub>(5,6,12,15,16)</sub> | (1,2,3,4) |
| 11213<sub>(2,5,6,12,15,16)</sub> | (1,2,3,4) |

</details>

<details>
<summary>Groups 2,401–2,500</summary>

### Group 2401\*

**Representative** 4442<sub>(2,5,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2402\*

**Representative** 4449<sub>(2,5,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4452<sub>(2,5,7,10,15)</sub> | (1,2,3,4) |
| 4729<sub>(2,7,10,12,15)</sub> | (1,2,3,4) |
| 6269<sub>(5,7,10,12,15)</sub> | (1,2,3,4) |
| 11274<sub>(2,5,7,10,12,15)</sub> | (1,2,3,4) |

### Group 2403\*

**Representative** 4467<sub>(2,5,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2404\*

**Representative** 4471<sub>(2,5,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2405\*

**Representative** 4474<sub>(2,5,8,9,15)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2406\*

**Representative** 4478<sub>(2,5,8,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2407\*

**Representative** 4481<sub>(2,5,8,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2408\*

**Representative** 4489<sub>(2,5,8,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2409\*

**Representative** 4493<sub>(2,5,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2410\*

**Representative** 4510<sub>(2,5,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2411\*

**Representative** 4519<sub>(2,5,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2412\*

**Representative** 4523<sub>(2,5,10,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4528<sub>(2,5,10,13,15)</sub> | (1,2,3,4) |
| 4859<sub>(2,10,12,13,15)</sub> | (1,2,3,4) |
| 6399<sub>(5,10,12,13,15)</sub> | (1,2,3,4) |
| 11404<sub>(2,5,10,12,13,15)</sub> | (1,2,3,4) |

### Group 2413\*

**Representative** 4529<sub>(2,5,10,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2414\*

**Representative** 4546<sub>(2,5,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2415\*

**Representative** 4564<sub>(2,6,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2416\*

**Representative** 4572<sub>(2,6,7,10,15)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4577<sub>(2,6,7,11,15)</sub> | (1,2,3,4) |
| 4641<sub>(2,6,10,11,15)</sub> | (1,2,3,4) |
| 4725<sub>(2,7,10,11,15)</sub> | (1,2,3,4) |
| 11480<sub>(2,6,7,10,11,15)</sub> | (1,2,3,4) |

### Group 2417\*

**Representative** 4582<sub>(2,6,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2418\*

**Representative** 4590<sub>(2,6,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4605<sub>(2,6,8,11,15)</sub> | (1,2,3,4) |
| 4626<sub>(2,6,9,11,15)</sub> | (1,2,3,4) |
| 6516<sub>(6,8,9,11,15)</sub> | (1,2,3,4) |
| 11521<sub>(2,6,8,9,11,15)</sub> | (1,2,3,4) |

### Group 2419\*

**Representative** 4592<sub>(2,6,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 4612<sub>(2,6,8,13,15)</sub> | (1,2,3,4) |
| 4633<sub>(2,6,9,13,15)</sub> | (1,2,3,4) |
| 6523<sub>(6,8,9,13,15)</sub> | (1,2,3,4) |
| 11528<sub>(2,6,8,9,13,15)</sub> | (1,2,3,4) |

### Group 2420\*

**Representative** 4628<sub>(2,6,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2421\*

**Representative** 4631<sub>(2,6,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2422\*

**Representative** 4634<sub>(2,6,9,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2423\*

**Representative** 4665<sub>(2,6,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2424\*

**Representative** 4673<sub>(2,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 4684<sub>(2,7,8,10,15)</sub> | (1,2,3,4) |
| 4705<sub>(2,7,9,10,15)</sub> | (1,2,3,4) |
| 6637<sub>(7,8,9,10,15)</sub> | (1,2,3,4) |
| 11642<sub>(2,7,8,9,10,15)</sub> | (1,2,3,4) |

### Group 2425\*

**Representative** 4686<sub>(2,7,8,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2426\*

**Representative** 4695<sub>(2,7,8,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2427\*

**Representative** 4762<sub>(2,8,9,10,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 4792<sub>(2,8,10,15,16)</sub> | (1,2,3,4) |
| 4827<sub>(2,9,10,15,16)</sub> | (1,2,3,4) |
| 6773<sub>(8,9,10,15,16)</sub> | (1,2,3,4) |
| 11778<sub>(2,8,9,10,15,16)</sub> | (1,2,3,4) |

### Group 2428\*

**Representative** 4770<sub>(2,8,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2429\*

**Representative** 4775<sub>(2,8,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2430\*

**Representative** 4782<sub>(2,8,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2431\*

**Representative** 4789<sub>(2,8,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2432\*

**Representative** 4836<sub>(2,9,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2433\*

**Representative** 4840<sub>(2,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2434\*

**Representative** 4868<sub>(2,11,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2435\*

**Representative** 4885<sub>(3,4,5,6,9)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2436\*

**Representative** 4886<sub>(3,4,5,6,10)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2437\*

**Representative** 4887<sub>(3,4,5,6,11)</sub>

*B* = 1235, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4889<sub>(3,4,5,6,13)</sub> | (1,2,3,4) |
| 4924<sub>(3,4,5,11,13)</sub> | (1,2,3,4) |
| 5134<sub>(3,5,6,11,13)</sub> | (1,2,3,4) |
| 11921<sub>(3,4,5,6,11,13)</sub> | (1,2,3,4) |

### Group 2438\*

**Representative** 4888<sub>(3,4,5,6,12)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 4890<sub>(3,4,5,6,14)</sub> | (1,2,3,4) |
| 4974<sub>(3,4,6,12,14)</sub> | (1,2,3,4) |
| 5634<sub>(4,5,6,12,14)</sub> | (1,2,3,4) |
| 11926<sub>(3,4,5,6,12,14)</sub> | (1,2,3,4) |

### Group 2439\*

**Representative** 4891<sub>(3,4,5,6,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2440\*

**Representative** 4892<sub>(3,4,5,6,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2441\*

**Representative** 4910<sub>(3,4,5,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2442\*

**Representative** 4928<sub>(3,4,5,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4932<sub>(3,4,5,13,14)</sub> | (1,2,3,4) |
| 5093<sub>(3,4,12,13,14)</sub> | (1,2,3,4) |
| 5753<sub>(4,5,12,13,14)</sub> | (1,2,3,4) |
| 12045<sub>(3,4,5,12,13,14)</sub> | (1,2,3,4) |

### Group 2443\*

**Representative** 4937<sub>(3,4,5,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2444\*

**Representative** 4955<sub>(3,4,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2445\*

**Representative** 4970<sub>(3,4,6,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 4977<sub>(3,4,6,13,14)</sub> | (1,2,3,4) |
| 5087<sub>(3,4,11,13,14)</sub> | (1,2,3,4) |
| 5372<sub>(3,6,11,13,14)</sub> | (1,2,3,4) |
| 12159<sub>(3,4,6,11,13,14)</sub> | (1,2,3,4) |

### Group 2446\*

**Representative** 4982<sub>(3,4,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2447\*

**Representative** 4991<sub>(3,4,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 4994<sub>(3,4,7,9,13)</sub> | (1,2,3,4) |
| 5049<sub>(3,4,9,10,13)</sub> | (1,2,3,4) |
| 5418<sub>(3,7,9,10,13)</sub> | (1,2,3,4) |
| 12205<sub>(3,4,7,9,10,13)</sub> | (1,2,3,4) |

### Group 2448\*

**Representative** 5001<sub>(3,4,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 5013<sub>(3,4,7,13,14)</sub> | (1,2,3,4) |
| 5077<sub>(3,4,10,13,14)</sub> | (1,2,3,4) |
| 5446<sub>(3,7,10,13,14)</sub> | (1,2,3,4) |
| 12233<sub>(3,4,7,10,13,14)</sub> | (1,2,3,4) |

### Group 2449\*

**Representative** 5019<sub>(3,4,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 5029<sub>(3,4,8,10,14)</sub> | (1,2,3,4) |
| 5050<sub>(3,4,9,10,14)</sub> | (1,2,3,4) |
| 5970<sub>(4,8,9,10,14)</sub> | (1,2,3,4) |
| 12262<sub>(3,4,8,9,10,14)</sub> | (1,2,3,4) |

### Group 2450\*

**Representative** 5022<sub>(3,4,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 5041<sub>(3,4,8,13,14)</sub> | (1,2,3,4) |
| 5062<sub>(3,4,9,13,14)</sub> | (1,2,3,4) |
| 5982<sub>(4,8,9,13,14)</sub> | (1,2,3,4) |
| 12274<sub>(3,4,8,9,13,14)</sub> | (1,2,3,4) |

### Group 2451\*

**Representative** 5051<sub>(3,4,9,10,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2452\*

**Representative** 5052<sub>(3,4,9,10,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2453\*

**Representative** 5067<sub>(3,4,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2454\*

**Representative** 5082<sub>(3,4,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2455\*

**Representative** 5120<sub>(3,5,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2456\*

**Representative** 5133<sub>(3,5,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 5135<sub>(3,5,6,11,14)</sub> | (1,2,3,4) |
| 5369<sub>(3,6,11,12,14)</sub> | (1,2,3,4) |
| 6194<sub>(5,6,11,12,14)</sub> | (1,2,3,4) |
| 12486<sub>(3,5,6,11,12,14)</sub> | (1,2,3,4) |

### Group 2457\*

**Representative** 5147<sub>(3,5,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2458\*

**Representative** 5164<sub>(3,5,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5166<sub>(3,5,7,10,14)</sub> | (1,2,3,4) |
| 5443<sub>(3,7,10,12,14)</sub> | (1,2,3,4) |
| 6268<sub>(5,7,10,12,14)</sub> | (1,2,3,4) |
| 12560<sub>(3,5,7,10,12,14)</sub> | (1,2,3,4) |

### Group 2459\*

**Representative** 5177<sub>(3,5,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5182<sub>(3,5,7,14,16)</sub> | (1,2,3,4) |
| 5466<sub>(3,7,12,14,16)</sub> | (1,2,3,4) |
| 6291<sub>(5,7,12,14,16)</sub> | (1,2,3,4) |
| 12583<sub>(3,5,7,12,14,16)</sub> | (1,2,3,4) |

### Group 2460\*

**Representative** 5186<sub>(3,5,8,9,12)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

### Group 2461\*

**Representative** 5188<sub>(3,5,8,9,14)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2462\*

**Representative** 5198<sub>(3,5,8,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2463\*

**Representative** 5201<sub>(3,5,8,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2464\*

**Representative** 5203<sub>(3,5,8,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2465\*

**Representative** 5208<sub>(3,5,8,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2466\*

**Representative** 5224<sub>(3,5,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2467\*

**Representative** 5234<sub>(3,5,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2468\*

**Representative** 5248<sub>(3,5,11,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5252<sub>(3,5,11,13,14)</sub> | (1,2,3,4) |
| 5583<sub>(3,11,12,13,14)</sub> | (1,2,3,4) |
| 6408<sub>(5,11,12,13,14)</sub> | (1,2,3,4) |
| 12700<sub>(3,5,11,12,13,14)</sub> | (1,2,3,4) |

### Group 2469\*

**Representative** 5254<sub>(3,5,11,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2470\*

**Representative** 5261<sub>(3,5,12,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2471\*

**Representative** 5279<sub>(3,6,7,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2472\*

**Representative** 5286<sub>(3,6,7,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5291<sub>(3,6,7,11,14)</sub> | (1,2,3,4) |
| 5355<sub>(3,6,10,11,14)</sub> | (1,2,3,4) |
| 5439<sub>(3,7,10,11,14)</sub> | (1,2,3,4) |
| 12766<sub>(3,6,7,10,11,14)</sub> | (1,2,3,4) |

### Group 2473\*

**Representative** 5297<sub>(3,6,7,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2474\*

**Representative** 5305<sub>(3,6,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5319<sub>(3,6,8,11,14)</sub> | (1,2,3,4) |
| 5340<sub>(3,6,9,11,14)</sub> | (1,2,3,4) |
| 6515<sub>(6,8,9,11,14)</sub> | (1,2,3,4) |
| 12807<sub>(3,6,8,9,11,14)</sub> | (1,2,3,4) |

### Group 2475\*

**Representative** 5312<sub>(3,6,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2476\*

**Representative** 5327<sub>(3,6,8,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2477\*

**Representative** 5388<sub>(3,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 5398<sub>(3,7,8,10,14)</sub> | (1,2,3,4) |
| 5419<sub>(3,7,9,10,14)</sub> | (1,2,3,4) |
| 6636<sub>(7,8,9,10,14)</sub> | (1,2,3,4) |
| 12928<sub>(3,7,8,9,10,14)</sub> | (1,2,3,4) |

### Group 2478\*

**Representative** 5391<sub>(3,7,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 5410<sub>(3,7,8,13,14)</sub> | (1,2,3,4) |
| 5431<sub>(3,7,9,13,14)</sub> | (1,2,3,4) |
| 6648<sub>(7,8,9,13,14)</sub> | (1,2,3,4) |
| 12940<sub>(3,7,8,9,13,14)</sub> | (1,2,3,4) |

### Group 2479\*

**Representative** 5427<sub>(3,7,9,12,13)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2480\*

**Representative** 5430<sub>(3,7,9,12,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2481\*

**Representative** 5433<sub>(3,7,9,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2482\*

**Representative** 5464<sub>(3,7,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2483\*

**Representative** 5482<sub>(3,8,9,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 5516<sub>(3,8,11,14,16)</sub> | (1,2,3,4) |
| 5551<sub>(3,9,11,14,16)</sub> | (1,2,3,4) |
| 6782<sub>(8,9,11,14,16)</sub> | (1,2,3,4) |
| 13074<sub>(3,8,9,11,14,16)</sub> | (1,2,3,4) |

### Group 2484\*

**Representative** 5484<sub>(3,8,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2485\*

**Representative** 5490<sub>(3,8,9,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2486\*

**Representative** 5497<sub>(3,8,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2487\*

**Representative** 5514<sub>(3,8,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2488\*

**Representative** 5542<sub>(3,9,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2489\*

**Representative** 5555<sub>(3,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2490\*

**Representative** 5574<sub>(3,10,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2491\*

**Representative** 5615<sub>(4,5,6,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2492\*

**Representative** 5628<sub>(4,5,6,11,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5633<sub>(4,5,6,12,13)</sub> | (1,2,3,4) |
| 5743<sub>(4,5,11,12,13)</sub> | (1,2,3,4) |
| 6193<sub>(5,6,11,12,13)</sub> | (1,2,3,4) |
| 13277<sub>(4,5,6,11,12,13)</sub> | (1,2,3,4) |

### Group 2493\*

**Representative** 5642<sub>(4,5,6,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2494\*

**Representative** 5652<sub>(4,5,7,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2495\*

**Representative** 5659<sub>(4,5,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5669<sub>(4,5,7,12,13)</sub> | (1,2,3,4) |
| 5733<sub>(4,5,10,12,13)</sub> | (1,2,3,4) |
| 6267<sub>(5,7,10,12,13)</sub> | (1,2,3,4) |
| 13351<sub>(4,5,7,10,12,13)</sub> | (1,2,3,4) |

### Group 2496\*

**Representative** 5677<sub>(4,5,7,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2497\*

**Representative** 5682<sub>(4,5,8,9,13)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5697<sub>(4,5,8,12,13)</sub> | (1,2,3,4) |
| 5718<sub>(4,5,9,12,13)</sub> | (1,2,3,4) |
| 5978<sub>(4,8,9,12,13)</sub> | (1,2,3,4) |
| 13392<sub>(4,5,8,9,12,13)</sub> | (1,2,3,4) |

### Group 2498\*

**Representative** 5689<sub>(4,5,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2499\*

**Representative** 5695<sub>(4,5,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 23.

### Group 2500\*

**Representative** 5778<sub>(4,6,7,10,11)</sub>

*B* = 1234, *P* = 1234, *L* = 53.

</details>

<details>
<summary>Groups 2,501–2,600</summary>

### Group 2501\*

**Representative** 5780<sub>(4,6,7,10,13)</sub>

*B* = 1234, *P* = 1234, *L* = 54.

### Group 2502\*

**Representative** 5785<sub>(4,6,7,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2503\*

**Representative** 5790<sub>(4,6,7,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2504\*

**Representative** 5791<sub>(4,6,7,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 45.

### Group 2505\*

**Representative** 5796<sub>(4,6,7,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2506\*

**Representative** 5800<sub>(4,6,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5802<sub>(4,6,8,9,13)</sub> | (1,2,3,4) |
| 5974<sub>(4,8,9,11,13)</sub> | (1,2,3,4) |
| 6514<sub>(6,8,9,11,13)</sub> | (1,2,3,4) |
| 13598<sub>(4,6,8,9,11,13)</sub> | (1,2,3,4) |

### Group 2507\*

**Representative** 5815<sub>(4,6,8,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5822<sub>(4,6,8,13,15)</sub> | (1,2,3,4) |
| 6008<sub>(4,8,11,13,15)</sub> | (1,2,3,4) |
| 6548<sub>(6,8,11,13,15)</sub> | (1,2,3,4) |
| 13632<sub>(4,6,8,11,13,15)</sub> | (1,2,3,4) |

### Group 2508\*

**Representative** 5839<sub>(4,6,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2509\*

**Representative** 5849<sub>(4,6,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 55.

### Group 2510\*

**Representative** 5864<sub>(4,6,11,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 5873<sub>(4,6,12,13,14)</sub> | (1,2,3,4) |
| 6078<sub>(4,11,12,13,14)</sub> | (1,2,3,4) |
| 6618<sub>(6,11,12,13,14)</sub> | (1,2,3,4) |
| 13702<sub>(4,6,11,12,13,14)</sub> | (1,2,3,4) |

### Group 2511\*

**Representative** 5869<sub>(4,6,11,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2512\*

**Representative** 5876<sub>(4,6,12,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 42.

### Group 2513\*

**Representative** 5883<sub>(4,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5886<sub>(4,7,8,9,13)</sub> | (1,2,3,4) |
| 5969<sub>(4,8,9,10,13)</sub> | (1,2,3,4) |
| 6635<sub>(7,8,9,10,13)</sub> | (1,2,3,4) |
| 13719<sub>(4,7,8,9,10,13)</sub> | (1,2,3,4) |

### Group 2514\*

**Representative** 5893<sub>(4,7,8,10,14)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 5905<sub>(4,7,8,13,14)</sub> | (1,2,3,4) |
| 5997<sub>(4,8,10,13,14)</sub> | (1,2,3,4) |
| 6663<sub>(7,8,10,13,14)</sub> | (1,2,3,4) |
| 13747<sub>(4,7,8,10,13,14)</sub> | (1,2,3,4) |

### Group 2515\*

**Representative** 5924<sub>(4,7,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2516\*

**Representative** 5933<sub>(4,7,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 56.

### Group 2517\*

**Representative** 5939<sub>(4,7,10,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 5958<sub>(4,7,12,13,15)</sub> | (1,2,3,4) |
| 6069<sub>(4,10,12,13,15)</sub> | (1,2,3,4) |
| 6735<sub>(7,10,12,13,15)</sub> | (1,2,3,4) |
| 13819<sub>(4,7,10,12,13,15)</sub> | (1,2,3,4) |

### Group 2518\*

**Representative** 5943<sub>(4,7,10,13,16)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2519\*

**Representative** 5960<sub>(4,7,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 42.

### Group 2520\*

**Representative** 5990<sub>(4,8,10,11,14)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2521\*

**Representative** 5991<sub>(4,8,10,11,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2522\*

**Representative** 6000<sub>(4,8,10,14,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2523\*

**Representative** 6010<sub>(4,8,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 16.

### Group 2524\*

**Representative** 6037<sub>(4,9,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2525\*

**Representative** 6046<sub>(4,9,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2526\*

**Representative** 6065<sub>(4,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2527\*

**Representative** 6101<sub>(5,6,7,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 6102<sub>(5,6,7,9,11)</sub> | (1,2,3,4) |
| 6157<sub>(5,6,9,10,11)</sub> | (1,2,3,4) |
| 6241<sub>(5,7,9,10,11)</sub> | (1,2,3,4) |
| 13997<sub>(5,6,7,9,10,11)</sub> | (1,2,3,4) |

### Group 2528\*

**Representative** 6109<sub>(5,6,7,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 12.

| Member | $\tau$ |
|:---|:---:|
| 6114<sub>(5,6,7,11,12)</sub> | (1,2,3,4) |
| 6178<sub>(5,6,10,11,12)</sub> | (1,2,3,4) |
| 6262<sub>(5,7,10,11,12)</sub> | (1,2,3,4) |
| 14018<sub>(5,6,7,10,11,12)</sub> | (1,2,3,4) |

### Group 2529\*

**Representative** 6129<sub>(5,6,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 6137<sub>(5,6,8,10,12)</sub> | (1,2,3,4) |
| 6158<sub>(5,6,9,10,12)</sub> | (1,2,3,4) |
| 6508<sub>(6,8,9,10,12)</sub> | (1,2,3,4) |
| 14054<sub>(5,6,8,9,10,12)</sub> | (1,2,3,4) |

### Group 2530\*

**Representative** 6130<sub>(5,6,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 6142<sub>(5,6,8,11,12)</sub> | (1,2,3,4) |
| 6163<sub>(5,6,9,11,12)</sub> | (1,2,3,4) |
| 6513<sub>(6,8,9,11,12)</sub> | (1,2,3,4) |
| 14059<sub>(5,6,8,9,11,12)</sub> | (1,2,3,4) |

### Group 2531\*

**Representative** 6161<sub>(5,6,9,10,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2532\*

**Representative** 6162<sub>(5,6,9,10,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2533\*

**Representative** 6177<sub>(5,6,9,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2534\*

**Representative** 6192<sub>(5,6,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2535\*

**Representative** 6213<sub>(5,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 14.

| Member | $\tau$ |
|:---|:---:|
| 6221<sub>(5,7,8,10,12)</sub> | (1,2,3,4) |
| 6242<sub>(5,7,9,10,12)</sub> | (1,2,3,4) |
| 6634<sub>(7,8,9,10,12)</sub> | (1,2,3,4) |
| 14180<sub>(5,7,8,9,10,12)</sub> | (1,2,3,4) |

### Group 2536\*

**Representative** 6214<sub>(5,7,8,9,11)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

| Member | $\tau$ |
|:---|:---:|
| 6226<sub>(5,7,8,11,12)</sub> | (1,2,3,4) |
| 6247<sub>(5,7,9,11,12)</sub> | (1,2,3,4) |
| 6639<sub>(7,8,9,11,12)</sub> | (1,2,3,4) |
| 14185<sub>(5,7,8,9,11,12)</sub> | (1,2,3,4) |

### Group 2537\*

**Representative** 6249<sub>(5,7,9,11,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2538\*

**Representative** 6251<sub>(5,7,9,11,16)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2539\*

**Representative** 6260<sub>(5,7,9,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2540\*

**Representative** 6285<sub>(5,7,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2541\*

**Representative** 6309<sub>(5,8,9,12,14)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2542\*

**Representative** 6310<sub>(5,8,9,12,15)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2543\*

**Representative** 6314<sub>(5,8,9,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 6345<sub>(5,8,12,13,16)</sub> | (1,2,3,4) |
| 6380<sub>(5,9,12,13,16)</sub> | (1,2,3,4) |
| 6786<sub>(8,9,12,13,16)</sub> | (1,2,3,4) |
| 14332<sub>(5,8,9,12,13,16)</sub> | (1,2,3,4) |

### Group 2544\*

**Representative** 6329<sub>(5,8,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2545\*

**Representative** 6339<sub>(5,8,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2546\*

**Representative** 6367<sub>(5,9,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2547\*

**Representative** 6376<sub>(5,9,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2548\*

**Representative** 6395<sub>(5,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2549\*

**Representative** 6423<sub>(6,7,8,9,10)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 6424<sub>(6,7,8,9,11)</sub> | (1,2,3,4) |
| 6507<sub>(6,8,9,10,11)</sub> | (1,2,3,4) |
| 6633<sub>(7,8,9,10,11)</sub> | (1,2,3,4) |
| 14431<sub>(6,7,8,9,10,11)</sub> | (1,2,3,4) |

### Group 2550\*

**Representative** 6431<sub>(6,7,8,10,12)</sub>

*B* = 1234, *P* = 1234, *L* = 44.

| Member | $\tau$ |
|:---|:---:|
| 6436<sub>(6,7,8,11,12)</sub> | (1,2,3,4) |
| 6528<sub>(6,8,10,11,12)</sub> | (1,2,3,4) |
| 6654<sub>(7,8,10,11,12)</sub> | (1,2,3,4) |
| 14452<sub>(6,7,8,10,11,12)</sub> | (1,2,3,4) |

### Group 2551\*

**Representative** 6469<sub>(6,7,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2552\*

**Representative** 6473<sub>(6,7,10,11,13)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2553\*

**Representative** 6476<sub>(6,7,10,11,16)</sub>

*B* = 1235, *P* = 1234, *L* = 56.

### Group 2554\*

**Representative** 6484<sub>(6,7,10,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

| Member | $\tau$ |
|:---|:---:|
| 6494<sub>(6,7,11,14,15)</sub> | (1,2,3,4) |
| 6605<sub>(6,10,11,14,15)</sub> | (1,2,3,4) |
| 6731<sub>(7,10,11,14,15)</sub> | (1,2,3,4) |
| 14529<sub>(6,7,10,11,14,15)</sub> | (1,2,3,4) |

### Group 2555\*

**Representative** 6500<sub>(6,7,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 52.

### Group 2556\*

**Representative** 6533<sub>(6,8,10,12,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2557\*

**Representative** 6535<sub>(6,8,10,12,15)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2558\*

**Representative** 6538<sub>(6,8,10,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2559\*

**Representative** 6554<sub>(6,8,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2560\*

**Representative** 6577<sub>(6,9,10,15,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2561\*

**Representative** 6590<sub>(6,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2562\*

**Representative** 6609<sub>(6,10,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2563\*

**Representative** 6669<sub>(7,8,11,12,13)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2564\*

**Representative** 6670<sub>(7,8,11,12,14)</sub>

*B* = 1235, *P* = 1234, *L* = 16.

### Group 2565\*

**Representative** 6673<sub>(7,8,11,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2566\*

**Representative** 6679<sub>(7,8,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 18.

### Group 2567\*

**Representative** 6712<sub>(7,9,11,14,16)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2568\*

**Representative** 6716<sub>(7,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2569\*

**Representative** 6744<sub>(7,11,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2570\*

**Representative** 6801<sub>(8,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 29.

### Group 2571\*

**Representative** 6805<sub>(8,10,12,13,15)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2572\*

**Representative** 6814<sub>(8,11,12,13,14)</sub>

*B* = 1234, *P* = 1234, *L* = 38.

### Group 2573\*

**Representative** 7689<sub>(1,2,7,8,11,12)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2574\*

**Representative** 7698<sub>(1,2,7,8,13,14)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2575\*

**Representative** 7871<sub>(1,2,11,12,13,14)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2576\*

**Representative** 8315<sub>(1,3,6,8,10,12)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2577\*

**Representative** 8330<sub>(1,3,6,8,13,15)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2578\*

**Representative** 8577<sub>(1,3,10,12,13,15)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2579\*

**Representative** 8692<sub>(1,4,5,8,10,14)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

### Group 2580\*

**Representative** 8698<sub>(1,4,5,8,11,15)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

### Group 2581\*

**Representative** 8842<sub>(1,4,6,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2582\*

**Representative** 8872<sub>(1,4,6,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2583\*

**Representative** 8927<sub>(1,4,7,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2584\*

**Representative** 8946<sub>(1,4,7,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2585\*

**Representative** 9398<sub>(1,5,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2586\*

**Representative** 9472<sub>(1,6,7,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2587\*

**Representative** 9479<sub>(1,6,7,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2588\*

**Representative** 10239<sub>(2,3,5,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2589\*

**Representative** 10266<sub>(2,3,5,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2590\*

**Representative** 10284<sub>(2,3,6,7,9,13)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

### Group 2591\*

**Representative** 10302<sub>(2,3,6,7,12,16)</sub>

*B* = 1235, *P* = 1234, *L* = 44.

### Group 2592\*

**Representative** 10495<sub>(2,3,8,9,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2593\*

**Representative** 10502<sub>(2,3,8,10,11,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2594\*

**Representative** 10657<sub>(2,4,5,7,9,11)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2595\*

**Representative** 10682<sub>(2,4,5,7,14,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2596\*

**Representative** 11051<sub>(2,4,9,11,14,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2597\*

**Representative** 11315<sub>(2,5,8,9,12,15)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2598\*

**Representative** 11334<sub>(2,5,8,10,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2599\*

**Representative** 11595<sub>(2,6,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2600\*

**Representative** 11907<sub>(3,4,5,6,9,10)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

</details>

<details>
<summary>Groups 2,601–2,612</summary>

### Group 2601\*

**Representative** 11934<sub>(3,4,5,6,15,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2602\*

**Representative** 12329<sub>(3,4,9,10,15,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2603\*

**Representative** 12601<sub>(3,5,8,9,12,14)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2604\*

**Representative** 12631<sub>(3,5,8,11,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2605\*

**Representative** 13008<sub>(3,7,9,12,13,16)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2606\*

**Representative** 13557<sub>(4,6,7,10,11,13)</sub>

*B* = 1234, *P* = 1234, *L* = 57.

### Group 2607\*

**Representative** 13584<sub>(4,6,7,12,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 50.

### Group 2608\*

**Representative** 13885<sub>(4,8,10,11,14,15)</sub>

*B* = 1234, *P* = 1234, *L* = 15.

### Group 2609\*

**Representative** 14123<sub>(5,6,9,10,15,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2610\*

**Representative** 14258<sub>(5,7,9,11,14,16)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2611\*

**Representative** 14603<sub>(6,8,10,12,13,15)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

### Group 2612\*

**Representative** 14738<sub>(7,8,11,12,13,14)</sub>

*B* = 1235, *P* = 1234, *L* = 15.

</details>

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 16 |
| All systems | 65,535 |
| Systems solved by RREF | 2,516 |
| Intersections | 4,248 |
| Feasible systems | 3,572 |
| Groups | 2,612 |
| Groups consisting entirely of overdetermined systems | 376 (14.40%) |
| Groups containing at least one overdetermined system | 504 (19.30%) |

Both percentages refer to all groups. The last count includes the preceding one.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

All input roots are nonzero. Hence $\mathrm{ZMC}=\varnothing$.

### NS

<details>
<summary>Infeasible systems for generic roots</summary>

Inclusive ranges of system numbers. The total is 61,963.

697, 722, 760, 801, 839, 962, 1242, 1276, 1378, 1537, 1567, 1706, 1959, 2022, 2061, 2098, 2249, 2334, 2447, 2456, 2467, 2496, 2507, 2516–2539, 2542–2549, 2551–2573, 2576–2579, 2581–2588, 2591, 2595, 2598–2615, 2617–2633, 2636–2645, 2647–2654, 2658, 2661–2670, 2672–2696, 2699–2700, 2702–2703, 2705–2707, 2711–2714, 2717–2735, 2738–2745, 2747–2748, 2751–2753,

2756–2759, 2769–2773, 2775–2779, 2783–2790, 2792–2795, 2797–2801, 2804–2808, 2811–2818, 2820–2823, 2825–2830, 2832–2839, 2841–2844, 2847–2854, 2856–2859, 2866–2869, 2872–2875, 2882, 2884–2892, 2894–2918, 2920, 2922–2926, 2928–2940, 2944, 2947, 2949–2981, 2983, 2985–2987, 2989, 2991–2992, 2994, 2996, 2998–2999, 3001, 3003–3010, 3019–3022, 3024–3026, 3028–3033, 3035, 3037–3041, 3043–3044, 3046–3057, 3059, 3061–3062, 3064, 3066,

3068–3075, 3077, 3079–3080, 3082–3086, 3088, 3090, 3092–3099, 3101–3105, 3107–3108, 3110–3111, 3113–3126, 3128–3129, 3131, 3133–3136, 3141, 3143–3144, 3146–3151, 3153–3154, 3156–3157, 3159–3160, 3162, 3167, 3169–3176, 3178–3185, 3194–3195, 3197–3203, 3205–3209, 3211, 3213–3214, 3216–3217, 3219–3240, 3242, 3244–3252, 3254–3255, 3257, 3259–3262, 3264–3276, 3278–3279, 3281–3283, 3285–3286, 3288–3294, 3296–3298, 3300–3304, 3307–3308, 3310–3312,

3314–3318, 3320–3326, 3328–3331, 3333–3336, 3338–3341, 3346–3347, 3349–3362, 3364–3372, 3374–3378, 3380–3383, 3386–3403, 3405–3407, 3409–3413, 3415–3416, 3418–3419, 3422–3424, 3426–3430, 3432–3440, 3442–3444, 3446–3447, 3449, 3451, 3453–3455, 3457–3460, 3462–3465, 3467–3469, 3471–3473, 3475–3477, 3479–3483, 3485–3488, 3490–3491, 3493–3498, 3500–3504, 3506–3509, 3511–3518, 3521–3522, 3524, 3527–3528, 3531–3533, 3536, 3538, 3540, 3542–3543, 3545, 3548–3563,

3566, 3568–3571, 3573–3576, 3578–3584, 3586–3588, 3590–3591, 3593, 3595, 3597–3604, 3606–3610, 3612–3618, 3620–3623, 3625, 3627, 3629–3630, 3632–3633, 3636–3640, 3642–3654, 3656–3657, 3659, 3662–3671, 3673–3676, 3679–3683, 3686–3693, 3695–3703, 3706–3708, 3710–3712, 3714–3715, 3717, 3719, 3721–3724, 3726–3728, 3730–3731, 3733, 3736–3760, 3762–3765, 3767–3769, 3771–3772, 3774, 3777–3825, 3827–3834, 3836–3838, 3840–3853, 3855–3857, 3859–3866,

3868–3881, 3884–3892, 3894–3919, 3922–3926, 3928–3941, 3944, 3949–3981, 3983, 3985–3988, 3990–3993, 3996–3999, 4001–4002, 4012–4022, 4024–4026, 4028–4034, 4037–4040, 4042–4044, 4046–4058, 4060–4062, 4064–4065, 4068–4076, 4078–4080, 4082–4087, 4090, 4092–4095, 4097–4100, 4102–4108, 4110–4111, 4113–4129, 4131–4132, 4138–4144, 4146–4154, 4156–4160, 4162–4163, 4165–4166, 4169–4177, 4187–4195, 4197–4203, 4205–4212, 4214, 4216–4217, 4219–4220, 4222–4240, 4242, 4244–4253,

4255, 4257–4258, 4260, 4262, 4264–4265, 4267–4276, 4278–4284, 4286, 4288–4295, 4297–4298, 4300–4301, 4303–4304, 4306, 4308, 4310–4313, 4315, 4317–4319, 4321–4326, 4328–4329, 4331, 4333–4337, 4343–4347, 4349–4350, 4352–4362, 4364–4365, 4367–4372, 4374–4375, 4377–4378, 4380–4381, 4383, 4388–4404, 4406–4407, 4409–4413, 4415–4417, 4419–4420, 4422–4424, 4427–4431, 4433–4441, 4443–4448, 4451, 4453–4460, 4462–4466, 4468–4470, 4472–4473, 4475–4477,

4479–4480, 4482–4488, 4490–4492, 4494–4498, 4500–4509, 4511–4518, 4520–4522, 4524, 4526, 4530–4534, 4536–4543, 4545, 4547, 4549–4563, 4565–4567, 4569–4571, 4573–4576, 4578–4581, 4583–4585, 4587–4589, 4591, 4593, 4595–4596, 4598–4600, 4602–4604, 4606–4609, 4611, 4613–4618, 4620–4623, 4625, 4627, 4629–4630, 4635–4640, 4642–4645, 4647–4654, 4657, 4659, 4661, 4663–4664, 4666, 4669–4672, 4674–4677, 4679–4683, 4687–4694, 4696–4704,

4706–4724, 4726–4728, 4730–4731, 4733, 4735, 4737–4760, 4763–4765, 4767–4769, 4771–4772, 4774, 4776, 4778–4781, 4783–4785, 4787–4788, 4790, 4793–4826, 4828–4835, 4837–4839, 4841–4854, 4856–4858, 4860–4867, 4869–4882, 4893–4909, 4911–4923, 4925–4927, 4930–4931, 4933–4936, 4938–4954, 4956–4968, 4971–4973, 4975–4976, 4978–4981, 4983–4990, 4992–4993, 4995–4999, 5002–5010, 5014–5017, 5020–5021, 5024–5028, 5030–5034, 5037–5040, 5042–5045, 5053–5061, 5063–5066, 5068–5076,

5078–5081, 5083–5086, 5088–5091, 5094–5097, 5103–5119, 5121–5132, 5136–5138, 5140–5146, 5148–5156, 5158, 5160–5163, 5165, 5167–5169, 5171–5174, 5176, 5178–5181, 5183–5185, 5187, 5189–5197, 5199–5200, 5202, 5204–5207, 5209–5218, 5220–5223, 5225–5233, 5235–5238, 5240–5247, 5250–5251, 5255–5257, 5259–5260, 5263–5278, 5280–5282, 5284–5285, 5287–5290, 5292–5296, 5298–5300, 5302–5304, 5306–5307, 5309–5311, 5313–5318, 5320, 5322–5326, 5328–5339, 5341–5354, 5356–5368,

5370–5371, 5373–5374, 5377–5387, 5389–5390, 5393–5397, 5399–5400, 5402–5404, 5406–5408, 5411–5417, 5420–5422, 5424–5426, 5428–5429, 5434–5438, 5440–5442, 5444, 5447–5448, 5451–5454, 5456–5463, 5465, 5468–5474, 5476–5479, 5481, 5483, 5485–5486, 5488–5489, 5492–5496, 5498–5510, 5512–5513, 5515, 5518–5541, 5543–5550, 5552–5554, 5556–5569, 5571–5573, 5575–5582, 5584–5614, 5616–5627, 5630–5632, 5635–5641, 5643–5651, 5653–5658, 5661–5668, 5670, 5672–5676, 5678–5680,

5683–5688, 5690–5694, 5696, 5698–5702, 5704–5717, 5719–5732, 5734–5742, 5744–5752, 5756–5777, 5779, 5781–5784, 5786–5789, 5792–5795, 5797–5799, 5801, 5803–5806, 5808, 5810–5812, 5814, 5816–5817, 5819–5821, 5823–5833, 5835–5838, 5840–5848, 5850–5853, 5855–5862, 5865–5866, 5870–5872, 5874–5875, 5878–5882, 5884–5885, 5887–5891, 5894–5895, 5897–5898, 5900–5902, 5904, 5906–5912, 5914–5923, 5925–5932, 5934–5936, 5938, 5940, 5944–5948, 5950–5957, 5959,

5961, 5963–5968, 5971–5973, 5975, 5977, 5979–5981, 5985–5989, 5992–5993, 5995–5996, 5998–5999, 6002–6004, 6006–6007, 6009, 6011, 6013–6036, 6038–6045, 6047–6049, 6051–6064, 6066–6068, 6070–6077, 6079–6100, 6103–6107, 6110–6113, 6115–6125, 6132–6136, 6138–6141, 6143–6151, 6154–6155, 6164–6176, 6179–6191, 6197–6201, 6203–6207, 6209–6210, 6216–6220, 6222–6225, 6227–6234, 6236, 6238, 6240, 6243–6246, 6252–6259, 6261, 6263–6266, 6271–6274, 6276–6284,

6286–6290, 6292–6293, 6295, 6297, 6299–6302, 6304–6307, 6312–6313, 6315–6328, 6330–6338, 6340–6344, 6346–6349, 6352–6366, 6368–6375, 6377–6379, 6381–6394, 6396–6398, 6400–6407, 6409–6422, 6425–6429, 6432–6435, 6437–6444, 6447, 6449–6450, 6452–6468, 6470–6471, 6477–6483, 6485–6493, 6495–6499, 6501–6502, 6504–6505, 6509–6512, 6518–6522, 6524–6527, 6529–6532, 6537, 6539–6547, 6549–6553, 6555–6558, 6560, 6562–6576, 6578–6585, 6587–6589, 6591–6604, 6606–6608, 6610–6617,

6619–6632, 6640–6647, 6649–6653, 6655–6662, 6664–6668, 6674–6678, 6680–6684, 6687–6702, 6704–6711, 6713–6715, 6717–6730, 6732–6734, 6736–6743, 6745–6772, 6774–6781, 6783–6785, 6787–6800, 6802–6804, 6806–6813, 6815–6835, 6839, 6842–6843, 6845–6846, 6850, 6852, 6854–6855, 6857, 6859, 6862–6863, 6866, 6868–6869, 6871–6872, 6875, 6877–6878, 6881–7005, 7007–7135, 7137–7166, 7168–7169, 7171–7180, 7182–7340, 7342–7387, 7390–7529, 7531–7537, 7539–7550, 7552–7634,

7636–7658, 7660–7664, 7666–7680, 7682–7687, 7690–7697, 7699–7738, 7740–7779, 7781–7870, 7872–7886, 7888–8050, 8052–8102, 8105–8241, 8243–8255, 8257–8264, 8266–8310, 8312–8314, 8316–8323, 8325–8329, 8331–8378, 8380–8434, 8436–8447, 8449–8452, 8454–8493, 8495–8576, 8578–8683, 8685–8691, 8693–8697, 8699–8705, 8707–8757, 8759–8841, 8843–8871, 8873–8926, 8928–8945, 8947–8986, 8988–9052, 9054–9162, 9164–9198, 9200–9204, 9206–9252, 9254–9272, 9274–9277, 9279–9313, 9315–9397, 9399–9471, 9473–9478,

9480–9519, 9521–9588, 9590–9640, 9642–9705, 9707–9887, 9889–10051, 10053–10103, 10105–10106, 10108–10238, 10240–10265, 10267–10283, 10285–10287, 10289–10301, 10303–10305, 10307–10379, 10381–10453, 10455–10494, 10496–10501, 10503–10574, 10576–10656, 10658–10664, 10666–10675, 10677–10681, 10683–10758, 10760–10838, 10840–10872, 10874–10881, 10883–10946, 10948–10980, 10982–10987, 10989–11005, 11007–11050, 11052–11163, 11165–11199, 11201–11212, 11214–11273, 11275–11314, 11316–11333, 11335–11403, 11405–11479, 11481–11520, 11522–11527, 11529–11540, 11542–11594, 11596–11641,

11643–11777, 11779–11906, 11908–11920, 11922–11925, 11927–11933, 11935–12044, 12046–12158, 12160–12204, 12206–12232, 12234–12253, 12255–12261, 12263–12273, 12275–12303, 12305–12328, 12330–12485, 12487–12539, 12541–12559, 12561–12582, 12584–12600, 12602–12630, 12632–12699, 12701–12765, 12767–12806, 12808–12927, 12929–12939, 12941–12963, 12965–13007, 13009–13073, 13075–13276, 13278–13350, 13352–13391, 13393–13556, 13558–13583, 13585–13597, 13599–13617, 13619–13631, 13633–13701, 13703–13718, 13720–13746, 13748–13754, 13756–13818, 13820–13884, 13886–13996, 13998–14017, 14019–14051,

14053, 14055–14058, 14060–14106, 14108–14122, 14124–14179, 14181–14184, 14186–14231, 14233–14257, 14259–14331, 14333–14430, 14432–14451, 14453–14482, 14484–14528, 14530–14602, 14604–14737, 14739–14873, 14875–14876, 14878–14880, 14882–14885, 14887–65535.

</details>

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl) · [stopping_levels.jl](../supplementary%20material/benchmark/stopping_levels.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
