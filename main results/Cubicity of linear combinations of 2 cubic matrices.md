# Cubicity of linear combinations of two commuting cubic matrices

## Problem

Let $A_1,A_2\in\mathbb C^{n\times n}$ be nonzero commuting diagonalizable matrices with $`\sigma(A_i)\subseteq\Lambda_i=\{x_{i,1},x_{i,2},x_{i,3}\}`$ for $1\le i\le 2$. We determine all $(c_1,c_2)\in(\mathbb C^\times)^2$ for which $`\sigma(c_1A_1+c_2A_2)\subseteq\Gamma=\{g_1,g_2,g_3\}`$. The prescribed sets may properly contain the corresponding spectra.

In the [generic case](#generic-roots), the input and target roots are algebraically independent over $\mathbb Q$. In [Example 3.5](#example-35), we take $`\Lambda_1=\{1,2,3\}`$, $`\Lambda_2=\{10,11,12\}`$ and $`\Gamma=\{12,13,14\}`$. The [rank conditions](#arbitrary-roots) apply to arbitrary prescribed roots.

## Results

For [generic roots](#generic-roots), 45 of the 511 systems are feasible and each forms a group. In [Example 3.5](#example-35), the 155 feasible systems form 59 groups. For [arbitrary roots](#arbitrary-roots), we give rank conditions for all 511 systems.

## Finding the solutions

In Example 3.5, take all joint eigenvalue pairs except $(1,10)$ and $(3,12)$. The corresponding rows are 2 through 8.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 2_cubic_example_3_5 2 3 4 5 6 7 8
~~~

The only admissible pair for system $494_{(2,3,4,5,6,7,8)}$ is $(1,1)$. This system belongs to [Group 52](#groups-with-several-systems).

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

The following table gives the rows in the prescribed order. For Example 3.5, we substitute the corresponding roots in this table.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(x_{1,1},x_{2,1})$ | $x_{1,1}c_1+x_{2,1}c_2\in\Gamma$ |
| 2 | $(x_{1,1},x_{2,2})$ | $x_{1,1}c_1+x_{2,2}c_2\in\Gamma$ |
| 3 | $(x_{1,1},x_{2,3})$ | $x_{1,1}c_1+x_{2,3}c_2\in\Gamma$ |
| 4 | $(x_{1,2},x_{2,1})$ | $x_{1,2}c_1+x_{2,1}c_2\in\Gamma$ |
| 5 | $(x_{1,2},x_{2,2})$ | $x_{1,2}c_1+x_{2,2}c_2\in\Gamma$ |
| 6 | $(x_{1,2},x_{2,3})$ | $x_{1,2}c_1+x_{2,3}c_2\in\Gamma$ |
| 7 | $(x_{1,3},x_{2,1})$ | $x_{1,3}c_1+x_{2,1}c_2\in\Gamma$ |
| 8 | $(x_{1,3},x_{2,2})$ | $x_{1,3}c_1+x_{2,2}c_2\in\Gamma$ |
| 9 | $(x_{1,3},x_{2,3})$ | $x_{1,3}c_1+x_{2,3}c_2\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

<details>
<summary>Rows for Example 3.5</summary>

| Row | Pair | Row | Pair | Row | Pair |
|---:|---|---:|---|---:|---|
| 1 | $(1,10)$ | 4 | $(2,10)$ | 7 | $(3,10)$ |
| 2 | $(1,11)$ | 5 | $(2,11)$ | 8 | $(3,11)$ |
| 3 | $(1,12)$ | 6 | $(2,12)$ | 9 | $(3,12)$ |

</details>

## Groups

For example, in [Example 3.5](#example-35), systems 75 and 494 have the same unique solution and belong to Group 52.

An asterisk indicates that every system in the group is overdetermined. Group numbers refer to the specified roots.

### Generic roots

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
| 1 | 1, 2, 3 |
| 2 | 12, 13, 21, 23, 31, 32 |
| 3 | 11, 12, 13, 21, 22, 23, 31, 32, 33 |

</details>

<details>
<summary>Verification for algebraically independent roots</summary>

The calculation uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

</details>

#### Group 1

**Representative** $1_{(1)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 2

**Representative** $2_{(2)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 3

**Representative** $3_{(3)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 4

**Representative** $4_{(4)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 5

**Representative** $5_{(5)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 6

**Representative** $6_{(6)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 7

**Representative** $7_{(7)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 8

**Representative** $8_{(8)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 9

**Representative** $9_{(9)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 10

**Representative** $10_{(1,2)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 11

**Representative** $11_{(1,3)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 12

**Representative** $12_{(1,4)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 13

**Representative** $13_{(1,5)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 14

**Representative** $14_{(1,6)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 15

**Representative** $15_{(1,7)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 16

**Representative** $16_{(1,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 17

**Representative** $17_{(1,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 18

**Representative** $18_{(2,3)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 19

**Representative** $19_{(2,4)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 20

**Representative** $20_{(2,5)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 21

**Representative** $21_{(2,6)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 22

**Representative** $22_{(2,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 23

**Representative** $23_{(2,8)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 24

**Representative** $24_{(2,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 25

**Representative** $25_{(3,4)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 26

**Representative** $26_{(3,5)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 27

**Representative** $27_{(3,6)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 28

**Representative** $28_{(3,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 29

**Representative** $29_{(3,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 30

**Representative** $30_{(3,9)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 31

**Representative** $31_{(4,5)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 32

**Representative** $32_{(4,6)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 33

**Representative** $33_{(4,7)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 34

**Representative** $34_{(4,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 35

**Representative** $35_{(4,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 36

**Representative** $36_{(5,6)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 37

**Representative** $37_{(5,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 38

**Representative** $38_{(5,8)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 39

**Representative** $39_{(5,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 40

**Representative** $40_{(6,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 41

**Representative** $41_{(6,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 42

**Representative** $42_{(6,9)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 43

**Representative** $43_{(7,8)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 44

**Representative** $44_{(7,9)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 45

**Representative** $45_{(8,9)}$

$B=12,\quad P=12,\quad L=2$.

### Example 3.5

The matrices in Example 3.5 have all pairs except $(1,10)$ and $(3,12)$ in their joint support. Thus, the corresponding system is $494_{(2,3,4,5,6,7,8)}$. Its only admissible pair is $(1,1)$. The same solution set occurs for 94 other systems in [group 52](#groups-with-several-systems). Its representative is $75_{(2,3,5)}$.

<details>
<summary>Counts by number of equations</summary>

Algorithm 1 solves the one- and two-row systems directly and intersects the solution sets of subsystems at subsequent levels. The column headed *First appearances* counts groups whose smallest system has exactly $k$ rows. Algorithm 2 gives the same groups and the same counts for each group at each level.

| Rows $k$ | Possible | Direct reductions | Intersections | Feasible | First appearances |
|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 9 | 0 | 9 | 9 |
| 2 | 36 | 36 | 0 | 36 | 36 |
| 3 | 84 | 0 | 84 | 45 | 14 |
| 4 | 126 | 0 | 36 | 36 | 0 |
| 5 | 126 | 0 | 21 | 21 | 0 |
| 6 | 84 | 0 | 7 | 7 | 0 |
| 7 | 36 | 0 | 1 | 1 | 0 |
| 8 | 9 | 0 | 0 | 0 | 0 |
| 9 | 1 | 0 | 0 | 0 | 0 |
| **Total** | **511** | **45** | **149** | **155** | **59** |

Pruning and the stopping criterion exclude 317 systems without a separate solution.

</details>

For these roots, all the members of a group have the same solution set. In the following tables, $\tau=(1,2)$ denotes the identity.

#### Group 1

**Representative** $1_{(1)}$

```math
F(\{1\})=\left\{\left(h-10t,t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/10\}\right\}.
```

#### Group 2

**Representative** $2_{(2)}$

```math
F(\{2\})=\left\{\left(h-11t,t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/11\}\right\}.
```

#### Group 3

**Representative** $3_{(3)}$

```math
F(\{3\})=\left\{\left(h-12t,t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/12\}\right\}.
```

#### Group 4

**Representative** $4_{(4)}$

```math
F(\{4\})=\left\{\left(\frac{h-10t}{2},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/10\}\right\}.
```

#### Group 5

**Representative** $5_{(5)}$

```math
F(\{5\})=\left\{\left(\frac{h-11t}{2},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/11\}\right\}.
```

#### Group 6

**Representative** $6_{(6)}$

```math
F(\{6\})=\left\{\left(\frac{h-12t}{2},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/12\}\right\}.
```

#### Group 7

**Representative** $7_{(7)}$

```math
F(\{7\})=\left\{\left(\frac{h-10t}{3},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/10\}\right\}.
```

#### Group 8

**Representative** $8_{(8)}$

```math
F(\{8\})=\left\{\left(\frac{h-11t}{3},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/11\}\right\}.
```

#### Group 9

**Representative** $9_{(9)}$

```math
F(\{9\})=\left\{\left(\frac{h-12t}{3},t\right)\mid h\in\Gamma,\ t\in\mathbb C\setminus\{0,h/12\}\right\}.
```

#### Group 10

**Representative** $10_{(1,2)}$

```math
F(\{1,2\})=\{(-8,2),\,(2,1),\,(3,1),\,(23,-1),\,(24,-1),\,(34,-2)\}.
```

#### Group 11

**Representative** $11_{(1,3)}$

```math
F(\{1,3\})=\{(2,1),\,(7,1/2),\,(8,1/2),\,(18,-1/2),\,(19,-1/2),\,(24,-1)\}.
```

#### Group 12

**Representative** $12_{(1,4)}$

```math
F(\{1,4\})=\{(-2,8/5),\,(-1,7/5),\,(-1,3/2),\,(1,11/10),\,(1,6/5),\,(2,1)\}.
```

#### Group 13

**Representative** $13_{(1,5)}$

```math
F(\{1,5\})=\{(-34/9,16/9),\,(-8/3,5/3),\,(-23/9,14/9),\,(-14/9,14/9),\,(-13/9,13/9),\,(-4/3,4/3),\,(-1/3,4/3),\,(-2/9,11/9),\,(8/9,10/9)\}.
```

#### Group 14

**Representative** $14_{(1,6)}$

```math
F(\{1,6\})=\{(-6,2),\,(-19/4,15/8),\,(-9/2,7/4),\,(-7/2,7/4),\,(-13/4,13/8),\,(-3,3/2),\,(-2,3/2),\,(-7/4,11/8),\,(-1/2,5/4)\}.
```

#### Group 15

**Representative** $15_{(1,7)}$

```math
F(\{1,7\})=\{(-1,3/2),\,(-1/2,27/20),\,(-1/2,29/20),\,(1/2,23/20),\,(1/2,5/4),\,(1,11/10)\}.
```

#### Group 16

**Representative** $16_{(1,8)}$

```math
F(\{1,8\})=\{(-34/19,30/19),\,(-24/19,29/19),\,(-23/19,27/19),\,(-14/19,28/19),\,(-13/19,26/19),\,(-12/19,24/19),\,(-3/19,25/19),\,(-2/19,23/19),\,(8/19,22/19)\}.
```

#### Group 17

**Representative** $17_{(1,9)}$

```math
F(\{1,9\})=\{(-8/3,5/3),\,(-19/9,29/18),\,(-2,3/2),\,(-14/9,14/9),\,(-13/9,13/9),\,(-4/3,4/3),\,(-8/9,25/18),\,(-7/9,23/18),\,(-2/9,11/9)\}.
```

#### Group 18

**Representative** $18_{(2,3)}$

```math
F(\{2,3\})=\{(-10,2),\,(1,1),\,(2,1),\,(24,-1),\,(25,-1),\,(36,-2)\}.
```

#### Group 19

**Representative** $19_{(2,4)}$

```math
F(\{2,4\})=\{(-2/3,4/3),\,(1/6,7/6),\,(1/4,5/4),\,(1,1),\,(13/12,13/12),\,(7/6,7/6),\,(23/12,11/12),\,(2,1),\,(17/6,5/6)\}.
```

#### Group 20

**Representative** $20_{(2,5)}$

```math
F(\{2,5\})=\{(-2,16/11),\,(-1,14/11),\,(-1,15/11),\,(1,1),\,(1,12/11),\,(2,10/11)\}.
```

#### Group 21

**Representative** $21_{(2,6)}$

```math
F(\{2,6\})=\{(-18/5,8/5),\,(-5/2,3/2),\,(-12/5,7/5),\,(-7/5,7/5),\,(-13/10,13/10),\,(-6/5,6/5),\,(-1/5,6/5),\,(-1/10,11/10),\,(1,1)\}.
```

#### Group 22

**Representative** $22_{(2,7)}$

```math
F(\{2,7\})=\{(-8/23,30/23),\,(2/23,27/23),\,(3/23,29/23),\,(12/23,24/23),\,(13/23,26/23),\,(14/23,28/23),\,(1,1),\,(24/23,25/23),\,(34/23,22/23)\}.
```

#### Group 23

**Representative** $23_{(2,8)}$

```math
F(\{2,8\})=\{(-1,15/11),\,(-1/2,27/22),\,(-1/2,29/22),\,(1/2,23/22),\,(1/2,25/22),\,(1,1)\}.
```

#### Group 24

**Representative** $24_{(2,9)}$

```math
F(\{2,9\})=\{(-12/7,10/7),\,(-25/21,29/21),\,(-8/7,9/7),\,(-2/3,4/3),\,(-13/21,26/21),\,(-4/7,8/7),\,(-2/21,25/21),\,(-1/21,23/21),\,(10/21,22/21)\}.
```

#### Group 25

**Representative** $25_{(3,4)}$

```math
F(\{3,4\})=\{(2/7,8/7),\,(1,1),\,(8/7,15/14),\,(12/7,6/7),\,(13/7,13/14),\,(2,1),\,(18/7,11/14),\,(19/7,6/7),\,(24/7,5/7)\}.
```

#### Group 26

**Representative** $26_{(3,5)}$

```math
F(\{3,5\})=\{(-10/13,16/13),\,(1/13,14/13),\,(2/13,15/13),\,(12/13,12/13),\,(1,1),\,(14/13,14/13),\,(24/13,11/13),\,(25/13,12/13),\,(36/13,10/13)\}.
```

#### Group 27

**Representative** $27_{(3,6)}$

```math
F(\{3,6\})=\{(-2,4/3),\,(-1,7/6),\,(-1,5/4),\,(1,11/12),\,(1,1),\,(2,5/6)\}.
```

#### Group 28

**Representative** $28_{(3,7)}$

```math
F(\{3,7\})=\{(2/13,15/13),\,(7/13,27/26),\,(8/13,29/26),\,(12/13,12/13),\,(1,1),\,(14/13,14/13),\,(18/13,23/26),\,(19/13,25/26),\,(24/13,11/13)\}.
```

#### Group 29

**Representative** $29_{(3,8)}$

```math
F(\{3,8\})=\{(-2/5,6/5),\,(1/25,27/25),\,(2/25,29/25),\,(12/25,24/25),\,(13/25,26/25),\,(14/25,28/25),\,(24/25,23/25),\,(1,1),\,(36/25,22/25)\}.
```

#### Group 30

**Representative** $30_{(3,9)}$

```math
F(\{3,9\})=\{(-1,5/4),\,(-1/2,9/8),\,(-1/2,29/24),\,(1/2,23/24),\,(1/2,25/24),\,(1,11/12)\}.
```

#### Group 31

**Representative** $31_{(4,5)}$

```math
F(\{4,5\})=\{(-4,2),\,(1,1),\,(3/2,1),\,(23/2,-1),\,(12,-1),\,(17,-2)\}.
```

#### Group 32

**Representative** $32_{(4,6)}$

```math
F(\{4,6\})=\{(1,1),\,(7/2,1/2),\,(4,1/2),\,(9,-1/2),\,(19/2,-1/2),\,(12,-1)\}.
```

#### Group 33

**Representative** $33_{(4,7)}$

```math
F(\{4,7\})=\{(-2,9/5),\,(-1,3/2),\,(-1,8/5),\,(1,1),\,(1,11/10),\,(2,4/5)\}.
```

#### Group 34

**Representative** $34_{(4,8)}$

```math
F(\{4,8\})=\{(-17/4,9/4),\,(-3,2),\,(-23/8,15/8),\,(-7/4,7/4),\,(-13/8,13/8),\,(-3/2,3/2),\,(-3/8,11/8),\,(-1/4,5/4),\,(1,1)\}.
```

#### Group 35

**Representative** $35_{(4,9)}$

```math
F(\{4,9\})=\{(-8,3),\,(-19/3,8/3),\,(-6,5/2),\,(-14/3,7/3),\,(-13/3,13/6),\,(-4,2),\,(-8/3,11/6),\,(-7/3,5/3),\,(-2/3,4/3)\}.
```

#### Group 36

**Representative** $36_{(5,6)}$

```math
F(\{5,6\})=\{(-5,2),\,(1/2,1),\,(1,1),\,(12,-1),\,(25/2,-1),\,(18,-2)\}.
```

#### Group 37

**Representative** $37_{(5,7)}$

```math
F(\{5,7\})=\{(-8/13,18/13),\,(2/13,15/13),\,(3/13,16/13),\,(12/13,12/13),\,(1,1),\,(14/13,14/13),\,(23/13,10/13),\,(24/13,11/13),\,(34/13,8/13)\}.
```

#### Group 38

**Representative** $38_{(5,8)}$

```math
F(\{5,8\})=\{(-2,18/11),\,(-1,15/11),\,(-1,16/11),\,(1,10/11),\,(1,1),\,(2,8/11)\}.
```

#### Group 39

**Representative** $39_{(5,9)}$

```math
F(\{5,9\})=\{(-4,2),\,(-25/9,16/9),\,(-8/3,5/3),\,(-14/9,14/9),\,(-13/9,13/9),\,(-4/3,4/3),\,(-2/9,11/9),\,(-1/9,10/9),\,(10/9,8/9)\}.
```

#### Group 40

**Representative** $40_{(6,7)}$

```math
F(\{6,7\})=\{(1/4,9/8),\,(7/8,15/16),\,(1,1),\,(3/2,3/4),\,(13/8,13/16),\,(7/4,7/8),\,(9/4,5/8),\,(19/8,11/16),\,(3,1/2)\}.
```

#### Group 41

**Representative** $41_{(6,8)}$

```math
F(\{6,8\})=\{(-5/7,9/7),\,(1/14,15/14),\,(1/7,8/7),\,(6/7,6/7),\,(13/14,13/14),\,(1,1),\,(12/7,5/7),\,(25/14,11/14),\,(18/7,4/7)\}.
```

#### Group 42

**Representative** $42_{(6,9)}$

```math
F(\{6,9\})=\{(-2,3/2),\,(-1,5/4),\,(-1,4/3),\,(1,5/6),\,(1,11/12),\,(2,2/3)\}.
```

#### Group 43

**Representative** $43_{(7,8)}$

```math
F(\{7,8\})=\{(-8/3,2),\,(2/3,1),\,(1,1),\,(23/3,-1),\,(8,-1),\,(34/3,-2)\}.
```

#### Group 44

**Representative** $44_{(7,9)}$

```math
F(\{7,9\})=\{(2/3,1),\,(7/3,1/2),\,(8/3,1/2),\,(6,-1/2),\,(19/3,-1/2),\,(8,-1)\}.
```

#### Group 45

**Representative** $45_{(8,9)}$

```math
F(\{8,9\})=\{(-10/3,2),\,(1/3,1),\,(2/3,1),\,(8,-1),\,(25/3,-1),\,(12,-2)\}.
```

#### Group 46\*

**Representative** $46_{(1,2,3)}$

```math
F(\{1,2,3\})=\{(2,1),\,(24,-1)\}.
```

#### Group 47\*

**Representative** $47_{(1,2,4)}$

```math
F(\{1,2,4\})=\{(2,1)\}.
```

| Member | $\tau$ |
|:---|:---:|
| $53_{(1,3,4)}$ | $(1,2)$ |
| $130_{(1,2,3,4)}$ | $(1,2)$ |

#### Group 48\*

**Representative** $61_{(1,4,7)}$

```math
F(\{1,4,7\})=\{(-1,3/2),\,(1,11/10)\}.
```

#### Group 49\*

**Representative** $67_{(1,5,9)}$

```math
F(\{1,5,9\})=\{(-8/3,5/3),\,(-14/9,14/9),\,(-13/9,13/9),\,(-4/3,4/3),\,(-2/9,11/9)\}.
```

#### Group 50\*

**Representative** $70_{(1,6,9)}$

```math
F(\{1,6,9\})=\{(-2,3/2)\}.
```

#### Group 51\*

**Representative** $74_{(2,3,4)}$

```math
F(\{2,3,4\})=\{(1,1),\,(2,1)\}.
```

#### Group 52\*

**Representative** $75_{(2,3,5)}$

```math
F(\{2,3,5\})=\{(1,1)\}.
```

<details>
<summary>Show 94 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| $76_{(2,3,6)}$ | $(1,2)$ |
| $77_{(2,3,7)}$ | $(1,2)$ |
| $78_{(2,3,8)}$ | $(1,2)$ |
| $80_{(2,4,5)}$ | $(1,2)$ |
| $81_{(2,4,6)}$ | $(1,2)$ |
| $82_{(2,4,7)}$ | $(1,2)$ |
| $83_{(2,4,8)}$ | $(1,2)$ |
| $85_{(2,5,6)}$ | $(1,2)$ |
| $86_{(2,5,7)}$ | $(1,2)$ |
| $89_{(2,6,7)}$ | $(1,2)$ |
| $90_{(2,6,8)}$ | $(1,2)$ |
| $92_{(2,7,8)}$ | $(1,2)$ |
| $95_{(3,4,5)}$ | $(1,2)$ |
| $96_{(3,4,6)}$ | $(1,2)$ |
| $97_{(3,4,7)}$ | $(1,2)$ |
| $98_{(3,4,8)}$ | $(1,2)$ |
| $100_{(3,5,6)}$ | $(1,2)$ |
| $102_{(3,5,8)}$ | $(1,2)$ |
| $104_{(3,6,7)}$ | $(1,2)$ |
| $105_{(3,6,8)}$ | $(1,2)$ |
| $107_{(3,7,8)}$ | $(1,2)$ |
| $111_{(4,5,7)}$ | $(1,2)$ |
| $112_{(4,5,8)}$ | $(1,2)$ |
| $114_{(4,6,7)}$ | $(1,2)$ |
| $115_{(4,6,8)}$ | $(1,2)$ |
| $117_{(4,7,8)}$ | $(1,2)$ |
| $120_{(5,6,7)}$ | $(1,2)$ |
| $121_{(5,6,8)}$ | $(1,2)$ |
| $123_{(5,7,8)}$ | $(1,2)$ |
| $126_{(6,7,8)}$ | $(1,2)$ |
| $186_{(2,3,4,5)}$ | $(1,2)$ |
| $187_{(2,3,4,6)}$ | $(1,2)$ |
| $188_{(2,3,4,7)}$ | $(1,2)$ |
| $189_{(2,3,4,8)}$ | $(1,2)$ |
| $191_{(2,3,5,6)}$ | $(1,2)$ |
| $192_{(2,3,5,7)}$ | $(1,2)$ |
| $193_{(2,3,5,8)}$ | $(1,2)$ |
| $195_{(2,3,6,7)}$ | $(1,2)$ |
| $196_{(2,3,6,8)}$ | $(1,2)$ |
| $198_{(2,3,7,8)}$ | $(1,2)$ |
| $201_{(2,4,5,6)}$ | $(1,2)$ |
| $202_{(2,4,5,7)}$ | $(1,2)$ |
| $203_{(2,4,5,8)}$ | $(1,2)$ |
| $205_{(2,4,6,7)}$ | $(1,2)$ |
| $206_{(2,4,6,8)}$ | $(1,2)$ |
| $208_{(2,4,7,8)}$ | $(1,2)$ |
| $211_{(2,5,6,7)}$ | $(1,2)$ |
| $212_{(2,5,6,8)}$ | $(1,2)$ |
| $214_{(2,5,7,8)}$ | $(1,2)$ |
| $217_{(2,6,7,8)}$ | $(1,2)$ |
| $221_{(3,4,5,6)}$ | $(1,2)$ |
| $222_{(3,4,5,7)}$ | $(1,2)$ |
| $223_{(3,4,5,8)}$ | $(1,2)$ |
| $225_{(3,4,6,7)}$ | $(1,2)$ |
| $226_{(3,4,6,8)}$ | $(1,2)$ |
| $228_{(3,4,7,8)}$ | $(1,2)$ |
| $231_{(3,5,6,7)}$ | $(1,2)$ |
| $232_{(3,5,6,8)}$ | $(1,2)$ |
| $234_{(3,5,7,8)}$ | $(1,2)$ |
| $237_{(3,6,7,8)}$ | $(1,2)$ |
| $241_{(4,5,6,7)}$ | $(1,2)$ |
| $242_{(4,5,6,8)}$ | $(1,2)$ |
| $244_{(4,5,7,8)}$ | $(1,2)$ |
| $247_{(4,6,7,8)}$ | $(1,2)$ |
| $251_{(5,6,7,8)}$ | $(1,2)$ |
| $326_{(2,3,4,5,6)}$ | $(1,2)$ |
| $327_{(2,3,4,5,7)}$ | $(1,2)$ |
| $328_{(2,3,4,5,8)}$ | $(1,2)$ |
| $330_{(2,3,4,6,7)}$ | $(1,2)$ |
| $331_{(2,3,4,6,8)}$ | $(1,2)$ |
| $333_{(2,3,4,7,8)}$ | $(1,2)$ |
| $336_{(2,3,5,6,7)}$ | $(1,2)$ |
| $337_{(2,3,5,6,8)}$ | $(1,2)$ |
| $339_{(2,3,5,7,8)}$ | $(1,2)$ |
| $342_{(2,3,6,7,8)}$ | $(1,2)$ |
| $346_{(2,4,5,6,7)}$ | $(1,2)$ |
| $347_{(2,4,5,6,8)}$ | $(1,2)$ |
| $349_{(2,4,5,7,8)}$ | $(1,2)$ |
| $352_{(2,4,6,7,8)}$ | $(1,2)$ |
| $356_{(2,5,6,7,8)}$ | $(1,2)$ |
| $361_{(3,4,5,6,7)}$ | $(1,2)$ |
| $362_{(3,4,5,6,8)}$ | $(1,2)$ |
| $364_{(3,4,5,7,8)}$ | $(1,2)$ |
| $367_{(3,4,6,7,8)}$ | $(1,2)$ |
| $371_{(3,5,6,7,8)}$ | $(1,2)$ |
| $376_{(4,5,6,7,8)}$ | $(1,2)$ |
| $438_{(2,3,4,5,6,7)}$ | $(1,2)$ |
| $439_{(2,3,4,5,6,8)}$ | $(1,2)$ |
| $441_{(2,3,4,5,7,8)}$ | $(1,2)$ |
| $444_{(2,3,4,6,7,8)}$ | $(1,2)$ |
| $448_{(2,3,5,6,7,8)}$ | $(1,2)$ |
| $453_{(2,4,5,6,7,8)}$ | $(1,2)$ |
| $459_{(3,4,5,6,7,8)}$ | $(1,2)$ |
| $494_{(2,3,4,5,6,7,8)}$ | $(1,2)$ |

</details>

#### Group 53\*

**Representative** $84_{(2,4,9)}$

```math
F(\{2,4,9\})=\{(-2/3,4/3)\}.
```

#### Group 54\*

**Representative** $87_{(2,5,8)}$

```math
F(\{2,5,8\})=\{(-1,15/11),\,(1,1)\}.
```

#### Group 55\*

**Representative** $101_{(3,5,7)}$

```math
F(\{3,5,7\})=\{(2/13,15/13),\,(12/13,12/13),\,(1,1),\,(14/13,14/13),\,(24/13,11/13)\}.
```

#### Group 56\*

**Representative** $106_{(3,6,9)}$

```math
F(\{3,6,9\})=\{(-1,5/4),\,(1,11/12)\}.
```

#### Group 57\*

**Representative** $110_{(4,5,6)}$

```math
F(\{4,5,6\})=\{(1,1),\,(12,-1)\}.
```

#### Group 58\*

**Representative** $113_{(4,5,9)}$

```math
F(\{4,5,9\})=\{(-4,2)\}.
```

#### Group 59\*

**Representative** $129_{(7,8,9)}$

```math
F(\{7,8,9\})=\{(2/3,1),\,(8,-1)\}.
```

#### Groups with several systems

The closure consists of all rows satisfied by every pair in the solution set. The transformation is the identity for every member. Every other group has just one member, which coincides with its closure.

| Group | Closure (row indices) | Rows | Systems | Member numbers |
|---:|---|---:|---:|---|
| 47 | 1,2,3,4 | 3 | 2 | 47, 53 |
| 47 | 1,2,3,4 | 4 | 1 | 130 |
| 52 | 2,3,4,5,6,7,8 | 3 | 31 | 75, 76, 77, 78, 80, 81, 82, 83, 85, 86, 89, 90, 92, 95, 96, 97, 98, 100, 102, 104, 105, 107, 111, 112, 114, 115, 117, 120, 121, 123, 126 |
| 52 | 2,3,4,5,6,7,8 | 4 | 35 | 186, 187, 188, 189, 191, 192, 193, 195, 196, 198, 201, 202, 203, 205, 206, 208, 211, 212, 214, 217, 221, 222, 223, 225, 226, 228, 231, 232, 234, 237, 241, 242, 244, 247, 251 |
| 52 | 2,3,4,5,6,7,8 | 5 | 21 | 326, 327, 328, 330, 331, 333, 336, 337, 339, 342, 346, 347, 349, 352, 356, 361, 362, 364, 367, 371, 376 |
| 52 | 2,3,4,5,6,7,8 | 6 | 7 | 438, 439, 441, 444, 448, 453, 459 |
| 52 | 2,3,4,5,6,7,8 | 7 | 1 | 494 |

### Arbitrary roots

Write $`\Lambda_1=\{x_1,x_2,x_3\}`$ and $`\Lambda_2=\{y_1,y_2,y_3\}`$. Assume that each of the three prescribed sets has three distinct elements. Roots may be zero or may coincide across sets. In the index below, row $3(i-1)+j$ denotes $(x_i,y_j)$. The row indices are fixed before any reduction. The numerical group numbers apply only to the roots of Example 3.5.

A zero input column is excluded when both matrices are required to be nonzero. A zero row requires $0\in\Gamma$. In all cases retain only pairs with $c_1c_2\ne0$.

**Rank one.** Choose a nonzero row $p$ and write the rows as $t_i p$. For each $h\in\Gamma$ such that $t_i h\in\Gamma$ for all the listed rows, take the line $pc=h$ with the coordinate axes removed.

**Rank two.** Choose independent rows $p=(a,b)$ and $q=(d,e)$ and put $\Delta=ae-bd$. For each $(h_1,h_2)\in\Gamma^2$ form

```math
(c_1,c_2)=\left(\frac{eh_1-bh_2}{\Delta},\frac{ah_2-dh_1}{\Delta}\right).
```

Retain a pair with nonzero entries precisely when every remaining row $(x,y)$ satisfies $xc_1+yc_2\in\Gamma$. Rank zero cannot occur for two nonzero inputs. For exact input spectra, compare each projection of the joint support with its prescribed set. For an exact target spectrum, require the set of attained values to equal $\Gamma$.

#### Index of all 511 systems

For arbitrary roots, use the row indices in the second column and the rank test above. For Example 3.5, the last column gives the group in the solution tables or NS for an infeasible system.

<details>
<summary>Systems 1 to 9 (1 equation)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 3 | 3 |
| 4 | 4 | 4 |
| 5 | 5 | 5 |
| 6 | 6 | 6 |
| 7 | 7 | 7 |
| 8 | 8 | 8 |
| 9 | 9 | 9 |

</details>

<details>
<summary>Systems 10 to 45 (2 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 10 | 1,2 | 10 |
| 11 | 1,3 | 11 |
| 12 | 1,4 | 12 |
| 13 | 1,5 | 13 |
| 14 | 1,6 | 14 |
| 15 | 1,7 | 15 |
| 16 | 1,8 | 16 |
| 17 | 1,9 | 17 |
| 18 | 2,3 | 18 |
| 19 | 2,4 | 19 |
| 20 | 2,5 | 20 |
| 21 | 2,6 | 21 |
| 22 | 2,7 | 22 |
| 23 | 2,8 | 23 |
| 24 | 2,9 | 24 |
| 25 | 3,4 | 25 |
| 26 | 3,5 | 26 |
| 27 | 3,6 | 27 |
| 28 | 3,7 | 28 |
| 29 | 3,8 | 29 |
| 30 | 3,9 | 30 |
| 31 | 4,5 | 31 |
| 32 | 4,6 | 32 |
| 33 | 4,7 | 33 |
| 34 | 4,8 | 34 |
| 35 | 4,9 | 35 |
| 36 | 5,6 | 36 |
| 37 | 5,7 | 37 |
| 38 | 5,8 | 38 |
| 39 | 5,9 | 39 |
| 40 | 6,7 | 40 |
| 41 | 6,8 | 41 |
| 42 | 6,9 | 42 |
| 43 | 7,8 | 43 |
| 44 | 7,9 | 44 |
| 45 | 8,9 | 45 |

</details>

<details>
<summary>Systems 46 to 129 (3 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 46 | 1,2,3 | 46 |
| 47 | 1,2,4 | 47 |
| 48 | 1,2,5 | NS |
| 49 | 1,2,6 | NS |
| 50 | 1,2,7 | NS |
| 51 | 1,2,8 | NS |
| 52 | 1,2,9 | NS |
| 53 | 1,3,4 | 47 |
| 54 | 1,3,5 | NS |
| 55 | 1,3,6 | NS |
| 56 | 1,3,7 | NS |
| 57 | 1,3,8 | NS |
| 58 | 1,3,9 | NS |
| 59 | 1,4,5 | NS |
| 60 | 1,4,6 | NS |
| 61 | 1,4,7 | 48 |
| 62 | 1,4,8 | NS |
| 63 | 1,4,9 | NS |
| 64 | 1,5,6 | NS |
| 65 | 1,5,7 | NS |
| 66 | 1,5,8 | NS |
| 67 | 1,5,9 | 49 |
| 68 | 1,6,7 | NS |
| 69 | 1,6,8 | NS |
| 70 | 1,6,9 | 50 |
| 71 | 1,7,8 | NS |
| 72 | 1,7,9 | NS |
| 73 | 1,8,9 | NS |
| 74 | 2,3,4 | 51 |
| 75 | 2,3,5 | 52 |
| 76 | 2,3,6 | 52 |
| 77 | 2,3,7 | 52 |
| 78 | 2,3,8 | 52 |
| 79 | 2,3,9 | NS |
| 80 | 2,4,5 | 52 |
| 81 | 2,4,6 | 52 |
| 82 | 2,4,7 | 52 |
| 83 | 2,4,8 | 52 |
| 84 | 2,4,9 | 53 |
| 85 | 2,5,6 | 52 |
| 86 | 2,5,7 | 52 |
| 87 | 2,5,8 | 54 |
| 88 | 2,5,9 | NS |
| 89 | 2,6,7 | 52 |
| 90 | 2,6,8 | 52 |
| 91 | 2,6,9 | NS |
| 92 | 2,7,8 | 52 |
| 93 | 2,7,9 | NS |
| 94 | 2,8,9 | NS |
| 95 | 3,4,5 | 52 |
| 96 | 3,4,6 | 52 |
| 97 | 3,4,7 | 52 |
| 98 | 3,4,8 | 52 |
| 99 | 3,4,9 | NS |
| 100 | 3,5,6 | 52 |
| 101 | 3,5,7 | 55 |
| 102 | 3,5,8 | 52 |
| 103 | 3,5,9 | NS |
| 104 | 3,6,7 | 52 |
| 105 | 3,6,8 | 52 |
| 106 | 3,6,9 | 56 |
| 107 | 3,7,8 | 52 |
| 108 | 3,7,9 | NS |
| 109 | 3,8,9 | NS |
| 110 | 4,5,6 | 57 |
| 111 | 4,5,7 | 52 |
| 112 | 4,5,8 | 52 |
| 113 | 4,5,9 | 58 |
| 114 | 4,6,7 | 52 |
| 115 | 4,6,8 | 52 |
| 116 | 4,6,9 | NS |
| 117 | 4,7,8 | 52 |
| 118 | 4,7,9 | NS |
| 119 | 4,8,9 | NS |
| 120 | 5,6,7 | 52 |
| 121 | 5,6,8 | 52 |
| 122 | 5,6,9 | NS |
| 123 | 5,7,8 | 52 |
| 124 | 5,7,9 | NS |
| 125 | 5,8,9 | NS |
| 126 | 6,7,8 | 52 |
| 127 | 6,7,9 | NS |
| 128 | 6,8,9 | NS |
| 129 | 7,8,9 | 59 |

</details>

<details>
<summary>Systems 130 to 255 (4 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 130 | 1,2,3,4 | 47 |
| 131 | 1,2,3,5 | NS |
| 132 | 1,2,3,6 | NS |
| 133 | 1,2,3,7 | NS |
| 134 | 1,2,3,8 | NS |
| 135 | 1,2,3,9 | NS |
| 136 | 1,2,4,5 | NS |
| 137 | 1,2,4,6 | NS |
| 138 | 1,2,4,7 | NS |
| 139 | 1,2,4,8 | NS |
| 140 | 1,2,4,9 | NS |
| 141 | 1,2,5,6 | NS |
| 142 | 1,2,5,7 | NS |
| 143 | 1,2,5,8 | NS |
| 144 | 1,2,5,9 | NS |
| 145 | 1,2,6,7 | NS |
| 146 | 1,2,6,8 | NS |
| 147 | 1,2,6,9 | NS |
| 148 | 1,2,7,8 | NS |
| 149 | 1,2,7,9 | NS |
| 150 | 1,2,8,9 | NS |
| 151 | 1,3,4,5 | NS |
| 152 | 1,3,4,6 | NS |
| 153 | 1,3,4,7 | NS |
| 154 | 1,3,4,8 | NS |
| 155 | 1,3,4,9 | NS |
| 156 | 1,3,5,6 | NS |
| 157 | 1,3,5,7 | NS |
| 158 | 1,3,5,8 | NS |
| 159 | 1,3,5,9 | NS |
| 160 | 1,3,6,7 | NS |
| 161 | 1,3,6,8 | NS |
| 162 | 1,3,6,9 | NS |
| 163 | 1,3,7,8 | NS |
| 164 | 1,3,7,9 | NS |
| 165 | 1,3,8,9 | NS |
| 166 | 1,4,5,6 | NS |
| 167 | 1,4,5,7 | NS |
| 168 | 1,4,5,8 | NS |
| 169 | 1,4,5,9 | NS |
| 170 | 1,4,6,7 | NS |
| 171 | 1,4,6,8 | NS |
| 172 | 1,4,6,9 | NS |
| 173 | 1,4,7,8 | NS |
| 174 | 1,4,7,9 | NS |
| 175 | 1,4,8,9 | NS |
| 176 | 1,5,6,7 | NS |
| 177 | 1,5,6,8 | NS |
| 178 | 1,5,6,9 | NS |
| 179 | 1,5,7,8 | NS |
| 180 | 1,5,7,9 | NS |
| 181 | 1,5,8,9 | NS |
| 182 | 1,6,7,8 | NS |
| 183 | 1,6,7,9 | NS |
| 184 | 1,6,8,9 | NS |
| 185 | 1,7,8,9 | NS |
| 186 | 2,3,4,5 | 52 |
| 187 | 2,3,4,6 | 52 |
| 188 | 2,3,4,7 | 52 |
| 189 | 2,3,4,8 | 52 |
| 190 | 2,3,4,9 | NS |
| 191 | 2,3,5,6 | 52 |
| 192 | 2,3,5,7 | 52 |
| 193 | 2,3,5,8 | 52 |
| 194 | 2,3,5,9 | NS |
| 195 | 2,3,6,7 | 52 |
| 196 | 2,3,6,8 | 52 |
| 197 | 2,3,6,9 | NS |
| 198 | 2,3,7,8 | 52 |
| 199 | 2,3,7,9 | NS |
| 200 | 2,3,8,9 | NS |
| 201 | 2,4,5,6 | 52 |
| 202 | 2,4,5,7 | 52 |
| 203 | 2,4,5,8 | 52 |
| 204 | 2,4,5,9 | NS |
| 205 | 2,4,6,7 | 52 |
| 206 | 2,4,6,8 | 52 |
| 207 | 2,4,6,9 | NS |
| 208 | 2,4,7,8 | 52 |
| 209 | 2,4,7,9 | NS |
| 210 | 2,4,8,9 | NS |
| 211 | 2,5,6,7 | 52 |
| 212 | 2,5,6,8 | 52 |
| 213 | 2,5,6,9 | NS |
| 214 | 2,5,7,8 | 52 |
| 215 | 2,5,7,9 | NS |
| 216 | 2,5,8,9 | NS |
| 217 | 2,6,7,8 | 52 |
| 218 | 2,6,7,9 | NS |
| 219 | 2,6,8,9 | NS |
| 220 | 2,7,8,9 | NS |
| 221 | 3,4,5,6 | 52 |
| 222 | 3,4,5,7 | 52 |
| 223 | 3,4,5,8 | 52 |
| 224 | 3,4,5,9 | NS |
| 225 | 3,4,6,7 | 52 |
| 226 | 3,4,6,8 | 52 |
| 227 | 3,4,6,9 | NS |
| 228 | 3,4,7,8 | 52 |
| 229 | 3,4,7,9 | NS |
| 230 | 3,4,8,9 | NS |
| 231 | 3,5,6,7 | 52 |
| 232 | 3,5,6,8 | 52 |
| 233 | 3,5,6,9 | NS |
| 234 | 3,5,7,8 | 52 |
| 235 | 3,5,7,9 | NS |
| 236 | 3,5,8,9 | NS |
| 237 | 3,6,7,8 | 52 |
| 238 | 3,6,7,9 | NS |
| 239 | 3,6,8,9 | NS |
| 240 | 3,7,8,9 | NS |
| 241 | 4,5,6,7 | 52 |
| 242 | 4,5,6,8 | 52 |
| 243 | 4,5,6,9 | NS |
| 244 | 4,5,7,8 | 52 |
| 245 | 4,5,7,9 | NS |
| 246 | 4,5,8,9 | NS |
| 247 | 4,6,7,8 | 52 |
| 248 | 4,6,7,9 | NS |
| 249 | 4,6,8,9 | NS |
| 250 | 4,7,8,9 | NS |
| 251 | 5,6,7,8 | 52 |
| 252 | 5,6,7,9 | NS |
| 253 | 5,6,8,9 | NS |
| 254 | 5,7,8,9 | NS |
| 255 | 6,7,8,9 | NS |

</details>

<details>
<summary>Systems 256 to 381 (5 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 256 | 1,2,3,4,5 | NS |
| 257 | 1,2,3,4,6 | NS |
| 258 | 1,2,3,4,7 | NS |
| 259 | 1,2,3,4,8 | NS |
| 260 | 1,2,3,4,9 | NS |
| 261 | 1,2,3,5,6 | NS |
| 262 | 1,2,3,5,7 | NS |
| 263 | 1,2,3,5,8 | NS |
| 264 | 1,2,3,5,9 | NS |
| 265 | 1,2,3,6,7 | NS |
| 266 | 1,2,3,6,8 | NS |
| 267 | 1,2,3,6,9 | NS |
| 268 | 1,2,3,7,8 | NS |
| 269 | 1,2,3,7,9 | NS |
| 270 | 1,2,3,8,9 | NS |
| 271 | 1,2,4,5,6 | NS |
| 272 | 1,2,4,5,7 | NS |
| 273 | 1,2,4,5,8 | NS |
| 274 | 1,2,4,5,9 | NS |
| 275 | 1,2,4,6,7 | NS |
| 276 | 1,2,4,6,8 | NS |
| 277 | 1,2,4,6,9 | NS |
| 278 | 1,2,4,7,8 | NS |
| 279 | 1,2,4,7,9 | NS |
| 280 | 1,2,4,8,9 | NS |
| 281 | 1,2,5,6,7 | NS |
| 282 | 1,2,5,6,8 | NS |
| 283 | 1,2,5,6,9 | NS |
| 284 | 1,2,5,7,8 | NS |
| 285 | 1,2,5,7,9 | NS |
| 286 | 1,2,5,8,9 | NS |
| 287 | 1,2,6,7,8 | NS |
| 288 | 1,2,6,7,9 | NS |
| 289 | 1,2,6,8,9 | NS |
| 290 | 1,2,7,8,9 | NS |
| 291 | 1,3,4,5,6 | NS |
| 292 | 1,3,4,5,7 | NS |
| 293 | 1,3,4,5,8 | NS |
| 294 | 1,3,4,5,9 | NS |
| 295 | 1,3,4,6,7 | NS |
| 296 | 1,3,4,6,8 | NS |
| 297 | 1,3,4,6,9 | NS |
| 298 | 1,3,4,7,8 | NS |
| 299 | 1,3,4,7,9 | NS |
| 300 | 1,3,4,8,9 | NS |
| 301 | 1,3,5,6,7 | NS |
| 302 | 1,3,5,6,8 | NS |
| 303 | 1,3,5,6,9 | NS |
| 304 | 1,3,5,7,8 | NS |
| 305 | 1,3,5,7,9 | NS |
| 306 | 1,3,5,8,9 | NS |
| 307 | 1,3,6,7,8 | NS |
| 308 | 1,3,6,7,9 | NS |
| 309 | 1,3,6,8,9 | NS |
| 310 | 1,3,7,8,9 | NS |
| 311 | 1,4,5,6,7 | NS |
| 312 | 1,4,5,6,8 | NS |
| 313 | 1,4,5,6,9 | NS |
| 314 | 1,4,5,7,8 | NS |
| 315 | 1,4,5,7,9 | NS |
| 316 | 1,4,5,8,9 | NS |
| 317 | 1,4,6,7,8 | NS |
| 318 | 1,4,6,7,9 | NS |
| 319 | 1,4,6,8,9 | NS |
| 320 | 1,4,7,8,9 | NS |
| 321 | 1,5,6,7,8 | NS |
| 322 | 1,5,6,7,9 | NS |
| 323 | 1,5,6,8,9 | NS |
| 324 | 1,5,7,8,9 | NS |
| 325 | 1,6,7,8,9 | NS |
| 326 | 2,3,4,5,6 | 52 |
| 327 | 2,3,4,5,7 | 52 |
| 328 | 2,3,4,5,8 | 52 |
| 329 | 2,3,4,5,9 | NS |
| 330 | 2,3,4,6,7 | 52 |
| 331 | 2,3,4,6,8 | 52 |
| 332 | 2,3,4,6,9 | NS |
| 333 | 2,3,4,7,8 | 52 |
| 334 | 2,3,4,7,9 | NS |
| 335 | 2,3,4,8,9 | NS |
| 336 | 2,3,5,6,7 | 52 |
| 337 | 2,3,5,6,8 | 52 |
| 338 | 2,3,5,6,9 | NS |
| 339 | 2,3,5,7,8 | 52 |
| 340 | 2,3,5,7,9 | NS |
| 341 | 2,3,5,8,9 | NS |
| 342 | 2,3,6,7,8 | 52 |
| 343 | 2,3,6,7,9 | NS |
| 344 | 2,3,6,8,9 | NS |
| 345 | 2,3,7,8,9 | NS |
| 346 | 2,4,5,6,7 | 52 |
| 347 | 2,4,5,6,8 | 52 |
| 348 | 2,4,5,6,9 | NS |
| 349 | 2,4,5,7,8 | 52 |
| 350 | 2,4,5,7,9 | NS |
| 351 | 2,4,5,8,9 | NS |
| 352 | 2,4,6,7,8 | 52 |
| 353 | 2,4,6,7,9 | NS |
| 354 | 2,4,6,8,9 | NS |
| 355 | 2,4,7,8,9 | NS |
| 356 | 2,5,6,7,8 | 52 |
| 357 | 2,5,6,7,9 | NS |
| 358 | 2,5,6,8,9 | NS |
| 359 | 2,5,7,8,9 | NS |
| 360 | 2,6,7,8,9 | NS |
| 361 | 3,4,5,6,7 | 52 |
| 362 | 3,4,5,6,8 | 52 |
| 363 | 3,4,5,6,9 | NS |
| 364 | 3,4,5,7,8 | 52 |
| 365 | 3,4,5,7,9 | NS |
| 366 | 3,4,5,8,9 | NS |
| 367 | 3,4,6,7,8 | 52 |
| 368 | 3,4,6,7,9 | NS |
| 369 | 3,4,6,8,9 | NS |
| 370 | 3,4,7,8,9 | NS |
| 371 | 3,5,6,7,8 | 52 |
| 372 | 3,5,6,7,9 | NS |
| 373 | 3,5,6,8,9 | NS |
| 374 | 3,5,7,8,9 | NS |
| 375 | 3,6,7,8,9 | NS |
| 376 | 4,5,6,7,8 | 52 |
| 377 | 4,5,6,7,9 | NS |
| 378 | 4,5,6,8,9 | NS |
| 379 | 4,5,7,8,9 | NS |
| 380 | 4,6,7,8,9 | NS |
| 381 | 5,6,7,8,9 | NS |

</details>

<details>
<summary>Systems 382 to 465 (6 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 382 | 1,2,3,4,5,6 | NS |
| 383 | 1,2,3,4,5,7 | NS |
| 384 | 1,2,3,4,5,8 | NS |
| 385 | 1,2,3,4,5,9 | NS |
| 386 | 1,2,3,4,6,7 | NS |
| 387 | 1,2,3,4,6,8 | NS |
| 388 | 1,2,3,4,6,9 | NS |
| 389 | 1,2,3,4,7,8 | NS |
| 390 | 1,2,3,4,7,9 | NS |
| 391 | 1,2,3,4,8,9 | NS |
| 392 | 1,2,3,5,6,7 | NS |
| 393 | 1,2,3,5,6,8 | NS |
| 394 | 1,2,3,5,6,9 | NS |
| 395 | 1,2,3,5,7,8 | NS |
| 396 | 1,2,3,5,7,9 | NS |
| 397 | 1,2,3,5,8,9 | NS |
| 398 | 1,2,3,6,7,8 | NS |
| 399 | 1,2,3,6,7,9 | NS |
| 400 | 1,2,3,6,8,9 | NS |
| 401 | 1,2,3,7,8,9 | NS |
| 402 | 1,2,4,5,6,7 | NS |
| 403 | 1,2,4,5,6,8 | NS |
| 404 | 1,2,4,5,6,9 | NS |
| 405 | 1,2,4,5,7,8 | NS |
| 406 | 1,2,4,5,7,9 | NS |
| 407 | 1,2,4,5,8,9 | NS |
| 408 | 1,2,4,6,7,8 | NS |
| 409 | 1,2,4,6,7,9 | NS |
| 410 | 1,2,4,6,8,9 | NS |
| 411 | 1,2,4,7,8,9 | NS |
| 412 | 1,2,5,6,7,8 | NS |
| 413 | 1,2,5,6,7,9 | NS |
| 414 | 1,2,5,6,8,9 | NS |
| 415 | 1,2,5,7,8,9 | NS |
| 416 | 1,2,6,7,8,9 | NS |
| 417 | 1,3,4,5,6,7 | NS |
| 418 | 1,3,4,5,6,8 | NS |
| 419 | 1,3,4,5,6,9 | NS |
| 420 | 1,3,4,5,7,8 | NS |
| 421 | 1,3,4,5,7,9 | NS |
| 422 | 1,3,4,5,8,9 | NS |
| 423 | 1,3,4,6,7,8 | NS |
| 424 | 1,3,4,6,7,9 | NS |
| 425 | 1,3,4,6,8,9 | NS |
| 426 | 1,3,4,7,8,9 | NS |
| 427 | 1,3,5,6,7,8 | NS |
| 428 | 1,3,5,6,7,9 | NS |
| 429 | 1,3,5,6,8,9 | NS |
| 430 | 1,3,5,7,8,9 | NS |
| 431 | 1,3,6,7,8,9 | NS |
| 432 | 1,4,5,6,7,8 | NS |
| 433 | 1,4,5,6,7,9 | NS |
| 434 | 1,4,5,6,8,9 | NS |
| 435 | 1,4,5,7,8,9 | NS |
| 436 | 1,4,6,7,8,9 | NS |
| 437 | 1,5,6,7,8,9 | NS |
| 438 | 2,3,4,5,6,7 | 52 |
| 439 | 2,3,4,5,6,8 | 52 |
| 440 | 2,3,4,5,6,9 | NS |
| 441 | 2,3,4,5,7,8 | 52 |
| 442 | 2,3,4,5,7,9 | NS |
| 443 | 2,3,4,5,8,9 | NS |
| 444 | 2,3,4,6,7,8 | 52 |
| 445 | 2,3,4,6,7,9 | NS |
| 446 | 2,3,4,6,8,9 | NS |
| 447 | 2,3,4,7,8,9 | NS |
| 448 | 2,3,5,6,7,8 | 52 |
| 449 | 2,3,5,6,7,9 | NS |
| 450 | 2,3,5,6,8,9 | NS |
| 451 | 2,3,5,7,8,9 | NS |
| 452 | 2,3,6,7,8,9 | NS |
| 453 | 2,4,5,6,7,8 | 52 |
| 454 | 2,4,5,6,7,9 | NS |
| 455 | 2,4,5,6,8,9 | NS |
| 456 | 2,4,5,7,8,9 | NS |
| 457 | 2,4,6,7,8,9 | NS |
| 458 | 2,5,6,7,8,9 | NS |
| 459 | 3,4,5,6,7,8 | 52 |
| 460 | 3,4,5,6,7,9 | NS |
| 461 | 3,4,5,6,8,9 | NS |
| 462 | 3,4,5,7,8,9 | NS |
| 463 | 3,4,6,7,8,9 | NS |
| 464 | 3,5,6,7,8,9 | NS |
| 465 | 4,5,6,7,8,9 | NS |

</details>

<details>
<summary>Systems 466 to 501 (7 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 466 | 1,2,3,4,5,6,7 | NS |
| 467 | 1,2,3,4,5,6,8 | NS |
| 468 | 1,2,3,4,5,6,9 | NS |
| 469 | 1,2,3,4,5,7,8 | NS |
| 470 | 1,2,3,4,5,7,9 | NS |
| 471 | 1,2,3,4,5,8,9 | NS |
| 472 | 1,2,3,4,6,7,8 | NS |
| 473 | 1,2,3,4,6,7,9 | NS |
| 474 | 1,2,3,4,6,8,9 | NS |
| 475 | 1,2,3,4,7,8,9 | NS |
| 476 | 1,2,3,5,6,7,8 | NS |
| 477 | 1,2,3,5,6,7,9 | NS |
| 478 | 1,2,3,5,6,8,9 | NS |
| 479 | 1,2,3,5,7,8,9 | NS |
| 480 | 1,2,3,6,7,8,9 | NS |
| 481 | 1,2,4,5,6,7,8 | NS |
| 482 | 1,2,4,5,6,7,9 | NS |
| 483 | 1,2,4,5,6,8,9 | NS |
| 484 | 1,2,4,5,7,8,9 | NS |
| 485 | 1,2,4,6,7,8,9 | NS |
| 486 | 1,2,5,6,7,8,9 | NS |
| 487 | 1,3,4,5,6,7,8 | NS |
| 488 | 1,3,4,5,6,7,9 | NS |
| 489 | 1,3,4,5,6,8,9 | NS |
| 490 | 1,3,4,5,7,8,9 | NS |
| 491 | 1,3,4,6,7,8,9 | NS |
| 492 | 1,3,5,6,7,8,9 | NS |
| 493 | 1,4,5,6,7,8,9 | NS |
| 494 | 2,3,4,5,6,7,8 | 52 |
| 495 | 2,3,4,5,6,7,9 | NS |
| 496 | 2,3,4,5,6,8,9 | NS |
| 497 | 2,3,4,5,7,8,9 | NS |
| 498 | 2,3,4,6,7,8,9 | NS |
| 499 | 2,3,5,6,7,8,9 | NS |
| 500 | 2,4,5,6,7,8,9 | NS |
| 501 | 3,4,5,6,7,8,9 | NS |

</details>

<details>
<summary>Systems 502 to 510 (8 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 502 | 1,2,3,4,5,6,7,8 | NS |
| 503 | 1,2,3,4,5,6,7,9 | NS |
| 504 | 1,2,3,4,5,6,8,9 | NS |
| 505 | 1,2,3,4,5,7,8,9 | NS |
| 506 | 1,2,3,4,6,7,8,9 | NS |
| 507 | 1,2,3,5,6,7,8,9 | NS |
| 508 | 1,2,4,5,6,7,8,9 | NS |
| 509 | 1,3,4,5,6,7,8,9 | NS |
| 510 | 2,3,4,5,6,7,8,9 | NS |

</details>

<details>
<summary>Systems 511 to 511 (9 equations)</summary>

| System | Row indices | Group for Example 3.5 |
|---:|---|---:|
| 511 | 1,2,3,4,5,6,7,8,9 | NS |

</details>

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Generic roots | Example 3.5 |
| :--- | ---: | ---: |
| One-row equations | 9 | 9 |
| All systems | 511 | 511 |
| Systems solved by RREF | 45 | 45 |
| Intersections | 84 | 149 |
| Feasible systems | 45 | 155 |
| Groups | 45 | 59 |
| Groups consisting entirely of overdetermined systems | 0 (0.00%) | 14 (23.73%) |
| Groups containing at least one overdetermined system | 0 (0.00%) | 14 (23.73%) |

Both percentages refer to all groups in the corresponding column. The last count includes the preceding one.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

All input roots are nonzero in the cases tabulated above. Hence $\mathrm{ZMC}=\varnothing$. For arbitrary roots, the [rank conditions](#arbitrary-roots) include the zero-column test.

### NS

**Generic roots**

Inclusive ranges of system numbers. The total is 466.

46–511.

**Example 3.5**

There are 356 systems with no admissible pair. Ranges include both endpoints.

48–52, 54–60, 62–66, 68–69, 71–73, 79, 88, 91, 93–94, 99, 103, 108–109, 116, 118–119, 122, 124–125, 127–128, 131–185, 190, 194, 197, 199–200, 204, 207, 209–210, 213, 215–216, 218–220, 224, 227, 229–230, 233, 235–236, 238–240, 243, 245–246, 248–250, 252–325, 329, 332, 334–335, 338, 340–341, 343–345, 348, 350–351, 353–355, 357–360, 363, 365–366, 368–370, 372–375, 377–437, 440, 442–443, 445–447, 449–452, 454–458, 460–493, 495–511.

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl) · [catalogue.jl](../julia%20codes/catalogue.jl) · [example_3_5.jl](../supplementary%20material/data/2_cubic/example_3_5.jl) · [stopping_levels.jl](../supplementary%20material/benchmark/stopping_levels.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
