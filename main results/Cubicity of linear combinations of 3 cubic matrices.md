# Cubicity of linear combinations of three commuting cubic matrices

## Problem

Let $A_1,\ldots,A_3\in\mathbb C^{n\times n}$ be nonzero pairwise commuting diagonalizable matrices with $\sigma(A_i)\subseteq\Lambda_i=\{x_{i,1},x_{i,2},x_{i,3}\}$ for $1\le i\le 3$. We determine all $(c_1,\ldots,c_3)\in(\mathbb C^\times)^3$ for which $\sigma(c_1A_1+\cdots+c_3A_3)\subseteq\Gamma=\{g_1,g_2,g_3\}$. The prescribed sets may properly contain the corresponding spectra.

In the generic case, the input and target roots are algebraically independent over $\mathbb Q$. In Example 3.12, $\Lambda_1=\{1,2,3\}$ and $\Lambda_2=\{10,12,14\}$ in both cases.

| Case | $\Lambda_3$ | $\Gamma$ |
| :--- | ---: | ---: |
| [Example 3.12a](#example-312a) | $\{20,24,28\}$ | $\{52,56,60\}$ |
| [Example 3.12b](#example-312b) | $\{-36,-32,-28\}$ | $\{-4,0,4\}$ |

## Statistics

| Quantity | Generic roots | Example 3.12a | Example 3.12b |
| :--- | ---: | ---: | ---: |
| One-row equations | 27 | 27 | 27 |
| All systems | 134,217,727 | 134,217,727 | 134,217,727 |
| Systems solved by RREF | 3,303 | 3,303 | 3,303 |
| Intersections | 16,902 | 554,375 | 557,346 |
| Feasible systems | 3,438 | 549,392 | 551,240 |
| Groups | 3,438 | 6,011 | 5,942 |
| Groups consisting entirely of overdetermined systems | 162 (4.71%) | 2,783 (46.30%) | 2,672 (44.97%) |
| Groups containing at least one overdetermined system | 162 (4.71%) | 2,784 (46.32%) | 2,675 (45.02%) |

Both percentages refer to all groups in the corresponding column. The last count includes the preceding one.

## One-row equations

The following table gives the rows in the prescribed order. For the numerical examples, we substitute the corresponding roots in this table.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(x_{1,1},x_{2,1},x_{3,1})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,1}c_3\in\Gamma$ |
| 2 | $(x_{1,1},x_{2,1},x_{3,2})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,2}c_3\in\Gamma$ |
| 3 | $(x_{1,1},x_{2,1},x_{3,3})$ | $x_{1,1}c_1+x_{2,1}c_2+x_{3,3}c_3\in\Gamma$ |
| 4 | $(x_{1,1},x_{2,2},x_{3,1})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,1}c_3\in\Gamma$ |
| 5 | $(x_{1,1},x_{2,2},x_{3,2})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,2}c_3\in\Gamma$ |
| 6 | $(x_{1,1},x_{2,2},x_{3,3})$ | $x_{1,1}c_1+x_{2,2}c_2+x_{3,3}c_3\in\Gamma$ |
| 7 | $(x_{1,1},x_{2,3},x_{3,1})$ | $x_{1,1}c_1+x_{2,3}c_2+x_{3,1}c_3\in\Gamma$ |
| 8 | $(x_{1,1},x_{2,3},x_{3,2})$ | $x_{1,1}c_1+x_{2,3}c_2+x_{3,2}c_3\in\Gamma$ |
| 9 | $(x_{1,1},x_{2,3},x_{3,3})$ | $x_{1,1}c_1+x_{2,3}c_2+x_{3,3}c_3\in\Gamma$ |
| 10 | $(x_{1,2},x_{2,1},x_{3,1})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,1}c_3\in\Gamma$ |
| 11 | $(x_{1,2},x_{2,1},x_{3,2})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,2}c_3\in\Gamma$ |
| 12 | $(x_{1,2},x_{2,1},x_{3,3})$ | $x_{1,2}c_1+x_{2,1}c_2+x_{3,3}c_3\in\Gamma$ |
| 13 | $(x_{1,2},x_{2,2},x_{3,1})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,1}c_3\in\Gamma$ |
| 14 | $(x_{1,2},x_{2,2},x_{3,2})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,2}c_3\in\Gamma$ |
| 15 | $(x_{1,2},x_{2,2},x_{3,3})$ | $x_{1,2}c_1+x_{2,2}c_2+x_{3,3}c_3\in\Gamma$ |
| 16 | $(x_{1,2},x_{2,3},x_{3,1})$ | $x_{1,2}c_1+x_{2,3}c_2+x_{3,1}c_3\in\Gamma$ |
| 17 | $(x_{1,2},x_{2,3},x_{3,2})$ | $x_{1,2}c_1+x_{2,3}c_2+x_{3,2}c_3\in\Gamma$ |
| 18 | $(x_{1,2},x_{2,3},x_{3,3})$ | $x_{1,2}c_1+x_{2,3}c_2+x_{3,3}c_3\in\Gamma$ |
| 19 | $(x_{1,3},x_{2,1},x_{3,1})$ | $x_{1,3}c_1+x_{2,1}c_2+x_{3,1}c_3\in\Gamma$ |
| 20 | $(x_{1,3},x_{2,1},x_{3,2})$ | $x_{1,3}c_1+x_{2,1}c_2+x_{3,2}c_3\in\Gamma$ |
| 21 | $(x_{1,3},x_{2,1},x_{3,3})$ | $x_{1,3}c_1+x_{2,1}c_2+x_{3,3}c_3\in\Gamma$ |
| 22 | $(x_{1,3},x_{2,2},x_{3,1})$ | $x_{1,3}c_1+x_{2,2}c_2+x_{3,1}c_3\in\Gamma$ |
| 23 | $(x_{1,3},x_{2,2},x_{3,2})$ | $x_{1,3}c_1+x_{2,2}c_2+x_{3,2}c_3\in\Gamma$ |
| 24 | $(x_{1,3},x_{2,2},x_{3,3})$ | $x_{1,3}c_1+x_{2,2}c_2+x_{3,3}c_3\in\Gamma$ |
| 25 | $(x_{1,3},x_{2,3},x_{3,1})$ | $x_{1,3}c_1+x_{2,3}c_2+x_{3,1}c_3\in\Gamma$ |
| 26 | $(x_{1,3},x_{2,3},x_{3,2})$ | $x_{1,3}c_1+x_{2,3}c_2+x_{3,2}c_3\in\Gamma$ |
| 27 | $(x_{1,3},x_{2,3},x_{3,3})$ | $x_{1,3}c_1+x_{2,3}c_2+x_{3,3}c_3\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

<details>
<summary>Rows for Example 3.12a</summary>

| ID | Row | ID | Row | ID | Row |
|---:|---|---:|---|---:|---|
| 1 | $(1,10,20)$ | 10 | $(2,10,20)$ | 19 | $(3,10,20)$ |
| 2 | $(1,10,24)$ | 11 | $(2,10,24)$ | 20 | $(3,10,24)$ |
| 3 | $(1,10,28)$ | 12 | $(2,10,28)$ | 21 | $(3,10,28)$ |
| 4 | $(1,12,20)$ | 13 | $(2,12,20)$ | 22 | $(3,12,20)$ |
| 5 | $(1,12,24)$ | 14 | $(2,12,24)$ | 23 | $(3,12,24)$ |
| 6 | $(1,12,28)$ | 15 | $(2,12,28)$ | 24 | $(3,12,28)$ |
| 7 | $(1,14,20)$ | 16 | $(2,14,20)$ | 25 | $(3,14,20)$ |
| 8 | $(1,14,24)$ | 17 | $(2,14,24)$ | 26 | $(3,14,24)$ |
| 9 | $(1,14,28)$ | 18 | $(2,14,28)$ | 27 | $(3,14,28)$ |

</details>

<details>
<summary>Rows for Example 3.12b</summary>

| ID | Row | ID | Row | ID | Row |
|---:|---|---:|---|---:|---|
| 1 | $(1,10,-36)$ | 10 | $(2,10,-36)$ | 19 | $(3,10,-36)$ |
| 2 | $(1,10,-32)$ | 11 | $(2,10,-32)$ | 20 | $(3,10,-32)$ |
| 3 | $(1,10,-28)$ | 12 | $(2,10,-28)$ | 21 | $(3,10,-28)$ |
| 4 | $(1,12,-36)$ | 13 | $(2,12,-36)$ | 22 | $(3,12,-36)$ |
| 5 | $(1,12,-32)$ | 14 | $(2,12,-32)$ | 23 | $(3,12,-32)$ |
| 6 | $(1,12,-28)$ | 15 | $(2,12,-28)$ | 24 | $(3,12,-28)$ |
| 7 | $(1,14,-36)$ | 16 | $(2,14,-36)$ | 25 | $(3,14,-36)$ |
| 8 | $(1,14,-32)$ | 17 | $(2,14,-32)$ | 26 | $(3,14,-32)$ |
| 9 | $(1,14,-28)$ | 18 | $(2,14,-28)$ | 27 | $(3,14,-28)$ |

</details>

## ZMC

All input roots are nonzero in the cases tabulated above. Hence $\mathrm{ZMC}=\varnothing$.

## NS

**Generic roots**

<details>
<summary>Infeasible systems for generic roots</summary>

Inclusive ranges of system numbers. The total is 134,214,289.

379, 430, 559, 753, 876, 1051, 1168, 1280, 1436, 1681, 1904, 1974, 2106, 2288, 2451, 2488, 2521, 2655, 2773, 2849, 3084, 3220, 3235, 3261, 3280, 3284, 3303–3498, 3500–3537, 3539–3588, 3590–3600, 3602–3775, 3777–3814, 3816–3865, 3867–3877, 3879–3998, 4000–4014, 4016–4106, 4108–4113, 4115–4213, 4215–4330, 4332–4424, 4426–4541, 4543–4632, 4634–4648, 4650–4740,

4742–4747, 4749–4787, 4789–4904, 4906–4941, 4943–5058, 5060–6088, 6090–6124, 6126–6169, 6171–6178, 6180–6297, 6299–6405, 6407–6512, 6514–6545, 6547–6629, 6631–6644, 6646–6740, 6742–6848, 6850–6931, 6933–7039, 7041–7086, 7088–7119, 7121–7203, 7205–7218, 7220–7257, 7259–7365, 7367–8336, 8338–8435, 8437–8568, 8570–8667, 8669–8746, 8748–8763, 8765–8863, 8865–8871, 8873–8970, 8972–9069, 9071–9142, 9144–9241, 9243–9263, 9265–9280, 9282–9380, 9382–9388, 9390–10305, 10307–10392, 10394–10422, 10424–10455,

10457–10516, 10518–10603, 10605–10633, 10635–10666, 10668–10769, 10771–10782, 10784–10850, 10852–10854, 10856–10927, 10929–11017, 11019–11081, 11083–11171, 11173–12072, 12074–12153, 12155–12180, 12182–12207, 12209–12308, 12310–12389, 12391–12466, 12468–12493, 12495–12556, 12558–12565, 12567–12634, 12636–12715, 12717–13650, 13652–13722, 13724–13822, 13824–13894, 13896–13949, 13951–13963, 13965–14039, 14041–14044, 14046–14886, 14888–14934, 14936–15003, 15005–15024, 15026–15040, 15042–15088, 15090–15157, 15159–15178, 15180–16025, 16027–16070, 16072–16133, 16135–16151, 16153–17898,

17900–17910, 17912–18004, 18006–18016, 18018–18083, 18085–18090, 18092–18154, 18156–18221, 18223–18285, 18287–18292, 18294–18323, 18325–18360, 18362–18568, 18570–18577, 18579–18642, 18644–18713, 18715–18728, 18730–18788, 18790–18844, 18846–18882, 18884–18897, 18899–18927, 18929–19103, 19105–19182, 19184–19234, 19236–19242, 19244–19305, 19307–19351, 19353–19373, 19375–19381, 19383–19530, 19532–19563, 19565–19597, 19599–19630, 19632–19679, 19681–19683, 19685–19720, 19722–19757, 19759–19890, 19892–19917, 19919–19964, 19966–20005, 20007–20014, 20016–20047, 20049–20187, 20189–20233,

20235–20261, 20263–20266, 20268–20367, 20369–20388, 20390–20404, 20406–20425, 20427–20531, 20533–20549, 20551–134217727.

</details>

**Example 3.12**

A system is infeasible if and only if its row index set is contained in none of the listed closures. There are 133,668,335 such systems in the first case and 133,666,487 in the second.

## Groups

An asterisk indicates that every system in the group is overdetermined. Group numbers refer to the specified roots.

### Generic roots

For a representative with row index set $S$, let $A$ be the matrix with rows $r_j$, $j\in S$, in increasing order of $j$. The digits of $B$ select independent rows of $A$, and those of $P$ select pivot columns. Thus, `13` selects the first and third positions. Let $J$ consist of the remaining columns in increasing order.

For each word $w$ in list $L$, put

$$
c_J=t,\qquad c_P=(A_{B,P})^{-1}\big((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\big),\qquad r=|B|.
$$

The union of these families over the words in $L$ gives $F(S)$. The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single coefficient vector. The transformation for any other member of the group is the identity.

<details>
<summary>Right-hand sides for the representatives</summary>

A digit $a$ stands for $g_a$. Read each word in the order of $B$.

| List | Words |
|---:|---|
| 1 | 1, 2, 3 |
| 2 | 12, 13, 21, 23, 31, 32 |
| 3 | 11, 12, 13, 21, 22, 23, 31, 32, 33 |
| 4 | 122, 123, 132, 133, 211, 213, 231, 233, 311, 312, 321, 322 |
| 5 | 121, 123, 131, 132, 212, 213, 231, 232, 312, 313, 321, 323 |
| 6 | 121, 122, 123, 131, 132, 133, 211, 212, 213, 231, 232, 233, 311, 312, 313, 321, 322, 323 |
| 7 | 112, 113, 121, 123, 131, 132, 212, 213, 221, 223, 231, 232, 312, 313, 321, 323, 331, 332 |
| 8 | 112, 113, 122, 123, 132, 133, 211, 213, 221, 223, 231, 233, 311, 312, 321, 322, 331, 332 |
| 9 | 112, 113, 121, 122, 123, 131, 132, 133, 211, 212, 213, 221, 223, 231, 232, 233, 311, 312, 313, 321, 322, 323, 331, 332 |
| 10 | 111, 112, 113, 121, 122, 123, 131, 132, 133, 211, 212, 213, 221, 222, 223, 231, 232, 233, 311, 312, 313, 321, 322, 323, 331, 332, 333 |
| 11 | 112, 113, 123, 132, 213, 221, 223, 231, 312, 321, 331, 332 |
| 12 | 121, 131, 212, 232, 313, 323 |
| 13 | 112, 113, 221, 223, 331, 332 |

</details>

<details>
<summary>Verification for algebraically independent roots</summary>

The calculation uses a distinct power of an integer base for each root. For input or target column $j$, starting at zero, the exponent is $a(d+1)^j$ for choice $a$ among $d$ roots. In any minor of an augmented system, a product takes at most one root from each column. The exponent identifies that monomial, and the base exceeds the sum of the absolute coefficients in the determinant. This preserves the zero tests for ranks, consistency, forced zero coordinates and equality of the corresponding affine components. The formula above uses the original indeterminates.

</details>

<details>
<summary>Groups 1–100</summary>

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

**Representative** $10_{(10)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 11

**Representative** $11_{(11)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 12

**Representative** $12_{(12)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 13

**Representative** $13_{(13)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 14

**Representative** $14_{(14)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 15

**Representative** $15_{(15)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 16

**Representative** $16_{(16)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 17

**Representative** $17_{(17)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 18

**Representative** $18_{(18)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 19

**Representative** $19_{(19)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 20

**Representative** $20_{(20)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 21

**Representative** $21_{(21)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 22

**Representative** $22_{(22)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 23

**Representative** $23_{(23)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 24

**Representative** $24_{(24)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 25

**Representative** $25_{(25)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 26

**Representative** $26_{(26)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 27

**Representative** $27_{(27)}$

$B=1,\quad P=1,\quad L=1$.

#### Group 28

**Representative** $28_{(1,2)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 29

**Representative** $29_{(1,3)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 30

**Representative** $30_{(1,4)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 31

**Representative** $31_{(1,5)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 32

**Representative** $32_{(1,6)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 33

**Representative** $33_{(1,7)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 34

**Representative** $34_{(1,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 35

**Representative** $35_{(1,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 36

**Representative** $36_{(1,10)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 37

**Representative** $37_{(1,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 38

**Representative** $38_{(1,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 39

**Representative** $39_{(1,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 40

**Representative** $40_{(1,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 41

**Representative** $41_{(1,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 42

**Representative** $42_{(1,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 43

**Representative** $43_{(1,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 44

**Representative** $44_{(1,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 45

**Representative** $45_{(1,19)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 46

**Representative** $46_{(1,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 47

**Representative** $47_{(1,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 48

**Representative** $48_{(1,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 49

**Representative** $49_{(1,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 50

**Representative** $50_{(1,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 51

**Representative** $51_{(1,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 52

**Representative** $52_{(1,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 53

**Representative** $53_{(1,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 54

**Representative** $54_{(2,3)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 55

**Representative** $55_{(2,4)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 56

**Representative** $56_{(2,5)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 57

**Representative** $57_{(2,6)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 58

**Representative** $58_{(2,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 59

**Representative** $59_{(2,8)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 60

**Representative** $60_{(2,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 61

**Representative** $61_{(2,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 62

**Representative** $62_{(2,11)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 63

**Representative** $63_{(2,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 64

**Representative** $64_{(2,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 65

**Representative** $65_{(2,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 66

**Representative** $66_{(2,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 67

**Representative** $67_{(2,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 68

**Representative** $68_{(2,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 69

**Representative** $69_{(2,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 70

**Representative** $70_{(2,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 71

**Representative** $71_{(2,20)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 72

**Representative** $72_{(2,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 73

**Representative** $73_{(2,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 74

**Representative** $74_{(2,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 75

**Representative** $75_{(2,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 76

**Representative** $76_{(2,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 77

**Representative** $77_{(2,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 78

**Representative** $78_{(2,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 79

**Representative** $79_{(3,4)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 80

**Representative** $80_{(3,5)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 81

**Representative** $81_{(3,6)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 82

**Representative** $82_{(3,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 83

**Representative** $83_{(3,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 84

**Representative** $84_{(3,9)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 85

**Representative** $85_{(3,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 86

**Representative** $86_{(3,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 87

**Representative** $87_{(3,12)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 88

**Representative** $88_{(3,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 89

**Representative** $89_{(3,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 90

**Representative** $90_{(3,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 91

**Representative** $91_{(3,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 92

**Representative** $92_{(3,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 93

**Representative** $93_{(3,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 94

**Representative** $94_{(3,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 95

**Representative** $95_{(3,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 96

**Representative** $96_{(3,21)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 97

**Representative** $97_{(3,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 98

**Representative** $98_{(3,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 99

**Representative** $99_{(3,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 100

**Representative** $100_{(3,25)}$

$B=12,\quad P=12,\quad L=3$.

</details>

<details>
<summary>Groups 101–200</summary>

#### Group 101

**Representative** $101_{(3,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 102

**Representative** $102_{(3,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 103

**Representative** $103_{(4,5)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 104

**Representative** $104_{(4,6)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 105

**Representative** $105_{(4,7)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 106

**Representative** $106_{(4,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 107

**Representative** $107_{(4,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 108

**Representative** $108_{(4,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 109

**Representative** $109_{(4,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 110

**Representative** $110_{(4,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 111

**Representative** $111_{(4,13)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 112

**Representative** $112_{(4,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 113

**Representative** $113_{(4,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 114

**Representative** $114_{(4,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 115

**Representative** $115_{(4,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 116

**Representative** $116_{(4,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 117

**Representative** $117_{(4,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 118

**Representative** $118_{(4,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 119

**Representative** $119_{(4,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 120

**Representative** $120_{(4,22)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 121

**Representative** $121_{(4,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 122

**Representative** $122_{(4,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 123

**Representative** $123_{(4,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 124

**Representative** $124_{(4,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 125

**Representative** $125_{(4,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 126

**Representative** $126_{(5,6)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 127

**Representative** $127_{(5,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 128

**Representative** $128_{(5,8)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 129

**Representative** $129_{(5,9)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 130

**Representative** $130_{(5,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 131

**Representative** $131_{(5,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 132

**Representative** $132_{(5,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 133

**Representative** $133_{(5,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 134

**Representative** $134_{(5,14)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 135

**Representative** $135_{(5,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 136

**Representative** $136_{(5,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 137

**Representative** $137_{(5,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 138

**Representative** $138_{(5,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 139

**Representative** $139_{(5,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 140

**Representative** $140_{(5,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 141

**Representative** $141_{(5,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 142

**Representative** $142_{(5,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 143

**Representative** $143_{(5,23)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 144

**Representative** $144_{(5,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 145

**Representative** $145_{(5,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 146

**Representative** $146_{(5,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 147

**Representative** $147_{(5,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 148

**Representative** $148_{(6,7)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 149

**Representative** $149_{(6,8)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 150

**Representative** $150_{(6,9)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 151

**Representative** $151_{(6,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 152

**Representative** $152_{(6,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 153

**Representative** $153_{(6,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 154

**Representative** $154_{(6,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 155

**Representative** $155_{(6,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 156

**Representative** $156_{(6,15)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 157

**Representative** $157_{(6,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 158

**Representative** $158_{(6,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 159

**Representative** $159_{(6,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 160

**Representative** $160_{(6,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 161

**Representative** $161_{(6,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 162

**Representative** $162_{(6,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 163

**Representative** $163_{(6,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 164

**Representative** $164_{(6,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 165

**Representative** $165_{(6,24)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 166

**Representative** $166_{(6,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 167

**Representative** $167_{(6,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 168

**Representative** $168_{(6,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 169

**Representative** $169_{(7,8)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 170

**Representative** $170_{(7,9)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 171

**Representative** $171_{(7,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 172

**Representative** $172_{(7,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 173

**Representative** $173_{(7,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 174

**Representative** $174_{(7,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 175

**Representative** $175_{(7,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 176

**Representative** $176_{(7,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 177

**Representative** $177_{(7,16)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 178

**Representative** $178_{(7,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 179

**Representative** $179_{(7,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 180

**Representative** $180_{(7,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 181

**Representative** $181_{(7,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 182

**Representative** $182_{(7,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 183

**Representative** $183_{(7,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 184

**Representative** $184_{(7,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 185

**Representative** $185_{(7,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 186

**Representative** $186_{(7,25)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 187

**Representative** $187_{(7,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 188

**Representative** $188_{(7,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 189

**Representative** $189_{(8,9)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 190

**Representative** $190_{(8,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 191

**Representative** $191_{(8,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 192

**Representative** $192_{(8,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 193

**Representative** $193_{(8,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 194

**Representative** $194_{(8,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 195

**Representative** $195_{(8,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 196

**Representative** $196_{(8,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 197

**Representative** $197_{(8,17)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 198

**Representative** $198_{(8,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 199

**Representative** $199_{(8,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 200

**Representative** $200_{(8,20)}$

$B=12,\quad P=12,\quad L=3$.

</details>

<details>
<summary>Groups 201–300</summary>

#### Group 201

**Representative** $201_{(8,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 202

**Representative** $202_{(8,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 203

**Representative** $203_{(8,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 204

**Representative** $204_{(8,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 205

**Representative** $205_{(8,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 206

**Representative** $206_{(8,26)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 207

**Representative** $207_{(8,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 208

**Representative** $208_{(9,10)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 209

**Representative** $209_{(9,11)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 210

**Representative** $210_{(9,12)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 211

**Representative** $211_{(9,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 212

**Representative** $212_{(9,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 213

**Representative** $213_{(9,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 214

**Representative** $214_{(9,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 215

**Representative** $215_{(9,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 216

**Representative** $216_{(9,18)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 217

**Representative** $217_{(9,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 218

**Representative** $218_{(9,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 219

**Representative** $219_{(9,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 220

**Representative** $220_{(9,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 221

**Representative** $221_{(9,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 222

**Representative** $222_{(9,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 223

**Representative** $223_{(9,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 224

**Representative** $224_{(9,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 225

**Representative** $225_{(9,27)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 226

**Representative** $226_{(10,11)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 227

**Representative** $227_{(10,12)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 228

**Representative** $228_{(10,13)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 229

**Representative** $229_{(10,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 230

**Representative** $230_{(10,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 231

**Representative** $231_{(10,16)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 232

**Representative** $232_{(10,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 233

**Representative** $233_{(10,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 234

**Representative** $234_{(10,19)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 235

**Representative** $235_{(10,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 236

**Representative** $236_{(10,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 237

**Representative** $237_{(10,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 238

**Representative** $238_{(10,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 239

**Representative** $239_{(10,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 240

**Representative** $240_{(10,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 241

**Representative** $241_{(10,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 242

**Representative** $242_{(10,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 243

**Representative** $243_{(11,12)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 244

**Representative** $244_{(11,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 245

**Representative** $245_{(11,14)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 246

**Representative** $246_{(11,15)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 247

**Representative** $247_{(11,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 248

**Representative** $248_{(11,17)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 249

**Representative** $249_{(11,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 250

**Representative** $250_{(11,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 251

**Representative** $251_{(11,20)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 252

**Representative** $252_{(11,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 253

**Representative** $253_{(11,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 254

**Representative** $254_{(11,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 255

**Representative** $255_{(11,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 256

**Representative** $256_{(11,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 257

**Representative** $257_{(11,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 258

**Representative** $258_{(11,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 259

**Representative** $259_{(12,13)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 260

**Representative** $260_{(12,14)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 261

**Representative** $261_{(12,15)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 262

**Representative** $262_{(12,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 263

**Representative** $263_{(12,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 264

**Representative** $264_{(12,18)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 265

**Representative** $265_{(12,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 266

**Representative** $266_{(12,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 267

**Representative** $267_{(12,21)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 268

**Representative** $268_{(12,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 269

**Representative** $269_{(12,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 270

**Representative** $270_{(12,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 271

**Representative** $271_{(12,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 272

**Representative** $272_{(12,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 273

**Representative** $273_{(12,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 274

**Representative** $274_{(13,14)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 275

**Representative** $275_{(13,15)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 276

**Representative** $276_{(13,16)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 277

**Representative** $277_{(13,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 278

**Representative** $278_{(13,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 279

**Representative** $279_{(13,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 280

**Representative** $280_{(13,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 281

**Representative** $281_{(13,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 282

**Representative** $282_{(13,22)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 283

**Representative** $283_{(13,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 284

**Representative** $284_{(13,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 285

**Representative** $285_{(13,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 286

**Representative** $286_{(13,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 287

**Representative** $287_{(13,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 288

**Representative** $288_{(14,15)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 289

**Representative** $289_{(14,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 290

**Representative** $290_{(14,17)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 291

**Representative** $291_{(14,18)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 292

**Representative** $292_{(14,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 293

**Representative** $293_{(14,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 294

**Representative** $294_{(14,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 295

**Representative** $295_{(14,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 296

**Representative** $296_{(14,23)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 297

**Representative** $297_{(14,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 298

**Representative** $298_{(14,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 299

**Representative** $299_{(14,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 300

**Representative** $300_{(14,27)}$

$B=12,\quad P=12,\quad L=3$.

</details>

<details>
<summary>Groups 301–400</summary>

#### Group 301

**Representative** $301_{(15,16)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 302

**Representative** $302_{(15,17)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 303

**Representative** $303_{(15,18)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 304

**Representative** $304_{(15,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 305

**Representative** $305_{(15,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 306

**Representative** $306_{(15,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 307

**Representative** $307_{(15,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 308

**Representative** $308_{(15,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 309

**Representative** $309_{(15,24)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 310

**Representative** $310_{(15,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 311

**Representative** $311_{(15,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 312

**Representative** $312_{(15,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 313

**Representative** $313_{(16,17)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 314

**Representative** $314_{(16,18)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 315

**Representative** $315_{(16,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 316

**Representative** $316_{(16,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 317

**Representative** $317_{(16,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 318

**Representative** $318_{(16,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 319

**Representative** $319_{(16,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 320

**Representative** $320_{(16,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 321

**Representative** $321_{(16,25)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 322

**Representative** $322_{(16,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 323

**Representative** $323_{(16,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 324

**Representative** $324_{(17,18)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 325

**Representative** $325_{(17,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 326

**Representative** $326_{(17,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 327

**Representative** $327_{(17,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 328

**Representative** $328_{(17,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 329

**Representative** $329_{(17,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 330

**Representative** $330_{(17,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 331

**Representative** $331_{(17,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 332

**Representative** $332_{(17,26)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 333

**Representative** $333_{(17,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 334

**Representative** $334_{(18,19)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 335

**Representative** $335_{(18,20)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 336

**Representative** $336_{(18,21)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 337

**Representative** $337_{(18,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 338

**Representative** $338_{(18,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 339

**Representative** $339_{(18,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 340

**Representative** $340_{(18,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 341

**Representative** $341_{(18,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 342

**Representative** $342_{(18,27)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 343

**Representative** $343_{(19,20)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 344

**Representative** $344_{(19,21)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 345

**Representative** $345_{(19,22)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 346

**Representative** $346_{(19,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 347

**Representative** $347_{(19,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 348

**Representative** $348_{(19,25)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 349

**Representative** $349_{(19,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 350

**Representative** $350_{(19,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 351

**Representative** $351_{(20,21)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 352

**Representative** $352_{(20,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 353

**Representative** $353_{(20,23)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 354

**Representative** $354_{(20,24)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 355

**Representative** $355_{(20,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 356

**Representative** $356_{(20,26)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 357

**Representative** $357_{(20,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 358

**Representative** $358_{(21,22)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 359

**Representative** $359_{(21,23)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 360

**Representative** $360_{(21,24)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 361

**Representative** $361_{(21,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 362

**Representative** $362_{(21,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 363

**Representative** $363_{(21,27)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 364

**Representative** $364_{(22,23)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 365

**Representative** $365_{(22,24)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 366

**Representative** $366_{(22,25)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 367

**Representative** $367_{(22,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 368

**Representative** $368_{(22,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 369

**Representative** $369_{(23,24)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 370

**Representative** $370_{(23,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 371

**Representative** $371_{(23,26)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 372

**Representative** $372_{(23,27)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 373

**Representative** $373_{(24,25)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 374

**Representative** $374_{(24,26)}$

$B=12,\quad P=12,\quad L=3$.

#### Group 375

**Representative** $375_{(24,27)}$

$B=12,\quad P=12,\quad L=2$.

#### Group 376

**Representative** $376_{(25,26)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 377

**Representative** $377_{(25,27)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 378

**Representative** $378_{(26,27)}$

$B=12,\quad P=13,\quad L=2$.

#### Group 379

**Representative** $380_{(1,2,4)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 380

**Representative** $381_{(1,2,5)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 381

**Representative** $382_{(1,2,6)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 382

**Representative** $383_{(1,2,7)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 383

**Representative** $384_{(1,2,8)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 384

**Representative** $385_{(1,2,9)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 385

**Representative** $386_{(1,2,10)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 386

**Representative** $387_{(1,2,11)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 387

**Representative** $388_{(1,2,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 388

**Representative** $389_{(1,2,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 389

**Representative** $390_{(1,2,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 390

**Representative** $391_{(1,2,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 391

**Representative** $392_{(1,2,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 392

**Representative** $393_{(1,2,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 393

**Representative** $394_{(1,2,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 394

**Representative** $395_{(1,2,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 395

**Representative** $396_{(1,2,20)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 396

**Representative** $397_{(1,2,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 397

**Representative** $398_{(1,2,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 398

**Representative** $399_{(1,2,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 399

**Representative** $400_{(1,2,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 400

**Representative** $401_{(1,2,25)}$

$B=123,\quad P=123,\quad L=6$.

</details>

<details>
<summary>Groups 401–500</summary>

#### Group 401

**Representative** $402_{(1,2,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 402

**Representative** $403_{(1,2,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 403

**Representative** $404_{(1,3,4)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 404

**Representative** $405_{(1,3,5)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 405

**Representative** $406_{(1,3,6)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 406

**Representative** $407_{(1,3,7)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 407

**Representative** $408_{(1,3,8)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 408

**Representative** $409_{(1,3,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 409

**Representative** $410_{(1,3,10)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 410

**Representative** $411_{(1,3,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 411

**Representative** $412_{(1,3,12)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 412

**Representative** $413_{(1,3,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 413

**Representative** $414_{(1,3,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 414

**Representative** $415_{(1,3,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 415

**Representative** $416_{(1,3,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 416

**Representative** $417_{(1,3,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 417

**Representative** $418_{(1,3,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 418

**Representative** $419_{(1,3,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 419

**Representative** $420_{(1,3,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 420

**Representative** $421_{(1,3,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 421

**Representative** $422_{(1,3,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 422

**Representative** $423_{(1,3,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 423

**Representative** $424_{(1,3,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 424

**Representative** $425_{(1,3,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 425

**Representative** $426_{(1,3,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 426

**Representative** $427_{(1,3,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 427

**Representative** $428_{(1,4,5)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 428

**Representative** $429_{(1,4,6)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 429

**Representative** $431_{(1,4,8)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 430

**Representative** $432_{(1,4,9)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 431

**Representative** $433_{(1,4,10)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 432

**Representative** $434_{(1,4,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 433

**Representative** $435_{(1,4,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 434

**Representative** $436_{(1,4,13)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 435

**Representative** $437_{(1,4,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 436

**Representative** $438_{(1,4,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 437

**Representative** $439_{(1,4,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 438

**Representative** $440_{(1,4,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 439

**Representative** $441_{(1,4,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 440

**Representative** $442_{(1,4,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 441

**Representative** $443_{(1,4,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 442

**Representative** $444_{(1,4,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 443

**Representative** $445_{(1,4,22)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 444

**Representative** $446_{(1,4,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 445

**Representative** $447_{(1,4,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 446

**Representative** $448_{(1,4,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 447

**Representative** $449_{(1,4,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 448

**Representative** $450_{(1,4,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 449

**Representative** $451_{(1,5,6)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 450

**Representative** $452_{(1,5,7)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 451

**Representative** $453_{(1,5,8)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 452

**Representative** $454_{(1,5,9)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 453

**Representative** $455_{(1,5,10)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 454

**Representative** $456_{(1,5,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 455

**Representative** $457_{(1,5,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 456

**Representative** $458_{(1,5,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 457

**Representative** $459_{(1,5,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 458

**Representative** $460_{(1,5,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 459

**Representative** $461_{(1,5,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 460

**Representative** $462_{(1,5,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 461

**Representative** $463_{(1,5,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 462

**Representative** $464_{(1,5,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 463

**Representative** $465_{(1,5,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 464

**Representative** $466_{(1,5,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 465

**Representative** $467_{(1,5,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 466

**Representative** $468_{(1,5,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 467

**Representative** $469_{(1,5,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 468

**Representative** $470_{(1,5,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 469

**Representative** $471_{(1,5,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 470

**Representative** $472_{(1,5,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 471

**Representative** $473_{(1,6,7)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 472

**Representative** $474_{(1,6,8)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 473

**Representative** $475_{(1,6,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 474

**Representative** $476_{(1,6,10)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 475

**Representative** $477_{(1,6,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 476

**Representative** $478_{(1,6,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 477

**Representative** $479_{(1,6,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 478

**Representative** $480_{(1,6,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 479

**Representative** $481_{(1,6,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 480

**Representative** $482_{(1,6,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 481

**Representative** $483_{(1,6,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 482

**Representative** $484_{(1,6,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 483

**Representative** $485_{(1,6,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 484

**Representative** $486_{(1,6,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 485

**Representative** $487_{(1,6,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 486

**Representative** $488_{(1,6,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 487

**Representative** $489_{(1,6,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 488

**Representative** $490_{(1,6,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 489

**Representative** $491_{(1,6,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 490

**Representative** $492_{(1,6,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 491

**Representative** $493_{(1,6,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 492

**Representative** $494_{(1,7,8)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 493

**Representative** $495_{(1,7,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 494

**Representative** $496_{(1,7,10)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 495

**Representative** $497_{(1,7,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 496

**Representative** $498_{(1,7,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 497

**Representative** $499_{(1,7,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 498

**Representative** $500_{(1,7,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 499

**Representative** $501_{(1,7,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 500

**Representative** $502_{(1,7,16)}$

$B=123,\quad P=123,\quad L=5$.

</details>

<details>
<summary>Groups 501–600</summary>

#### Group 501

**Representative** $503_{(1,7,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 502

**Representative** $504_{(1,7,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 503

**Representative** $505_{(1,7,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 504

**Representative** $506_{(1,7,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 505

**Representative** $507_{(1,7,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 506

**Representative** $508_{(1,7,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 507

**Representative** $509_{(1,7,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 508

**Representative** $510_{(1,7,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 509

**Representative** $511_{(1,7,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 510

**Representative** $512_{(1,7,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 511

**Representative** $513_{(1,7,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 512

**Representative** $514_{(1,8,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 513

**Representative** $515_{(1,8,10)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 514

**Representative** $516_{(1,8,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 515

**Representative** $517_{(1,8,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 516

**Representative** $518_{(1,8,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 517

**Representative** $519_{(1,8,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 518

**Representative** $520_{(1,8,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 519

**Representative** $521_{(1,8,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 520

**Representative** $522_{(1,8,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 521

**Representative** $523_{(1,8,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 522

**Representative** $524_{(1,8,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 523

**Representative** $525_{(1,8,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 524

**Representative** $526_{(1,8,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 525

**Representative** $527_{(1,8,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 526

**Representative** $528_{(1,8,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 527

**Representative** $529_{(1,8,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 528

**Representative** $530_{(1,8,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 529

**Representative** $531_{(1,8,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 530

**Representative** $532_{(1,8,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 531

**Representative** $533_{(1,9,10)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 532

**Representative** $534_{(1,9,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 533

**Representative** $535_{(1,9,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 534

**Representative** $536_{(1,9,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 535

**Representative** $537_{(1,9,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 536

**Representative** $538_{(1,9,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 537

**Representative** $539_{(1,9,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 538

**Representative** $540_{(1,9,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 539

**Representative** $541_{(1,9,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 540

**Representative** $542_{(1,9,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 541

**Representative** $543_{(1,9,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 542

**Representative** $544_{(1,9,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 543

**Representative** $545_{(1,9,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 544

**Representative** $546_{(1,9,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 545

**Representative** $547_{(1,9,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 546

**Representative** $548_{(1,9,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 547

**Representative** $549_{(1,9,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 548

**Representative** $550_{(1,9,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 549

**Representative** $551_{(1,10,11)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 550

**Representative** $552_{(1,10,12)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 551

**Representative** $553_{(1,10,13)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 552

**Representative** $554_{(1,10,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 553

**Representative** $555_{(1,10,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 554

**Representative** $556_{(1,10,16)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 555

**Representative** $557_{(1,10,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 556

**Representative** $558_{(1,10,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 557

**Representative** $560_{(1,10,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 558

**Representative** $561_{(1,10,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 559

**Representative** $562_{(1,10,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 560

**Representative** $563_{(1,10,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 561

**Representative** $564_{(1,10,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 562

**Representative** $565_{(1,10,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 563

**Representative** $566_{(1,10,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 564

**Representative** $567_{(1,10,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 565

**Representative** $568_{(1,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 566

**Representative** $569_{(1,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 567

**Representative** $570_{(1,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 568

**Representative** $571_{(1,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 569

**Representative** $572_{(1,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 570

**Representative** $573_{(1,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 571

**Representative** $574_{(1,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 572

**Representative** $575_{(1,11,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 573

**Representative** $576_{(1,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 574

**Representative** $577_{(1,11,21)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 575

**Representative** $578_{(1,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 576

**Representative** $579_{(1,11,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 577

**Representative** $580_{(1,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 578

**Representative** $581_{(1,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 579

**Representative** $582_{(1,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 580

**Representative** $583_{(1,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 581

**Representative** $584_{(1,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 582

**Representative** $585_{(1,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 583

**Representative** $586_{(1,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 584

**Representative** $587_{(1,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 585

**Representative** $588_{(1,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 586

**Representative** $589_{(1,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 587

**Representative** $590_{(1,12,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 588

**Representative** $591_{(1,12,20)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 589

**Representative** $592_{(1,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 590

**Representative** $593_{(1,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 591

**Representative** $594_{(1,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 592

**Representative** $595_{(1,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 593

**Representative** $596_{(1,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 594

**Representative** $597_{(1,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 595

**Representative** $598_{(1,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 596

**Representative** $599_{(1,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 597

**Representative** $600_{(1,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 598

**Representative** $601_{(1,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 599

**Representative** $602_{(1,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 600

**Representative** $603_{(1,13,18)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 601–700</summary>

#### Group 601

**Representative** $604_{(1,13,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 602

**Representative** $605_{(1,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 603

**Representative** $606_{(1,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 604

**Representative** $607_{(1,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 605

**Representative** $608_{(1,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 606

**Representative** $609_{(1,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 607

**Representative** $610_{(1,13,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 608

**Representative** $611_{(1,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 609

**Representative** $612_{(1,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 610

**Representative** $613_{(1,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 611

**Representative** $614_{(1,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 612

**Representative** $615_{(1,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 613

**Representative** $616_{(1,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 614

**Representative** $617_{(1,14,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 615

**Representative** $618_{(1,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 616

**Representative** $619_{(1,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 617

**Representative** $620_{(1,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 618

**Representative** $621_{(1,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 619

**Representative** $622_{(1,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 620

**Representative** $623_{(1,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 621

**Representative** $624_{(1,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 622

**Representative** $625_{(1,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 623

**Representative** $626_{(1,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 624

**Representative** $627_{(1,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 625

**Representative** $628_{(1,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 626

**Representative** $629_{(1,15,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 627

**Representative** $630_{(1,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 628

**Representative** $631_{(1,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 629

**Representative** $632_{(1,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 630

**Representative** $633_{(1,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 631

**Representative** $634_{(1,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 632

**Representative** $635_{(1,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 633

**Representative** $636_{(1,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 634

**Representative** $637_{(1,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 635

**Representative** $638_{(1,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 636

**Representative** $639_{(1,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 637

**Representative** $640_{(1,16,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 638

**Representative** $641_{(1,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 639

**Representative** $642_{(1,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 640

**Representative** $643_{(1,16,22)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 641

**Representative** $644_{(1,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 642

**Representative** $645_{(1,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 643

**Representative** $646_{(1,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 644

**Representative** $647_{(1,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 645

**Representative** $648_{(1,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 646

**Representative** $649_{(1,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 647

**Representative** $650_{(1,17,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 648

**Representative** $651_{(1,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 649

**Representative** $652_{(1,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 650

**Representative** $653_{(1,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 651

**Representative** $654_{(1,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 652

**Representative** $655_{(1,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 653

**Representative** $656_{(1,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 654

**Representative** $657_{(1,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 655

**Representative** $658_{(1,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 656

**Representative** $659_{(1,18,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 657

**Representative** $660_{(1,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 658

**Representative** $661_{(1,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 659

**Representative** $662_{(1,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 660

**Representative** $663_{(1,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 661

**Representative** $664_{(1,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 662

**Representative** $665_{(1,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 663

**Representative** $666_{(1,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 664

**Representative** $667_{(1,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 665

**Representative** $668_{(1,19,20)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 666

**Representative** $669_{(1,19,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 667

**Representative** $670_{(1,19,22)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 668

**Representative** $671_{(1,19,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 669

**Representative** $672_{(1,19,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 670

**Representative** $673_{(1,19,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 671

**Representative** $674_{(1,19,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 672

**Representative** $675_{(1,19,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 673

**Representative** $676_{(1,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 674

**Representative** $677_{(1,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 675

**Representative** $678_{(1,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 676

**Representative** $679_{(1,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 677

**Representative** $680_{(1,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 678

**Representative** $681_{(1,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 679

**Representative** $682_{(1,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 680

**Representative** $683_{(1,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 681

**Representative** $684_{(1,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 682

**Representative** $685_{(1,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 683

**Representative** $686_{(1,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 684

**Representative** $687_{(1,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 685

**Representative** $688_{(1,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 686

**Representative** $689_{(1,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 687

**Representative** $690_{(1,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 688

**Representative** $691_{(1,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 689

**Representative** $692_{(1,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 690

**Representative** $693_{(1,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 691

**Representative** $694_{(1,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 692

**Representative** $695_{(1,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 693

**Representative** $696_{(1,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 694

**Representative** $697_{(1,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 695

**Representative** $698_{(1,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 696

**Representative** $699_{(1,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 697

**Representative** $700_{(1,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 698

**Representative** $701_{(1,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 699

**Representative** $702_{(1,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 700

**Representative** $703_{(1,26,27)}$

$B=123,\quad P=123,\quad L=7$.

</details>

<details>
<summary>Groups 701–800</summary>

#### Group 701

**Representative** $704_{(2,3,4)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 702

**Representative** $705_{(2,3,5)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 703

**Representative** $706_{(2,3,6)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 704

**Representative** $707_{(2,3,7)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 705

**Representative** $708_{(2,3,8)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 706

**Representative** $709_{(2,3,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 707

**Representative** $710_{(2,3,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 708

**Representative** $711_{(2,3,11)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 709

**Representative** $712_{(2,3,12)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 710

**Representative** $713_{(2,3,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 711

**Representative** $714_{(2,3,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 712

**Representative** $715_{(2,3,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 713

**Representative** $716_{(2,3,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 714

**Representative** $717_{(2,3,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 715

**Representative** $718_{(2,3,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 716

**Representative** $719_{(2,3,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 717

**Representative** $720_{(2,3,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 718

**Representative** $721_{(2,3,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 719

**Representative** $722_{(2,3,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 720

**Representative** $723_{(2,3,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 721

**Representative** $724_{(2,3,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 722

**Representative** $725_{(2,3,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 723

**Representative** $726_{(2,3,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 724

**Representative** $727_{(2,3,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 725

**Representative** $728_{(2,4,5)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 726

**Representative** $729_{(2,4,6)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 727

**Representative** $730_{(2,4,7)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 728

**Representative** $731_{(2,4,8)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 729

**Representative** $732_{(2,4,9)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 730

**Representative** $733_{(2,4,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 731

**Representative** $734_{(2,4,11)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 732

**Representative** $735_{(2,4,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 733

**Representative** $736_{(2,4,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 734

**Representative** $737_{(2,4,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 735

**Representative** $738_{(2,4,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 736

**Representative** $739_{(2,4,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 737

**Representative** $740_{(2,4,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 738

**Representative** $741_{(2,4,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 739

**Representative** $742_{(2,4,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 740

**Representative** $743_{(2,4,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 741

**Representative** $744_{(2,4,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 742

**Representative** $745_{(2,4,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 743

**Representative** $746_{(2,4,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 744

**Representative** $747_{(2,4,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 745

**Representative** $748_{(2,4,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 746

**Representative** $749_{(2,4,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 747

**Representative** $750_{(2,4,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 748

**Representative** $751_{(2,5,6)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 749

**Representative** $752_{(2,5,7)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 750

**Representative** $754_{(2,5,9)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 751

**Representative** $755_{(2,5,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 752

**Representative** $756_{(2,5,11)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 753

**Representative** $757_{(2,5,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 754

**Representative** $758_{(2,5,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 755

**Representative** $759_{(2,5,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 756

**Representative** $760_{(2,5,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 757

**Representative** $761_{(2,5,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 758

**Representative** $762_{(2,5,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 759

**Representative** $763_{(2,5,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 760

**Representative** $764_{(2,5,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 761

**Representative** $765_{(2,5,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 762

**Representative** $766_{(2,5,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 763

**Representative** $767_{(2,5,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 764

**Representative** $768_{(2,5,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 765

**Representative** $769_{(2,5,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 766

**Representative** $770_{(2,5,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 767

**Representative** $771_{(2,5,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 768

**Representative** $772_{(2,5,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 769

**Representative** $773_{(2,6,7)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 770

**Representative** $774_{(2,6,8)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 771

**Representative** $775_{(2,6,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 772

**Representative** $776_{(2,6,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 773

**Representative** $777_{(2,6,11)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 774

**Representative** $778_{(2,6,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 775

**Representative** $779_{(2,6,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 776

**Representative** $780_{(2,6,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 777

**Representative** $781_{(2,6,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 778

**Representative** $782_{(2,6,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 779

**Representative** $783_{(2,6,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 780

**Representative** $784_{(2,6,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 781

**Representative** $785_{(2,6,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 782

**Representative** $786_{(2,6,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 783

**Representative** $787_{(2,6,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 784

**Representative** $788_{(2,6,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 785

**Representative** $789_{(2,6,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 786

**Representative** $790_{(2,6,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 787

**Representative** $791_{(2,6,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 788

**Representative** $792_{(2,6,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 789

**Representative** $793_{(2,6,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 790

**Representative** $794_{(2,7,8)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 791

**Representative** $795_{(2,7,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 792

**Representative** $796_{(2,7,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 793

**Representative** $797_{(2,7,11)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 794

**Representative** $798_{(2,7,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 795

**Representative** $799_{(2,7,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 796

**Representative** $800_{(2,7,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 797

**Representative** $801_{(2,7,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 798

**Representative** $802_{(2,7,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 799

**Representative** $803_{(2,7,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 800

**Representative** $804_{(2,7,18)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 801–900</summary>

#### Group 801

**Representative** $805_{(2,7,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 802

**Representative** $806_{(2,7,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 803

**Representative** $807_{(2,7,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 804

**Representative** $808_{(2,7,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 805

**Representative** $809_{(2,7,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 806

**Representative** $810_{(2,7,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 807

**Representative** $811_{(2,7,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 808

**Representative** $812_{(2,7,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 809

**Representative** $813_{(2,7,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 810

**Representative** $814_{(2,8,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 811

**Representative** $815_{(2,8,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 812

**Representative** $816_{(2,8,11)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 813

**Representative** $817_{(2,8,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 814

**Representative** $818_{(2,8,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 815

**Representative** $819_{(2,8,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 816

**Representative** $820_{(2,8,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 817

**Representative** $821_{(2,8,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 818

**Representative** $822_{(2,8,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 819

**Representative** $823_{(2,8,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 820

**Representative** $824_{(2,8,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 821

**Representative** $825_{(2,8,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 822

**Representative** $826_{(2,8,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 823

**Representative** $827_{(2,8,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 824

**Representative** $828_{(2,8,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 825

**Representative** $829_{(2,8,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 826

**Representative** $830_{(2,8,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 827

**Representative** $831_{(2,8,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 828

**Representative** $832_{(2,8,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 829

**Representative** $833_{(2,9,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 830

**Representative** $834_{(2,9,11)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 831

**Representative** $835_{(2,9,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 832

**Representative** $836_{(2,9,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 833

**Representative** $837_{(2,9,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 834

**Representative** $838_{(2,9,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 835

**Representative** $839_{(2,9,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 836

**Representative** $840_{(2,9,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 837

**Representative** $841_{(2,9,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 838

**Representative** $842_{(2,9,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 839

**Representative** $843_{(2,9,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 840

**Representative** $844_{(2,9,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 841

**Representative** $845_{(2,9,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 842

**Representative** $846_{(2,9,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 843

**Representative** $847_{(2,9,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 844

**Representative** $848_{(2,9,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 845

**Representative** $849_{(2,9,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 846

**Representative** $850_{(2,9,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 847

**Representative** $851_{(2,10,11)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 848

**Representative** $852_{(2,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 849

**Representative** $853_{(2,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 850

**Representative** $854_{(2,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 851

**Representative** $855_{(2,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 852

**Representative** $856_{(2,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 853

**Representative** $857_{(2,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 854

**Representative** $858_{(2,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 855

**Representative** $859_{(2,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 856

**Representative** $860_{(2,10,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 857

**Representative** $861_{(2,10,21)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 858

**Representative** $862_{(2,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 859

**Representative** $863_{(2,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 860

**Representative** $864_{(2,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 861

**Representative** $865_{(2,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 862

**Representative** $866_{(2,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 863

**Representative** $867_{(2,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 864

**Representative** $868_{(2,11,12)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 865

**Representative** $869_{(2,11,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 866

**Representative** $870_{(2,11,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 867

**Representative** $871_{(2,11,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 868

**Representative** $872_{(2,11,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 869

**Representative** $873_{(2,11,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 870

**Representative** $874_{(2,11,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 871

**Representative** $875_{(2,11,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 872

**Representative** $877_{(2,11,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 873

**Representative** $878_{(2,11,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 874

**Representative** $879_{(2,11,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 875

**Representative** $880_{(2,11,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 876

**Representative** $881_{(2,11,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 877

**Representative** $882_{(2,11,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 878

**Representative** $883_{(2,11,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 879

**Representative** $884_{(2,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 880

**Representative** $885_{(2,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 881

**Representative** $886_{(2,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 882

**Representative** $887_{(2,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 883

**Representative** $888_{(2,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 884

**Representative** $889_{(2,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 885

**Representative** $890_{(2,12,19)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 886

**Representative** $891_{(2,12,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 887

**Representative** $892_{(2,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 888

**Representative** $893_{(2,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 889

**Representative** $894_{(2,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 890

**Representative** $895_{(2,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 891

**Representative** $896_{(2,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 892

**Representative** $897_{(2,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 893

**Representative** $898_{(2,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 894

**Representative** $899_{(2,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 895

**Representative** $900_{(2,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 896

**Representative** $901_{(2,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 897

**Representative** $902_{(2,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 898

**Representative** $903_{(2,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 899

**Representative** $904_{(2,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 900

**Representative** $905_{(2,13,20)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 901–1,000</summary>

#### Group 901

**Representative** $906_{(2,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 902

**Representative** $907_{(2,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 903

**Representative** $908_{(2,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 904

**Representative** $909_{(2,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 905

**Representative** $910_{(2,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 906

**Representative** $911_{(2,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 907

**Representative** $912_{(2,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 908

**Representative** $913_{(2,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 909

**Representative** $914_{(2,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 910

**Representative** $915_{(2,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 911

**Representative** $916_{(2,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 912

**Representative** $917_{(2,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 913

**Representative** $918_{(2,14,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 914

**Representative** $919_{(2,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 915

**Representative** $920_{(2,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 916

**Representative** $921_{(2,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 917

**Representative** $922_{(2,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 918

**Representative** $923_{(2,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 919

**Representative** $924_{(2,14,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 920

**Representative** $925_{(2,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 921

**Representative** $926_{(2,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 922

**Representative** $927_{(2,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 923

**Representative** $928_{(2,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 924

**Representative** $929_{(2,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 925

**Representative** $930_{(2,15,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 926

**Representative** $931_{(2,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 927

**Representative** $932_{(2,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 928

**Representative** $933_{(2,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 929

**Representative** $934_{(2,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 930

**Representative** $935_{(2,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 931

**Representative** $936_{(2,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 932

**Representative** $937_{(2,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 933

**Representative** $938_{(2,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 934

**Representative** $939_{(2,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 935

**Representative** $940_{(2,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 936

**Representative** $941_{(2,16,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 937

**Representative** $942_{(2,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 938

**Representative** $943_{(2,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 939

**Representative** $944_{(2,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 940

**Representative** $945_{(2,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 941

**Representative** $946_{(2,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 942

**Representative** $947_{(2,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 943

**Representative** $948_{(2,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 944

**Representative** $949_{(2,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 945

**Representative** $950_{(2,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 946

**Representative** $951_{(2,17,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 947

**Representative** $952_{(2,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 948

**Representative** $953_{(2,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 949

**Representative** $954_{(2,17,23)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 950

**Representative** $955_{(2,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 951

**Representative** $956_{(2,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 952

**Representative** $957_{(2,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 953

**Representative** $958_{(2,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 954

**Representative** $959_{(2,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 955

**Representative** $960_{(2,18,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 956

**Representative** $961_{(2,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 957

**Representative** $962_{(2,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 958

**Representative** $963_{(2,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 959

**Representative** $964_{(2,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 960

**Representative** $965_{(2,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 961

**Representative** $966_{(2,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 962

**Representative** $967_{(2,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 963

**Representative** $968_{(2,19,20)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 964

**Representative** $969_{(2,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 965

**Representative** $970_{(2,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 966

**Representative** $971_{(2,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 967

**Representative** $972_{(2,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 968

**Representative** $973_{(2,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 969

**Representative** $974_{(2,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 970

**Representative** $975_{(2,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 971

**Representative** $976_{(2,20,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 972

**Representative** $977_{(2,20,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 973

**Representative** $978_{(2,20,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 974

**Representative** $979_{(2,20,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 975

**Representative** $980_{(2,20,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 976

**Representative** $981_{(2,20,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 977

**Representative** $982_{(2,20,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 978

**Representative** $983_{(2,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 979

**Representative** $984_{(2,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 980

**Representative** $985_{(2,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 981

**Representative** $986_{(2,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 982

**Representative** $987_{(2,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 983

**Representative** $988_{(2,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 984

**Representative** $989_{(2,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 985

**Representative** $990_{(2,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 986

**Representative** $991_{(2,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 987

**Representative** $992_{(2,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 988

**Representative** $993_{(2,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 989

**Representative** $994_{(2,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 990

**Representative** $995_{(2,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 991

**Representative** $996_{(2,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 992

**Representative** $997_{(2,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 993

**Representative** $998_{(2,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 994

**Representative** $999_{(2,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 995

**Representative** $1000_{(2,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 996

**Representative** $1001_{(2,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 997

**Representative** $1002_{(2,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 998

**Representative** $1003_{(2,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 999

**Representative** $1004_{(3,4,5)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1000

**Representative** $1005_{(3,4,6)}$

$B=123,\quad P=123,\quad L=11$.

</details>

<details>
<summary>Groups 1,001–1,100</summary>

#### Group 1001

**Representative** $1006_{(3,4,7)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1002

**Representative** $1007_{(3,4,8)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1003

**Representative** $1008_{(3,4,9)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1004

**Representative** $1009_{(3,4,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1005

**Representative** $1010_{(3,4,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1006

**Representative** $1011_{(3,4,12)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1007

**Representative** $1012_{(3,4,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1008

**Representative** $1013_{(3,4,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1009

**Representative** $1014_{(3,4,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1010

**Representative** $1015_{(3,4,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1011

**Representative** $1016_{(3,4,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1012

**Representative** $1017_{(3,4,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1013

**Representative** $1018_{(3,4,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1014

**Representative** $1019_{(3,4,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1015

**Representative** $1020_{(3,4,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1016

**Representative** $1021_{(3,4,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1017

**Representative** $1022_{(3,4,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1018

**Representative** $1023_{(3,4,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1019

**Representative** $1024_{(3,4,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1020

**Representative** $1025_{(3,4,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1021

**Representative** $1026_{(3,4,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1022

**Representative** $1027_{(3,5,6)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1023

**Representative** $1028_{(3,5,7)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1024

**Representative** $1029_{(3,5,8)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1025

**Representative** $1030_{(3,5,9)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1026

**Representative** $1031_{(3,5,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1027

**Representative** $1032_{(3,5,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1028

**Representative** $1033_{(3,5,12)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1029

**Representative** $1034_{(3,5,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1030

**Representative** $1035_{(3,5,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1031

**Representative** $1036_{(3,5,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1032

**Representative** $1037_{(3,5,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1033

**Representative** $1038_{(3,5,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1034

**Representative** $1039_{(3,5,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1035

**Representative** $1040_{(3,5,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1036

**Representative** $1041_{(3,5,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1037

**Representative** $1042_{(3,5,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1038

**Representative** $1043_{(3,5,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1039

**Representative** $1044_{(3,5,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1040

**Representative** $1045_{(3,5,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1041

**Representative** $1046_{(3,5,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1042

**Representative** $1047_{(3,5,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1043

**Representative** $1048_{(3,5,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1044

**Representative** $1049_{(3,6,7)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1045

**Representative** $1050_{(3,6,8)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1046

**Representative** $1052_{(3,6,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1047

**Representative** $1053_{(3,6,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1048

**Representative** $1054_{(3,6,12)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1049

**Representative** $1055_{(3,6,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1050

**Representative** $1056_{(3,6,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1051

**Representative** $1057_{(3,6,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1052

**Representative** $1058_{(3,6,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1053

**Representative** $1059_{(3,6,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1054

**Representative** $1060_{(3,6,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1055

**Representative** $1061_{(3,6,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1056

**Representative** $1062_{(3,6,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1057

**Representative** $1063_{(3,6,21)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1058

**Representative** $1064_{(3,6,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1059

**Representative** $1065_{(3,6,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1060

**Representative** $1066_{(3,6,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1061

**Representative** $1067_{(3,6,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1062

**Representative** $1068_{(3,6,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1063

**Representative** $1069_{(3,6,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1064

**Representative** $1070_{(3,7,8)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1065

**Representative** $1071_{(3,7,9)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1066

**Representative** $1072_{(3,7,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1067

**Representative** $1073_{(3,7,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1068

**Representative** $1074_{(3,7,12)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1069

**Representative** $1075_{(3,7,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1070

**Representative** $1076_{(3,7,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1071

**Representative** $1077_{(3,7,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1072

**Representative** $1078_{(3,7,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1073

**Representative** $1079_{(3,7,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1074

**Representative** $1080_{(3,7,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1075

**Representative** $1081_{(3,7,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1076

**Representative** $1082_{(3,7,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1077

**Representative** $1083_{(3,7,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1078

**Representative** $1084_{(3,7,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1079

**Representative** $1085_{(3,7,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1080

**Representative** $1086_{(3,7,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1081

**Representative** $1087_{(3,7,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1082

**Representative** $1088_{(3,7,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1083

**Representative** $1089_{(3,7,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1084

**Representative** $1090_{(3,8,9)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1085

**Representative** $1091_{(3,8,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1086

**Representative** $1092_{(3,8,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1087

**Representative** $1093_{(3,8,12)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1088

**Representative** $1094_{(3,8,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1089

**Representative** $1095_{(3,8,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1090

**Representative** $1096_{(3,8,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1091

**Representative** $1097_{(3,8,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1092

**Representative** $1098_{(3,8,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1093

**Representative** $1099_{(3,8,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1094

**Representative** $1100_{(3,8,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1095

**Representative** $1101_{(3,8,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1096

**Representative** $1102_{(3,8,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1097

**Representative** $1103_{(3,8,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1098

**Representative** $1104_{(3,8,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1099

**Representative** $1105_{(3,8,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1100

**Representative** $1106_{(3,8,25)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,101–1,200</summary>

#### Group 1101

**Representative** $1107_{(3,8,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1102

**Representative** $1108_{(3,8,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1103

**Representative** $1109_{(3,9,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1104

**Representative** $1110_{(3,9,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1105

**Representative** $1111_{(3,9,12)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1106

**Representative** $1112_{(3,9,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1107

**Representative** $1113_{(3,9,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1108

**Representative** $1114_{(3,9,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1109

**Representative** $1115_{(3,9,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1110

**Representative** $1116_{(3,9,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1111

**Representative** $1117_{(3,9,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1112

**Representative** $1118_{(3,9,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1113

**Representative** $1119_{(3,9,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1114

**Representative** $1120_{(3,9,21)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1115

**Representative** $1121_{(3,9,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1116

**Representative** $1122_{(3,9,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1117

**Representative** $1123_{(3,9,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1118

**Representative** $1124_{(3,9,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1119

**Representative** $1125_{(3,9,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1120

**Representative** $1126_{(3,9,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1121

**Representative** $1127_{(3,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1122

**Representative** $1128_{(3,10,12)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1123

**Representative** $1129_{(3,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1124

**Representative** $1130_{(3,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1125

**Representative** $1131_{(3,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1126

**Representative** $1132_{(3,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1127

**Representative** $1133_{(3,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1128

**Representative** $1134_{(3,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1129

**Representative** $1135_{(3,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1130

**Representative** $1136_{(3,10,20)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1131

**Representative** $1137_{(3,10,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1132

**Representative** $1138_{(3,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1133

**Representative** $1139_{(3,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1134

**Representative** $1140_{(3,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1135

**Representative** $1141_{(3,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1136

**Representative** $1142_{(3,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1137

**Representative** $1143_{(3,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1138

**Representative** $1144_{(3,11,12)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1139

**Representative** $1145_{(3,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1140

**Representative** $1146_{(3,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1141

**Representative** $1147_{(3,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1142

**Representative** $1148_{(3,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1143

**Representative** $1149_{(3,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1144

**Representative** $1150_{(3,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1145

**Representative** $1151_{(3,11,19)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1146

**Representative** $1152_{(3,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1147

**Representative** $1153_{(3,11,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1148

**Representative** $1154_{(3,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1149

**Representative** $1155_{(3,11,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1150

**Representative** $1156_{(3,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1151

**Representative** $1157_{(3,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1152

**Representative** $1158_{(3,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1153

**Representative** $1159_{(3,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1154

**Representative** $1160_{(3,12,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1155

**Representative** $1161_{(3,12,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1156

**Representative** $1162_{(3,12,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1157

**Representative** $1163_{(3,12,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1158

**Representative** $1164_{(3,12,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1159

**Representative** $1165_{(3,12,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1160

**Representative** $1166_{(3,12,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1161

**Representative** $1167_{(3,12,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1162

**Representative** $1169_{(3,12,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1163

**Representative** $1170_{(3,12,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1164

**Representative** $1171_{(3,12,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1165

**Representative** $1172_{(3,12,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1166

**Representative** $1173_{(3,12,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1167

**Representative** $1174_{(3,12,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1168

**Representative** $1175_{(3,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1169

**Representative** $1176_{(3,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1170

**Representative** $1177_{(3,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1171

**Representative** $1178_{(3,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1172

**Representative** $1179_{(3,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1173

**Representative** $1180_{(3,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1174

**Representative** $1181_{(3,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1175

**Representative** $1182_{(3,13,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1176

**Representative** $1183_{(3,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1177

**Representative** $1184_{(3,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1178

**Representative** $1185_{(3,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1179

**Representative** $1186_{(3,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1180

**Representative** $1187_{(3,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1181

**Representative** $1188_{(3,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1182

**Representative** $1189_{(3,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1183

**Representative** $1190_{(3,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1184

**Representative** $1191_{(3,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1185

**Representative** $1192_{(3,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1186

**Representative** $1193_{(3,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1187

**Representative** $1194_{(3,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1188

**Representative** $1195_{(3,14,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1189

**Representative** $1196_{(3,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1190

**Representative** $1197_{(3,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1191

**Representative** $1198_{(3,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1192

**Representative** $1199_{(3,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1193

**Representative** $1200_{(3,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1194

**Representative** $1201_{(3,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1195

**Representative** $1202_{(3,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1196

**Representative** $1203_{(3,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1197

**Representative** $1204_{(3,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1198

**Representative** $1205_{(3,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1199

**Representative** $1206_{(3,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1200

**Representative** $1207_{(3,15,21)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 1,201–1,300</summary>

#### Group 1201

**Representative** $1208_{(3,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1202

**Representative** $1209_{(3,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1203

**Representative** $1210_{(3,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1204

**Representative** $1211_{(3,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1205

**Representative** $1212_{(3,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1206

**Representative** $1213_{(3,15,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1207

**Representative** $1214_{(3,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1208

**Representative** $1215_{(3,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1209

**Representative** $1216_{(3,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1210

**Representative** $1217_{(3,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1211

**Representative** $1218_{(3,16,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1212

**Representative** $1219_{(3,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1213

**Representative** $1220_{(3,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1214

**Representative** $1221_{(3,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1215

**Representative** $1222_{(3,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1216

**Representative** $1223_{(3,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1217

**Representative** $1224_{(3,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1218

**Representative** $1225_{(3,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1219

**Representative** $1226_{(3,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1220

**Representative** $1227_{(3,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1221

**Representative** $1228_{(3,17,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1222

**Representative** $1229_{(3,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1223

**Representative** $1230_{(3,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1224

**Representative** $1231_{(3,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1225

**Representative** $1232_{(3,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1226

**Representative** $1233_{(3,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1227

**Representative** $1234_{(3,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1228

**Representative** $1235_{(3,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1229

**Representative** $1236_{(3,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1230

**Representative** $1237_{(3,18,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1231

**Representative** $1238_{(3,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1232

**Representative** $1239_{(3,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1233

**Representative** $1240_{(3,18,24)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1234

**Representative** $1241_{(3,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1235

**Representative** $1242_{(3,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1236

**Representative** $1243_{(3,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1237

**Representative** $1244_{(3,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1238

**Representative** $1245_{(3,19,21)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1239

**Representative** $1246_{(3,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1240

**Representative** $1247_{(3,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1241

**Representative** $1248_{(3,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1242

**Representative** $1249_{(3,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1243

**Representative** $1250_{(3,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1244

**Representative** $1251_{(3,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1245

**Representative** $1252_{(3,20,21)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1246

**Representative** $1253_{(3,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1247

**Representative** $1254_{(3,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1248

**Representative** $1255_{(3,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1249

**Representative** $1256_{(3,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1250

**Representative** $1257_{(3,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1251

**Representative** $1258_{(3,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1252

**Representative** $1259_{(3,21,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1253

**Representative** $1260_{(3,21,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1254

**Representative** $1261_{(3,21,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1255

**Representative** $1262_{(3,21,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1256

**Representative** $1263_{(3,21,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1257

**Representative** $1264_{(3,21,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1258

**Representative** $1265_{(3,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1259

**Representative** $1266_{(3,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1260

**Representative** $1267_{(3,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1261

**Representative** $1268_{(3,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1262

**Representative** $1269_{(3,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1263

**Representative** $1270_{(3,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1264

**Representative** $1271_{(3,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1265

**Representative** $1272_{(3,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1266

**Representative** $1273_{(3,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1267

**Representative** $1274_{(3,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1268

**Representative** $1275_{(3,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1269

**Representative** $1276_{(3,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1270

**Representative** $1277_{(3,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1271

**Representative** $1278_{(3,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1272

**Representative** $1279_{(3,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1273

**Representative** $1281_{(4,5,7)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1274

**Representative** $1282_{(4,5,8)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1275

**Representative** $1283_{(4,5,9)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1276

**Representative** $1284_{(4,5,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1277

**Representative** $1285_{(4,5,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1278

**Representative** $1286_{(4,5,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1279

**Representative** $1287_{(4,5,13)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1280

**Representative** $1288_{(4,5,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1281

**Representative** $1289_{(4,5,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1282

**Representative** $1290_{(4,5,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1283

**Representative** $1291_{(4,5,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1284

**Representative** $1292_{(4,5,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1285

**Representative** $1293_{(4,5,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1286

**Representative** $1294_{(4,5,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1287

**Representative** $1295_{(4,5,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1288

**Representative** $1296_{(4,5,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1289

**Representative** $1297_{(4,5,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1290

**Representative** $1298_{(4,5,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1291

**Representative** $1299_{(4,5,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1292

**Representative** $1300_{(4,5,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1293

**Representative** $1301_{(4,5,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1294

**Representative** $1302_{(4,6,7)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1295

**Representative** $1303_{(4,6,8)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1296

**Representative** $1304_{(4,6,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1297

**Representative** $1305_{(4,6,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1298

**Representative** $1306_{(4,6,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1299

**Representative** $1307_{(4,6,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1300

**Representative** $1308_{(4,6,13)}$

$B=123,\quad P=123,\quad L=4$.

</details>

<details>
<summary>Groups 1,301–1,400</summary>

#### Group 1301

**Representative** $1309_{(4,6,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1302

**Representative** $1310_{(4,6,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1303

**Representative** $1311_{(4,6,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1304

**Representative** $1312_{(4,6,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1305

**Representative** $1313_{(4,6,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1306

**Representative** $1314_{(4,6,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1307

**Representative** $1315_{(4,6,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1308

**Representative** $1316_{(4,6,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1309

**Representative** $1317_{(4,6,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1310

**Representative** $1318_{(4,6,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1311

**Representative** $1319_{(4,6,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1312

**Representative** $1320_{(4,6,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1313

**Representative** $1321_{(4,6,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1314

**Representative** $1322_{(4,6,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1315

**Representative** $1323_{(4,7,8)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1316

**Representative** $1324_{(4,7,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1317

**Representative** $1325_{(4,7,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1318

**Representative** $1326_{(4,7,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1319

**Representative** $1327_{(4,7,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1320

**Representative** $1328_{(4,7,13)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1321

**Representative** $1329_{(4,7,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1322

**Representative** $1330_{(4,7,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1323

**Representative** $1331_{(4,7,16)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1324

**Representative** $1332_{(4,7,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1325

**Representative** $1333_{(4,7,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1326

**Representative** $1334_{(4,7,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1327

**Representative** $1335_{(4,7,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1328

**Representative** $1336_{(4,7,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1329

**Representative** $1337_{(4,7,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1330

**Representative** $1338_{(4,7,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1331

**Representative** $1339_{(4,7,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1332

**Representative** $1340_{(4,7,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1333

**Representative** $1341_{(4,7,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1334

**Representative** $1342_{(4,7,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1335

**Representative** $1343_{(4,8,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1336

**Representative** $1344_{(4,8,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1337

**Representative** $1345_{(4,8,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1338

**Representative** $1346_{(4,8,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1339

**Representative** $1347_{(4,8,13)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1340

**Representative** $1348_{(4,8,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1341

**Representative** $1349_{(4,8,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1342

**Representative** $1350_{(4,8,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1343

**Representative** $1351_{(4,8,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1344

**Representative** $1352_{(4,8,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1345

**Representative** $1353_{(4,8,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1346

**Representative** $1354_{(4,8,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1347

**Representative** $1355_{(4,8,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1348

**Representative** $1356_{(4,8,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1349

**Representative** $1357_{(4,8,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1350

**Representative** $1358_{(4,8,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1351

**Representative** $1359_{(4,8,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1352

**Representative** $1360_{(4,8,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1353

**Representative** $1361_{(4,8,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1354

**Representative** $1362_{(4,9,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1355

**Representative** $1363_{(4,9,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1356

**Representative** $1364_{(4,9,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1357

**Representative** $1365_{(4,9,13)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1358

**Representative** $1366_{(4,9,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1359

**Representative** $1367_{(4,9,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1360

**Representative** $1368_{(4,9,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1361

**Representative** $1369_{(4,9,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1362

**Representative** $1370_{(4,9,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1363

**Representative** $1371_{(4,9,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1364

**Representative** $1372_{(4,9,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1365

**Representative** $1373_{(4,9,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1366

**Representative** $1374_{(4,9,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1367

**Representative** $1375_{(4,9,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1368

**Representative** $1376_{(4,9,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1369

**Representative** $1377_{(4,9,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1370

**Representative** $1378_{(4,9,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1371

**Representative** $1379_{(4,9,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1372

**Representative** $1380_{(4,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1373

**Representative** $1381_{(4,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1374

**Representative** $1382_{(4,10,13)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1375

**Representative** $1383_{(4,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1376

**Representative** $1384_{(4,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1377

**Representative** $1385_{(4,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1378

**Representative** $1386_{(4,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1379

**Representative** $1387_{(4,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1380

**Representative** $1388_{(4,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1381

**Representative** $1389_{(4,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1382

**Representative** $1390_{(4,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1383

**Representative** $1391_{(4,10,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1384

**Representative** $1392_{(4,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1385

**Representative** $1393_{(4,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1386

**Representative** $1394_{(4,10,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1387

**Representative** $1395_{(4,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1388

**Representative** $1396_{(4,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1389

**Representative** $1397_{(4,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1390

**Representative** $1398_{(4,11,13)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1391

**Representative** $1399_{(4,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1392

**Representative** $1400_{(4,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1393

**Representative** $1401_{(4,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1394

**Representative** $1402_{(4,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1395

**Representative** $1403_{(4,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1396

**Representative** $1404_{(4,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1397

**Representative** $1405_{(4,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1398

**Representative** $1406_{(4,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1399

**Representative** $1407_{(4,11,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1400

**Representative** $1408_{(4,11,23)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,401–1,500</summary>

#### Group 1401

**Representative** $1409_{(4,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1402

**Representative** $1410_{(4,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1403

**Representative** $1411_{(4,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1404

**Representative** $1412_{(4,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1405

**Representative** $1413_{(4,12,13)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1406

**Representative** $1414_{(4,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1407

**Representative** $1415_{(4,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1408

**Representative** $1416_{(4,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1409

**Representative** $1417_{(4,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1410

**Representative** $1418_{(4,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1411

**Representative** $1419_{(4,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1412

**Representative** $1420_{(4,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1413

**Representative** $1421_{(4,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1414

**Representative** $1422_{(4,12,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1415

**Representative** $1423_{(4,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1416

**Representative** $1424_{(4,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1417

**Representative** $1425_{(4,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1418

**Representative** $1426_{(4,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1419

**Representative** $1427_{(4,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1420

**Representative** $1428_{(4,13,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1421

**Representative** $1429_{(4,13,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1422

**Representative** $1430_{(4,13,16)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1423

**Representative** $1431_{(4,13,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1424

**Representative** $1432_{(4,13,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1425

**Representative** $1433_{(4,13,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1426

**Representative** $1434_{(4,13,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1427

**Representative** $1435_{(4,13,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1428

**Representative** $1437_{(4,13,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1429

**Representative** $1438_{(4,13,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1430

**Representative** $1439_{(4,13,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1431

**Representative** $1440_{(4,13,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1432

**Representative** $1441_{(4,13,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1433

**Representative** $1442_{(4,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1434

**Representative** $1443_{(4,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1435

**Representative** $1444_{(4,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1436

**Representative** $1445_{(4,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1437

**Representative** $1446_{(4,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1438

**Representative** $1447_{(4,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1439

**Representative** $1448_{(4,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1440

**Representative** $1449_{(4,14,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1441

**Representative** $1450_{(4,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1442

**Representative** $1451_{(4,14,24)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1443

**Representative** $1452_{(4,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1444

**Representative** $1453_{(4,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1445

**Representative** $1454_{(4,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1446

**Representative** $1455_{(4,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1447

**Representative** $1456_{(4,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1448

**Representative** $1457_{(4,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1449

**Representative** $1458_{(4,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1450

**Representative** $1459_{(4,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1451

**Representative** $1460_{(4,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1452

**Representative** $1461_{(4,15,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1453

**Representative** $1462_{(4,15,23)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1454

**Representative** $1463_{(4,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1455

**Representative** $1464_{(4,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1456

**Representative** $1465_{(4,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1457

**Representative** $1466_{(4,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1458

**Representative** $1467_{(4,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1459

**Representative** $1468_{(4,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1460

**Representative** $1469_{(4,16,19)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1461

**Representative** $1470_{(4,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1462

**Representative** $1471_{(4,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1463

**Representative** $1472_{(4,16,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1464

**Representative** $1473_{(4,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1465

**Representative** $1474_{(4,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1466

**Representative** $1475_{(4,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1467

**Representative** $1476_{(4,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1468

**Representative** $1477_{(4,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1469

**Representative** $1478_{(4,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1470

**Representative** $1479_{(4,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1471

**Representative** $1480_{(4,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1472

**Representative** $1481_{(4,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1473

**Representative** $1482_{(4,17,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1474

**Representative** $1483_{(4,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1475

**Representative** $1484_{(4,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1476

**Representative** $1485_{(4,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1477

**Representative** $1486_{(4,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1478

**Representative** $1487_{(4,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1479

**Representative** $1488_{(4,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1480

**Representative** $1489_{(4,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1481

**Representative** $1490_{(4,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1482

**Representative** $1491_{(4,18,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1483

**Representative** $1492_{(4,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1484

**Representative** $1493_{(4,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1485

**Representative** $1494_{(4,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1486

**Representative** $1495_{(4,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1487

**Representative** $1496_{(4,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1488

**Representative** $1497_{(4,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1489

**Representative** $1498_{(4,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1490

**Representative** $1499_{(4,19,22)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1491

**Representative** $1500_{(4,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1492

**Representative** $1501_{(4,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1493

**Representative** $1502_{(4,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1494

**Representative** $1503_{(4,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1495

**Representative** $1504_{(4,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1496

**Representative** $1505_{(4,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1497

**Representative** $1506_{(4,20,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1498

**Representative** $1507_{(4,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1499

**Representative** $1508_{(4,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1500

**Representative** $1509_{(4,20,25)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,501–1,600</summary>

#### Group 1501

**Representative** $1510_{(4,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1502

**Representative** $1511_{(4,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1503

**Representative** $1512_{(4,21,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1504

**Representative** $1513_{(4,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1505

**Representative** $1514_{(4,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1506

**Representative** $1515_{(4,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1507

**Representative** $1516_{(4,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1508

**Representative** $1517_{(4,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1509

**Representative** $1518_{(4,22,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1510

**Representative** $1519_{(4,22,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1511

**Representative** $1520_{(4,22,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1512

**Representative** $1521_{(4,22,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1513

**Representative** $1522_{(4,22,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1514

**Representative** $1523_{(4,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1515

**Representative** $1524_{(4,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1516

**Representative** $1525_{(4,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1517

**Representative** $1526_{(4,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1518

**Representative** $1527_{(4,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1519

**Representative** $1528_{(4,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1520

**Representative** $1529_{(4,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1521

**Representative** $1530_{(4,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1522

**Representative** $1531_{(4,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1523

**Representative** $1532_{(4,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1524

**Representative** $1533_{(5,6,7)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1525

**Representative** $1534_{(5,6,8)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1526

**Representative** $1535_{(5,6,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1527

**Representative** $1536_{(5,6,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1528

**Representative** $1537_{(5,6,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1529

**Representative** $1538_{(5,6,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1530

**Representative** $1539_{(5,6,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1531

**Representative** $1540_{(5,6,14)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1532

**Representative** $1541_{(5,6,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1533

**Representative** $1542_{(5,6,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1534

**Representative** $1543_{(5,6,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1535

**Representative** $1544_{(5,6,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1536

**Representative** $1545_{(5,6,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1537

**Representative** $1546_{(5,6,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1538

**Representative** $1547_{(5,6,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1539

**Representative** $1548_{(5,6,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1540

**Representative** $1549_{(5,6,23)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1541

**Representative** $1550_{(5,6,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1542

**Representative** $1551_{(5,6,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1543

**Representative** $1552_{(5,6,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1544

**Representative** $1553_{(5,6,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1545

**Representative** $1554_{(5,7,8)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1546

**Representative** $1555_{(5,7,9)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1547

**Representative** $1556_{(5,7,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1548

**Representative** $1557_{(5,7,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1549

**Representative** $1558_{(5,7,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1550

**Representative** $1559_{(5,7,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1551

**Representative** $1560_{(5,7,14)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1552

**Representative** $1561_{(5,7,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1553

**Representative** $1562_{(5,7,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1554

**Representative** $1563_{(5,7,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1555

**Representative** $1564_{(5,7,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1556

**Representative** $1565_{(5,7,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1557

**Representative** $1566_{(5,7,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1558

**Representative** $1567_{(5,7,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1559

**Representative** $1568_{(5,7,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1560

**Representative** $1569_{(5,7,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1561

**Representative** $1570_{(5,7,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1562

**Representative** $1571_{(5,7,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1563

**Representative** $1572_{(5,7,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1564

**Representative** $1573_{(5,7,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1565

**Representative** $1574_{(5,8,9)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1566

**Representative** $1575_{(5,8,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1567

**Representative** $1576_{(5,8,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1568

**Representative** $1577_{(5,8,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1569

**Representative** $1578_{(5,8,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1570

**Representative** $1579_{(5,8,14)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1571

**Representative** $1580_{(5,8,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1572

**Representative** $1581_{(5,8,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1573

**Representative** $1582_{(5,8,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1574

**Representative** $1583_{(5,8,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1575

**Representative** $1584_{(5,8,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1576

**Representative** $1585_{(5,8,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1577

**Representative** $1586_{(5,8,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1578

**Representative** $1587_{(5,8,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1579

**Representative** $1588_{(5,8,23)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1580

**Representative** $1589_{(5,8,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1581

**Representative** $1590_{(5,8,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1582

**Representative** $1591_{(5,8,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1583

**Representative** $1592_{(5,8,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1584

**Representative** $1593_{(5,9,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1585

**Representative** $1594_{(5,9,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1586

**Representative** $1595_{(5,9,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1587

**Representative** $1596_{(5,9,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1588

**Representative** $1597_{(5,9,14)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1589

**Representative** $1598_{(5,9,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1590

**Representative** $1599_{(5,9,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1591

**Representative** $1600_{(5,9,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1592

**Representative** $1601_{(5,9,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1593

**Representative** $1602_{(5,9,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1594

**Representative** $1603_{(5,9,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1595

**Representative** $1604_{(5,9,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1596

**Representative** $1605_{(5,9,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1597

**Representative** $1606_{(5,9,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1598

**Representative** $1607_{(5,9,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1599

**Representative** $1608_{(5,9,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1600

**Representative** $1609_{(5,9,26)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,601–1,700</summary>

#### Group 1601

**Representative** $1610_{(5,9,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1602

**Representative** $1611_{(5,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1603

**Representative** $1612_{(5,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1604

**Representative** $1613_{(5,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1605

**Representative** $1614_{(5,10,14)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1606

**Representative** $1615_{(5,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1607

**Representative** $1616_{(5,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1608

**Representative** $1617_{(5,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1609

**Representative** $1618_{(5,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1610

**Representative** $1619_{(5,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1611

**Representative** $1620_{(5,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1612

**Representative** $1621_{(5,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1613

**Representative** $1622_{(5,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1614

**Representative** $1623_{(5,10,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1615

**Representative** $1624_{(5,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1616

**Representative** $1625_{(5,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1617

**Representative** $1626_{(5,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1618

**Representative** $1627_{(5,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1619

**Representative** $1628_{(5,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1620

**Representative** $1629_{(5,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1621

**Representative** $1630_{(5,11,14)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1622

**Representative** $1631_{(5,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1623

**Representative** $1632_{(5,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1624

**Representative** $1633_{(5,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1625

**Representative** $1634_{(5,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1626

**Representative** $1635_{(5,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1627

**Representative** $1636_{(5,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1628

**Representative** $1637_{(5,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1629

**Representative** $1638_{(5,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1630

**Representative** $1639_{(5,11,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1631

**Representative** $1640_{(5,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1632

**Representative** $1641_{(5,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1633

**Representative** $1642_{(5,11,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1634

**Representative** $1643_{(5,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1635

**Representative** $1644_{(5,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1636

**Representative** $1645_{(5,12,14)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1637

**Representative** $1646_{(5,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1638

**Representative** $1647_{(5,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1639

**Representative** $1648_{(5,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1640

**Representative** $1649_{(5,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1641

**Representative** $1650_{(5,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1642

**Representative** $1651_{(5,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1643

**Representative** $1652_{(5,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1644

**Representative** $1653_{(5,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1645

**Representative** $1654_{(5,12,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1646

**Representative** $1655_{(5,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1647

**Representative** $1656_{(5,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1648

**Representative** $1657_{(5,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1649

**Representative** $1658_{(5,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1650

**Representative** $1659_{(5,13,14)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1651

**Representative** $1660_{(5,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1652

**Representative** $1661_{(5,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1653

**Representative** $1662_{(5,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1654

**Representative** $1663_{(5,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1655

**Representative** $1664_{(5,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1656

**Representative** $1665_{(5,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1657

**Representative** $1666_{(5,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1658

**Representative** $1667_{(5,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1659

**Representative** $1668_{(5,13,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1660

**Representative** $1669_{(5,13,24)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1661

**Representative** $1670_{(5,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1662

**Representative** $1671_{(5,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1663

**Representative** $1672_{(5,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1664

**Representative** $1673_{(5,14,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1665

**Representative** $1674_{(5,14,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1666

**Representative** $1675_{(5,14,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1667

**Representative** $1676_{(5,14,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1668

**Representative** $1677_{(5,14,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1669

**Representative** $1678_{(5,14,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1670

**Representative** $1679_{(5,14,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1671

**Representative** $1680_{(5,14,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1672

**Representative** $1682_{(5,14,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1673

**Representative** $1683_{(5,14,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1674

**Representative** $1684_{(5,14,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1675

**Representative** $1685_{(5,14,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1676

**Representative** $1686_{(5,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1677

**Representative** $1687_{(5,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1678

**Representative** $1688_{(5,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1679

**Representative** $1689_{(5,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1680

**Representative** $1690_{(5,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1681

**Representative** $1691_{(5,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1682

**Representative** $1692_{(5,15,22)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1683

**Representative** $1693_{(5,15,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1684

**Representative** $1694_{(5,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1685

**Representative** $1695_{(5,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1686

**Representative** $1696_{(5,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1687

**Representative** $1697_{(5,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1688

**Representative** $1698_{(5,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1689

**Representative** $1699_{(5,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1690

**Representative** $1700_{(5,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1691

**Representative** $1701_{(5,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1692

**Representative** $1702_{(5,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1693

**Representative** $1703_{(5,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1694

**Representative** $1704_{(5,16,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1695

**Representative** $1705_{(5,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1696

**Representative** $1706_{(5,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1697

**Representative** $1707_{(5,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1698

**Representative** $1708_{(5,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1699

**Representative** $1709_{(5,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1700

**Representative** $1710_{(5,17,19)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,701–1,800</summary>

#### Group 1701

**Representative** $1711_{(5,17,20)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1702

**Representative** $1712_{(5,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1703

**Representative** $1713_{(5,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1704

**Representative** $1714_{(5,17,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1705

**Representative** $1715_{(5,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1706

**Representative** $1716_{(5,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1707

**Representative** $1717_{(5,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1708

**Representative** $1718_{(5,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1709

**Representative** $1719_{(5,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1710

**Representative** $1720_{(5,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1711

**Representative** $1721_{(5,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1712

**Representative** $1722_{(5,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1713

**Representative** $1723_{(5,18,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1714

**Representative** $1724_{(5,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1715

**Representative** $1725_{(5,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1716

**Representative** $1726_{(5,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1717

**Representative** $1727_{(5,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1718

**Representative** $1728_{(5,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1719

**Representative** $1729_{(5,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1720

**Representative** $1730_{(5,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1721

**Representative** $1731_{(5,19,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1722

**Representative** $1732_{(5,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1723

**Representative** $1733_{(5,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1724

**Representative** $1734_{(5,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1725

**Representative** $1735_{(5,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1726

**Representative** $1736_{(5,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1727

**Representative** $1737_{(5,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1728

**Representative** $1738_{(5,20,23)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1729

**Representative** $1739_{(5,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1730

**Representative** $1740_{(5,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1731

**Representative** $1741_{(5,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1732

**Representative** $1742_{(5,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1733

**Representative** $1743_{(5,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1734

**Representative** $1744_{(5,21,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1735

**Representative** $1745_{(5,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1736

**Representative** $1746_{(5,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1737

**Representative** $1747_{(5,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1738

**Representative** $1748_{(5,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1739

**Representative** $1749_{(5,22,23)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1740

**Representative** $1750_{(5,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1741

**Representative** $1751_{(5,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1742

**Representative** $1752_{(5,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1743

**Representative** $1753_{(5,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1744

**Representative** $1754_{(5,23,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1745

**Representative** $1755_{(5,23,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1746

**Representative** $1756_{(5,23,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1747

**Representative** $1757_{(5,23,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1748

**Representative** $1758_{(5,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1749

**Representative** $1759_{(5,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1750

**Representative** $1760_{(5,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1751

**Representative** $1761_{(5,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1752

**Representative** $1762_{(5,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1753

**Representative** $1763_{(5,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1754

**Representative** $1764_{(6,7,8)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1755

**Representative** $1765_{(6,7,9)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1756

**Representative** $1766_{(6,7,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1757

**Representative** $1767_{(6,7,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1758

**Representative** $1768_{(6,7,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1759

**Representative** $1769_{(6,7,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1760

**Representative** $1770_{(6,7,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1761

**Representative** $1771_{(6,7,15)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1762

**Representative** $1772_{(6,7,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1763

**Representative** $1773_{(6,7,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1764

**Representative** $1774_{(6,7,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1765

**Representative** $1775_{(6,7,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1766

**Representative** $1776_{(6,7,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1767

**Representative** $1777_{(6,7,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1768

**Representative** $1778_{(6,7,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1769

**Representative** $1779_{(6,7,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1770

**Representative** $1780_{(6,7,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1771

**Representative** $1781_{(6,7,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1772

**Representative** $1782_{(6,7,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1773

**Representative** $1783_{(6,7,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1774

**Representative** $1784_{(6,8,9)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1775

**Representative** $1785_{(6,8,10)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1776

**Representative** $1786_{(6,8,11)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1777

**Representative** $1787_{(6,8,12)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1778

**Representative** $1788_{(6,8,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1779

**Representative** $1789_{(6,8,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1780

**Representative** $1790_{(6,8,15)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1781

**Representative** $1791_{(6,8,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1782

**Representative** $1792_{(6,8,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1783

**Representative** $1793_{(6,8,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1784

**Representative** $1794_{(6,8,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1785

**Representative** $1795_{(6,8,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1786

**Representative** $1796_{(6,8,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1787

**Representative** $1797_{(6,8,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1788

**Representative** $1798_{(6,8,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1789

**Representative** $1799_{(6,8,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1790

**Representative** $1800_{(6,8,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1791

**Representative** $1801_{(6,8,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1792

**Representative** $1802_{(6,8,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1793

**Representative** $1803_{(6,9,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1794

**Representative** $1804_{(6,9,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1795

**Representative** $1805_{(6,9,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1796

**Representative** $1806_{(6,9,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1797

**Representative** $1807_{(6,9,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1798

**Representative** $1808_{(6,9,15)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1799

**Representative** $1809_{(6,9,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1800

**Representative** $1810_{(6,9,17)}$

$B=123,\quad P=123,\quad L=6$.

</details>

<details>
<summary>Groups 1,801–1,900</summary>

#### Group 1801

**Representative** $1811_{(6,9,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1802

**Representative** $1812_{(6,9,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1803

**Representative** $1813_{(6,9,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1804

**Representative** $1814_{(6,9,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1805

**Representative** $1815_{(6,9,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1806

**Representative** $1816_{(6,9,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1807

**Representative** $1817_{(6,9,24)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1808

**Representative** $1818_{(6,9,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1809

**Representative** $1819_{(6,9,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1810

**Representative** $1820_{(6,9,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1811

**Representative** $1821_{(6,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1812

**Representative** $1822_{(6,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1813

**Representative** $1823_{(6,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1814

**Representative** $1824_{(6,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1815

**Representative** $1825_{(6,10,15)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1816

**Representative** $1826_{(6,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1817

**Representative** $1827_{(6,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1818

**Representative** $1828_{(6,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1819

**Representative** $1829_{(6,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1820

**Representative** $1830_{(6,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1821

**Representative** $1831_{(6,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1822

**Representative** $1832_{(6,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1823

**Representative** $1833_{(6,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1824

**Representative** $1834_{(6,10,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1825

**Representative** $1835_{(6,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1826

**Representative** $1836_{(6,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1827

**Representative** $1837_{(6,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1828

**Representative** $1838_{(6,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1829

**Representative** $1839_{(6,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1830

**Representative** $1840_{(6,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1831

**Representative** $1841_{(6,11,15)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1832

**Representative** $1842_{(6,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1833

**Representative** $1843_{(6,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1834

**Representative** $1844_{(6,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1835

**Representative** $1845_{(6,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1836

**Representative** $1846_{(6,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1837

**Representative** $1847_{(6,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1838

**Representative** $1848_{(6,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1839

**Representative** $1849_{(6,11,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1840

**Representative** $1850_{(6,11,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1841

**Representative** $1851_{(6,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1842

**Representative** $1852_{(6,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1843

**Representative** $1853_{(6,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1844

**Representative** $1854_{(6,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1845

**Representative** $1855_{(6,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1846

**Representative** $1856_{(6,12,15)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1847

**Representative** $1857_{(6,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1848

**Representative** $1858_{(6,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1849

**Representative** $1859_{(6,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1850

**Representative** $1860_{(6,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1851

**Representative** $1861_{(6,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1852

**Representative** $1862_{(6,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1853

**Representative** $1863_{(6,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1854

**Representative** $1864_{(6,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1855

**Representative** $1865_{(6,12,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1856

**Representative** $1866_{(6,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1857

**Representative** $1867_{(6,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1858

**Representative** $1868_{(6,12,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1859

**Representative** $1869_{(6,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1860

**Representative** $1870_{(6,13,15)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1861

**Representative** $1871_{(6,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1862

**Representative** $1872_{(6,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1863

**Representative** $1873_{(6,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1864

**Representative** $1874_{(6,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1865

**Representative** $1875_{(6,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1866

**Representative** $1876_{(6,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1867

**Representative** $1877_{(6,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1868

**Representative** $1878_{(6,13,23)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1869

**Representative** $1879_{(6,13,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1870

**Representative** $1880_{(6,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1871

**Representative** $1881_{(6,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1872

**Representative** $1882_{(6,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1873

**Representative** $1883_{(6,14,15)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1874

**Representative** $1884_{(6,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1875

**Representative** $1885_{(6,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1876

**Representative** $1886_{(6,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1877

**Representative** $1887_{(6,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1878

**Representative** $1888_{(6,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1879

**Representative** $1889_{(6,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1880

**Representative** $1890_{(6,14,22)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1881

**Representative** $1891_{(6,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1882

**Representative** $1892_{(6,14,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1883

**Representative** $1893_{(6,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1884

**Representative** $1894_{(6,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1885

**Representative** $1895_{(6,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1886

**Representative** $1896_{(6,15,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1887

**Representative** $1897_{(6,15,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1888

**Representative** $1898_{(6,15,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1889

**Representative** $1899_{(6,15,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1890

**Representative** $1900_{(6,15,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1891

**Representative** $1901_{(6,15,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1892

**Representative** $1902_{(6,15,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1893

**Representative** $1903_{(6,15,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1894

**Representative** $1905_{(6,15,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1895

**Representative** $1906_{(6,15,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1896

**Representative** $1907_{(6,15,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1897

**Representative** $1908_{(6,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1898

**Representative** $1909_{(6,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1899

**Representative** $1910_{(6,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1900

**Representative** $1911_{(6,16,20)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 1,901–2,000</summary>

#### Group 1901

**Representative** $1912_{(6,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1902

**Representative** $1913_{(6,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1903

**Representative** $1914_{(6,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1904

**Representative** $1915_{(6,16,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1905

**Representative** $1916_{(6,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1906

**Representative** $1917_{(6,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1907

**Representative** $1918_{(6,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1908

**Representative** $1919_{(6,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1909

**Representative** $1920_{(6,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1910

**Representative** $1921_{(6,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1911

**Representative** $1922_{(6,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1912

**Representative** $1923_{(6,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1913

**Representative** $1924_{(6,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1914

**Representative** $1925_{(6,17,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1915

**Representative** $1926_{(6,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1916

**Representative** $1927_{(6,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1917

**Representative** $1928_{(6,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1918

**Representative** $1929_{(6,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1919

**Representative** $1930_{(6,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1920

**Representative** $1931_{(6,18,21)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 1921

**Representative** $1932_{(6,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1922

**Representative** $1933_{(6,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1923

**Representative** $1934_{(6,18,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1924

**Representative** $1935_{(6,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1925

**Representative** $1936_{(6,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1926

**Representative** $1937_{(6,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1927

**Representative** $1938_{(6,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1928

**Representative** $1939_{(6,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1929

**Representative** $1940_{(6,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1930

**Representative** $1941_{(6,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1931

**Representative** $1942_{(6,19,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1932

**Representative** $1943_{(6,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1933

**Representative** $1944_{(6,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1934

**Representative** $1945_{(6,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1935

**Representative** $1946_{(6,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1936

**Representative** $1947_{(6,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1937

**Representative** $1948_{(6,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1938

**Representative** $1949_{(6,20,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 1939

**Representative** $1950_{(6,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1940

**Representative** $1951_{(6,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1941

**Representative** $1952_{(6,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1942

**Representative** $1953_{(6,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1943

**Representative** $1954_{(6,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1944

**Representative** $1955_{(6,21,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1945

**Representative** $1956_{(6,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1946

**Representative** $1957_{(6,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1947

**Representative** $1958_{(6,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1948

**Representative** $1959_{(6,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1949

**Representative** $1960_{(6,22,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1950

**Representative** $1961_{(6,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1951

**Representative** $1962_{(6,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1952

**Representative** $1963_{(6,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1953

**Representative** $1964_{(6,23,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 1954

**Representative** $1965_{(6,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1955

**Representative** $1966_{(6,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1956

**Representative** $1967_{(6,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 1957

**Representative** $1968_{(6,24,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1958

**Representative** $1969_{(6,24,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1959

**Representative** $1970_{(6,24,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1960

**Representative** $1971_{(6,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1961

**Representative** $1972_{(6,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1962

**Representative** $1973_{(6,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 1963

**Representative** $1975_{(7,8,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1964

**Representative** $1976_{(7,8,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1965

**Representative** $1977_{(7,8,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1966

**Representative** $1978_{(7,8,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1967

**Representative** $1979_{(7,8,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1968

**Representative** $1980_{(7,8,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1969

**Representative** $1981_{(7,8,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1970

**Representative** $1982_{(7,8,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1971

**Representative** $1983_{(7,8,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1972

**Representative** $1984_{(7,8,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1973

**Representative** $1985_{(7,8,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1974

**Representative** $1986_{(7,8,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1975

**Representative** $1987_{(7,8,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1976

**Representative** $1988_{(7,8,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1977

**Representative** $1989_{(7,8,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1978

**Representative** $1990_{(7,8,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1979

**Representative** $1991_{(7,8,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1980

**Representative** $1992_{(7,8,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1981

**Representative** $1993_{(7,9,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1982

**Representative** $1994_{(7,9,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1983

**Representative** $1995_{(7,9,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1984

**Representative** $1996_{(7,9,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1985

**Representative** $1997_{(7,9,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1986

**Representative** $1998_{(7,9,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1987

**Representative** $1999_{(7,9,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1988

**Representative** $2000_{(7,9,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1989

**Representative** $2001_{(7,9,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1990

**Representative** $2002_{(7,9,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1991

**Representative** $2003_{(7,9,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1992

**Representative** $2004_{(7,9,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1993

**Representative** $2005_{(7,9,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1994

**Representative** $2006_{(7,9,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1995

**Representative** $2007_{(7,9,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1996

**Representative** $2008_{(7,9,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 1997

**Representative** $2009_{(7,9,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 1998

**Representative** $2010_{(7,9,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 1999

**Representative** $2011_{(7,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2000

**Representative** $2012_{(7,10,12)}$

$B=123,\quad P=123,\quad L=7$.

</details>

<details>
<summary>Groups 2,001–2,100</summary>

#### Group 2001

**Representative** $2013_{(7,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2002

**Representative** $2014_{(7,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2003

**Representative** $2015_{(7,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2004

**Representative** $2016_{(7,10,16)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2005

**Representative** $2017_{(7,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2006

**Representative** $2018_{(7,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2007

**Representative** $2019_{(7,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2008

**Representative** $2020_{(7,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2009

**Representative** $2021_{(7,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2010

**Representative** $2022_{(7,10,22)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2011

**Representative** $2023_{(7,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2012

**Representative** $2024_{(7,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2013

**Representative** $2025_{(7,10,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2014

**Representative** $2026_{(7,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2015

**Representative** $2027_{(7,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2016

**Representative** $2028_{(7,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2017

**Representative** $2029_{(7,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2018

**Representative** $2030_{(7,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2019

**Representative** $2031_{(7,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2020

**Representative** $2032_{(7,11,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2021

**Representative** $2033_{(7,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2022

**Representative** $2034_{(7,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2023

**Representative** $2035_{(7,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2024

**Representative** $2036_{(7,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2025

**Representative** $2037_{(7,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2026

**Representative** $2038_{(7,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2027

**Representative** $2039_{(7,11,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2028

**Representative** $2040_{(7,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2029

**Representative** $2041_{(7,11,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2030

**Representative** $2042_{(7,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2031

**Representative** $2043_{(7,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2032

**Representative** $2044_{(7,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2033

**Representative** $2045_{(7,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2034

**Representative** $2046_{(7,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2035

**Representative** $2047_{(7,12,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2036

**Representative** $2048_{(7,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2037

**Representative** $2049_{(7,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2038

**Representative** $2050_{(7,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2039

**Representative** $2051_{(7,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2040

**Representative** $2052_{(7,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2041

**Representative** $2053_{(7,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2042

**Representative** $2054_{(7,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2043

**Representative** $2055_{(7,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2044

**Representative** $2056_{(7,12,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2045

**Representative** $2057_{(7,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2046

**Representative** $2058_{(7,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2047

**Representative** $2059_{(7,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2048

**Representative** $2060_{(7,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2049

**Representative** $2061_{(7,13,16)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2050

**Representative** $2062_{(7,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2051

**Representative** $2063_{(7,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2052

**Representative** $2064_{(7,13,19)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2053

**Representative** $2065_{(7,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2054

**Representative** $2066_{(7,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2055

**Representative** $2067_{(7,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2056

**Representative** $2068_{(7,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2057

**Representative** $2069_{(7,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2058

**Representative** $2070_{(7,13,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2059

**Representative** $2071_{(7,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2060

**Representative** $2072_{(7,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2061

**Representative** $2073_{(7,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2062

**Representative** $2074_{(7,14,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2063

**Representative** $2075_{(7,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2064

**Representative** $2076_{(7,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2065

**Representative** $2077_{(7,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2066

**Representative** $2078_{(7,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2067

**Representative** $2079_{(7,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2068

**Representative** $2080_{(7,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2069

**Representative** $2081_{(7,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2070

**Representative** $2082_{(7,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2071

**Representative** $2083_{(7,14,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2072

**Representative** $2084_{(7,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2073

**Representative** $2085_{(7,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2074

**Representative** $2086_{(7,15,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2075

**Representative** $2087_{(7,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2076

**Representative** $2088_{(7,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2077

**Representative** $2089_{(7,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2078

**Representative** $2090_{(7,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2079

**Representative** $2091_{(7,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2080

**Representative** $2092_{(7,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2081

**Representative** $2093_{(7,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2082

**Representative** $2094_{(7,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2083

**Representative** $2095_{(7,15,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2084

**Representative** $2096_{(7,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2085

**Representative** $2097_{(7,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2086

**Representative** $2098_{(7,16,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2087

**Representative** $2099_{(7,16,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2088

**Representative** $2100_{(7,16,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2089

**Representative** $2101_{(7,16,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2090

**Representative** $2102_{(7,16,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2091

**Representative** $2103_{(7,16,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2092

**Representative** $2104_{(7,16,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2093

**Representative** $2105_{(7,16,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2094

**Representative** $2107_{(7,16,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2095

**Representative** $2108_{(7,16,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2096

**Representative** $2109_{(7,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2097

**Representative** $2110_{(7,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2098

**Representative** $2111_{(7,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2099

**Representative** $2112_{(7,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2100

**Representative** $2113_{(7,17,22)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,101–2,200</summary>

#### Group 2101

**Representative** $2114_{(7,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2102

**Representative** $2115_{(7,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2103

**Representative** $2116_{(7,17,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2104

**Representative** $2117_{(7,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2105

**Representative** $2118_{(7,17,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2106

**Representative** $2119_{(7,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2107

**Representative** $2120_{(7,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2108

**Representative** $2121_{(7,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2109

**Representative** $2122_{(7,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2110

**Representative** $2123_{(7,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2111

**Representative** $2124_{(7,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2112

**Representative** $2125_{(7,18,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2113

**Representative** $2126_{(7,18,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2114

**Representative** $2127_{(7,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2115

**Representative** $2128_{(7,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2116

**Representative** $2129_{(7,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2117

**Representative** $2130_{(7,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2118

**Representative** $2131_{(7,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2119

**Representative** $2132_{(7,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2120

**Representative** $2133_{(7,19,25)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2121

**Representative** $2134_{(7,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2122

**Representative** $2135_{(7,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2123

**Representative** $2136_{(7,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2124

**Representative** $2137_{(7,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2125

**Representative** $2138_{(7,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2126

**Representative** $2139_{(7,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2127

**Representative** $2140_{(7,20,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2128

**Representative** $2141_{(7,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2129

**Representative** $2142_{(7,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2130

**Representative** $2143_{(7,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2131

**Representative** $2144_{(7,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2132

**Representative** $2145_{(7,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2133

**Representative** $2146_{(7,21,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2134

**Representative** $2147_{(7,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2135

**Representative** $2148_{(7,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2136

**Representative** $2149_{(7,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2137

**Representative** $2150_{(7,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2138

**Representative** $2151_{(7,22,25)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2139

**Representative** $2152_{(7,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2140

**Representative** $2153_{(7,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2141

**Representative** $2154_{(7,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2142

**Representative** $2155_{(7,23,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2143

**Representative** $2156_{(7,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2144

**Representative** $2157_{(7,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2145

**Representative** $2158_{(7,24,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2146

**Representative** $2159_{(7,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2147

**Representative** $2160_{(7,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2148

**Representative** $2161_{(7,25,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2149

**Representative** $2162_{(7,25,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2150

**Representative** $2163_{(7,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2151

**Representative** $2164_{(8,9,10)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2152

**Representative** $2165_{(8,9,11)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2153

**Representative** $2166_{(8,9,12)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2154

**Representative** $2167_{(8,9,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2155

**Representative** $2168_{(8,9,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2156

**Representative** $2169_{(8,9,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2157

**Representative** $2170_{(8,9,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2158

**Representative** $2171_{(8,9,17)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2159

**Representative** $2172_{(8,9,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2160

**Representative** $2173_{(8,9,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2161

**Representative** $2174_{(8,9,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2162

**Representative** $2175_{(8,9,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2163

**Representative** $2176_{(8,9,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2164

**Representative** $2177_{(8,9,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2165

**Representative** $2178_{(8,9,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2166

**Representative** $2179_{(8,9,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2167

**Representative** $2180_{(8,9,26)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2168

**Representative** $2181_{(8,9,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2169

**Representative** $2182_{(8,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2170

**Representative** $2183_{(8,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2171

**Representative** $2184_{(8,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2172

**Representative** $2185_{(8,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2173

**Representative** $2186_{(8,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2174

**Representative** $2187_{(8,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2175

**Representative** $2188_{(8,10,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2176

**Representative** $2189_{(8,10,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2177

**Representative** $2190_{(8,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2178

**Representative** $2191_{(8,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2179

**Representative** $2192_{(8,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2180

**Representative** $2193_{(8,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2181

**Representative** $2194_{(8,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2182

**Representative** $2195_{(8,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2183

**Representative** $2196_{(8,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2184

**Representative** $2197_{(8,10,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2185

**Representative** $2198_{(8,10,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2186

**Representative** $2199_{(8,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2187

**Representative** $2200_{(8,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2188

**Representative** $2201_{(8,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2189

**Representative** $2202_{(8,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2190

**Representative** $2203_{(8,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2191

**Representative** $2204_{(8,11,17)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2192

**Representative** $2205_{(8,11,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2193

**Representative** $2206_{(8,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2194

**Representative** $2207_{(8,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2195

**Representative** $2208_{(8,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2196

**Representative** $2209_{(8,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2197

**Representative** $2210_{(8,11,23)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2198

**Representative** $2211_{(8,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2199

**Representative** $2212_{(8,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2200

**Representative** $2213_{(8,11,26)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 2,201–2,300</summary>

#### Group 2201

**Representative** $2214_{(8,11,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2202

**Representative** $2215_{(8,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2203

**Representative** $2216_{(8,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2204

**Representative** $2217_{(8,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2205

**Representative** $2218_{(8,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2206

**Representative** $2219_{(8,12,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2207

**Representative** $2220_{(8,12,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2208

**Representative** $2221_{(8,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2209

**Representative** $2222_{(8,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2210

**Representative** $2223_{(8,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2211

**Representative** $2224_{(8,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2212

**Representative** $2225_{(8,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2213

**Representative** $2226_{(8,12,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2214

**Representative** $2227_{(8,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2215

**Representative** $2228_{(8,12,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2216

**Representative** $2229_{(8,12,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2217

**Representative** $2230_{(8,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2218

**Representative** $2231_{(8,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2219

**Representative** $2232_{(8,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2220

**Representative** $2233_{(8,13,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2221

**Representative** $2234_{(8,13,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2222

**Representative** $2235_{(8,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2223

**Representative** $2236_{(8,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2224

**Representative** $2237_{(8,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2225

**Representative** $2238_{(8,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2226

**Representative** $2239_{(8,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2227

**Representative** $2240_{(8,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2228

**Representative** $2241_{(8,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2229

**Representative** $2242_{(8,13,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2230

**Representative** $2243_{(8,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2231

**Representative** $2244_{(8,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2232

**Representative** $2245_{(8,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2233

**Representative** $2246_{(8,14,17)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2234

**Representative** $2247_{(8,14,18)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2235

**Representative** $2248_{(8,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2236

**Representative** $2249_{(8,14,20)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2237

**Representative** $2250_{(8,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2238

**Representative** $2251_{(8,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2239

**Representative** $2252_{(8,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2240

**Representative** $2253_{(8,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2241

**Representative** $2254_{(8,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2242

**Representative** $2255_{(8,14,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2243

**Representative** $2256_{(8,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2244

**Representative** $2257_{(8,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2245

**Representative** $2258_{(8,15,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2246

**Representative** $2259_{(8,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2247

**Representative** $2260_{(8,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2248

**Representative** $2261_{(8,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2249

**Representative** $2262_{(8,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2250

**Representative** $2263_{(8,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2251

**Representative** $2264_{(8,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2252

**Representative** $2265_{(8,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2253

**Representative** $2266_{(8,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2254

**Representative** $2267_{(8,15,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2255

**Representative** $2268_{(8,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2256

**Representative** $2269_{(8,16,17)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2257

**Representative** $2270_{(8,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2258

**Representative** $2271_{(8,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2259

**Representative** $2272_{(8,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2260

**Representative** $2273_{(8,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2261

**Representative** $2274_{(8,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2262

**Representative** $2275_{(8,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2263

**Representative** $2276_{(8,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2264

**Representative** $2277_{(8,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2265

**Representative** $2278_{(8,16,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2266

**Representative** $2279_{(8,16,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2267

**Representative** $2280_{(8,17,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2268

**Representative** $2281_{(8,17,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2269

**Representative** $2282_{(8,17,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2270

**Representative** $2283_{(8,17,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2271

**Representative** $2284_{(8,17,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2272

**Representative** $2285_{(8,17,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2273

**Representative** $2286_{(8,17,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2274

**Representative** $2287_{(8,17,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2275

**Representative** $2289_{(8,17,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2276

**Representative** $2290_{(8,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2277

**Representative** $2291_{(8,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2278

**Representative** $2292_{(8,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2279

**Representative** $2293_{(8,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2280

**Representative** $2294_{(8,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2281

**Representative** $2295_{(8,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2282

**Representative** $2296_{(8,18,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2283

**Representative** $2297_{(8,18,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2284

**Representative** $2298_{(8,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2285

**Representative** $2299_{(8,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2286

**Representative** $2300_{(8,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2287

**Representative** $2301_{(8,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2288

**Representative** $2302_{(8,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2289

**Representative** $2303_{(8,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2290

**Representative** $2304_{(8,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2291

**Representative** $2305_{(8,19,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2292

**Representative** $2306_{(8,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2293

**Representative** $2307_{(8,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2294

**Representative** $2308_{(8,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2295

**Representative** $2309_{(8,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2296

**Representative** $2310_{(8,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2297

**Representative** $2311_{(8,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2298

**Representative** $2312_{(8,20,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2299

**Representative** $2313_{(8,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2300

**Representative** $2314_{(8,21,22)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,301–2,400</summary>

#### Group 2301

**Representative** $2315_{(8,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2302

**Representative** $2316_{(8,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2303

**Representative** $2317_{(8,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2304

**Representative** $2318_{(8,21,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2305

**Representative** $2319_{(8,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2306

**Representative** $2320_{(8,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2307

**Representative** $2321_{(8,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2308

**Representative** $2322_{(8,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2309

**Representative** $2323_{(8,22,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2310

**Representative** $2324_{(8,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2311

**Representative** $2325_{(8,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2312

**Representative** $2326_{(8,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2313

**Representative** $2327_{(8,23,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2314

**Representative** $2328_{(8,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2315

**Representative** $2329_{(8,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2316

**Representative** $2330_{(8,24,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2317

**Representative** $2331_{(8,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2318

**Representative** $2332_{(8,25,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2319

**Representative** $2333_{(8,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2320

**Representative** $2334_{(8,26,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2321

**Representative** $2335_{(9,10,11)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2322

**Representative** $2336_{(9,10,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2323

**Representative** $2337_{(9,10,13)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2324

**Representative** $2338_{(9,10,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2325

**Representative** $2339_{(9,10,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2326

**Representative** $2340_{(9,10,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2327

**Representative** $2341_{(9,10,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2328

**Representative** $2342_{(9,10,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2329

**Representative** $2343_{(9,10,19)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2330

**Representative** $2344_{(9,10,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2331

**Representative** $2345_{(9,10,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2332

**Representative** $2346_{(9,10,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2333

**Representative** $2347_{(9,10,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2334

**Representative** $2348_{(9,10,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2335

**Representative** $2349_{(9,10,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2336

**Representative** $2350_{(9,10,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2337

**Representative** $2351_{(9,10,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2338

**Representative** $2352_{(9,11,12)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2339

**Representative** $2353_{(9,11,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2340

**Representative** $2354_{(9,11,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2341

**Representative** $2355_{(9,11,15)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2342

**Representative** $2356_{(9,11,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2343

**Representative** $2357_{(9,11,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2344

**Representative** $2358_{(9,11,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2345

**Representative** $2359_{(9,11,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2346

**Representative** $2360_{(9,11,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2347

**Representative** $2361_{(9,11,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2348

**Representative** $2362_{(9,11,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2349

**Representative** $2363_{(9,11,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2350

**Representative** $2364_{(9,11,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2351

**Representative** $2365_{(9,11,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2352

**Representative** $2366_{(9,11,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2353

**Representative** $2367_{(9,11,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2354

**Representative** $2368_{(9,12,13)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2355

**Representative** $2369_{(9,12,14)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2356

**Representative** $2370_{(9,12,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2357

**Representative** $2371_{(9,12,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2358

**Representative** $2372_{(9,12,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2359

**Representative** $2373_{(9,12,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2360

**Representative** $2374_{(9,12,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2361

**Representative** $2375_{(9,12,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2362

**Representative** $2376_{(9,12,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2363

**Representative** $2377_{(9,12,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2364

**Representative** $2378_{(9,12,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2365

**Representative** $2379_{(9,12,24)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2366

**Representative** $2380_{(9,12,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2367

**Representative** $2381_{(9,12,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2368

**Representative** $2382_{(9,12,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2369

**Representative** $2383_{(9,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2370

**Representative** $2384_{(9,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2371

**Representative** $2385_{(9,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2372

**Representative** $2386_{(9,13,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2373

**Representative** $2387_{(9,13,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2374

**Representative** $2388_{(9,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2375

**Representative** $2389_{(9,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2376

**Representative** $2390_{(9,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2377

**Representative** $2391_{(9,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2378

**Representative** $2392_{(9,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2379

**Representative** $2393_{(9,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2380

**Representative** $2394_{(9,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2381

**Representative** $2395_{(9,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2382

**Representative** $2396_{(9,13,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2383

**Representative** $2397_{(9,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2384

**Representative** $2398_{(9,14,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2385

**Representative** $2399_{(9,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2386

**Representative** $2400_{(9,14,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2387

**Representative** $2401_{(9,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2388

**Representative** $2402_{(9,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2389

**Representative** $2403_{(9,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2390

**Representative** $2404_{(9,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2391

**Representative** $2405_{(9,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2392

**Representative** $2406_{(9,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2393

**Representative** $2407_{(9,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2394

**Representative** $2408_{(9,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2395

**Representative** $2409_{(9,14,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2396

**Representative** $2410_{(9,15,16)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2397

**Representative** $2411_{(9,15,17)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2398

**Representative** $2412_{(9,15,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2399

**Representative** $2413_{(9,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2400

**Representative** $2414_{(9,15,20)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,401–2,500</summary>

#### Group 2401

**Representative** $2415_{(9,15,21)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2402

**Representative** $2416_{(9,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2403

**Representative** $2417_{(9,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2404

**Representative** $2418_{(9,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2405

**Representative** $2419_{(9,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2406

**Representative** $2420_{(9,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2407

**Representative** $2421_{(9,15,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2408

**Representative** $2422_{(9,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2409

**Representative** $2423_{(9,16,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2410

**Representative** $2424_{(9,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2411

**Representative** $2425_{(9,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2412

**Representative** $2426_{(9,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2413

**Representative** $2427_{(9,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2414

**Representative** $2428_{(9,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2415

**Representative** $2429_{(9,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2416

**Representative** $2430_{(9,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2417

**Representative** $2431_{(9,16,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2418

**Representative** $2432_{(9,16,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2419

**Representative** $2433_{(9,17,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2420

**Representative** $2434_{(9,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2421

**Representative** $2435_{(9,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2422

**Representative** $2436_{(9,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2423

**Representative** $2437_{(9,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2424

**Representative** $2438_{(9,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2425

**Representative** $2439_{(9,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2426

**Representative** $2440_{(9,17,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2427

**Representative** $2441_{(9,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2428

**Representative** $2442_{(9,17,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2429

**Representative** $2443_{(9,18,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2430

**Representative** $2444_{(9,18,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2431

**Representative** $2445_{(9,18,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2432

**Representative** $2446_{(9,18,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2433

**Representative** $2447_{(9,18,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2434

**Representative** $2448_{(9,18,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2435

**Representative** $2449_{(9,18,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2436

**Representative** $2450_{(9,18,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2437

**Representative** $2452_{(9,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2438

**Representative** $2453_{(9,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2439

**Representative** $2454_{(9,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2440

**Representative** $2455_{(9,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2441

**Representative** $2456_{(9,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2442

**Representative** $2457_{(9,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2443

**Representative** $2458_{(9,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2444

**Representative** $2459_{(9,19,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2445

**Representative** $2460_{(9,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2446

**Representative** $2461_{(9,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2447

**Representative** $2462_{(9,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2448

**Representative** $2463_{(9,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2449

**Representative** $2464_{(9,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2450

**Representative** $2465_{(9,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2451

**Representative** $2466_{(9,20,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2452

**Representative** $2467_{(9,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2453

**Representative** $2468_{(9,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2454

**Representative** $2469_{(9,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2455

**Representative** $2470_{(9,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2456

**Representative** $2471_{(9,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2457

**Representative** $2472_{(9,21,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2458

**Representative** $2473_{(9,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2459

**Representative** $2474_{(9,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2460

**Representative** $2475_{(9,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2461

**Representative** $2476_{(9,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2462

**Representative** $2477_{(9,22,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2463

**Representative** $2478_{(9,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2464

**Representative** $2479_{(9,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2465

**Representative** $2480_{(9,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2466

**Representative** $2481_{(9,23,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2467

**Representative** $2482_{(9,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2468

**Representative** $2483_{(9,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2469

**Representative** $2484_{(9,24,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2470

**Representative** $2485_{(9,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2471

**Representative** $2486_{(9,25,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2472

**Representative** $2487_{(9,26,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2473

**Representative** $2489_{(10,11,13)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2474

**Representative** $2490_{(10,11,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2475

**Representative** $2491_{(10,11,15)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2476

**Representative** $2492_{(10,11,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2477

**Representative** $2493_{(10,11,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2478

**Representative** $2494_{(10,11,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2479

**Representative** $2495_{(10,11,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2480

**Representative** $2496_{(10,11,20)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2481

**Representative** $2497_{(10,11,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2482

**Representative** $2498_{(10,11,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2483

**Representative** $2499_{(10,11,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2484

**Representative** $2500_{(10,11,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2485

**Representative** $2501_{(10,11,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2486

**Representative** $2502_{(10,11,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2487

**Representative** $2503_{(10,11,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2488

**Representative** $2504_{(10,12,13)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2489

**Representative** $2505_{(10,12,14)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2490

**Representative** $2506_{(10,12,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2491

**Representative** $2507_{(10,12,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2492

**Representative** $2508_{(10,12,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2493

**Representative** $2509_{(10,12,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2494

**Representative** $2510_{(10,12,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2495

**Representative** $2511_{(10,12,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2496

**Representative** $2512_{(10,12,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2497

**Representative** $2513_{(10,12,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2498

**Representative** $2514_{(10,12,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2499

**Representative** $2515_{(10,12,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2500

**Representative** $2516_{(10,12,25)}$

$B=123,\quad P=123,\quad L=6$.

</details>

<details>
<summary>Groups 2,501–2,600</summary>

#### Group 2501

**Representative** $2517_{(10,12,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2502

**Representative** $2518_{(10,12,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2503

**Representative** $2519_{(10,13,14)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2504

**Representative** $2520_{(10,13,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2505

**Representative** $2522_{(10,13,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2506

**Representative** $2523_{(10,13,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2507

**Representative** $2524_{(10,13,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2508

**Representative** $2525_{(10,13,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2509

**Representative** $2526_{(10,13,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2510

**Representative** $2527_{(10,13,22)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2511

**Representative** $2528_{(10,13,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2512

**Representative** $2529_{(10,13,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2513

**Representative** $2530_{(10,13,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2514

**Representative** $2531_{(10,13,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2515

**Representative** $2532_{(10,13,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2516

**Representative** $2533_{(10,14,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2517

**Representative** $2534_{(10,14,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2518

**Representative** $2535_{(10,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2519

**Representative** $2536_{(10,14,18)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2520

**Representative** $2537_{(10,14,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2521

**Representative** $2538_{(10,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2522

**Representative** $2539_{(10,14,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2523

**Representative** $2540_{(10,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2524

**Representative** $2541_{(10,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2525

**Representative** $2542_{(10,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2526

**Representative** $2543_{(10,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2527

**Representative** $2544_{(10,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2528

**Representative** $2545_{(10,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2529

**Representative** $2546_{(10,15,16)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2530

**Representative** $2547_{(10,15,17)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2531

**Representative** $2548_{(10,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2532

**Representative** $2549_{(10,15,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2533

**Representative** $2550_{(10,15,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2534

**Representative** $2551_{(10,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2535

**Representative** $2552_{(10,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2536

**Representative** $2553_{(10,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2537

**Representative** $2554_{(10,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2538

**Representative** $2555_{(10,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2539

**Representative** $2556_{(10,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2540

**Representative** $2557_{(10,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2541

**Representative** $2558_{(10,16,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2542

**Representative** $2559_{(10,16,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2543

**Representative** $2560_{(10,16,19)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2544

**Representative** $2561_{(10,16,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2545

**Representative** $2562_{(10,16,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2546

**Representative** $2563_{(10,16,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2547

**Representative** $2564_{(10,16,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2548

**Representative** $2565_{(10,16,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2549

**Representative** $2566_{(10,16,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2550

**Representative** $2567_{(10,16,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2551

**Representative** $2568_{(10,16,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2552

**Representative** $2569_{(10,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2553

**Representative** $2570_{(10,17,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2554

**Representative** $2571_{(10,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2555

**Representative** $2572_{(10,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2556

**Representative** $2573_{(10,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2557

**Representative** $2574_{(10,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2558

**Representative** $2575_{(10,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2559

**Representative** $2576_{(10,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2560

**Representative** $2577_{(10,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2561

**Representative** $2578_{(10,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2562

**Representative** $2579_{(10,18,19)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2563

**Representative** $2580_{(10,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2564

**Representative** $2581_{(10,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2565

**Representative** $2582_{(10,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2566

**Representative** $2583_{(10,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2567

**Representative** $2584_{(10,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2568

**Representative** $2585_{(10,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2569

**Representative** $2586_{(10,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2570

**Representative** $2587_{(10,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2571

**Representative** $2588_{(10,19,20)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2572

**Representative** $2589_{(10,19,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2573

**Representative** $2590_{(10,19,22)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2574

**Representative** $2591_{(10,19,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2575

**Representative** $2592_{(10,19,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2576

**Representative** $2593_{(10,19,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2577

**Representative** $2594_{(10,19,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2578

**Representative** $2595_{(10,19,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2579

**Representative** $2596_{(10,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2580

**Representative** $2597_{(10,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2581

**Representative** $2598_{(10,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2582

**Representative** $2599_{(10,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2583

**Representative** $2600_{(10,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2584

**Representative** $2601_{(10,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2585

**Representative** $2602_{(10,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2586

**Representative** $2603_{(10,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2587

**Representative** $2604_{(10,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2588

**Representative** $2605_{(10,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2589

**Representative** $2606_{(10,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2590

**Representative** $2607_{(10,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2591

**Representative** $2608_{(10,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2592

**Representative** $2609_{(10,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2593

**Representative** $2610_{(10,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2594

**Representative** $2611_{(10,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2595

**Representative** $2612_{(10,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2596

**Representative** $2613_{(10,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2597

**Representative** $2614_{(10,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2598

**Representative** $2615_{(10,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2599

**Representative** $2616_{(10,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2600

**Representative** $2617_{(10,23,27)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,601–2,700</summary>

#### Group 2601

**Representative** $2618_{(10,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2602

**Representative** $2619_{(10,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2603

**Representative** $2620_{(10,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2604

**Representative** $2621_{(10,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2605

**Representative** $2622_{(10,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2606

**Representative** $2623_{(10,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2607

**Representative** $2624_{(11,12,13)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2608

**Representative** $2625_{(11,12,14)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2609

**Representative** $2626_{(11,12,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2610

**Representative** $2627_{(11,12,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2611

**Representative** $2628_{(11,12,17)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2612

**Representative** $2629_{(11,12,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2613

**Representative** $2630_{(11,12,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2614

**Representative** $2631_{(11,12,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2615

**Representative** $2632_{(11,12,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2616

**Representative** $2633_{(11,12,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2617

**Representative** $2634_{(11,12,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2618

**Representative** $2635_{(11,12,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2619

**Representative** $2636_{(11,12,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2620

**Representative** $2637_{(11,12,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2621

**Representative** $2638_{(11,12,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2622

**Representative** $2639_{(11,13,14)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2623

**Representative** $2640_{(11,13,15)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2624

**Representative** $2641_{(11,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2625

**Representative** $2642_{(11,13,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2626

**Representative** $2643_{(11,13,18)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2627

**Representative** $2644_{(11,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2628

**Representative** $2645_{(11,13,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2629

**Representative** $2646_{(11,13,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2630

**Representative** $2647_{(11,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2631

**Representative** $2648_{(11,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2632

**Representative** $2649_{(11,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2633

**Representative** $2650_{(11,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2634

**Representative** $2651_{(11,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2635

**Representative** $2652_{(11,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2636

**Representative** $2653_{(11,14,15)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2637

**Representative** $2654_{(11,14,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2638

**Representative** $2656_{(11,14,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2639

**Representative** $2657_{(11,14,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2640

**Representative** $2658_{(11,14,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2641

**Representative** $2659_{(11,14,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2642

**Representative** $2660_{(11,14,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2643

**Representative** $2661_{(11,14,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2644

**Representative** $2662_{(11,14,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2645

**Representative** $2663_{(11,14,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2646

**Representative** $2664_{(11,14,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2647

**Representative** $2665_{(11,14,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2648

**Representative** $2666_{(11,15,16)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2649

**Representative** $2667_{(11,15,17)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2650

**Representative** $2668_{(11,15,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2651

**Representative** $2669_{(11,15,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2652

**Representative** $2670_{(11,15,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2653

**Representative** $2671_{(11,15,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2654

**Representative** $2672_{(11,15,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2655

**Representative** $2673_{(11,15,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2656

**Representative** $2674_{(11,15,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2657

**Representative** $2675_{(11,15,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2658

**Representative** $2676_{(11,15,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2659

**Representative** $2677_{(11,15,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2660

**Representative** $2678_{(11,16,17)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2661

**Representative** $2679_{(11,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2662

**Representative** $2680_{(11,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2663

**Representative** $2681_{(11,16,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2664

**Representative** $2682_{(11,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2665

**Representative** $2683_{(11,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2666

**Representative** $2684_{(11,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2667

**Representative** $2685_{(11,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2668

**Representative** $2686_{(11,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2669

**Representative** $2687_{(11,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2670

**Representative** $2688_{(11,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2671

**Representative** $2689_{(11,17,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2672

**Representative** $2690_{(11,17,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2673

**Representative** $2691_{(11,17,20)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2674

**Representative** $2692_{(11,17,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2675

**Representative** $2693_{(11,17,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2676

**Representative** $2694_{(11,17,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2677

**Representative** $2695_{(11,17,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2678

**Representative** $2696_{(11,17,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2679

**Representative** $2697_{(11,17,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2680

**Representative** $2698_{(11,17,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2681

**Representative** $2699_{(11,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2682

**Representative** $2700_{(11,18,20)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2683

**Representative** $2701_{(11,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2684

**Representative** $2702_{(11,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2685

**Representative** $2703_{(11,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2686

**Representative** $2704_{(11,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2687

**Representative** $2705_{(11,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2688

**Representative** $2706_{(11,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2689

**Representative** $2707_{(11,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2690

**Representative** $2708_{(11,19,20)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2691

**Representative** $2709_{(11,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2692

**Representative** $2710_{(11,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2693

**Representative** $2711_{(11,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2694

**Representative** $2712_{(11,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2695

**Representative** $2713_{(11,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2696

**Representative** $2714_{(11,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2697

**Representative** $2715_{(11,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2698

**Representative** $2716_{(11,20,21)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2699

**Representative** $2717_{(11,20,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2700

**Representative** $2718_{(11,20,23)}$

$B=123,\quad P=123,\quad L=5$.

</details>

<details>
<summary>Groups 2,701–2,800</summary>

#### Group 2701

**Representative** $2719_{(11,20,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2702

**Representative** $2720_{(11,20,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2703

**Representative** $2721_{(11,20,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2704

**Representative** $2722_{(11,20,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2705

**Representative** $2723_{(11,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2706

**Representative** $2724_{(11,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2707

**Representative** $2725_{(11,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2708

**Representative** $2726_{(11,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2709

**Representative** $2727_{(11,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2710

**Representative** $2728_{(11,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2711

**Representative** $2729_{(11,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2712

**Representative** $2730_{(11,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2713

**Representative** $2731_{(11,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2714

**Representative** $2732_{(11,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2715

**Representative** $2733_{(11,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2716

**Representative** $2734_{(11,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2717

**Representative** $2735_{(11,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2718

**Representative** $2736_{(11,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2719

**Representative** $2737_{(11,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2720

**Representative** $2738_{(11,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2721

**Representative** $2739_{(11,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2722

**Representative** $2740_{(11,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2723

**Representative** $2741_{(11,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2724

**Representative** $2742_{(11,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2725

**Representative** $2743_{(11,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2726

**Representative** $2744_{(12,13,14)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2727

**Representative** $2745_{(12,13,15)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2728

**Representative** $2746_{(12,13,16)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2729

**Representative** $2747_{(12,13,17)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2730

**Representative** $2748_{(12,13,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2731

**Representative** $2749_{(12,13,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2732

**Representative** $2750_{(12,13,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2733

**Representative** $2751_{(12,13,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2734

**Representative** $2752_{(12,13,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2735

**Representative** $2753_{(12,13,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2736

**Representative** $2754_{(12,13,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2737

**Representative** $2755_{(12,13,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2738

**Representative** $2756_{(12,13,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2739

**Representative** $2757_{(12,13,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2740

**Representative** $2758_{(12,14,15)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2741

**Representative** $2759_{(12,14,16)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 2742

**Representative** $2760_{(12,14,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2743

**Representative** $2761_{(12,14,18)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2744

**Representative** $2762_{(12,14,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2745

**Representative** $2763_{(12,14,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2746

**Representative** $2764_{(12,14,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2747

**Representative** $2765_{(12,14,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2748

**Representative** $2766_{(12,14,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2749

**Representative** $2767_{(12,14,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2750

**Representative** $2768_{(12,14,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2751

**Representative** $2769_{(12,14,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2752

**Representative** $2770_{(12,14,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2753

**Representative** $2771_{(12,15,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2754

**Representative** $2772_{(12,15,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2755

**Representative** $2774_{(12,15,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2756

**Representative** $2775_{(12,15,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2757

**Representative** $2776_{(12,15,21)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2758

**Representative** $2777_{(12,15,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2759

**Representative** $2778_{(12,15,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2760

**Representative** $2779_{(12,15,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2761

**Representative** $2780_{(12,15,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2762

**Representative** $2781_{(12,15,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2763

**Representative** $2782_{(12,15,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2764

**Representative** $2783_{(12,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2765

**Representative** $2784_{(12,16,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2766

**Representative** $2785_{(12,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2767

**Representative** $2786_{(12,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2768

**Representative** $2787_{(12,16,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2769

**Representative** $2788_{(12,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2770

**Representative** $2789_{(12,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2771

**Representative** $2790_{(12,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2772

**Representative** $2791_{(12,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2773

**Representative** $2792_{(12,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2774

**Representative** $2793_{(12,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2775

**Representative** $2794_{(12,17,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2776

**Representative** $2795_{(12,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2777

**Representative** $2796_{(12,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2778

**Representative** $2797_{(12,17,21)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2779

**Representative** $2798_{(12,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2780

**Representative** $2799_{(12,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2781

**Representative** $2800_{(12,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2782

**Representative** $2801_{(12,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2783

**Representative** $2802_{(12,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2784

**Representative** $2803_{(12,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2785

**Representative** $2804_{(12,18,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2786

**Representative** $2805_{(12,18,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2787

**Representative** $2806_{(12,18,21)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2788

**Representative** $2807_{(12,18,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2789

**Representative** $2808_{(12,18,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2790

**Representative** $2809_{(12,18,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2791

**Representative** $2810_{(12,18,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2792

**Representative** $2811_{(12,18,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2793

**Representative** $2812_{(12,18,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2794

**Representative** $2813_{(12,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2795

**Representative** $2814_{(12,19,21)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2796

**Representative** $2815_{(12,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2797

**Representative** $2816_{(12,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2798

**Representative** $2817_{(12,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2799

**Representative** $2818_{(12,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2800

**Representative** $2819_{(12,19,26)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,801–2,900</summary>

#### Group 2801

**Representative** $2820_{(12,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2802

**Representative** $2821_{(12,20,21)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2803

**Representative** $2822_{(12,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2804

**Representative** $2823_{(12,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2805

**Representative** $2824_{(12,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2806

**Representative** $2825_{(12,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2807

**Representative** $2826_{(12,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2808

**Representative** $2827_{(12,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2809

**Representative** $2828_{(12,21,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2810

**Representative** $2829_{(12,21,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2811

**Representative** $2830_{(12,21,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2812

**Representative** $2831_{(12,21,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2813

**Representative** $2832_{(12,21,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2814

**Representative** $2833_{(12,21,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2815

**Representative** $2834_{(12,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2816

**Representative** $2835_{(12,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2817

**Representative** $2836_{(12,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2818

**Representative** $2837_{(12,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2819

**Representative** $2838_{(12,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2820

**Representative** $2839_{(12,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2821

**Representative** $2840_{(12,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2822

**Representative** $2841_{(12,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2823

**Representative** $2842_{(12,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2824

**Representative** $2843_{(12,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2825

**Representative** $2844_{(12,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2826

**Representative** $2845_{(12,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2827

**Representative** $2846_{(12,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2828

**Representative** $2847_{(12,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2829

**Representative** $2848_{(12,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2830

**Representative** $2850_{(13,14,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2831

**Representative** $2851_{(13,14,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2832

**Representative** $2852_{(13,14,18)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2833

**Representative** $2853_{(13,14,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2834

**Representative** $2854_{(13,14,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2835

**Representative** $2855_{(13,14,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2836

**Representative** $2856_{(13,14,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2837

**Representative** $2857_{(13,14,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2838

**Representative** $2858_{(13,14,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2839

**Representative** $2859_{(13,14,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2840

**Representative** $2860_{(13,14,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2841

**Representative** $2861_{(13,14,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2842

**Representative** $2862_{(13,15,16)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2843

**Representative** $2863_{(13,15,17)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2844

**Representative** $2864_{(13,15,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2845

**Representative** $2865_{(13,15,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2846

**Representative** $2866_{(13,15,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2847

**Representative** $2867_{(13,15,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2848

**Representative** $2868_{(13,15,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2849

**Representative** $2869_{(13,15,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2850

**Representative** $2870_{(13,15,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2851

**Representative** $2871_{(13,15,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2852

**Representative** $2872_{(13,15,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2853

**Representative** $2873_{(13,15,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2854

**Representative** $2874_{(13,16,17)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2855

**Representative** $2875_{(13,16,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2856

**Representative** $2876_{(13,16,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2857

**Representative** $2877_{(13,16,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2858

**Representative** $2878_{(13,16,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2859

**Representative** $2879_{(13,16,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2860

**Representative** $2880_{(13,16,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2861

**Representative** $2881_{(13,16,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2862

**Representative** $2882_{(13,16,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2863

**Representative** $2883_{(13,16,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2864

**Representative** $2884_{(13,16,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2865

**Representative** $2885_{(13,17,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2866

**Representative** $2886_{(13,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2867

**Representative** $2887_{(13,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2868

**Representative** $2888_{(13,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2869

**Representative** $2889_{(13,17,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2870

**Representative** $2890_{(13,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2871

**Representative** $2891_{(13,17,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2872

**Representative** $2892_{(13,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2873

**Representative** $2893_{(13,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2874

**Representative** $2894_{(13,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2875

**Representative** $2895_{(13,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2876

**Representative** $2896_{(13,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2877

**Representative** $2897_{(13,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2878

**Representative** $2898_{(13,18,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2879

**Representative** $2899_{(13,18,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2880

**Representative** $2900_{(13,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2881

**Representative** $2901_{(13,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2882

**Representative** $2902_{(13,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2883

**Representative** $2903_{(13,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2884

**Representative** $2904_{(13,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2885

**Representative** $2905_{(13,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2886

**Representative** $2906_{(13,19,22)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2887

**Representative** $2907_{(13,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2888

**Representative** $2908_{(13,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2889

**Representative** $2909_{(13,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2890

**Representative** $2910_{(13,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2891

**Representative** $2911_{(13,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2892

**Representative** $2912_{(13,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2893

**Representative** $2913_{(13,20,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2894

**Representative** $2914_{(13,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2895

**Representative** $2915_{(13,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2896

**Representative** $2916_{(13,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2897

**Representative** $2917_{(13,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2898

**Representative** $2918_{(13,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2899

**Representative** $2919_{(13,21,22)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2900

**Representative** $2920_{(13,21,23)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 2,901–3,000</summary>

#### Group 2901

**Representative** $2921_{(13,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2902

**Representative** $2922_{(13,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2903

**Representative** $2923_{(13,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2904

**Representative** $2924_{(13,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2905

**Representative** $2925_{(13,22,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2906

**Representative** $2926_{(13,22,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2907

**Representative** $2927_{(13,22,25)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2908

**Representative** $2928_{(13,22,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2909

**Representative** $2929_{(13,22,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2910

**Representative** $2930_{(13,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2911

**Representative** $2931_{(13,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2912

**Representative** $2932_{(13,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2913

**Representative** $2933_{(13,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2914

**Representative** $2934_{(13,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2915

**Representative** $2935_{(13,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2916

**Representative** $2936_{(13,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2917

**Representative** $2937_{(13,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2918

**Representative** $2938_{(13,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2919

**Representative** $2939_{(13,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2920

**Representative** $2940_{(14,15,16)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2921

**Representative** $2941_{(14,15,17)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2922

**Representative** $2942_{(14,15,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2923

**Representative** $2943_{(14,15,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2924

**Representative** $2944_{(14,15,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2925

**Representative** $2945_{(14,15,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2926

**Representative** $2946_{(14,15,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2927

**Representative** $2947_{(14,15,23)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2928

**Representative** $2948_{(14,15,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2929

**Representative** $2949_{(14,15,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2930

**Representative** $2950_{(14,15,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2931

**Representative** $2951_{(14,15,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2932

**Representative** $2952_{(14,16,17)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2933

**Representative** $2953_{(14,16,18)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2934

**Representative** $2954_{(14,16,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2935

**Representative** $2955_{(14,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2936

**Representative** $2956_{(14,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2937

**Representative** $2957_{(14,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2938

**Representative** $2958_{(14,16,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2939

**Representative** $2959_{(14,16,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2940

**Representative** $2960_{(14,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2941

**Representative** $2961_{(14,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2942

**Representative** $2962_{(14,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2943

**Representative** $2963_{(14,17,18)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2944

**Representative** $2964_{(14,17,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2945

**Representative** $2965_{(14,17,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2946

**Representative** $2966_{(14,17,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2947

**Representative** $2967_{(14,17,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2948

**Representative** $2968_{(14,17,23)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 2949

**Representative** $2969_{(14,17,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2950

**Representative** $2970_{(14,17,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2951

**Representative** $2971_{(14,17,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2952

**Representative** $2972_{(14,17,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2953

**Representative** $2973_{(14,18,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2954

**Representative** $2974_{(14,18,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2955

**Representative** $2975_{(14,18,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2956

**Representative** $2976_{(14,18,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2957

**Representative** $2977_{(14,18,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2958

**Representative** $2978_{(14,18,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2959

**Representative** $2979_{(14,18,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2960

**Representative** $2980_{(14,18,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2961

**Representative** $2981_{(14,18,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2962

**Representative** $2982_{(14,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2963

**Representative** $2983_{(14,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2964

**Representative** $2984_{(14,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2965

**Representative** $2985_{(14,19,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2966

**Representative** $2986_{(14,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2967

**Representative** $2987_{(14,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2968

**Representative** $2988_{(14,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2969

**Representative** $2989_{(14,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2970

**Representative** $2990_{(14,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2971

**Representative** $2991_{(14,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2972

**Representative** $2992_{(14,20,23)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2973

**Representative** $2993_{(14,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2974

**Representative** $2994_{(14,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2975

**Representative** $2995_{(14,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2976

**Representative** $2996_{(14,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2977

**Representative** $2997_{(14,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2978

**Representative** $2998_{(14,21,23)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 2979

**Representative** $2999_{(14,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2980

**Representative** $3000_{(14,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2981

**Representative** $3001_{(14,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2982

**Representative** $3002_{(14,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2983

**Representative** $3003_{(14,22,23)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 2984

**Representative** $3004_{(14,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2985

**Representative** $3005_{(14,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2986

**Representative** $3006_{(14,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2987

**Representative** $3007_{(14,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2988

**Representative** $3008_{(14,23,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2989

**Representative** $3009_{(14,23,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2990

**Representative** $3010_{(14,23,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 2991

**Representative** $3011_{(14,23,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 2992

**Representative** $3012_{(14,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2993

**Representative** $3013_{(14,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 2994

**Representative** $3014_{(14,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2995

**Representative** $3015_{(14,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2996

**Representative** $3016_{(14,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2997

**Representative** $3017_{(14,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2998

**Representative** $3018_{(15,16,17)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 2999

**Representative** $3019_{(15,16,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3000

**Representative** $3020_{(15,16,19)}$

$B=123,\quad P=123,\quad L=10$.

</details>

<details>
<summary>Groups 3,001–3,100</summary>

#### Group 3001

**Representative** $3021_{(15,16,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3002

**Representative** $3022_{(15,16,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3003

**Representative** $3023_{(15,16,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3004

**Representative** $3024_{(15,16,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3005

**Representative** $3025_{(15,16,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3006

**Representative** $3026_{(15,16,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3007

**Representative** $3027_{(15,16,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3008

**Representative** $3028_{(15,16,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3009

**Representative** $3029_{(15,17,18)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3010

**Representative** $3030_{(15,17,19)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3011

**Representative** $3031_{(15,17,20)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3012

**Representative** $3032_{(15,17,21)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3013

**Representative** $3033_{(15,17,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3014

**Representative** $3034_{(15,17,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3015

**Representative** $3035_{(15,17,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3016

**Representative** $3036_{(15,17,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3017

**Representative** $3037_{(15,17,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3018

**Representative** $3038_{(15,17,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3019

**Representative** $3039_{(15,18,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3020

**Representative** $3040_{(15,18,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3021

**Representative** $3041_{(15,18,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3022

**Representative** $3042_{(15,18,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3023

**Representative** $3043_{(15,18,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3024

**Representative** $3044_{(15,18,24)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3025

**Representative** $3045_{(15,18,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3026

**Representative** $3046_{(15,18,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3027

**Representative** $3047_{(15,18,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3028

**Representative** $3048_{(15,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3029

**Representative** $3049_{(15,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3030

**Representative** $3050_{(15,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3031

**Representative** $3051_{(15,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3032

**Representative** $3052_{(15,19,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3033

**Representative** $3053_{(15,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3034

**Representative** $3054_{(15,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3035

**Representative** $3055_{(15,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3036

**Representative** $3056_{(15,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3037

**Representative** $3057_{(15,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3038

**Representative** $3058_{(15,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3039

**Representative** $3059_{(15,20,24)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3040

**Representative** $3060_{(15,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3041

**Representative** $3061_{(15,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3042

**Representative** $3062_{(15,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3043

**Representative** $3063_{(15,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3044

**Representative** $3064_{(15,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3045

**Representative** $3065_{(15,21,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3046

**Representative** $3066_{(15,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3047

**Representative** $3067_{(15,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3048

**Representative** $3068_{(15,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3049

**Representative** $3069_{(15,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3050

**Representative** $3070_{(15,22,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3051

**Representative** $3071_{(15,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3052

**Representative** $3072_{(15,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3053

**Representative** $3073_{(15,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3054

**Representative** $3074_{(15,23,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3055

**Representative** $3075_{(15,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3056

**Representative** $3076_{(15,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3057

**Representative** $3077_{(15,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3058

**Representative** $3078_{(15,24,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3059

**Representative** $3079_{(15,24,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3060

**Representative** $3080_{(15,24,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3061

**Representative** $3081_{(15,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3062

**Representative** $3082_{(15,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3063

**Representative** $3083_{(15,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3064

**Representative** $3085_{(16,17,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3065

**Representative** $3086_{(16,17,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3066

**Representative** $3087_{(16,17,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3067

**Representative** $3088_{(16,17,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3068

**Representative** $3089_{(16,17,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3069

**Representative** $3090_{(16,17,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3070

**Representative** $3091_{(16,17,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3071

**Representative** $3092_{(16,17,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3072

**Representative** $3093_{(16,17,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3073

**Representative** $3094_{(16,18,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3074

**Representative** $3095_{(16,18,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3075

**Representative** $3096_{(16,18,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3076

**Representative** $3097_{(16,18,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3077

**Representative** $3098_{(16,18,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3078

**Representative** $3099_{(16,18,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3079

**Representative** $3100_{(16,18,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3080

**Representative** $3101_{(16,18,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3081

**Representative** $3102_{(16,18,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3082

**Representative** $3103_{(16,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3083

**Representative** $3104_{(16,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3084

**Representative** $3105_{(16,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3085

**Representative** $3106_{(16,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3086

**Representative** $3107_{(16,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3087

**Representative** $3108_{(16,19,25)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3088

**Representative** $3109_{(16,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3089

**Representative** $3110_{(16,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3090

**Representative** $3111_{(16,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3091

**Representative** $3112_{(16,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3092

**Representative** $3113_{(16,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3093

**Representative** $3114_{(16,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3094

**Representative** $3115_{(16,20,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3095

**Representative** $3116_{(16,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3096

**Representative** $3117_{(16,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3097

**Representative** $3118_{(16,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3098

**Representative** $3119_{(16,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3099

**Representative** $3120_{(16,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3100

**Representative** $3121_{(16,21,25)}$

$B=123,\quad P=123,\quad L=8$.

</details>

<details>
<summary>Groups 3,101–3,200</summary>

#### Group 3101

**Representative** $3122_{(16,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3102

**Representative** $3123_{(16,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3103

**Representative** $3124_{(16,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3104

**Representative** $3125_{(16,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3105

**Representative** $3126_{(16,22,25)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3106

**Representative** $3127_{(16,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3107

**Representative** $3128_{(16,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3108

**Representative** $3129_{(16,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3109

**Representative** $3130_{(16,23,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3110

**Representative** $3131_{(16,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3111

**Representative** $3132_{(16,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3112

**Representative** $3133_{(16,24,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3113

**Representative** $3134_{(16,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3114

**Representative** $3135_{(16,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3115

**Representative** $3136_{(16,25,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3116

**Representative** $3137_{(16,25,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3117

**Representative** $3138_{(16,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3118

**Representative** $3139_{(17,18,19)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3119

**Representative** $3140_{(17,18,20)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3120

**Representative** $3141_{(17,18,21)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3121

**Representative** $3142_{(17,18,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3122

**Representative** $3143_{(17,18,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3123

**Representative** $3144_{(17,18,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3124

**Representative** $3145_{(17,18,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3125

**Representative** $3146_{(17,18,26)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3126

**Representative** $3147_{(17,18,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3127

**Representative** $3148_{(17,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3128

**Representative** $3149_{(17,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3129

**Representative** $3150_{(17,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3130

**Representative** $3151_{(17,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3131

**Representative** $3152_{(17,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3132

**Representative** $3153_{(17,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3133

**Representative** $3154_{(17,19,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3134

**Representative** $3155_{(17,19,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3135

**Representative** $3156_{(17,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3136

**Representative** $3157_{(17,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3137

**Representative** $3158_{(17,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3138

**Representative** $3159_{(17,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3139

**Representative** $3160_{(17,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3140

**Representative** $3161_{(17,20,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3141

**Representative** $3162_{(17,20,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3142

**Representative** $3163_{(17,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3143

**Representative** $3164_{(17,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3144

**Representative** $3165_{(17,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3145

**Representative** $3166_{(17,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3146

**Representative** $3167_{(17,21,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3147

**Representative** $3168_{(17,21,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3148

**Representative** $3169_{(17,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3149

**Representative** $3170_{(17,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3150

**Representative** $3171_{(17,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3151

**Representative** $3172_{(17,22,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3152

**Representative** $3173_{(17,22,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3153

**Representative** $3174_{(17,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3154

**Representative** $3175_{(17,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3155

**Representative** $3176_{(17,23,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3156

**Representative** $3177_{(17,23,27)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3157

**Representative** $3178_{(17,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3158

**Representative** $3179_{(17,24,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3159

**Representative** $3180_{(17,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3160

**Representative** $3181_{(17,25,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3161

**Representative** $3182_{(17,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3162

**Representative** $3183_{(17,26,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3163

**Representative** $3184_{(18,19,20)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3164

**Representative** $3185_{(18,19,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3165

**Representative** $3186_{(18,19,22)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3166

**Representative** $3187_{(18,19,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3167

**Representative** $3188_{(18,19,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3168

**Representative** $3189_{(18,19,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3169

**Representative** $3190_{(18,19,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3170

**Representative** $3191_{(18,19,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3171

**Representative** $3192_{(18,20,21)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3172

**Representative** $3193_{(18,20,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3173

**Representative** $3194_{(18,20,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3174

**Representative** $3195_{(18,20,24)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3175

**Representative** $3196_{(18,20,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3176

**Representative** $3197_{(18,20,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3177

**Representative** $3198_{(18,20,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3178

**Representative** $3199_{(18,21,22)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3179

**Representative** $3200_{(18,21,23)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3180

**Representative** $3201_{(18,21,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3181

**Representative** $3202_{(18,21,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3182

**Representative** $3203_{(18,21,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3183

**Representative** $3204_{(18,21,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3184

**Representative** $3205_{(18,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3185

**Representative** $3206_{(18,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3186

**Representative** $3207_{(18,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3187

**Representative** $3208_{(18,22,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3188

**Representative** $3209_{(18,22,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3189

**Representative** $3210_{(18,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3190

**Representative** $3211_{(18,23,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3191

**Representative** $3212_{(18,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3192

**Representative** $3213_{(18,23,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3193

**Representative** $3214_{(18,24,25)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3194

**Representative** $3215_{(18,24,26)}$

$B=123,\quad P=123,\quad L=10$.

#### Group 3195

**Representative** $3216_{(18,24,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3196

**Representative** $3217_{(18,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3197

**Representative** $3218_{(18,25,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3198

**Representative** $3219_{(18,26,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3199

**Representative** $3221_{(19,20,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3200

**Representative** $3222_{(19,20,23)}$

$B=123,\quad P=123,\quad L=5$.

</details>

<details>
<summary>Groups 3,201–3,300</summary>

#### Group 3201

**Representative** $3223_{(19,20,24)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3202

**Representative** $3224_{(19,20,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3203

**Representative** $3225_{(19,20,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3204

**Representative** $3226_{(19,20,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3205

**Representative** $3227_{(19,21,22)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3206

**Representative** $3228_{(19,21,23)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3207

**Representative** $3229_{(19,21,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3208

**Representative** $3230_{(19,21,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3209

**Representative** $3231_{(19,21,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3210

**Representative** $3232_{(19,21,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3211

**Representative** $3233_{(19,22,23)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3212

**Representative** $3234_{(19,22,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3213

**Representative** $3236_{(19,22,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3214

**Representative** $3237_{(19,22,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3215

**Representative** $3238_{(19,23,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3216

**Representative** $3239_{(19,23,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3217

**Representative** $3240_{(19,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3218

**Representative** $3241_{(19,23,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3219

**Representative** $3242_{(19,24,25)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3220

**Representative** $3243_{(19,24,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3221

**Representative** $3244_{(19,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3222

**Representative** $3245_{(19,25,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3223

**Representative** $3246_{(19,25,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3224

**Representative** $3247_{(19,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3225

**Representative** $3248_{(20,21,22)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3226

**Representative** $3249_{(20,21,23)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3227

**Representative** $3250_{(20,21,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3228

**Representative** $3251_{(20,21,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3229

**Representative** $3252_{(20,21,26)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3230

**Representative** $3253_{(20,21,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3231

**Representative** $3254_{(20,22,23)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3232

**Representative** $3255_{(20,22,24)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3233

**Representative** $3256_{(20,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3234

**Representative** $3257_{(20,22,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3235

**Representative** $3258_{(20,22,27)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3236

**Representative** $3259_{(20,23,24)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3237

**Representative** $3260_{(20,23,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3238

**Representative** $3262_{(20,23,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3239

**Representative** $3263_{(20,24,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3240

**Representative** $3264_{(20,24,26)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3241

**Representative** $3265_{(20,24,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3242

**Representative** $3266_{(20,25,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3243

**Representative** $3267_{(20,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3244

**Representative** $3268_{(20,26,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3245

**Representative** $3269_{(21,22,23)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3246

**Representative** $3270_{(21,22,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3247

**Representative** $3271_{(21,22,25)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3248

**Representative** $3272_{(21,22,26)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3249

**Representative** $3273_{(21,22,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3250

**Representative** $3274_{(21,23,24)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3251

**Representative** $3275_{(21,23,25)}$

$B=123,\quad P=123,\quad L=9$.

#### Group 3252

**Representative** $3276_{(21,23,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3253

**Representative** $3277_{(21,23,27)}$

$B=123,\quad P=123,\quad L=8$.

#### Group 3254

**Representative** $3278_{(21,24,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3255

**Representative** $3279_{(21,24,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3256

**Representative** $3281_{(21,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3257

**Representative** $3282_{(21,25,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3258

**Representative** $3283_{(21,26,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3259

**Representative** $3285_{(22,23,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3260

**Representative** $3286_{(22,23,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3261

**Representative** $3287_{(22,23,27)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3262

**Representative** $3288_{(22,24,25)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3263

**Representative** $3289_{(22,24,26)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3264

**Representative** $3290_{(22,24,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3265

**Representative** $3291_{(22,25,26)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3266

**Representative** $3292_{(22,25,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3267

**Representative** $3293_{(22,26,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3268

**Representative** $3294_{(23,24,25)}$

$B=123,\quad P=123,\quad L=6$.

#### Group 3269

**Representative** $3295_{(23,24,26)}$

$B=123,\quad P=123,\quad L=4$.

#### Group 3270

**Representative** $3296_{(23,24,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3271

**Representative** $3297_{(23,25,26)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3272

**Representative** $3298_{(23,25,27)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3273

**Representative** $3299_{(23,26,27)}$

$B=123,\quad P=123,\quad L=5$.

#### Group 3274

**Representative** $3300_{(24,25,26)}$

$B=123,\quad P=123,\quad L=7$.

#### Group 3275

**Representative** $3301_{(24,25,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3276

**Representative** $3302_{(24,26,27)}$

$B=123,\quad P=123,\quad L=11$.

#### Group 3277\*

**Representative** $3499_{(1,2,13,14)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3278\*

**Representative** $3538_{(1,2,16,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3279\*

**Representative** $3589_{(1,2,22,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3280\*

**Representative** $3601_{(1,2,25,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3281\*

**Representative** $3776_{(1,3,13,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3282\*

**Representative** $3815_{(1,3,16,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3283\*

**Representative** $3866_{(1,3,22,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3284\*

**Representative** $3878_{(1,3,25,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3285\*

**Representative** $3999_{(1,4,11,14)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3286\*

**Representative** $4015_{(1,4,12,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3287\*

**Representative** $4107_{(1,4,20,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3288\*

**Representative** $4114_{(1,4,21,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3289\*

**Representative** $4214_{(1,5,10,14)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3290\*

**Representative** $4331_{(1,5,19,23)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3291\*

**Representative** $4425_{(1,6,10,15)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3292\*

**Representative** $4542_{(1,6,19,24)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3293\*

**Representative** $4633_{(1,7,11,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3294\*

**Representative** $4649_{(1,7,12,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3295\*

**Representative** $4741_{(1,7,20,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3296\*

**Representative** $4748_{(1,7,21,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3297\*

**Representative** $4788_{(1,8,10,17)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3298\*

**Representative** $4905_{(1,8,19,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3299\*

**Representative** $4942_{(1,9,10,18)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3300\*

**Representative** $5059_{(1,9,19,27)}$

$B=123,\quad P=123,\quad L=13$.

</details>

<details>
<summary>Groups 3,301–3,400</summary>

#### Group 3301\*

**Representative** $6089_{(2,3,14,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3302\*

**Representative** $6125_{(2,3,17,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3303\*

**Representative** $6170_{(2,3,23,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3304\*

**Representative** $6179_{(2,3,26,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3305\*

**Representative** $6298_{(2,4,11,13)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3306\*

**Representative** $6406_{(2,4,20,22)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3307\*

**Representative** $6513_{(2,5,10,13)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3308\*

**Representative** $6546_{(2,5,12,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3309\*

**Representative** $6630_{(2,5,19,22)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3310\*

**Representative** $6645_{(2,5,21,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3311\*

**Representative** $6741_{(2,6,11,15)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3312\*

**Representative** $6849_{(2,6,20,24)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3313\*

**Representative** $6932_{(2,7,11,16)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3314\*

**Representative** $7040_{(2,7,20,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3315\*

**Representative** $7087_{(2,8,10,16)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3316\*

**Representative** $7120_{(2,8,12,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3317\*

**Representative** $7204_{(2,8,19,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3318\*

**Representative** $7219_{(2,8,21,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3319\*

**Representative** $7258_{(2,9,11,18)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3320\*

**Representative** $7366_{(2,9,20,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3321\*

**Representative** $8337_{(3,4,12,13)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3322\*

**Representative** $8436_{(3,4,21,22)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3323\*

**Representative** $8569_{(3,5,12,14)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3324\*

**Representative** $8668_{(3,5,21,23)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3325\*

**Representative** $8747_{(3,6,10,13)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3326\*

**Representative** $8764_{(3,6,11,14)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3327\*

**Representative** $8864_{(3,6,19,22)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3328\*

**Representative** $8872_{(3,6,20,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3329\*

**Representative** $8971_{(3,7,12,16)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3330\*

**Representative** $9070_{(3,7,21,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3331\*

**Representative** $9143_{(3,8,12,17)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3332\*

**Representative** $9242_{(3,8,21,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3333\*

**Representative** $9264_{(3,9,10,16)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3334\*

**Representative** $9281_{(3,9,11,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3335\*

**Representative** $9381_{(3,9,19,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3336\*

**Representative** $9389_{(3,9,20,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3337\*

**Representative** $10306_{(4,5,10,11)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3338\*

**Representative** $10393_{(4,5,16,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3339\*

**Representative** $10423_{(4,5,19,20)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3340\*

**Representative** $10456_{(4,5,25,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3341\*

**Representative** $10517_{(4,6,10,12)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3342\*

**Representative** $10604_{(4,6,16,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3343\*

**Representative** $10634_{(4,6,19,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3344\*

**Representative** $10667_{(4,6,25,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3345\*

**Representative** $10770_{(4,7,14,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3346\*

**Representative** $10783_{(4,7,15,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3347\*

**Representative** $10851_{(4,7,23,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3348\*

**Representative** $10855_{(4,7,24,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3349\*

**Representative** $10928_{(4,8,13,17)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3350\*

**Representative** $11018_{(4,8,22,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3351\*

**Representative** $11082_{(4,9,13,18)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3352\*

**Representative** $11172_{(4,9,22,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3353\*

**Representative** $12073_{(5,6,11,12)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3354\*

**Representative** $12154_{(5,6,17,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3355\*

**Representative** $12181_{(5,6,20,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3356\*

**Representative** $12208_{(5,6,26,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3357\*

**Representative** $12309_{(5,7,14,16)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3358\*

**Representative** $12390_{(5,7,23,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3359\*

**Representative** $12467_{(5,8,13,16)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3360\*

**Representative** $12494_{(5,8,15,18)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3361\*

**Representative** $12557_{(5,8,22,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3362\*

**Representative** $12566_{(5,8,24,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3363\*

**Representative** $12635_{(5,9,14,18)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3364\*

**Representative** $12716_{(5,9,23,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3365\*

**Representative** $13651_{(6,7,15,16)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3366\*

**Representative** $13723_{(6,7,24,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3367\*

**Representative** $13823_{(6,8,15,17)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3368\*

**Representative** $13895_{(6,8,24,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3369\*

**Representative** $13950_{(6,9,13,16)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3370\*

**Representative** $13964_{(6,9,14,17)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3371\*

**Representative** $14040_{(6,9,22,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3372\*

**Representative** $14045_{(6,9,23,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3373\*

**Representative** $14887_{(7,8,10,11)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3374\*

**Representative** $14935_{(7,8,13,14)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3375\*

**Representative** $15004_{(7,8,19,20)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3376\*

**Representative** $15025_{(7,8,22,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3377\*

**Representative** $15041_{(7,9,10,12)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3378\*

**Representative** $15089_{(7,9,13,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3379\*

**Representative** $15158_{(7,9,19,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3380\*

**Representative** $15179_{(7,9,22,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3381\*

**Representative** $16026_{(8,9,11,12)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3382\*

**Representative** $16071_{(8,9,14,15)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3383\*

**Representative** $16134_{(8,9,20,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3384\*

**Representative** $16152_{(8,9,23,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3385\*

**Representative** $17899_{(10,11,22,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3386\*

**Representative** $17911_{(10,11,25,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3387\*

**Representative** $18005_{(10,12,22,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3388\*

**Representative** $18017_{(10,12,25,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3389\*

**Representative** $18084_{(10,13,20,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3390\*

**Representative** $18091_{(10,13,21,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3391\*

**Representative** $18155_{(10,14,19,23)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3392\*

**Representative** $18222_{(10,15,19,24)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3393\*

**Representative** $18286_{(10,16,20,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3394\*

**Representative** $18293_{(10,16,21,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3395\*

**Representative** $18324_{(10,17,19,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3396\*

**Representative** $18361_{(10,18,19,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3397\*

**Representative** $18569_{(11,12,23,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3398\*

**Representative** $18578_{(11,12,26,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3399\*

**Representative** $18643_{(11,13,20,22)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3400\*

**Representative** $18714_{(11,14,19,22)}$

$B=123,\quad P=123,\quad L=12$.

</details>

<details>
<summary>Groups 3,401–3,438</summary>

#### Group 3401\*

**Representative** $18729_{(11,14,21,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3402\*

**Representative** $18789_{(11,15,20,24)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3403\*

**Representative** $18845_{(11,16,20,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3404\*

**Representative** $18883_{(11,17,19,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3405\*

**Representative** $18898_{(11,17,21,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3406\*

**Representative** $18928_{(11,18,20,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3407\*

**Representative** $19104_{(12,13,21,22)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3408\*

**Representative** $19183_{(12,14,21,23)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3409\*

**Representative** $19235_{(12,15,19,22)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3410\*

**Representative** $19243_{(12,15,20,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3411\*

**Representative** $19306_{(12,16,21,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3412\*

**Representative** $19352_{(12,17,21,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3413\*

**Representative** $19374_{(12,18,19,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3414\*

**Representative** $19382_{(12,18,20,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3415\*

**Representative** $19531_{(13,14,19,20)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3416\*

**Representative** $19564_{(13,14,25,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3417\*

**Representative** $19598_{(13,15,19,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3418\*

**Representative** $19631_{(13,15,25,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3419\*

**Representative** $19680_{(13,16,23,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3420\*

**Representative** $19684_{(13,16,24,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3421\*

**Representative** $19721_{(13,17,22,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3422\*

**Representative** $19758_{(13,18,22,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3423\*

**Representative** $19891_{(14,15,20,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3424\*

**Representative** $19918_{(14,15,26,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3425\*

**Representative** $19965_{(14,16,23,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3426\*

**Representative** $20006_{(14,17,22,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3427\*

**Representative** $20015_{(14,17,24,27)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3428\*

**Representative** $20048_{(14,18,23,27)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3429\*

**Representative** $20188_{(15,16,24,25)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3430\*

**Representative** $20234_{(15,17,24,26)}$

$B=123,\quad P=123,\quad L=13$.

#### Group 3431\*

**Representative** $20262_{(15,18,22,25)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3432\*

**Representative** $20267_{(15,18,23,26)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3433\*

**Representative** $20368_{(16,17,19,20)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3434\*

**Representative** $20389_{(16,17,22,23)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3435\*

**Representative** $20405_{(16,18,19,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3436\*

**Representative** $20426_{(16,18,22,24)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3437\*

**Representative** $20532_{(17,18,20,21)}$

$B=123,\quad P=123,\quad L=12$.

#### Group 3438\*

**Representative** $20550_{(17,18,23,24)}$

$B=123,\quad P=123,\quad L=12$.

</details>

### Example 3.12a

Groups 3,229–6,011 consist entirely of overdetermined systems. The complete catalogue gives their representatives, closures and right-hand sides.

The [tab-separated table](../julia%20codes/catalogues/3_cubic/example_3_12_a.tsv) contains one record per group. Read the fields as text to preserve lists of row indices and words.

| Field | Meaning |
|---|---|
| `group` | Group number in this catalogue |
| `representative`, `rows` | Smallest system number in the group and its ordered row indices |
| `k_min`, `members` | Minimum number of rows and total number of systems in the group |
| `closure` | Indices of all rows satisfied by every admissible triple of the representative |
| `per_k` | Number of group members with $k$ rows, starting at $k=1$ and ending at the size of the closure |
| `B`, `P` | Positions of independent rows in the representative and indices of pivot columns |
| `words` | All admissible right-hand sides for the rows in $B$, separated by spaces |

Each group has one closure and the transformation is the identity. Thus, all members of a group have the same solution set. A group consists entirely of overdetermined systems if and only if `k_min` exceeds 3.

Let $A$ be the matrix whose rows are given by `rows`. Read the digits of $B$ and $P$ separately. For instance, `13` selects positions 1 and 3. Put $(g_1,g_2,g_3)=(52,56,60)$ and let $J$ consist of the columns outside $P$ in increasing order. For each word $w$ of length $r$ in `words`, take

$$
c_J=t,\qquad
c_P=(A_{B,P})^{-1}\left((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\right).
$$

The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single triple. The union over the listed words gives the complete solution set.

For instance, in group 1 we have $c_1+10c_2+20c_3\in\Gamma$. In group 4015, $B=P=(1,2,3)$ and the word `112` gives $(4,2,1)$.

#### Group 4015\*

**Representative** $8462_{(3,5,6,12)}$

$$
F(\{3,5,6,12\})=\{(4,2,1)\}.
$$

| Member | $\tau$ |
|:---|:---:|
| $132862266_{(3,5,6,7,8,9,11,12,13,14,15,16,17,19,20,21,22,23,25)}$ | $(1,2,3)$ |

The rows for which $4x+2y+z\in\Gamma$ form the only feasible system with 19 rows. The only admissible triple is $(4,2,1)$.

| Quantity | Value |
|---|---|
| System number | 132862266 |
| Row indices | 3, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21, 22, 23, 25 |
| Group | 4015 |
| Smallest system number in the group | 8462 |
| Rows of the representative | 3, 5, 6, 12 |
| Systems in the group | 520,198 |

The four rows of system 8462 already determine the full solution set of system 132862266. Every system in group 4015 has this solution set. The last column below counts these systems by size.

<details>
<summary>Counts by number of rows</summary>

Algorithm 1 and Algorithm 2 give the same groups and the same number of systems of each size in each group. A group first appears at $k$ if its smallest member has $k$ rows.

| Rows $k$ | Possible | Feasible | First appearances | In group 4015 |
|---:|---:|---:|---:|---:|
| 1 | 27 | 27 | 27 | 0 |
| 2 | 351 | 351 | 351 | 0 |
| 3 | 2,925 | 2,857 | 2,850 | 0 |
| 4 | 17,550 | 8,249 | 2,682 | 2,614 |
| 5 | 80,730 | 16,627 | 101 | 10,702 |
| 6 | 296,010 | 31,847 | 0 | 26,630 |
| 7 | 888,030 | 54,364 | 0 | 50,198 |
| 8 | 2,220,075 | 78,326 | 0 | 75,537 |
| 9 | 4,686,825 | 93,841 | 0 | 92,373 |
| 10 | 8,436,285 | 92,953 | 0 | 92,378 |
| 11 | 13,037,895 | 75,738 | 0 | 75,582 |
| 12 | 17,383,860 | 50,414 | 0 | 50,388 |
| 13 | 20,058,300 | 27,134 | 0 | 27,132 |
| 14 | 20,058,300 | 11,628 | 0 | 11,628 |
| 15 | 17,383,860 | 3,876 | 0 | 3,876 |
| 16 | 13,037,895 | 969 | 0 | 969 |
| 17 | 8,436,285 | 171 | 0 | 171 |
| 18 | 4,686,825 | 19 | 0 | 19 |
| 19 | 2,220,075 | 1 | 0 | 1 |
| 20 | 888,030 | 0 | 0 | 0 |
| 21 | 296,010 | 0 | 0 | 0 |
| 22 | 80,730 | 0 | 0 | 0 |
| 23 | 17,550 | 0 | 0 | 0 |
| 24 | 2,925 | 0 | 0 | 0 |
| 25 | 351 | 0 | 0 | 0 |
| 26 | 27 | 0 | 0 | 0 |
| 27 | 1 | 0 | 0 | 0 |
| **Total** | **134,217,727** | **549,392** | **6,011** | **520,198** |

</details>

In the tables below, $L$ identifies the list of words for the representative. An asterisk marks each group consisting entirely of overdetermined systems.

<details>
<summary>Lists of words for this case</summary>

| $L$ | Words |
| :--- | ---: |
| 1 | 1 2 3 |
| 2 | 12 13 21 23 31 32 |
| 3 | 11 12 13 21 22 23 31 32 33 |
| 4 | 12 32 |
| 5 | 122 123 132 133 211 213 231 233 311 312 321 322 |
| 6 | 121 123 131 132 212 213 231 232 312 313 321 323 |
| 7 | 121 122 131 132 133 211 212 213 231 232 233 311 312 313 322 323 |
| 8 | 121 122 123 131 132 133 211 212 213 231 232 233 311 312 313 321 322 323 |
| 9 | 121 122 123 131 133 211 212 213 231 232 233 311 313 321 322 323 |
| 10 | 112 113 121 131 132 212 213 221 223 231 232 312 313 323 331 332 |
| 11 | 112 113 122 132 133 211 213 221 223 231 233 311 312 322 331 332 |
| 12 | 11 12 22 32 33 |
| 13 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 14 | 112 113 121 122 131 133 211 212 213 221 223 231 232 233 311 313 322 323 331 332 |
| 15 | 112 113 122 123 132 133 211 213 221 223 231 233 311 312 321 322 331 332 |
| 16 | 112 113 121 123 131 132 212 213 221 223 231 232 312 313 321 323 331 332 |
| 17 | 121 122 131 132 133 211 212 231 232 233 311 312 313 322 323 |
| 18 | 21 |
| 19 | 121 122 123 131 132 133 211 212 231 232 233 311 312 313 321 322 323 |
| 20 | 111 112 113 121 122 123 131 132 133 211 212 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 21 | 112 113 121 122 131 132 133 211 212 221 223 231 232 233 311 312 313 322 323 331 332 |
| 22 | 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 332 |
| 23 | 121 122 123 131 132 133 211 212 232 233 311 312 313 321 322 323 |
| 24 | 122 123 133 211 213 231 233 311 312 321 322 |
| 25 | 121 122 123 131 133 211 212 213 231 232 233 311 312 313 321 322 323 |
| 26 | 121 122 123 132 133 211 212 232 233 311 312 313 321 322 323 |
| 27 | 122 123 132 211 213 231 233 311 312 321 322 |
| 28 | 121 122 123 132 133 211 212 213 231 232 233 311 312 313 321 322 323 |
| 29 | 121 122 123 131 132 211 212 213 231 232 233 311 312 313 321 322 323 |
| 30 | 112 113 123 132 213 221 223 231 312 321 331 332 |
| 31 | 112 113 121 123 131 132 212 221 223 232 312 313 321 323 331 332 |
| 32 | 112 113 121 122 131 132 133 211 212 221 223 232 233 311 312 313 322 323 331 332 |
| 33 | 112 113 121 131 212 213 221 223 231 232 312 313 323 331 332 |
| 34 | 112 113 122 123 133 211 213 221 223 231 233 311 312 321 322 331 332 |
| 35 | 111 112 113 121 122 123 131 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 36 | 111 112 113 121 122 123 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 37 | 112 113 122 123 132 211 213 221 223 231 233 311 312 321 322 331 332 |
| 38 | 111 112 113 121 122 123 131 132 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 39 | 111 112 113 121 122 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 40 | 122 131 132 133 211 212 213 231 232 233 311 312 313 322 323 |
| 41 | 122 123 131 132 133 211 212 231 232 233 311 312 313 321 322 323 |
| 42 | 122 123 131 132 133 211 212 213 231 232 233 311 312 313 321 322 323 |
| 43 | 111 112 113 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 44 | 112 113 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 332 |
| 45 | 112 113 121 123 131 212 213 221 223 231 232 312 313 321 323 331 332 |
| 46 | 112 113 121 122 131 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 332 |
| 47 | 112 123 132 213 221 223 231 312 321 331 332 |
| 48 | 111 112 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 49 | 112 121 123 131 132 212 213 221 223 231 232 312 313 321 323 331 332 |
| 50 | 112 113 121 123 131 212 213 221 223 231 232 313 321 323 331 332 |
| 51 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 313 321 322 323 331 332 333 |
| 52 | 112 113 121 123 131 132 212 213 221 223 231 232 313 321 323 331 332 |
| 53 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 312 313 321 322 323 331 332 333 |
| 54 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 321 322 323 331 332 333 |
| 55 | 112 113 121 123 131 132 212 213 221 223 231 232 312 321 323 331 332 |
| 56 | 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 312 313 322 323 331 332 |
| 57 | 112 113 121 122 123 131 133 211 212 213 221 223 231 232 233 311 313 321 322 323 331 332 |
| 58 | 112 113 121 131 132 212 213 221 223 231 232 312 313 331 332 |
| 59 | 111 112 113 121 122 123 131 132 133 211 212 221 222 223 231 232 233 311 312 313 321 322 331 332 333 |
| 60 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 331 332 333 |
| 61 | 112 113 121 123 131 132 212 213 221 223 231 232 312 313 321 331 332 |
| 62 | 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 331 332 |
| 63 | 112 113 121 123 131 212 213 221 223 231 232 321 323 331 332 |
| 64 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 332 333 |
| 65 | 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 332 |
| 66 | 112 122 123 132 133 211 213 221 223 231 233 311 312 321 322 331 332 |
| 67 | 112 113 121 122 123 131 132 133 211 212 221 223 232 233 311 312 313 321 322 323 331 332 |
| 68 | 112 113 121 122 123 132 133 211 212 221 223 232 233 311 312 313 321 322 323 331 332 |
| 69 | 13 |
| 70 | 111 112 113 121 122 123 132 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 71 | 111 112 121 122 123 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 72 | 113 123 132 213 221 223 231 312 321 331 332 |
| 73 | 111 112 113 121 122 123 131 133 211 212 213 221 222 223 231 232 233 311 313 321 322 323 331 332 333 |
| 74 | 111 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 75 | 111 112 113 121 122 123 132 133 211 212 213 221 222 223 231 232 233 312 313 321 322 323 331 332 333 |
| 76 | 111 112 113 121 122 123 132 133 211 212 213 221 222 223 231 232 233 311 312 321 322 323 331 332 333 |
| 77 | 111 112 113 121 122 123 131 132 211 212 213 221 222 223 231 232 233 312 313 321 322 323 331 332 333 |
| 78 | 111 112 113 121 122 123 131 132 211 212 213 221 222 223 231 232 233 311 312 321 322 323 331 332 333 |
| 79 | 121 122 123 131 132 133 211 212 213 231 232 233 311 312 313 322 323 |
| 80 | 121 122 123 132 133 211 212 213 231 232 233 311 312 313 322 323 |
| 81 | 111 112 113 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 331 332 333 |
| 82 | 113 121 123 131 132 212 213 221 223 231 232 312 313 321 323 331 332 |
| 83 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 322 323 331 332 333 |
| 84 | 111 112 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 321 322 323 331 332 333 |
| 85 | 111 112 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 332 333 |
| 86 | 112 113 121 122 123 131 133 211 212 213 221 223 231 232 233 311 321 322 323 331 332 |
| 87 | 111 112 113 121 122 123 131 132 133 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 88 | 112 113 121 122 131 132 133 211 212 213 221 223 232 233 311 312 313 322 323 331 332 |
| 89 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 231 232 233 311 312 321 322 323 332 333 |
| 90 | 111 112 113 121 122 123 131 132 133 211 212 221 222 223 231 232 233 311 312 321 322 323 331 332 333 |
| 91 | 112 113 123 132 221 223 231 312 321 331 332 |
| 92 | 121 122 123 131 132 133 211 212 213 232 233 311 312 313 321 322 323 |
| 93 | 112 113 121 123 131 132 212 221 223 231 232 312 313 321 323 331 332 |
| 94 | 111 112 113 121 122 123 131 132 133 211 212 213 221 222 223 232 233 311 312 313 321 322 323 331 332 333 |
| 95 | 112 113 121 131 212 213 221 223 231 232 313 321 323 331 332 |
| 96 | 112 113 121 131 132 212 213 221 223 231 232 312 313 321 323 331 332 |
| 97 | 112 113 122 123 132 133 211 221 223 231 233 311 312 321 322 331 332 |
| 98 | 111 112 113 121 122 123 131 132 133 211 212 221 222 223 232 233 311 312 313 321 322 323 331 332 333 |
| 99 | 111 112 113 121 122 131 132 133 211 212 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 100 | 111 112 113 121 122 123 131 133 211 212 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 101 | 112 113 121 122 131 133 211 212 213 221 223 231 232 233 311 313 321 322 323 331 332 |
| 102 | 111 112 113 121 122 131 132 133 211 212 213 221 222 223 232 233 311 312 313 321 322 323 331 332 333 |
| 103 | 12 |
| 104 | 111 112 113 121 122 131 133 211 212 213 221 222 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 105 | 122 123 321 322 |
| 106 | 121 123 321 323 |
| 107 | 121 122 322 323 |
| 108 | 121 122 123 321 322 323 |
| 109 | 122 213 231 322 |
| 110 | 213 231 |
| 111 | 122 132 312 322 |
| 112 | 132 |
| 113 | 123 132 |
| 114 | 123 |
| 115 | 133 |
| 116 | 121 131 212 213 231 232 313 323 |
| 117 | 123 321 |
| 118 | 132 212 232 312 |
| 119 | 121 131 132 212 232 312 313 323 |
| 120 | 122 133 211 233 311 322 |
| 121 | 231 |
| 122 | 211 |
| 123 | 211 231 |
| 124 | 121 233 |
| 125 | 121 122 131 212 213 231 232 313 322 323 |
| 126 | 121 213 231 323 |
| 127 | 123 233 |
| 128 | 121 122 131 132 212 232 312 313 322 323 |
| 129 | 122 123 133 211 233 311 321 322 |
| 130 | 122 132 133 211 212 232 233 311 312 322 |
| 131 | 123 231 |
| 132 | 123 213 |
| 133 | 131 313 |
| 134 | 122 133 211 212 232 233 311 322 |
| 135 | 121 122 131 212 232 313 322 323 |
| 136 | 132 312 |
| 137 | 232 |
| 138 | 131 132 312 313 |
| 139 | 123 232 |
| 140 | 233 |
| 141 | 112 113 121 221 223 323 331 332 |
| 142 | 131 132 |
| 143 | 131 |
| 144 | 113 331 |
| 145 | 112 113 122 221 223 322 331 332 |
| 146 | 111 112 113 121 122 123 221 222 223 321 322 323 331 332 333 |
| 147 | 111 112 113 121 122 131 212 213 221 222 223 231 232 313 322 323 331 332 333 |
| 148 | 111 112 121 122 131 132 212 222 232 312 313 322 323 332 333 |
| 149 | 111 112 122 123 133 211 222 233 311 321 322 332 333 |
| 150 | 112 113 122 213 221 223 231 322 331 332 |
| 151 | 112 122 132 312 322 332 |
| 152 | 211 221 231 |
| 153 | 112 213 231 332 |
| 154 | 111 112 122 132 133 211 212 222 232 233 311 312 322 332 333 |
| 155 | 112 123 321 332 |
| 156 | 221 232 |
| 157 | 112 132 212 232 312 332 |
| 158 | 111 112 113 131 132 221 222 223 312 313 331 332 333 |
| 159 | 212 213 |
| 160 | 211 212 213 |
| 161 | 213 |
| 162 | 211 212 |
| 163 | 112 113 121 123 221 223 321 323 331 332 |
| 164 | 112 113 121 131 212 213 221 223 231 232 313 323 331 332 |
| 165 | 112 121 131 132 212 232 312 313 323 332 |
| 166 | 112 113 121 122 221 223 322 323 331 332 |
| 167 | 311 |
| 168 | 323 |
| 169 | 112 122 133 211 233 311 322 332 |
| 170 | 121 231 |
| 171 | 111 113 121 123 131 212 222 232 313 321 323 331 333 |
| 172 | 322 |
| 173 | 113 121 131 212 232 313 323 331 |
| 174 | 113 123 321 331 |
| 175 | 121 323 |
| 176 | 121 131 212 232 313 323 |
| 177 | 121 |
| 178 | 122 233 |
| 179 | 122 |
| 180 | 122 132 133 211 233 311 312 322 |
| 181 | 122 123 |
| 182 | 312 |
| 183 | 122 133 211 233 311 312 322 |
| 184 | 122 312 322 |
| 185 | 122 133 211 212 232 233 311 312 322 |
| 186 | 121 122 131 212 232 312 313 322 323 |
| 187 | 123 131 |
| 188 | 121 122 212 232 313 322 323 |
| 189 | 121 122 212 213 231 232 313 322 323 |
| 190 | 112 132 312 332 |
| 191 | 112 113 213 221 223 231 331 332 |
| 192 | 112 113 121 131 212 221 223 232 313 323 331 332 |
| 193 | 113 123 |
| 194 | 112 323 |
| 195 | 212 323 |
| 196 | 113 213 |
| 197 | 111 112 113 121 213 221 222 223 231 323 331 332 333 |
| 198 | 111 112 121 131 212 213 222 231 232 313 323 332 333 |
| 199 | 111 112 121 213 222 231 323 332 333 |
| 200 | 121 321 |
| 201 | 313 |
| 202 | 121 232 |
| 203 | 213 313 |
| 204 | 132 133 |
| 205 | 112 122 312 322 332 |
| 206 | 111 112 122 133 211 212 222 232 233 311 312 322 332 333 |
| 207 | 111 112 121 122 131 212 222 232 312 313 322 323 332 333 |
| 208 | 111 112 113 121 122 212 213 221 222 223 231 232 313 322 323 331 332 333 |
| 209 | 131 322 |
| 210 | 121 211 |
| 211 | 121 211 312 |
| 212 | 122 213 |
| 213 | 211 312 |
| 214 | 221 |
| 215 | 112 213 |
| 216 | 123 312 |
| 217 | 131 321 |
| 218 | 313 321 |
| 219 | 113 323 |
| 220 | 122 123 321 322 323 |
| 221 | 111 112 113 122 123 221 222 223 321 322 323 331 332 333 |
| 222 | 132 231 |
| 223 | 112 113 122 221 223 322 323 331 332 |
| 224 | 111 312 |
| 225 | 123 313 |
| 226 | 132 211 321 |
| 227 | 112 212 312 |
| 228 | 112 212 232 332 |
| 229 | 112 121 131 212 232 313 323 332 |
| 230 | 112 223 |
| 231 | 113 |
| 232 | 112 332 |
| 233 | 212 312 |
| 234 | 232 311 |
| 235 | 112 113 123 221 223 321 331 332 |
| 236 | 112 |
| 237 | 112 113 122 123 221 223 321 322 331 332 |
| 238 | 111 112 121 122 131 132 212 222 232 313 322 323 332 333 |
| 239 | 112 132 212 232 332 |
| 240 | 112 121 131 132 212 232 313 323 332 |
| 241 | 113 231 |
| 242 | 111 112 113 121 122 131 212 213 221 222 223 231 232 322 323 331 332 333 |
| 243 | 112 113 121 131 212 213 221 223 231 232 323 331 332 |
| 244 | 121 212 |
| 245 | 121 133 |
| 246 | 122 231 |
| 247 | 112 123 |
| 248 | 111 321 |
| 249 | 112 113 132 221 223 312 331 332 |
| 250 | 111 231 |
| 251 | 112 113 131 221 223 313 331 332 |
| 252 | 112 122 133 211 212 232 233 311 322 332 |
| 253 | 112 121 122 131 212 232 313 322 323 332 |
| 254 | 111 112 122 132 133 211 212 222 232 233 311 322 332 333 |
| 255 | 112 123 213 |
| 256 | 111 |
| 257 | 321 |
| 258 | 113 312 |
| 259 | 123 323 |
| 260 | 223 |
| 261 | 112 113 121 221 223 331 332 |
| 262 | 111 112 113 121 122 123 221 222 223 321 322 331 332 333 |
| 263 | 121 311 |
| 264 | 111 332 |
| 265 | 112 113 121 123 221 223 321 331 332 |
| 266 | 112 113 121 122 221 223 322 331 332 |
| 267 | 122 232 |
| 268 | 132 211 |
| 269 | 123 133 |
| 270 | 312 321 |
| 271 | 112 113 121 122 131 212 221 223 232 313 322 323 331 332 |
| 272 | 112 321 |
| 273 | 112 121 323 332 |
| 274 | 112 122 133 211 233 311 312 322 332 |
| 275 | 112 113 121 122 212 221 223 232 313 322 323 331 332 |
| 276 | 131 133 |
| 277 | 131 132 133 |
| 278 | 211 313 |
| 279 | 112 122 132 133 211 233 311 312 322 332 |
| 280 | 231 321 |
| 281 | 212 |
| 282 | 111 112 121 122 131 212 222 232 313 322 323 332 333 |
| 283 | 111 112 113 121 122 212 213 221 222 223 231 232 322 323 331 332 333 |
| 284 | 231 311 |
| 285 | 112 313 |
| 286 | 121 123 131 212 232 313 321 323 |
| 287 | 211 321 |
| 288 | 111 112 113 122 123 221 222 223 321 322 331 332 333 |
| 289 | 111 322 |
| 290 | 121 132 |
| 291 | 112 121 211 |
| 292 | 123 213 223 313 |
| 293 | 122 212 231 321 |
| 294 | 121 123 |
| 295 | 112 312 |
| 296 | 112 231 322 |
| 297 | 112 311 |
| 298 | 123 223 313 |
| 299 | 132 222 312 |
| 300 | 112 131 |
| 301 | 212 231 321 |
| 302 | 213 223 313 |
| 303 | 123 223 323 |
| 304 | 112 221 |
| 305 | 121 312 |
| 306 | 213 221 312 |
| 307 | 122 132 212 232 312 322 |
| 308 | 111 112 121 122 222 322 323 332 333 |
| 309 | 111 112 122 132 212 222 232 312 322 332 333 |
| 310 | 122 212 232 312 322 |
| 311 | 111 112 122 212 222 232 312 322 332 333 |
| 312 | 112 113 221 223 331 332 |
| 313 | 112 122 212 232 322 332 |
| 314 | 111 112 122 132 212 222 232 322 332 333 |

</details>

<details>
<summary>Groups 1–150</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1|$1_{(1)}$|1|1|1|
|2|$2_{(2)}$|1|1|1|
|3|$3_{(3)}$|1|1|1|
|4|$4_{(4)}$|1|1|1|
|5|$5_{(5)}$|1|1|1|
|6|$6_{(6)}$|1|1|1|
|7|$7_{(7)}$|1|1|1|
|8|$8_{(8)}$|1|1|1|
|9|$9_{(9)}$|1|1|1|
|10|$10_{(10)}$|1|1|1|
|11|$11_{(11)}$|1|1|1|
|12|$12_{(12)}$|1|1|1|
|13|$13_{(13)}$|1|1|1|
|14|$14_{(14)}$|1|1|1|
|15|$15_{(15)}$|1|1|1|
|16|$16_{(16)}$|1|1|1|
|17|$17_{(17)}$|1|1|1|
|18|$18_{(18)}$|1|1|1|
|19|$19_{(19)}$|1|1|1|
|20|$20_{(20)}$|1|1|1|
|21|$21_{(21)}$|1|1|1|
|22|$22_{(22)}$|1|1|1|
|23|$23_{(23)}$|1|1|1|
|24|$24_{(24)}$|1|1|1|
|25|$25_{(25)}$|1|1|1|
|26|$26_{(26)}$|1|1|1|
|27|$27_{(27)}$|1|1|1|
|28|$28_{(1,2)}$|12|13|2|
|29|$29_{(1,3)}$|12|13|2|
|30|$30_{(1,4)}$|12|12|2|
|31|$31_{(1,5)}$|12|12|3|
|32|$32_{(1,6)}$|12|12|3|
|33|$33_{(1,7)}$|12|12|2|
|34|$34_{(1,8)}$|12|12|3|
|35|$35_{(1,9)}$|12|12|3|
|36|$36_{(1,10)}$|12|12|2|
|37|$37_{(1,11)}$|12|12|3|
|38|$38_{(1,12)}$|12|12|3|
|39|$39_{(1,13)}$|12|12|3|
|40|$40_{(1,14)}$|12|12|3|
|41|$41_{(1,15)}$|12|12|3|
|42|$42_{(1,16)}$|12|12|3|
|43|$43_{(1,17)}$|12|12|3|
|44|$44_{(1,18)}$|12|12|3|
|45|$45_{(1,19)}$|12|12|2|
|46|$46_{(1,20)}$|12|12|3|
|47|$47_{(1,21)}$|12|12|3|
|48|$48_{(1,22)}$|12|12|3|
|49|$49_{(1,23)}$|12|12|3|
|50|$50_{(1,24)}$|12|12|3|
|51|$51_{(1,25)}$|12|12|3|
|52|$52_{(1,26)}$|12|12|3|
|53|$53_{(1,27)}$|12|12|3|
|54|$54_{(2,3)}$|12|13|2|
|55|$55_{(2,4)}$|12|12|3|
|56|$56_{(2,5)}$|12|12|2|
|57|$57_{(2,6)}$|12|12|3|
|58|$58_{(2,7)}$|12|12|3|
|59|$59_{(2,8)}$|12|12|2|
|60|$60_{(2,9)}$|12|12|3|
|61|$61_{(2,10)}$|12|12|3|
|62|$62_{(2,11)}$|12|12|2|
|63|$63_{(2,12)}$|12|12|3|
|64|$64_{(2,13)}$|12|12|3|
|65|$65_{(2,14)}$|12|12|3|
|66|$66_{(2,15)}$|12|12|3|
|67|$67_{(2,16)}$|12|12|3|
|68|$68_{(2,17)}$|12|12|3|
|69|$69_{(2,18)}$|12|12|3|
|70|$70_{(2,19)}$|12|12|3|
|71|$71_{(2,20)}$|12|12|2|
|72|$72_{(2,21)}$|12|12|3|
|73|$73_{(2,22)}$|12|12|3|
|74|$74_{(2,23)}$|12|12|3|
|75|$75_{(2,24)}$|12|12|3|
|76|$76_{(2,25)}$|12|12|3|
|77|$77_{(2,26)}$|12|12|3|
|78|$78_{(2,27)}$|12|12|3|
|79|$79_{(3,4)}$|12|12|3|
|80|$80_{(3,5)}$|12|12|3|
|81|$81_{(3,6)}$|12|12|2|
|82|$82_{(3,7)}$|12|12|3|
|83|$83_{(3,8)}$|12|12|3|
|84|$84_{(3,9)}$|12|12|2|
|85|$85_{(3,10)}$|12|12|3|
|86|$86_{(3,11)}$|12|12|3|
|87|$87_{(3,12)}$|12|12|2|
|88|$88_{(3,13)}$|12|12|3|
|89|$89_{(3,14)}$|12|12|3|
|90|$90_{(3,15)}$|12|12|3|
|91|$91_{(3,16)}$|12|12|3|
|92|$92_{(3,17)}$|12|12|3|
|93|$93_{(3,18)}$|12|12|3|
|94|$94_{(3,19)}$|12|12|3|
|95|$95_{(3,20)}$|12|12|3|
|96|$96_{(3,21)}$|12|12|2|
|97|$97_{(3,22)}$|12|12|3|
|98|$98_{(3,23)}$|12|12|3|
|99|$99_{(3,24)}$|12|12|3|
|100|$100_{(3,25)}$|12|12|3|
|101|$101_{(3,26)}$|12|12|3|
|102|$102_{(3,27)}$|12|12|3|
|103|$103_{(4,5)}$|12|13|2|
|104|$104_{(4,6)}$|12|13|2|
|105|$105_{(4,7)}$|12|12|2|
|106|$106_{(4,8)}$|12|12|3|
|107|$107_{(4,9)}$|12|12|3|
|108|$108_{(4,10)}$|12|12|3|
|109|$109_{(4,11)}$|12|12|3|
|110|$110_{(4,12)}$|12|12|3|
|111|$111_{(4,13)}$|12|12|2|
|112|$112_{(4,14)}$|12|12|3|
|113|$113_{(4,15)}$|12|12|3|
|114|$114_{(4,16)}$|12|12|3|
|115|$115_{(4,17)}$|12|12|3|
|116|$116_{(4,18)}$|12|12|3|
|117|$117_{(4,19)}$|12|12|3|
|118|$118_{(4,20)}$|12|12|3|
|119|$119_{(4,21)}$|12|12|3|
|120|$120_{(4,22)}$|12|12|2|
|121|$121_{(4,23)}$|12|12|3|
|122|$122_{(4,24)}$|12|12|3|
|123|$123_{(4,25)}$|12|12|3|
|124|$124_{(4,26)}$|12|12|3|
|125|$125_{(4,27)}$|12|12|3|
|126|$126_{(5,6)}$|12|13|2|
|127|$127_{(5,7)}$|12|12|3|
|128|$128_{(5,8)}$|12|12|2|
|129|$129_{(5,9)}$|12|12|3|
|130|$130_{(5,10)}$|12|12|3|
|131|$131_{(5,11)}$|12|12|3|
|132|$132_{(5,12)}$|12|12|3|
|133|$133_{(5,13)}$|12|12|3|
|134|$134_{(5,14)}$|12|12|2|
|135|$135_{(5,15)}$|12|12|3|
|136|$136_{(5,16)}$|12|12|3|
|137|$137_{(5,17)}$|12|12|3|
|138|$138_{(5,18)}$|12|12|3|
|139|$139_{(5,19)}$|12|12|3|
|140|$140_{(5,20)}$|12|12|3|
|141|$141_{(5,21)}$|12|12|3|
|142|$142_{(5,22)}$|12|12|3|
|143|$143_{(5,23)}$|12|12|2|
|144|$144_{(5,24)}$|12|12|3|
|145|$145_{(5,25)}$|12|12|3|
|146|$146_{(5,26)}$|12|12|3|
|147|$147_{(5,27)}$|12|12|3|
|148|$148_{(6,7)}$|12|12|3|
|149|$149_{(6,8)}$|12|12|3|
|150|$150_{(6,9)}$|12|12|2|

</details>

<details>
<summary>Groups 151–300</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|151|$151_{(6,10)}$|12|12|3|
|152|$152_{(6,11)}$|12|12|3|
|153|$153_{(6,12)}$|12|12|3|
|154|$154_{(6,13)}$|12|12|3|
|155|$155_{(6,14)}$|12|12|3|
|156|$156_{(6,15)}$|12|12|2|
|157|$157_{(6,16)}$|12|12|3|
|158|$158_{(6,17)}$|12|12|3|
|159|$159_{(6,18)}$|12|12|3|
|160|$160_{(6,19)}$|12|12|3|
|161|$161_{(6,20)}$|12|12|3|
|162|$162_{(6,21)}$|12|12|3|
|163|$163_{(6,22)}$|12|12|3|
|164|$164_{(6,23)}$|12|12|3|
|165|$165_{(6,24)}$|12|12|2|
|166|$166_{(6,25)}$|12|12|3|
|167|$167_{(6,26)}$|12|12|3|
|168|$168_{(6,27)}$|12|12|3|
|169|$169_{(7,8)}$|12|13|2|
|170|$170_{(7,9)}$|12|13|2|
|171|$171_{(7,10)}$|12|12|3|
|172|$172_{(7,11)}$|12|12|3|
|173|$173_{(7,12)}$|12|12|3|
|174|$174_{(7,13)}$|12|12|3|
|175|$175_{(7,14)}$|12|12|3|
|176|$176_{(7,15)}$|12|12|3|
|177|$177_{(7,16)}$|12|12|2|
|178|$178_{(7,17)}$|12|12|3|
|179|$179_{(7,18)}$|12|12|3|
|180|$180_{(7,19)}$|12|12|3|
|181|$181_{(7,20)}$|12|12|3|
|182|$182_{(7,21)}$|12|12|3|
|183|$183_{(7,22)}$|12|12|3|
|184|$184_{(7,23)}$|12|12|3|
|185|$185_{(7,24)}$|12|12|3|
|186|$186_{(7,25)}$|12|12|2|
|187|$187_{(7,26)}$|12|12|3|
|188|$188_{(7,27)}$|12|12|3|
|189|$189_{(8,9)}$|12|13|2|
|190|$190_{(8,10)}$|12|12|3|
|191|$191_{(8,11)}$|12|12|3|
|192|$192_{(8,12)}$|12|12|3|
|193|$193_{(8,13)}$|12|12|3|
|194|$194_{(8,14)}$|12|12|3|
|195|$195_{(8,15)}$|12|12|3|
|196|$196_{(8,16)}$|12|12|3|
|197|$197_{(8,17)}$|12|12|2|
|198|$198_{(8,18)}$|12|12|3|
|199|$199_{(8,19)}$|12|12|3|
|200|$200_{(8,20)}$|12|12|3|
|201|$201_{(8,21)}$|12|12|3|
|202|$202_{(8,22)}$|12|12|3|
|203|$203_{(8,23)}$|12|12|3|
|204|$204_{(8,24)}$|12|12|3|
|205|$205_{(8,25)}$|12|12|3|
|206|$206_{(8,26)}$|12|12|2|
|207|$207_{(8,27)}$|12|12|3|
|208|$208_{(9,10)}$|12|12|3|
|209|$209_{(9,11)}$|12|12|3|
|210|$210_{(9,12)}$|12|12|3|
|211|$211_{(9,13)}$|12|12|3|
|212|$212_{(9,14)}$|12|12|3|
|213|$213_{(9,15)}$|12|12|3|
|214|$214_{(9,16)}$|12|12|3|
|215|$215_{(9,17)}$|12|12|3|
|216|$216_{(9,18)}$|12|12|2|
|217|$217_{(9,19)}$|12|12|3|
|218|$218_{(9,20)}$|12|12|3|
|219|$219_{(9,21)}$|12|12|3|
|220|$220_{(9,22)}$|12|12|3|
|221|$221_{(9,23)}$|12|12|3|
|222|$222_{(9,24)}$|12|12|3|
|223|$223_{(9,25)}$|12|12|3|
|224|$224_{(9,26)}$|12|12|3|
|225|$225_{(9,27)}$|12|12|2|
|226|$226_{(10,11)}$|12|13|2|
|227|$227_{(10,12)}$|12|13|2|
|228|$228_{(10,13)}$|12|12|2|
|229|$229_{(10,14)}$|12|12|3|
|230|$230_{(10,15)}$|12|12|3|
|231|$231_{(10,16)}$|12|12|2|
|232|$232_{(10,17)}$|12|12|3|
|233|$233_{(10,18)}$|12|12|3|
|234|$234_{(10,19)}$|12|12|2|
|235|$235_{(10,20)}$|12|12|3|
|236|$236_{(10,21)}$|12|12|3|
|237|$237_{(10,22)}$|12|12|3|
|238|$238_{(10,23)}$|12|12|3|
|239|$239_{(10,24)}$|12|12|3|
|240|$240_{(10,25)}$|12|12|3|
|241|$241_{(10,26)}$|12|12|3|
|242|$242_{(10,27)}$|12|12|3|
|243|$243_{(11,12)}$|12|13|2|
|244|$244_{(11,13)}$|12|12|3|
|245|$245_{(11,14)}$|12|12|2|
|246|$246_{(11,15)}$|12|12|3|
|247|$247_{(11,16)}$|12|12|3|
|248|$248_{(11,17)}$|12|12|2|
|249|$249_{(11,18)}$|12|12|3|
|250|$250_{(11,19)}$|12|12|3|
|251|$251_{(11,20)}$|12|12|2|
|252|$252_{(11,21)}$|12|12|3|
|253|$253_{(11,22)}$|12|12|3|
|254|$254_{(11,23)}$|12|12|3|
|255|$255_{(11,24)}$|12|12|3|
|256|$256_{(11,25)}$|12|12|3|
|257|$257_{(11,26)}$|12|12|3|
|258|$258_{(11,27)}$|12|12|3|
|259|$259_{(12,13)}$|12|12|3|
|260|$260_{(12,14)}$|12|12|3|
|261|$261_{(12,15)}$|12|12|2|
|262|$262_{(12,16)}$|12|12|3|
|263|$263_{(12,17)}$|12|12|3|
|264|$264_{(12,18)}$|12|12|2|
|265|$265_{(12,19)}$|12|12|3|
|266|$266_{(12,20)}$|12|12|3|
|267|$267_{(12,21)}$|12|12|2|
|268|$268_{(12,22)}$|12|12|3|
|269|$269_{(12,23)}$|12|12|3|
|270|$270_{(12,24)}$|12|12|3|
|271|$271_{(12,25)}$|12|12|3|
|272|$272_{(12,26)}$|12|12|3|
|273|$273_{(12,27)}$|12|12|3|
|274|$274_{(13,14)}$|12|13|2|
|275|$275_{(13,15)}$|12|13|2|
|276|$276_{(13,16)}$|12|12|2|
|277|$277_{(13,17)}$|12|12|3|
|278|$278_{(13,18)}$|12|12|3|
|279|$279_{(13,19)}$|12|12|3|
|280|$280_{(13,20)}$|12|12|3|
|281|$281_{(13,21)}$|12|12|3|
|282|$282_{(13,22)}$|12|12|2|
|283|$283_{(13,23)}$|12|12|3|
|284|$284_{(13,24)}$|12|12|3|
|285|$285_{(13,25)}$|12|12|3|
|286|$286_{(13,26)}$|12|12|3|
|287|$287_{(13,27)}$|12|12|3|
|288|$288_{(14,15)}$|12|13|2|
|289|$289_{(14,16)}$|12|12|3|
|290|$290_{(14,17)}$|12|12|2|
|291|$291_{(14,18)}$|12|12|3|
|292|$292_{(14,19)}$|12|12|3|
|293|$293_{(14,20)}$|12|12|3|
|294|$294_{(14,21)}$|12|12|3|
|295|$295_{(14,22)}$|12|12|3|
|296|$296_{(14,23)}$|12|12|2|
|297|$297_{(14,24)}$|12|12|3|
|298|$298_{(14,25)}$|12|12|3|
|299|$299_{(14,26)}$|12|12|3|
|300|$300_{(14,27)}$|12|12|3|

</details>

<details>
<summary>Groups 301–450</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|301|$301_{(15,16)}$|12|12|3|
|302|$302_{(15,17)}$|12|12|3|
|303|$303_{(15,18)}$|12|12|2|
|304|$304_{(15,19)}$|12|12|3|
|305|$305_{(15,20)}$|12|12|3|
|306|$306_{(15,21)}$|12|12|3|
|307|$307_{(15,22)}$|12|12|3|
|308|$308_{(15,23)}$|12|12|3|
|309|$309_{(15,24)}$|12|12|2|
|310|$310_{(15,25)}$|12|12|3|
|311|$311_{(15,26)}$|12|12|3|
|312|$312_{(15,27)}$|12|12|3|
|313|$313_{(16,17)}$|12|13|2|
|314|$314_{(16,18)}$|12|13|2|
|315|$315_{(16,19)}$|12|12|3|
|316|$316_{(16,20)}$|12|12|3|
|317|$317_{(16,21)}$|12|12|3|
|318|$318_{(16,22)}$|12|12|3|
|319|$319_{(16,23)}$|12|12|3|
|320|$320_{(16,24)}$|12|12|3|
|321|$321_{(16,25)}$|12|12|2|
|322|$322_{(16,26)}$|12|12|3|
|323|$323_{(16,27)}$|12|12|3|
|324|$324_{(17,18)}$|12|13|2|
|325|$325_{(17,19)}$|12|12|3|
|326|$326_{(17,20)}$|12|12|3|
|327|$327_{(17,21)}$|12|12|3|
|328|$328_{(17,22)}$|12|12|3|
|329|$329_{(17,23)}$|12|12|3|
|330|$330_{(17,24)}$|12|12|3|
|331|$331_{(17,25)}$|12|12|3|
|332|$332_{(17,26)}$|12|12|2|
|333|$333_{(17,27)}$|12|12|3|
|334|$334_{(18,19)}$|12|12|3|
|335|$335_{(18,20)}$|12|12|3|
|336|$336_{(18,21)}$|12|12|3|
|337|$337_{(18,22)}$|12|12|3|
|338|$338_{(18,23)}$|12|12|3|
|339|$339_{(18,24)}$|12|12|3|
|340|$340_{(18,25)}$|12|12|3|
|341|$341_{(18,26)}$|12|12|3|
|342|$342_{(18,27)}$|12|12|2|
|343|$343_{(19,20)}$|12|13|2|
|344|$344_{(19,21)}$|12|13|2|
|345|$345_{(19,22)}$|12|12|2|
|346|$346_{(19,23)}$|12|12|3|
|347|$347_{(19,24)}$|12|12|3|
|348|$348_{(19,25)}$|12|12|2|
|349|$349_{(19,26)}$|12|12|3|
|350|$350_{(19,27)}$|12|12|3|
|351|$351_{(20,21)}$|12|13|2|
|352|$352_{(20,22)}$|12|12|3|
|353|$353_{(20,23)}$|12|12|2|
|354|$354_{(20,24)}$|12|12|3|
|355|$355_{(20,25)}$|12|12|3|
|356|$356_{(20,26)}$|12|12|2|
|357|$357_{(20,27)}$|12|12|3|
|358|$358_{(21,22)}$|12|12|3|
|359|$359_{(21,23)}$|12|12|3|
|360|$360_{(21,24)}$|12|12|2|
|361|$361_{(21,25)}$|12|12|3|
|362|$362_{(21,26)}$|12|12|3|
|363|$363_{(21,27)}$|12|12|2|
|364|$364_{(22,23)}$|12|13|2|
|365|$365_{(22,24)}$|12|13|2|
|366|$366_{(22,25)}$|12|12|2|
|367|$367_{(22,26)}$|12|12|3|
|368|$368_{(22,27)}$|12|12|3|
|369|$369_{(23,24)}$|12|13|2|
|370|$370_{(23,25)}$|12|12|3|
|371|$371_{(23,26)}$|12|12|2|
|372|$372_{(23,27)}$|12|12|3|
|373|$373_{(24,25)}$|12|12|3|
|374|$374_{(24,26)}$|12|12|3|
|375|$375_{(24,27)}$|12|12|2|
|376|$376_{(25,26)}$|12|13|2|
|377|$377_{(25,27)}$|12|13|2|
|378|$378_{(26,27)}$|12|13|2|
|379|$379_{(1,2,3)}$|12|13|4|
|380|$380_{(1,2,4)}$|123|123|5|
|381|$381_{(1,2,5)}$|123|123|6|
|382|$382_{(1,2,6)}$|123|123|7|
|383|$383_{(1,2,7)}$|123|123|5|
|384|$384_{(1,2,8)}$|123|123|6|
|385|$385_{(1,2,9)}$|123|123|7|
|386|$386_{(1,2,10)}$|123|123|5|
|387|$387_{(1,2,11)}$|123|123|6|
|388|$388_{(1,2,12)}$|123|123|7|
|389|$389_{(1,2,13)}$|123|123|8|
|390|$390_{(1,2,14)}$|123|123|8|
|391|$391_{(1,2,15)}$|123|123|8|
|392|$392_{(1,2,16)}$|123|123|8|
|393|$393_{(1,2,17)}$|123|123|8|
|394|$394_{(1,2,18)}$|123|123|8|
|395|$395_{(1,2,19)}$|123|123|5|
|396|$396_{(1,2,20)}$|123|123|6|
|397|$397_{(1,2,21)}$|123|123|7|
|398|$398_{(1,2,22)}$|123|123|8|
|399|$399_{(1,2,23)}$|123|123|8|
|400|$400_{(1,2,24)}$|123|123|8|
|401|$401_{(1,2,25)}$|123|123|8|
|402|$402_{(1,2,26)}$|123|123|8|
|403|$403_{(1,2,27)}$|123|123|8|
|404|$404_{(1,3,4)}$|123|123|5|
|405|$405_{(1,3,5)}$|123|123|9|
|406|$406_{(1,3,6)}$|123|123|6|
|407|$407_{(1,3,7)}$|123|123|5|
|408|$408_{(1,3,8)}$|123|123|9|
|409|$409_{(1,3,9)}$|123|123|6|
|410|$410_{(1,3,10)}$|123|123|5|
|411|$411_{(1,3,11)}$|123|123|9|
|412|$412_{(1,3,12)}$|123|123|6|
|413|$413_{(1,3,13)}$|123|123|8|
|414|$414_{(1,3,14)}$|123|123|8|
|415|$415_{(1,3,15)}$|123|123|8|
|416|$416_{(1,3,16)}$|123|123|8|
|417|$417_{(1,3,17)}$|123|123|8|
|418|$418_{(1,3,18)}$|123|123|8|
|419|$419_{(1,3,19)}$|123|123|5|
|420|$420_{(1,3,20)}$|123|123|9|
|421|$421_{(1,3,21)}$|123|123|6|
|422|$422_{(1,3,22)}$|123|123|8|
|423|$423_{(1,3,23)}$|123|123|8|
|424|$424_{(1,3,24)}$|123|123|8|
|425|$425_{(1,3,25)}$|123|123|8|
|426|$426_{(1,3,26)}$|123|123|8|
|427|$427_{(1,3,27)}$|123|123|8|
|428|$428_{(1,4,5)}$|123|123|6|
|429|$429_{(1,4,6)}$|123|123|6|
|430|$430_{(1,4,7)}$|12|12|4|
|431|$431_{(1,4,8)}$|123|123|7|
|432|$432_{(1,4,9)}$|123|123|7|
|433|$433_{(1,4,10)}$|123|123|5|
|434|$434_{(1,4,11)}$|123|123|8|
|435|$435_{(1,4,12)}$|123|123|8|
|436|$436_{(1,4,13)}$|123|123|6|
|437|$437_{(1,4,14)}$|123|123|8|
|438|$438_{(1,4,15)}$|123|123|8|
|439|$439_{(1,4,16)}$|123|123|7|
|440|$440_{(1,4,17)}$|123|123|8|
|441|$441_{(1,4,18)}$|123|123|8|
|442|$442_{(1,4,19)}$|123|123|5|
|443|$443_{(1,4,20)}$|123|123|8|
|444|$444_{(1,4,21)}$|123|123|8|
|445|$445_{(1,4,22)}$|123|123|6|
|446|$446_{(1,4,23)}$|123|123|8|
|447|$447_{(1,4,24)}$|123|123|8|
|448|$448_{(1,4,25)}$|123|123|7|
|449|$449_{(1,4,26)}$|123|123|8|
|450|$450_{(1,4,27)}$|123|123|8|

</details>

<details>
<summary>Groups 451–600</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|451|$451_{(1,5,6)}$|123|123|10|
|452|$452_{(1,5,7)}$|123|123|11|
|453|$453_{(1,5,8)}$|123|123|10|
|454|$454_{(1,5,9)}$|12|12|12|
|455|$456_{(1,5,11)}$|123|123|13|
|456|$457_{(1,5,12)}$|123|123|13|
|457|$458_{(1,5,13)}$|123|123|13|
|458|$460_{(1,5,15)}$|123|123|13|
|459|$461_{(1,5,16)}$|123|123|13|
|460|$462_{(1,5,17)}$|123|123|13|
|461|$465_{(1,5,20)}$|123|123|13|
|462|$466_{(1,5,21)}$|123|123|13|
|463|$467_{(1,5,22)}$|123|123|13|
|464|$469_{(1,5,24)}$|123|123|13|
|465|$470_{(1,5,25)}$|123|123|13|
|466|$471_{(1,5,26)}$|123|123|13|
|467|$473_{(1,6,7)}$|123|123|11|
|468|$474_{(1,6,8)}$|123|123|14|
|469|$475_{(1,6,9)}$|123|123|10|
|470|$476_{(1,6,10)}$|123|123|15|
|471|$477_{(1,6,11)}$|123|123|13|
|472|$478_{(1,6,12)}$|123|123|13|
|473|$479_{(1,6,13)}$|123|123|13|
|474|$480_{(1,6,14)}$|123|123|13|
|475|$481_{(1,6,15)}$|123|123|16|
|476|$482_{(1,6,16)}$|123|123|13|
|477|$483_{(1,6,17)}$|123|123|13|
|478|$484_{(1,6,18)}$|123|123|13|
|479|$485_{(1,6,19)}$|123|123|15|
|480|$486_{(1,6,20)}$|123|123|13|
|481|$487_{(1,6,21)}$|123|123|13|
|482|$488_{(1,6,22)}$|123|123|13|
|483|$489_{(1,6,23)}$|123|123|13|
|484|$490_{(1,6,24)}$|123|123|16|
|485|$491_{(1,6,25)}$|123|123|13|
|486|$492_{(1,6,26)}$|123|123|13|
|487|$493_{(1,6,27)}$|123|123|13|
|488|$494_{(1,7,8)}$|123|123|6|
|489|$495_{(1,7,9)}$|123|123|6|
|490|$496_{(1,7,10)}$|123|123|5|
|491|$497_{(1,7,11)}$|123|123|8|
|492|$498_{(1,7,12)}$|123|123|8|
|493|$499_{(1,7,13)}$|123|123|9|
|494|$500_{(1,7,14)}$|123|123|8|
|495|$501_{(1,7,15)}$|123|123|8|
|496|$502_{(1,7,16)}$|123|123|6|
|497|$503_{(1,7,17)}$|123|123|8|
|498|$504_{(1,7,18)}$|123|123|8|
|499|$505_{(1,7,19)}$|123|123|5|
|500|$506_{(1,7,20)}$|123|123|8|
|501|$507_{(1,7,21)}$|123|123|8|
|502|$508_{(1,7,22)}$|123|123|9|
|503|$509_{(1,7,23)}$|123|123|8|
|504|$510_{(1,7,24)}$|123|123|8|
|505|$511_{(1,7,25)}$|123|123|6|
|506|$512_{(1,7,26)}$|123|123|8|
|507|$513_{(1,7,27)}$|123|123|8|
|508|$514_{(1,8,9)}$|123|123|10|
|509|$515_{(1,8,10)}$|123|123|15|
|510|$516_{(1,8,11)}$|123|123|13|
|511|$517_{(1,8,12)}$|123|123|13|
|512|$518_{(1,8,13)}$|123|123|13|
|513|$519_{(1,8,14)}$|123|123|13|
|514|$520_{(1,8,15)}$|123|123|13|
|515|$521_{(1,8,16)}$|123|123|13|
|516|$522_{(1,8,17)}$|123|123|16|
|517|$523_{(1,8,18)}$|123|123|13|
|518|$524_{(1,8,19)}$|123|123|15|
|519|$525_{(1,8,20)}$|123|123|13|
|520|$526_{(1,8,21)}$|123|123|13|
|521|$527_{(1,8,22)}$|123|123|13|
|522|$528_{(1,8,23)}$|123|123|13|
|523|$529_{(1,8,24)}$|123|123|13|
|524|$530_{(1,8,25)}$|123|123|13|
|525|$531_{(1,8,26)}$|123|123|16|
|526|$532_{(1,8,27)}$|123|123|13|
|527|$534_{(1,9,11)}$|123|123|13|
|528|$535_{(1,9,12)}$|123|123|13|
|529|$536_{(1,9,13)}$|123|123|13|
|530|$538_{(1,9,15)}$|123|123|13|
|531|$539_{(1,9,16)}$|123|123|13|
|532|$540_{(1,9,17)}$|123|123|13|
|533|$543_{(1,9,20)}$|123|123|13|
|534|$544_{(1,9,21)}$|123|123|13|
|535|$545_{(1,9,22)}$|123|123|13|
|536|$547_{(1,9,24)}$|123|123|13|
|537|$548_{(1,9,25)}$|123|123|13|
|538|$549_{(1,9,26)}$|123|123|13|
|539|$551_{(1,10,11)}$|123|123|6|
|540|$552_{(1,10,12)}$|123|123|6|
|541|$553_{(1,10,13)}$|123|123|6|
|542|$555_{(1,10,15)}$|123|123|8|
|543|$556_{(1,10,16)}$|123|123|6|
|544|$557_{(1,10,17)}$|123|123|8|
|545|$559_{(1,10,19)}$|12|12|4|
|546|$560_{(1,10,20)}$|123|123|17|
|547|$561_{(1,10,21)}$|123|123|7|
|548|$562_{(1,10,22)}$|123|123|17|
|549|$563_{(1,10,23)}$|12|12|18|
|550|$564_{(1,10,24)}$|123|123|19|
|551|$565_{(1,10,25)}$|123|123|7|
|552|$566_{(1,10,26)}$|123|123|19|
|553|$568_{(1,11,12)}$|123|123|10|
|554|$569_{(1,11,13)}$|123|123|13|
|555|$570_{(1,11,14)}$|123|123|16|
|556|$571_{(1,11,15)}$|123|123|13|
|557|$572_{(1,11,16)}$|123|123|13|
|558|$573_{(1,11,17)}$|123|123|16|
|559|$574_{(1,11,18)}$|123|123|13|
|560|$575_{(1,11,19)}$|123|123|11|
|561|$576_{(1,11,20)}$|123|123|10|
|562|$577_{(1,11,21)}$|12|12|12|
|563|$578_{(1,11,22)}$|123|123|20|
|564|$579_{(1,11,23)}$|123|123|20|
|565|$580_{(1,11,24)}$|123|123|21|
|566|$581_{(1,11,25)}$|123|123|13|
|567|$582_{(1,11,26)}$|123|123|13|
|568|$583_{(1,11,27)}$|123|123|22|
|569|$584_{(1,12,13)}$|123|123|13|
|570|$585_{(1,12,14)}$|123|123|13|
|571|$586_{(1,12,15)}$|123|123|16|
|572|$587_{(1,12,16)}$|123|123|13|
|573|$588_{(1,12,17)}$|123|123|13|
|574|$589_{(1,12,18)}$|123|123|16|
|575|$590_{(1,12,19)}$|123|123|11|
|576|$591_{(1,12,20)}$|123|123|14|
|577|$592_{(1,12,21)}$|123|123|10|
|578|$593_{(1,12,22)}$|123|123|20|
|579|$594_{(1,12,23)}$|123|123|20|
|580|$595_{(1,12,24)}$|123|123|20|
|581|$596_{(1,12,25)}$|123|123|13|
|582|$597_{(1,12,26)}$|123|123|13|
|583|$598_{(1,12,27)}$|123|123|13|
|584|$599_{(1,13,14)}$|123|123|16|
|585|$600_{(1,13,15)}$|123|123|16|
|586|$601_{(1,13,16)}$|123|123|10|
|587|$602_{(1,13,17)}$|123|123|13|
|588|$603_{(1,13,18)}$|123|123|13|
|589|$604_{(1,13,19)}$|123|123|11|
|590|$605_{(1,13,20)}$|123|123|20|
|591|$606_{(1,13,21)}$|123|123|13|
|592|$607_{(1,13,22)}$|123|123|10|
|593|$608_{(1,13,23)}$|123|123|20|
|594|$609_{(1,13,24)}$|123|123|13|
|595|$610_{(1,13,25)}$|12|12|12|
|596|$611_{(1,13,26)}$|123|123|21|
|597|$612_{(1,13,27)}$|123|123|22|
|598|$613_{(1,14,15)}$|123|123|16|
|599|$614_{(1,14,16)}$|123|123|13|
|600|$615_{(1,14,17)}$|123|123|16|

</details>

<details>
<summary>Groups 601–750</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|601|$618_{(1,14,20)}$|123|123|13|
|602|$619_{(1,14,21)}$|123|123|22|
|603|$620_{(1,14,22)}$|123|123|13|
|604|$622_{(1,14,24)}$|123|123|22|
|605|$623_{(1,14,25)}$|123|123|22|
|606|$624_{(1,14,26)}$|123|123|22|
|607|$625_{(1,14,27)}$|12|12|12|
|608|$626_{(1,15,16)}$|123|123|13|
|609|$627_{(1,15,17)}$|123|123|13|
|610|$628_{(1,15,18)}$|123|123|16|
|611|$629_{(1,15,19)}$|123|123|15|
|612|$630_{(1,15,20)}$|123|123|13|
|613|$631_{(1,15,21)}$|123|123|13|
|614|$632_{(1,15,22)}$|123|123|13|
|615|$633_{(1,15,23)}$|123|123|13|
|616|$634_{(1,15,24)}$|123|123|16|
|617|$635_{(1,15,25)}$|123|123|22|
|618|$636_{(1,15,26)}$|123|123|22|
|619|$637_{(1,15,27)}$|123|123|22|
|620|$638_{(1,16,17)}$|123|123|16|
|621|$639_{(1,16,18)}$|123|123|16|
|622|$640_{(1,16,19)}$|123|123|11|
|623|$641_{(1,16,20)}$|123|123|20|
|624|$642_{(1,16,21)}$|123|123|13|
|625|$643_{(1,16,22)}$|123|123|14|
|626|$644_{(1,16,23)}$|123|123|20|
|627|$645_{(1,16,24)}$|123|123|13|
|628|$646_{(1,16,25)}$|123|123|10|
|629|$647_{(1,16,26)}$|123|123|20|
|630|$648_{(1,16,27)}$|123|123|13|
|631|$649_{(1,17,18)}$|123|123|16|
|632|$650_{(1,17,19)}$|123|123|15|
|633|$651_{(1,17,20)}$|123|123|13|
|634|$652_{(1,17,21)}$|123|123|22|
|635|$653_{(1,17,22)}$|123|123|13|
|636|$654_{(1,17,23)}$|123|123|13|
|637|$655_{(1,17,24)}$|123|123|22|
|638|$656_{(1,17,25)}$|123|123|13|
|639|$657_{(1,17,26)}$|123|123|16|
|640|$658_{(1,17,27)}$|123|123|22|
|641|$660_{(1,18,20)}$|123|123|13|
|642|$661_{(1,18,21)}$|123|123|13|
|643|$662_{(1,18,22)}$|123|123|13|
|644|$664_{(1,18,24)}$|123|123|13|
|645|$665_{(1,18,25)}$|123|123|13|
|646|$666_{(1,18,26)}$|123|123|13|
|647|$668_{(1,19,20)}$|123|123|6|
|648|$669_{(1,19,21)}$|123|123|6|
|649|$670_{(1,19,22)}$|123|123|6|
|650|$672_{(1,19,24)}$|123|123|8|
|651|$673_{(1,19,25)}$|123|123|6|
|652|$674_{(1,19,26)}$|123|123|8|
|653|$676_{(1,20,21)}$|123|123|10|
|654|$677_{(1,20,22)}$|123|123|13|
|655|$678_{(1,20,23)}$|123|123|16|
|656|$679_{(1,20,24)}$|123|123|13|
|657|$680_{(1,20,25)}$|123|123|13|
|658|$681_{(1,20,26)}$|123|123|16|
|659|$682_{(1,20,27)}$|123|123|13|
|660|$683_{(1,21,22)}$|123|123|13|
|661|$684_{(1,21,23)}$|123|123|13|
|662|$685_{(1,21,24)}$|123|123|16|
|663|$686_{(1,21,25)}$|123|123|13|
|664|$687_{(1,21,26)}$|123|123|13|
|665|$688_{(1,21,27)}$|123|123|16|
|666|$689_{(1,22,23)}$|123|123|16|
|667|$690_{(1,22,24)}$|123|123|16|
|668|$691_{(1,22,25)}$|123|123|10|
|669|$692_{(1,22,26)}$|123|123|13|
|670|$693_{(1,22,27)}$|123|123|13|
|671|$694_{(1,23,24)}$|123|123|16|
|672|$695_{(1,23,25)}$|123|123|13|
|673|$696_{(1,23,26)}$|123|123|16|
|674|$698_{(1,24,25)}$|123|123|13|
|675|$699_{(1,24,26)}$|123|123|13|
|676|$700_{(1,24,27)}$|123|123|16|
|677|$701_{(1,25,26)}$|123|123|16|
|678|$702_{(1,25,27)}$|123|123|16|
|679|$703_{(1,26,27)}$|123|123|16|
|680|$704_{(2,3,4)}$|123|123|23|
|681|$705_{(2,3,5)}$|123|123|5|
|682|$706_{(2,3,6)}$|123|123|6|
|683|$707_{(2,3,7)}$|123|123|23|
|684|$708_{(2,3,8)}$|123|123|5|
|685|$709_{(2,3,9)}$|123|123|6|
|686|$710_{(2,3,10)}$|123|123|23|
|687|$711_{(2,3,11)}$|123|123|24|
|688|$712_{(2,3,12)}$|123|123|6|
|689|$713_{(2,3,13)}$|123|123|8|
|690|$714_{(2,3,14)}$|123|123|25|
|691|$715_{(2,3,15)}$|123|123|8|
|692|$716_{(2,3,16)}$|123|123|8|
|693|$717_{(2,3,17)}$|123|123|25|
|694|$718_{(2,3,18)}$|123|123|8|
|695|$719_{(2,3,19)}$|123|123|26|
|696|$720_{(2,3,20)}$|123|123|27|
|697|$721_{(2,3,21)}$|123|123|6|
|698|$722_{(2,3,22)}$|123|123|28|
|699|$723_{(2,3,23)}$|123|123|29|
|700|$724_{(2,3,24)}$|123|123|8|
|701|$725_{(2,3,25)}$|123|123|28|
|702|$726_{(2,3,26)}$|123|123|29|
|703|$727_{(2,3,27)}$|123|123|8|
|704|$728_{(2,4,5)}$|123|123|30|
|705|$729_{(2,4,6)}$|123|123|31|
|706|$730_{(2,4,7)}$|123|123|10|
|707|$731_{(2,4,8)}$|123|123|11|
|708|$732_{(2,4,9)}$|123|123|32|
|709|$733_{(2,4,10)}$|123|123|13|
|710|$734_{(2,4,11)}$|123|123|15|
|711|$735_{(2,4,12)}$|123|123|13|
|712|$736_{(2,4,13)}$|123|123|16|
|713|$737_{(2,4,14)}$|123|123|13|
|714|$738_{(2,4,15)}$|123|123|13|
|715|$739_{(2,4,16)}$|123|123|13|
|716|$740_{(2,4,17)}$|123|123|13|
|717|$741_{(2,4,18)}$|123|123|13|
|718|$742_{(2,4,19)}$|123|123|13|
|719|$743_{(2,4,20)}$|123|123|15|
|720|$744_{(2,4,21)}$|123|123|13|
|721|$745_{(2,4,22)}$|123|123|16|
|722|$746_{(2,4,23)}$|123|123|13|
|723|$747_{(2,4,24)}$|123|123|13|
|724|$748_{(2,4,25)}$|123|123|13|
|725|$749_{(2,4,26)}$|123|123|13|
|726|$750_{(2,4,27)}$|123|123|13|
|727|$751_{(2,5,6)}$|123|123|6|
|728|$752_{(2,5,7)}$|123|123|7|
|729|$753_{(2,5,8)}$|12|12|4|
|730|$754_{(2,5,9)}$|123|123|7|
|731|$755_{(2,5,10)}$|123|123|8|
|732|$756_{(2,5,11)}$|123|123|5|
|733|$757_{(2,5,12)}$|123|123|8|
|734|$758_{(2,5,13)}$|123|123|8|
|735|$759_{(2,5,14)}$|123|123|6|
|736|$760_{(2,5,15)}$|123|123|8|
|737|$761_{(2,5,16)}$|123|123|8|
|738|$762_{(2,5,17)}$|123|123|7|
|739|$763_{(2,5,18)}$|123|123|8|
|740|$764_{(2,5,19)}$|123|123|8|
|741|$765_{(2,5,20)}$|123|123|5|
|742|$766_{(2,5,21)}$|123|123|8|
|743|$767_{(2,5,22)}$|123|123|8|
|744|$768_{(2,5,23)}$|123|123|6|
|745|$769_{(2,5,24)}$|123|123|8|
|746|$770_{(2,5,25)}$|123|123|8|
|747|$771_{(2,5,26)}$|123|123|7|
|748|$772_{(2,5,27)}$|123|123|8|
|749|$773_{(2,6,7)}$|123|123|32|
|750|$774_{(2,6,8)}$|123|123|11|

</details>

<details>
<summary>Groups 751–900</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|751|$775_{(2,6,9)}$|123|123|33|
|752|$776_{(2,6,10)}$|123|123|13|
|753|$777_{(2,6,11)}$|123|123|34|
|754|$779_{(2,6,13)}$|123|123|13|
|755|$780_{(2,6,14)}$|123|123|35|
|756|$781_{(2,6,15)}$|123|123|16|
|757|$782_{(2,6,16)}$|123|123|13|
|758|$783_{(2,6,17)}$|123|123|35|
|759|$784_{(2,6,18)}$|123|123|35|
|760|$785_{(2,6,19)}$|123|123|36|
|761|$786_{(2,6,20)}$|123|123|37|
|762|$787_{(2,6,21)}$|123|123|13|
|763|$788_{(2,6,22)}$|123|123|36|
|764|$789_{(2,6,23)}$|123|123|38|
|765|$790_{(2,6,24)}$|123|123|16|
|766|$791_{(2,6,25)}$|123|123|36|
|767|$792_{(2,6,26)}$|123|123|38|
|768|$793_{(2,6,27)}$|123|123|35|
|769|$794_{(2,7,8)}$|123|123|30|
|770|$795_{(2,7,9)}$|123|123|31|
|771|$796_{(2,7,10)}$|123|123|13|
|772|$797_{(2,7,11)}$|123|123|15|
|773|$798_{(2,7,12)}$|123|123|13|
|774|$799_{(2,7,13)}$|123|123|13|
|775|$800_{(2,7,14)}$|123|123|13|
|776|$801_{(2,7,15)}$|123|123|13|
|777|$802_{(2,7,16)}$|123|123|16|
|778|$803_{(2,7,17)}$|123|123|13|
|779|$804_{(2,7,18)}$|123|123|13|
|780|$805_{(2,7,19)}$|123|123|13|
|781|$806_{(2,7,20)}$|123|123|15|
|782|$807_{(2,7,21)}$|123|123|13|
|783|$808_{(2,7,22)}$|123|123|13|
|784|$809_{(2,7,23)}$|123|123|13|
|785|$810_{(2,7,24)}$|123|123|13|
|786|$811_{(2,7,25)}$|123|123|16|
|787|$812_{(2,7,26)}$|123|123|13|
|788|$813_{(2,7,27)}$|123|123|13|
|789|$814_{(2,8,9)}$|123|123|6|
|790|$815_{(2,8,10)}$|123|123|8|
|791|$816_{(2,8,11)}$|123|123|5|
|792|$817_{(2,8,12)}$|123|123|8|
|793|$818_{(2,8,13)}$|123|123|8|
|794|$819_{(2,8,14)}$|123|123|9|
|795|$820_{(2,8,15)}$|123|123|8|
|796|$821_{(2,8,16)}$|123|123|8|
|797|$822_{(2,8,17)}$|123|123|6|
|798|$823_{(2,8,18)}$|123|123|8|
|799|$824_{(2,8,19)}$|123|123|8|
|800|$825_{(2,8,20)}$|123|123|5|
|801|$826_{(2,8,21)}$|123|123|8|
|802|$827_{(2,8,22)}$|123|123|8|
|803|$828_{(2,8,23)}$|123|123|9|
|804|$829_{(2,8,24)}$|123|123|8|
|805|$830_{(2,8,25)}$|123|123|8|
|806|$831_{(2,8,26)}$|123|123|6|
|807|$832_{(2,8,27)}$|123|123|8|
|808|$833_{(2,9,10)}$|123|123|13|
|809|$834_{(2,9,11)}$|123|123|34|
|810|$835_{(2,9,12)}$|123|123|13|
|811|$836_{(2,9,13)}$|123|123|13|
|812|$837_{(2,9,14)}$|123|123|35|
|813|$838_{(2,9,15)}$|123|123|39|
|814|$839_{(2,9,16)}$|123|123|13|
|815|$840_{(2,9,17)}$|123|123|35|
|816|$841_{(2,9,18)}$|123|123|16|
|817|$842_{(2,9,19)}$|123|123|36|
|818|$843_{(2,9,20)}$|123|123|37|
|819|$844_{(2,9,21)}$|123|123|13|
|820|$845_{(2,9,22)}$|123|123|36|
|821|$846_{(2,9,23)}$|123|123|38|
|822|$847_{(2,9,24)}$|123|123|39|
|823|$848_{(2,9,25)}$|123|123|36|
|824|$849_{(2,9,26)}$|123|123|38|
|825|$850_{(2,9,27)}$|123|123|16|
|826|$851_{(2,10,11)}$|123|123|30|
|827|$852_{(2,10,12)}$|123|123|31|
|828|$853_{(2,10,13)}$|123|123|16|
|829|$854_{(2,10,14)}$|123|123|13|
|830|$855_{(2,10,15)}$|123|123|13|
|831|$856_{(2,10,16)}$|123|123|16|
|832|$857_{(2,10,17)}$|123|123|13|
|833|$858_{(2,10,18)}$|123|123|13|
|834|$859_{(2,10,19)}$|123|123|10|
|835|$860_{(2,10,20)}$|123|123|11|
|836|$861_{(2,10,21)}$|123|123|32|
|837|$862_{(2,10,22)}$|123|123|20|
|838|$863_{(2,10,23)}$|123|123|20|
|839|$864_{(2,10,24)}$|123|123|20|
|840|$865_{(2,10,25)}$|123|123|13|
|841|$866_{(2,10,26)}$|123|123|13|
|842|$867_{(2,10,27)}$|123|123|13|
|843|$868_{(2,11,12)}$|123|123|6|
|844|$869_{(2,11,13)}$|123|123|8|
|845|$870_{(2,11,14)}$|123|123|6|
|846|$871_{(2,11,15)}$|123|123|8|
|847|$872_{(2,11,16)}$|123|123|8|
|848|$873_{(2,11,17)}$|123|123|6|
|849|$874_{(2,11,18)}$|123|123|8|
|850|$875_{(2,11,19)}$|123|123|40|
|851|$876_{(2,11,20)}$|12|12|4|
|852|$877_{(2,11,21)}$|123|123|7|
|853|$878_{(2,11,22)}$|123|123|41|
|854|$879_{(2,11,23)}$|123|123|17|
|855|$880_{(2,11,24)}$|123|123|19|
|856|$881_{(2,11,25)}$|123|123|42|
|857|$882_{(2,11,26)}$|123|123|7|
|858|$883_{(2,11,27)}$|123|123|8|
|859|$884_{(2,12,13)}$|123|123|13|
|860|$885_{(2,12,14)}$|123|123|13|
|861|$886_{(2,12,15)}$|123|123|16|
|862|$887_{(2,12,16)}$|123|123|13|
|863|$888_{(2,12,17)}$|123|123|13|
|864|$889_{(2,12,18)}$|123|123|16|
|865|$890_{(2,12,19)}$|123|123|32|
|866|$891_{(2,12,20)}$|123|123|11|
|867|$892_{(2,12,21)}$|123|123|10|
|868|$893_{(2,12,22)}$|123|123|20|
|869|$894_{(2,12,23)}$|123|123|20|
|870|$895_{(2,12,24)}$|123|123|20|
|871|$896_{(2,12,25)}$|123|123|13|
|872|$897_{(2,12,26)}$|123|123|13|
|873|$898_{(2,12,27)}$|123|123|13|
|874|$899_{(2,13,14)}$|123|123|16|
|875|$900_{(2,13,15)}$|123|123|16|
|876|$901_{(2,13,16)}$|123|123|16|
|877|$902_{(2,13,17)}$|123|123|13|
|878|$903_{(2,13,18)}$|123|123|13|
|879|$904_{(2,13,19)}$|123|123|13|
|880|$905_{(2,13,20)}$|123|123|15|
|881|$906_{(2,13,21)}$|123|123|13|
|882|$907_{(2,13,22)}$|123|123|16|
|883|$908_{(2,13,23)}$|123|123|13|
|884|$909_{(2,13,24)}$|123|123|13|
|885|$910_{(2,13,25)}$|123|123|22|
|886|$911_{(2,13,26)}$|123|123|22|
|887|$912_{(2,13,27)}$|123|123|22|
|888|$913_{(2,14,15)}$|123|123|16|
|889|$914_{(2,14,16)}$|123|123|13|
|890|$915_{(2,14,17)}$|123|123|10|
|891|$916_{(2,14,18)}$|123|123|13|
|892|$917_{(2,14,19)}$|123|123|43|
|893|$918_{(2,14,20)}$|123|123|11|
|894|$919_{(2,14,21)}$|123|123|13|
|895|$920_{(2,14,22)}$|123|123|43|
|896|$921_{(2,14,23)}$|123|123|10|
|897|$922_{(2,14,24)}$|123|123|13|
|898|$923_{(2,14,25)}$|123|123|44|
|899|$924_{(2,14,26)}$|12|12|12|
|900|$925_{(2,14,27)}$|123|123|22|

</details>

<details>
<summary>Groups 901–1,050</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|901|$926_{(2,15,16)}$|123|123|13|
|902|$927_{(2,15,17)}$|123|123|13|
|903|$928_{(2,15,18)}$|123|123|45|
|904|$929_{(2,15,19)}$|123|123|13|
|905|$930_{(2,15,20)}$|123|123|15|
|906|$931_{(2,15,21)}$|123|123|13|
|907|$932_{(2,15,22)}$|123|123|13|
|908|$933_{(2,15,23)}$|123|123|13|
|909|$934_{(2,15,24)}$|123|123|16|
|910|$935_{(2,15,25)}$|123|123|22|
|911|$936_{(2,15,26)}$|123|123|22|
|912|$937_{(2,15,27)}$|123|123|46|
|913|$938_{(2,16,17)}$|123|123|16|
|914|$939_{(2,16,18)}$|123|123|16|
|915|$940_{(2,16,19)}$|123|123|13|
|916|$941_{(2,16,20)}$|123|123|15|
|917|$942_{(2,16,21)}$|123|123|13|
|918|$943_{(2,16,22)}$|123|123|13|
|919|$944_{(2,16,23)}$|123|123|13|
|920|$945_{(2,16,24)}$|123|123|13|
|921|$946_{(2,16,25)}$|123|123|16|
|922|$947_{(2,16,26)}$|123|123|13|
|923|$948_{(2,16,27)}$|123|123|13|
|924|$949_{(2,17,18)}$|123|123|16|
|925|$950_{(2,17,19)}$|123|123|43|
|926|$951_{(2,17,20)}$|123|123|11|
|927|$952_{(2,17,21)}$|123|123|13|
|928|$953_{(2,17,22)}$|123|123|43|
|929|$954_{(2,17,23)}$|123|123|14|
|930|$955_{(2,17,24)}$|123|123|13|
|931|$956_{(2,17,25)}$|123|123|43|
|932|$957_{(2,17,26)}$|123|123|10|
|933|$958_{(2,17,27)}$|123|123|13|
|934|$959_{(2,18,19)}$|123|123|13|
|935|$960_{(2,18,20)}$|123|123|15|
|936|$961_{(2,18,21)}$|123|123|13|
|937|$962_{(2,18,22)}$|123|123|13|
|938|$963_{(2,18,23)}$|123|123|13|
|939|$964_{(2,18,24)}$|123|123|39|
|940|$965_{(2,18,25)}$|123|123|13|
|941|$966_{(2,18,26)}$|123|123|13|
|942|$967_{(2,18,27)}$|123|123|16|
|943|$968_{(2,19,20)}$|123|123|47|
|944|$969_{(2,19,21)}$|123|123|31|
|945|$970_{(2,19,22)}$|123|123|16|
|946|$971_{(2,19,23)}$|123|123|48|
|947|$972_{(2,19,24)}$|123|123|13|
|948|$973_{(2,19,25)}$|123|123|16|
|949|$974_{(2,19,26)}$|123|123|48|
|950|$975_{(2,19,27)}$|123|123|13|
|951|$976_{(2,20,21)}$|123|123|6|
|952|$977_{(2,20,22)}$|123|123|28|
|953|$978_{(2,20,23)}$|123|123|6|
|954|$979_{(2,20,24)}$|123|123|8|
|955|$980_{(2,20,25)}$|123|123|28|
|956|$981_{(2,20,26)}$|123|123|6|
|957|$982_{(2,20,27)}$|123|123|8|
|958|$983_{(2,21,22)}$|123|123|13|
|959|$984_{(2,21,23)}$|123|123|13|
|960|$985_{(2,21,24)}$|123|123|16|
|961|$986_{(2,21,25)}$|123|123|13|
|962|$987_{(2,21,26)}$|123|123|13|
|963|$988_{(2,21,27)}$|123|123|16|
|964|$989_{(2,22,23)}$|123|123|49|
|965|$990_{(2,22,24)}$|123|123|16|
|966|$991_{(2,22,25)}$|123|123|16|
|967|$992_{(2,22,26)}$|123|123|48|
|968|$993_{(2,22,27)}$|123|123|13|
|969|$994_{(2,23,24)}$|123|123|16|
|970|$995_{(2,23,25)}$|123|123|36|
|971|$996_{(2,23,26)}$|123|123|10|
|972|$997_{(2,23,27)}$|123|123|13|
|973|$998_{(2,24,25)}$|123|123|13|
|974|$999_{(2,24,26)}$|123|123|13|
|975|$1000_{(2,24,27)}$|123|123|45|
|976|$1001_{(2,25,26)}$|123|123|49|
|977|$1002_{(2,25,27)}$|123|123|16|
|978|$1003_{(2,26,27)}$|123|123|16|
|979|$1004_{(3,4,5)}$|123|123|50|
|980|$1005_{(3,4,6)}$|123|123|30|
|981|$1006_{(3,4,7)}$|123|123|10|
|982|$1007_{(3,4,8)}$|123|123|14|
|983|$1008_{(3,4,9)}$|123|123|11|
|984|$1009_{(3,4,10)}$|123|123|13|
|985|$1010_{(3,4,11)}$|123|123|13|
|986|$1011_{(3,4,12)}$|123|123|15|
|987|$1012_{(3,4,13)}$|123|123|16|
|988|$1013_{(3,4,14)}$|123|123|13|
|989|$1014_{(3,4,15)}$|123|123|13|
|990|$1015_{(3,4,16)}$|123|123|13|
|991|$1016_{(3,4,17)}$|123|123|13|
|992|$1017_{(3,4,18)}$|123|123|13|
|993|$1018_{(3,4,19)}$|123|123|13|
|994|$1019_{(3,4,20)}$|123|123|13|
|995|$1020_{(3,4,21)}$|123|123|15|
|996|$1021_{(3,4,22)}$|123|123|16|
|997|$1022_{(3,4,23)}$|123|123|13|
|998|$1023_{(3,4,24)}$|123|123|13|
|999|$1024_{(3,4,25)}$|123|123|13|
|1000|$1025_{(3,4,26)}$|123|123|13|
|1001|$1026_{(3,4,27)}$|123|123|13|
|1002|$1027_{(3,5,6)}$|123|123|30|
|1003|$1028_{(3,5,7)}$|12|12|12|
|1004|$1029_{(3,5,8)}$|123|123|10|
|1005|$1030_{(3,5,9)}$|123|123|11|
|1006|$1031_{(3,5,10)}$|123|123|13|
|1007|$1032_{(3,5,11)}$|123|123|51|
|1008|$1033_{(3,5,12)}$|123|123|15|
|1009|$1034_{(3,5,13)}$|123|123|13|
|1010|$1035_{(3,5,14)}$|123|123|52|
|1011|$1036_{(3,5,15)}$|123|123|13|
|1012|$1037_{(3,5,16)}$|123|123|22|
|1013|$1038_{(3,5,17)}$|123|123|51|
|1014|$1039_{(3,5,18)}$|123|123|13|
|1015|$1040_{(3,5,19)}$|123|123|53|
|1016|$1041_{(3,5,20)}$|123|123|54|
|1017|$1042_{(3,5,21)}$|123|123|15|
|1018|$1043_{(3,5,22)}$|123|123|53|
|1019|$1044_{(3,5,23)}$|123|123|55|
|1020|$1045_{(3,5,24)}$|123|123|13|
|1021|$1046_{(3,5,25)}$|123|123|56|
|1022|$1047_{(3,5,26)}$|123|123|54|
|1023|$1048_{(3,5,27)}$|123|123|13|
|1024|$1049_{(3,6,7)}$|123|123|7|
|1025|$1050_{(3,6,8)}$|123|123|7|
|1026|$1051_{(3,6,9)}$|12|12|4|
|1027|$1052_{(3,6,10)}$|123|123|8|
|1028|$1053_{(3,6,11)}$|123|123|8|
|1029|$1054_{(3,6,12)}$|123|123|5|
|1030|$1055_{(3,6,13)}$|123|123|8|
|1031|$1056_{(3,6,14)}$|123|123|8|
|1032|$1057_{(3,6,15)}$|123|123|6|
|1033|$1058_{(3,6,16)}$|123|123|8|
|1034|$1059_{(3,6,17)}$|123|123|8|
|1035|$1060_{(3,6,18)}$|123|123|7|
|1036|$1061_{(3,6,19)}$|123|123|8|
|1037|$1062_{(3,6,20)}$|123|123|8|
|1038|$1063_{(3,6,21)}$|123|123|5|
|1039|$1064_{(3,6,22)}$|123|123|8|
|1040|$1065_{(3,6,23)}$|123|123|8|
|1041|$1066_{(3,6,24)}$|123|123|6|
|1042|$1067_{(3,6,25)}$|123|123|8|
|1043|$1068_{(3,6,26)}$|123|123|8|
|1044|$1069_{(3,6,27)}$|123|123|7|
|1045|$1070_{(3,7,8)}$|123|123|50|
|1046|$1071_{(3,7,9)}$|123|123|30|
|1047|$1072_{(3,7,10)}$|123|123|13|
|1048|$1073_{(3,7,11)}$|123|123|13|
|1049|$1074_{(3,7,12)}$|123|123|15|
|1050|$1075_{(3,7,13)}$|123|123|13|

</details>

<details>
<summary>Groups 1,051–1,200</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1051|$1076_{(3,7,14)}$|123|123|57|
|1052|$1077_{(3,7,15)}$|123|123|13|
|1053|$1078_{(3,7,16)}$|123|123|16|
|1054|$1079_{(3,7,17)}$|123|123|13|
|1055|$1080_{(3,7,18)}$|123|123|13|
|1056|$1081_{(3,7,19)}$|123|123|13|
|1057|$1082_{(3,7,20)}$|123|123|13|
|1058|$1083_{(3,7,21)}$|123|123|15|
|1059|$1084_{(3,7,22)}$|123|123|13|
|1060|$1085_{(3,7,23)}$|123|123|57|
|1061|$1086_{(3,7,24)}$|123|123|13|
|1062|$1087_{(3,7,25)}$|123|123|16|
|1063|$1088_{(3,7,26)}$|123|123|13|
|1064|$1089_{(3,7,27)}$|123|123|13|
|1065|$1090_{(3,8,9)}$|123|123|30|
|1066|$1091_{(3,8,10)}$|123|123|13|
|1067|$1092_{(3,8,11)}$|123|123|51|
|1068|$1093_{(3,8,12)}$|123|123|15|
|1069|$1094_{(3,8,13)}$|123|123|13|
|1070|$1095_{(3,8,14)}$|123|123|51|
|1071|$1096_{(3,8,15)}$|123|123|13|
|1072|$1097_{(3,8,16)}$|123|123|13|
|1073|$1098_{(3,8,17)}$|123|123|52|
|1074|$1099_{(3,8,18)}$|123|123|13|
|1075|$1100_{(3,8,19)}$|123|123|53|
|1076|$1101_{(3,8,20)}$|123|123|54|
|1077|$1102_{(3,8,21)}$|123|123|15|
|1078|$1103_{(3,8,22)}$|123|123|53|
|1079|$1104_{(3,8,23)}$|123|123|54|
|1080|$1105_{(3,8,24)}$|123|123|13|
|1081|$1106_{(3,8,25)}$|123|123|53|
|1082|$1107_{(3,8,26)}$|123|123|55|
|1083|$1108_{(3,8,27)}$|123|123|13|
|1084|$1109_{(3,9,10)}$|123|123|8|
|1085|$1110_{(3,9,11)}$|123|123|8|
|1086|$1111_{(3,9,12)}$|123|123|5|
|1087|$1112_{(3,9,13)}$|123|123|8|
|1088|$1113_{(3,9,14)}$|123|123|8|
|1089|$1114_{(3,9,15)}$|123|123|9|
|1090|$1115_{(3,9,16)}$|123|123|8|
|1091|$1116_{(3,9,17)}$|123|123|8|
|1092|$1117_{(3,9,18)}$|123|123|6|
|1093|$1118_{(3,9,19)}$|123|123|8|
|1094|$1119_{(3,9,20)}$|123|123|8|
|1095|$1120_{(3,9,21)}$|123|123|5|
|1096|$1121_{(3,9,22)}$|123|123|8|
|1097|$1122_{(3,9,23)}$|123|123|8|
|1098|$1123_{(3,9,24)}$|123|123|9|
|1099|$1124_{(3,9,25)}$|123|123|8|
|1100|$1125_{(3,9,26)}$|123|123|8|
|1101|$1126_{(3,9,27)}$|123|123|6|
|1102|$1127_{(3,10,11)}$|123|123|50|
|1103|$1128_{(3,10,12)}$|123|123|30|
|1104|$1129_{(3,10,13)}$|123|123|16|
|1105|$1130_{(3,10,14)}$|123|123|13|
|1106|$1131_{(3,10,15)}$|123|123|13|
|1107|$1132_{(3,10,16)}$|123|123|16|
|1108|$1133_{(3,10,17)}$|123|123|13|
|1109|$1134_{(3,10,18)}$|123|123|13|
|1110|$1135_{(3,10,19)}$|123|123|10|
|1111|$1136_{(3,10,20)}$|123|123|14|
|1112|$1137_{(3,10,21)}$|123|123|11|
|1113|$1138_{(3,10,22)}$|123|123|20|
|1114|$1139_{(3,10,23)}$|123|123|20|
|1115|$1140_{(3,10,24)}$|123|123|20|
|1116|$1141_{(3,10,25)}$|123|123|13|
|1117|$1142_{(3,10,26)}$|123|123|13|
|1118|$1143_{(3,10,27)}$|123|123|13|
|1119|$1144_{(3,11,12)}$|123|123|30|
|1120|$1145_{(3,11,13)}$|123|123|13|
|1121|$1146_{(3,11,14)}$|123|123|16|
|1122|$1147_{(3,11,15)}$|123|123|13|
|1123|$1148_{(3,11,16)}$|123|123|13|
|1124|$1149_{(3,11,17)}$|123|123|16|
|1125|$1150_{(3,11,18)}$|123|123|13|
|1126|$1151_{(3,11,19)}$|12|12|12|
|1127|$1152_{(3,11,20)}$|123|123|58|
|1128|$1153_{(3,11,21)}$|123|123|11|
|1129|$1154_{(3,11,22)}$|123|123|21|
|1130|$1155_{(3,11,23)}$|123|123|59|
|1131|$1156_{(3,11,24)}$|123|123|20|
|1132|$1157_{(3,11,25)}$|123|123|22|
|1133|$1158_{(3,11,26)}$|123|123|60|
|1134|$1159_{(3,11,27)}$|123|123|13|
|1135|$1160_{(3,12,13)}$|123|123|8|
|1136|$1161_{(3,12,14)}$|123|123|8|
|1137|$1162_{(3,12,15)}$|123|123|6|
|1138|$1163_{(3,12,16)}$|123|123|8|
|1139|$1164_{(3,12,17)}$|123|123|8|
|1140|$1165_{(3,12,18)}$|123|123|6|
|1141|$1166_{(3,12,19)}$|123|123|7|
|1142|$1167_{(3,12,20)}$|123|123|7|
|1143|$1168_{(3,12,21)}$|12|12|4|
|1144|$1169_{(3,12,22)}$|123|123|19|
|1145|$1170_{(3,12,23)}$|123|123|19|
|1146|$1171_{(3,12,24)}$|123|123|17|
|1147|$1172_{(3,12,25)}$|123|123|8|
|1148|$1173_{(3,12,26)}$|123|123|8|
|1149|$1174_{(3,12,27)}$|123|123|7|
|1150|$1175_{(3,13,14)}$|123|123|16|
|1151|$1176_{(3,13,15)}$|123|123|16|
|1152|$1177_{(3,13,16)}$|123|123|16|
|1153|$1178_{(3,13,17)}$|123|123|13|
|1154|$1179_{(3,13,18)}$|123|123|13|
|1155|$1180_{(3,13,19)}$|123|123|13|
|1156|$1181_{(3,13,20)}$|123|123|13|
|1157|$1182_{(3,13,21)}$|123|123|15|
|1158|$1183_{(3,13,22)}$|123|123|16|
|1159|$1184_{(3,13,23)}$|123|123|13|
|1160|$1185_{(3,13,24)}$|123|123|13|
|1161|$1186_{(3,13,25)}$|123|123|22|
|1162|$1187_{(3,13,26)}$|123|123|22|
|1163|$1188_{(3,13,27)}$|123|123|22|
|1164|$1189_{(3,14,15)}$|123|123|16|
|1165|$1190_{(3,14,16)}$|123|123|22|
|1166|$1191_{(3,14,17)}$|123|123|16|
|1167|$1192_{(3,14,18)}$|123|123|13|
|1168|$1193_{(3,14,19)}$|123|123|22|
|1169|$1194_{(3,14,20)}$|123|123|60|
|1170|$1195_{(3,14,21)}$|123|123|15|
|1171|$1196_{(3,14,22)}$|123|123|22|
|1172|$1197_{(3,14,23)}$|123|123|61|
|1173|$1198_{(3,14,24)}$|123|123|13|
|1174|$1199_{(3,14,25)}$|12|12|12|
|1175|$1200_{(3,14,26)}$|123|123|62|
|1176|$1201_{(3,14,27)}$|123|123|22|
|1177|$1202_{(3,15,16)}$|123|123|13|
|1178|$1203_{(3,15,17)}$|123|123|13|
|1179|$1204_{(3,15,18)}$|123|123|10|
|1180|$1205_{(3,15,19)}$|123|123|13|
|1181|$1206_{(3,15,20)}$|123|123|13|
|1182|$1207_{(3,15,21)}$|123|123|11|
|1183|$1208_{(3,15,22)}$|123|123|13|
|1184|$1209_{(3,15,23)}$|123|123|13|
|1185|$1210_{(3,15,24)}$|123|123|10|
|1186|$1211_{(3,15,25)}$|123|123|22|
|1187|$1212_{(3,15,26)}$|123|123|22|
|1188|$1213_{(3,15,27)}$|12|12|12|
|1189|$1214_{(3,16,17)}$|123|123|16|
|1190|$1215_{(3,16,18)}$|123|123|16|
|1191|$1216_{(3,16,19)}$|123|123|13|
|1192|$1217_{(3,16,20)}$|123|123|13|
|1193|$1218_{(3,16,21)}$|123|123|15|
|1194|$1219_{(3,16,22)}$|123|123|13|
|1195|$1220_{(3,16,23)}$|123|123|57|
|1196|$1221_{(3,16,24)}$|123|123|13|
|1197|$1222_{(3,16,25)}$|123|123|16|
|1198|$1223_{(3,16,26)}$|123|123|13|
|1199|$1224_{(3,16,27)}$|123|123|13|
|1200|$1225_{(3,17,18)}$|123|123|16|

</details>

<details>
<summary>Groups 1,201–1,350</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1201|$1226_{(3,17,19)}$|123|123|22|
|1202|$1227_{(3,17,20)}$|123|123|60|
|1203|$1228_{(3,17,21)}$|123|123|15|
|1204|$1229_{(3,17,22)}$|123|123|22|
|1205|$1230_{(3,17,23)}$|123|123|60|
|1206|$1231_{(3,17,24)}$|123|123|13|
|1207|$1232_{(3,17,25)}$|123|123|22|
|1208|$1233_{(3,17,26)}$|123|123|61|
|1209|$1234_{(3,17,27)}$|123|123|13|
|1210|$1235_{(3,18,19)}$|123|123|13|
|1211|$1236_{(3,18,20)}$|123|123|13|
|1212|$1237_{(3,18,21)}$|123|123|11|
|1213|$1238_{(3,18,22)}$|123|123|13|
|1214|$1239_{(3,18,23)}$|123|123|13|
|1215|$1240_{(3,18,24)}$|123|123|14|
|1216|$1241_{(3,18,25)}$|123|123|13|
|1217|$1242_{(3,18,26)}$|123|123|13|
|1218|$1243_{(3,18,27)}$|123|123|10|
|1219|$1244_{(3,19,20)}$|123|123|63|
|1220|$1245_{(3,19,21)}$|123|123|30|
|1221|$1246_{(3,19,22)}$|123|123|16|
|1222|$1247_{(3,19,23)}$|123|123|54|
|1223|$1248_{(3,19,24)}$|123|123|13|
|1224|$1249_{(3,19,25)}$|123|123|16|
|1225|$1250_{(3,19,26)}$|123|123|54|
|1226|$1251_{(3,19,27)}$|123|123|13|
|1227|$1252_{(3,20,21)}$|123|123|30|
|1228|$1253_{(3,20,22)}$|123|123|64|
|1229|$1254_{(3,20,23)}$|123|123|16|
|1230|$1255_{(3,20,24)}$|123|123|13|
|1231|$1256_{(3,20,25)}$|123|123|64|
|1232|$1257_{(3,20,26)}$|123|123|16|
|1233|$1258_{(3,20,27)}$|123|123|13|
|1234|$1259_{(3,21,22)}$|123|123|8|
|1235|$1260_{(3,21,23)}$|123|123|8|
|1236|$1261_{(3,21,24)}$|123|123|6|
|1237|$1262_{(3,21,25)}$|123|123|8|
|1238|$1263_{(3,21,26)}$|123|123|8|
|1239|$1264_{(3,21,27)}$|123|123|6|
|1240|$1265_{(3,22,23)}$|123|123|55|
|1241|$1266_{(3,22,24)}$|123|123|16|
|1242|$1267_{(3,22,25)}$|123|123|16|
|1243|$1268_{(3,22,26)}$|123|123|54|
|1244|$1269_{(3,22,27)}$|123|123|13|
|1245|$1270_{(3,23,24)}$|123|123|16|
|1246|$1271_{(3,23,25)}$|123|123|65|
|1247|$1272_{(3,23,26)}$|123|123|16|
|1248|$1273_{(3,23,27)}$|123|123|13|
|1249|$1274_{(3,24,25)}$|123|123|13|
|1250|$1275_{(3,24,26)}$|123|123|13|
|1251|$1276_{(3,24,27)}$|123|123|10|
|1252|$1277_{(3,25,26)}$|123|123|55|
|1253|$1278_{(3,25,27)}$|123|123|16|
|1254|$1279_{(3,26,27)}$|123|123|16|
|1255|$1280_{(4,5,6)}$|12|13|4|
|1256|$1281_{(4,5,7)}$|123|123|5|
|1257|$1282_{(4,5,8)}$|123|123|6|
|1258|$1283_{(4,5,9)}$|123|123|7|
|1259|$1284_{(4,5,10)}$|123|123|8|
|1260|$1285_{(4,5,11)}$|123|123|8|
|1261|$1286_{(4,5,12)}$|123|123|8|
|1262|$1287_{(4,5,13)}$|123|123|5|
|1263|$1288_{(4,5,14)}$|123|123|6|
|1264|$1289_{(4,5,15)}$|123|123|7|
|1265|$1290_{(4,5,16)}$|123|123|8|
|1266|$1291_{(4,5,17)}$|123|123|8|
|1267|$1292_{(4,5,18)}$|123|123|8|
|1268|$1293_{(4,5,19)}$|123|123|8|
|1269|$1294_{(4,5,20)}$|123|123|8|
|1270|$1295_{(4,5,21)}$|123|123|8|
|1271|$1296_{(4,5,22)}$|123|123|5|
|1272|$1297_{(4,5,23)}$|123|123|6|
|1273|$1298_{(4,5,24)}$|123|123|7|
|1274|$1299_{(4,5,25)}$|123|123|8|
|1275|$1300_{(4,5,26)}$|123|123|8|
|1276|$1301_{(4,5,27)}$|123|123|8|
|1277|$1302_{(4,6,7)}$|123|123|5|
|1278|$1303_{(4,6,8)}$|123|123|9|
|1279|$1304_{(4,6,9)}$|123|123|6|
|1280|$1305_{(4,6,10)}$|123|123|8|
|1281|$1306_{(4,6,11)}$|123|123|8|
|1282|$1307_{(4,6,12)}$|123|123|8|
|1283|$1308_{(4,6,13)}$|123|123|5|
|1284|$1309_{(4,6,14)}$|123|123|9|
|1285|$1310_{(4,6,15)}$|123|123|6|
|1286|$1311_{(4,6,16)}$|123|123|8|
|1287|$1312_{(4,6,17)}$|123|123|8|
|1288|$1313_{(4,6,18)}$|123|123|8|
|1289|$1314_{(4,6,19)}$|123|123|8|
|1290|$1315_{(4,6,20)}$|123|123|8|
|1291|$1316_{(4,6,21)}$|123|123|8|
|1292|$1317_{(4,6,22)}$|123|123|5|
|1293|$1318_{(4,6,23)}$|123|123|9|
|1294|$1319_{(4,6,24)}$|123|123|6|
|1295|$1320_{(4,6,25)}$|123|123|8|
|1296|$1321_{(4,6,26)}$|123|123|8|
|1297|$1322_{(4,6,27)}$|123|123|8|
|1298|$1323_{(4,7,8)}$|123|123|6|
|1299|$1324_{(4,7,9)}$|123|123|6|
|1300|$1325_{(4,7,10)}$|123|123|23|
|1301|$1326_{(4,7,11)}$|123|123|8|
|1302|$1327_{(4,7,12)}$|123|123|8|
|1303|$1328_{(4,7,13)}$|123|123|24|
|1304|$1329_{(4,7,14)}$|123|123|25|
|1305|$1330_{(4,7,15)}$|123|123|25|
|1306|$1331_{(4,7,16)}$|123|123|6|
|1307|$1332_{(4,7,17)}$|123|123|8|
|1308|$1333_{(4,7,18)}$|123|123|8|
|1309|$1334_{(4,7,19)}$|123|123|26|
|1310|$1335_{(4,7,20)}$|123|123|28|
|1311|$1336_{(4,7,21)}$|123|123|28|
|1312|$1337_{(4,7,22)}$|123|123|27|
|1313|$1338_{(4,7,23)}$|123|123|29|
|1314|$1339_{(4,7,24)}$|123|123|29|
|1315|$1340_{(4,7,25)}$|123|123|6|
|1316|$1341_{(4,7,26)}$|123|123|8|
|1317|$1342_{(4,7,27)}$|123|123|8|
|1318|$1343_{(4,8,9)}$|123|123|33|
|1319|$1344_{(4,8,10)}$|123|123|13|
|1320|$1345_{(4,8,11)}$|123|123|13|
|1321|$1346_{(4,8,12)}$|123|123|13|
|1322|$1347_{(4,8,13)}$|123|123|34|
|1323|$1348_{(4,8,14)}$|123|123|35|
|1324|$1349_{(4,8,15)}$|123|123|35|
|1325|$1351_{(4,8,17)}$|123|123|16|
|1326|$1352_{(4,8,18)}$|123|123|35|
|1327|$1353_{(4,8,19)}$|123|123|36|
|1328|$1354_{(4,8,20)}$|123|123|36|
|1329|$1355_{(4,8,21)}$|123|123|36|
|1330|$1356_{(4,8,22)}$|123|123|37|
|1331|$1357_{(4,8,23)}$|123|123|38|
|1332|$1358_{(4,8,24)}$|123|123|38|
|1333|$1359_{(4,8,25)}$|123|123|13|
|1334|$1360_{(4,8,26)}$|123|123|16|
|1335|$1361_{(4,8,27)}$|123|123|35|
|1336|$1362_{(4,9,10)}$|123|123|13|
|1337|$1363_{(4,9,11)}$|123|123|13|
|1338|$1364_{(4,9,12)}$|123|123|13|
|1339|$1365_{(4,9,13)}$|123|123|34|
|1340|$1366_{(4,9,14)}$|123|123|35|
|1341|$1367_{(4,9,15)}$|123|123|35|
|1342|$1368_{(4,9,16)}$|123|123|13|
|1343|$1369_{(4,9,17)}$|123|123|39|
|1344|$1370_{(4,9,18)}$|123|123|16|
|1345|$1371_{(4,9,19)}$|123|123|36|
|1346|$1372_{(4,9,20)}$|123|123|36|
|1347|$1373_{(4,9,21)}$|123|123|36|
|1348|$1374_{(4,9,22)}$|123|123|37|
|1349|$1375_{(4,9,23)}$|123|123|38|
|1350|$1376_{(4,9,24)}$|123|123|38|

</details>

<details>
<summary>Groups 1,351–1,500</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1351|$1377_{(4,9,25)}$|123|123|13|
|1352|$1378_{(4,9,26)}$|123|123|39|
|1353|$1379_{(4,9,27)}$|123|123|16|
|1354|$1380_{(4,10,11)}$|123|123|16|
|1355|$1381_{(4,10,12)}$|123|123|16|
|1356|$1382_{(4,10,13)}$|123|123|30|
|1357|$1383_{(4,10,14)}$|123|123|13|
|1358|$1384_{(4,10,15)}$|123|123|13|
|1359|$1385_{(4,10,16)}$|123|123|31|
|1360|$1386_{(4,10,17)}$|123|123|13|
|1361|$1387_{(4,10,18)}$|123|123|13|
|1362|$1388_{(4,10,19)}$|123|123|10|
|1363|$1389_{(4,10,20)}$|123|123|20|
|1364|$1390_{(4,10,21)}$|123|123|13|
|1365|$1391_{(4,10,22)}$|123|123|11|
|1366|$1392_{(4,10,23)}$|123|123|20|
|1367|$1393_{(4,10,24)}$|123|123|13|
|1368|$1394_{(4,10,25)}$|123|123|32|
|1369|$1395_{(4,10,26)}$|123|123|20|
|1370|$1396_{(4,10,27)}$|123|123|13|
|1371|$1397_{(4,11,12)}$|123|123|16|
|1372|$1398_{(4,11,13)}$|123|123|15|
|1373|$1399_{(4,11,14)}$|123|123|16|
|1374|$1400_{(4,11,15)}$|123|123|13|
|1375|$1401_{(4,11,16)}$|123|123|13|
|1376|$1402_{(4,11,17)}$|123|123|16|
|1377|$1403_{(4,11,18)}$|123|123|13|
|1378|$1404_{(4,11,19)}$|123|123|13|
|1379|$1405_{(4,11,20)}$|123|123|16|
|1380|$1406_{(4,11,21)}$|123|123|22|
|1381|$1407_{(4,11,22)}$|123|123|15|
|1382|$1408_{(4,11,23)}$|123|123|13|
|1383|$1409_{(4,11,24)}$|123|123|22|
|1384|$1410_{(4,11,25)}$|123|123|13|
|1385|$1411_{(4,11,26)}$|123|123|13|
|1386|$1412_{(4,11,27)}$|123|123|22|
|1387|$1413_{(4,12,13)}$|123|123|15|
|1388|$1414_{(4,12,14)}$|123|123|13|
|1389|$1415_{(4,12,15)}$|123|123|16|
|1390|$1416_{(4,12,16)}$|123|123|13|
|1391|$1417_{(4,12,17)}$|123|123|13|
|1392|$1418_{(4,12,18)}$|123|123|16|
|1393|$1419_{(4,12,19)}$|123|123|13|
|1394|$1420_{(4,12,20)}$|123|123|13|
|1395|$1421_{(4,12,21)}$|123|123|16|
|1396|$1422_{(4,12,22)}$|123|123|15|
|1397|$1423_{(4,12,23)}$|123|123|13|
|1398|$1424_{(4,12,24)}$|123|123|13|
|1399|$1425_{(4,12,25)}$|123|123|13|
|1400|$1426_{(4,12,26)}$|123|123|13|
|1401|$1427_{(4,12,27)}$|123|123|13|
|1402|$1428_{(4,13,14)}$|123|123|6|
|1403|$1429_{(4,13,15)}$|123|123|6|
|1404|$1430_{(4,13,16)}$|123|123|6|
|1405|$1431_{(4,13,17)}$|123|123|8|
|1406|$1432_{(4,13,18)}$|123|123|8|
|1407|$1433_{(4,13,19)}$|123|123|40|
|1408|$1434_{(4,13,20)}$|123|123|41|
|1409|$1435_{(4,13,21)}$|123|123|42|
|1410|$1436_{(4,13,22)}$|12|12|4|
|1411|$1437_{(4,13,23)}$|123|123|17|
|1412|$1438_{(4,13,24)}$|123|123|7|
|1413|$1439_{(4,13,25)}$|123|123|7|
|1414|$1440_{(4,13,26)}$|123|123|19|
|1415|$1441_{(4,13,27)}$|123|123|8|
|1416|$1442_{(4,14,15)}$|123|123|10|
|1417|$1443_{(4,14,16)}$|123|123|13|
|1418|$1444_{(4,14,17)}$|123|123|16|
|1419|$1445_{(4,14,18)}$|123|123|13|
|1420|$1446_{(4,14,19)}$|123|123|43|
|1421|$1447_{(4,14,20)}$|123|123|43|
|1422|$1448_{(4,14,21)}$|123|123|44|
|1423|$1449_{(4,14,22)}$|123|123|11|
|1424|$1450_{(4,14,23)}$|123|123|10|
|1425|$1451_{(4,14,24)}$|12|12|12|
|1426|$1452_{(4,14,25)}$|123|123|13|
|1427|$1453_{(4,14,26)}$|123|123|13|
|1428|$1454_{(4,14,27)}$|123|123|22|
|1429|$1455_{(4,15,16)}$|123|123|13|
|1430|$1456_{(4,15,17)}$|123|123|13|
|1431|$1457_{(4,15,18)}$|123|123|16|
|1432|$1458_{(4,15,19)}$|123|123|43|
|1433|$1459_{(4,15,20)}$|123|123|43|
|1434|$1460_{(4,15,21)}$|123|123|43|
|1435|$1461_{(4,15,22)}$|123|123|11|
|1436|$1462_{(4,15,23)}$|123|123|14|
|1437|$1463_{(4,15,24)}$|123|123|10|
|1438|$1464_{(4,15,25)}$|123|123|13|
|1439|$1465_{(4,15,26)}$|123|123|13|
|1440|$1466_{(4,15,27)}$|123|123|13|
|1441|$1467_{(4,16,17)}$|123|123|16|
|1442|$1468_{(4,16,18)}$|123|123|16|
|1443|$1469_{(4,16,19)}$|123|123|32|
|1444|$1470_{(4,16,20)}$|123|123|20|
|1445|$1471_{(4,16,21)}$|123|123|13|
|1446|$1472_{(4,16,22)}$|123|123|11|
|1447|$1473_{(4,16,23)}$|123|123|20|
|1448|$1474_{(4,16,24)}$|123|123|13|
|1449|$1475_{(4,16,25)}$|123|123|10|
|1450|$1476_{(4,16,26)}$|123|123|20|
|1451|$1477_{(4,16,27)}$|123|123|13|
|1452|$1478_{(4,17,18)}$|123|123|45|
|1453|$1479_{(4,17,19)}$|123|123|13|
|1454|$1480_{(4,17,20)}$|123|123|13|
|1455|$1481_{(4,17,21)}$|123|123|22|
|1456|$1482_{(4,17,22)}$|123|123|15|
|1457|$1483_{(4,17,23)}$|123|123|13|
|1458|$1484_{(4,17,24)}$|123|123|22|
|1459|$1485_{(4,17,25)}$|123|123|13|
|1460|$1486_{(4,17,26)}$|123|123|16|
|1461|$1487_{(4,17,27)}$|123|123|46|
|1462|$1488_{(4,18,19)}$|123|123|13|
|1463|$1489_{(4,18,20)}$|123|123|13|
|1464|$1490_{(4,18,21)}$|123|123|13|
|1465|$1491_{(4,18,22)}$|123|123|15|
|1466|$1492_{(4,18,23)}$|123|123|13|
|1467|$1493_{(4,18,24)}$|123|123|13|
|1468|$1494_{(4,18,25)}$|123|123|13|
|1469|$1495_{(4,18,26)}$|123|123|39|
|1470|$1496_{(4,18,27)}$|123|123|16|
|1471|$1497_{(4,19,20)}$|123|123|16|
|1472|$1498_{(4,19,21)}$|123|123|16|
|1473|$1499_{(4,19,22)}$|123|123|47|
|1474|$1500_{(4,19,23)}$|123|123|48|
|1475|$1501_{(4,19,24)}$|123|123|48|
|1476|$1502_{(4,19,25)}$|123|123|31|
|1477|$1503_{(4,19,26)}$|123|123|13|
|1478|$1504_{(4,19,27)}$|123|123|13|
|1479|$1505_{(4,20,21)}$|123|123|16|
|1480|$1506_{(4,20,22)}$|123|123|66|
|1481|$1507_{(4,20,23)}$|123|123|49|
|1482|$1508_{(4,20,24)}$|123|123|48|
|1483|$1509_{(4,20,25)}$|123|123|13|
|1484|$1510_{(4,20,26)}$|123|123|16|
|1485|$1511_{(4,20,27)}$|123|123|13|
|1486|$1512_{(4,21,22)}$|123|123|66|
|1487|$1513_{(4,21,23)}$|123|123|48|
|1488|$1514_{(4,21,24)}$|123|123|49|
|1489|$1515_{(4,21,25)}$|123|123|13|
|1490|$1516_{(4,21,26)}$|123|123|13|
|1491|$1517_{(4,21,27)}$|123|123|16|
|1492|$1518_{(4,22,23)}$|123|123|6|
|1493|$1519_{(4,22,24)}$|123|123|6|
|1494|$1520_{(4,22,25)}$|123|123|6|
|1495|$1521_{(4,22,26)}$|123|123|8|
|1496|$1522_{(4,22,27)}$|123|123|8|
|1497|$1523_{(4,23,24)}$|123|123|10|
|1498|$1524_{(4,23,25)}$|123|123|13|
|1499|$1525_{(4,23,26)}$|123|123|16|
|1500|$1526_{(4,23,27)}$|123|123|13|

</details>

<details>
<summary>Groups 1,501–1,650</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1501|$1527_{(4,24,25)}$|123|123|13|
|1502|$1528_{(4,24,26)}$|123|123|13|
|1503|$1529_{(4,24,27)}$|123|123|16|
|1504|$1530_{(4,25,26)}$|123|123|16|
|1505|$1531_{(4,25,27)}$|123|123|16|
|1506|$1532_{(4,26,27)}$|123|123|45|
|1507|$1533_{(5,6,7)}$|123|123|23|
|1508|$1534_{(5,6,8)}$|123|123|5|
|1509|$1535_{(5,6,9)}$|123|123|6|
|1510|$1536_{(5,6,10)}$|123|123|8|
|1511|$1537_{(5,6,11)}$|123|123|25|
|1512|$1538_{(5,6,12)}$|123|123|8|
|1513|$1539_{(5,6,13)}$|123|123|23|
|1514|$1540_{(5,6,14)}$|123|123|24|
|1515|$1541_{(5,6,15)}$|123|123|6|
|1516|$1542_{(5,6,16)}$|123|123|8|
|1517|$1543_{(5,6,17)}$|123|123|25|
|1518|$1544_{(5,6,18)}$|123|123|8|
|1519|$1545_{(5,6,19)}$|123|123|28|
|1520|$1546_{(5,6,20)}$|123|123|29|
|1521|$1547_{(5,6,21)}$|123|123|8|
|1522|$1548_{(5,6,22)}$|123|123|26|
|1523|$1549_{(5,6,23)}$|123|123|27|
|1524|$1550_{(5,6,24)}$|123|123|6|
|1525|$1551_{(5,6,25)}$|123|123|28|
|1526|$1552_{(5,6,26)}$|123|123|29|
|1527|$1553_{(5,6,27)}$|123|123|8|
|1528|$1554_{(5,7,8)}$|123|123|30|
|1529|$1555_{(5,7,9)}$|123|123|31|
|1530|$1556_{(5,7,10)}$|123|123|13|
|1531|$1557_{(5,7,11)}$|123|123|13|
|1532|$1558_{(5,7,12)}$|123|123|67|
|1533|$1559_{(5,7,13)}$|123|123|35|
|1534|$1560_{(5,7,14)}$|123|123|34|
|1535|$1561_{(5,7,15)}$|123|123|35|
|1536|$1562_{(5,7,16)}$|123|123|16|
|1537|$1563_{(5,7,17)}$|123|123|13|
|1538|$1564_{(5,7,18)}$|123|123|13|
|1539|$1565_{(5,7,19)}$|123|123|36|
|1540|$1566_{(5,7,20)}$|123|123|36|
|1541|$1567_{(5,7,21)}$|123|123|68|
|1542|$1568_{(5,7,22)}$|123|123|38|
|1543|$1569_{(5,7,23)}$|123|123|37|
|1544|$1570_{(5,7,24)}$|123|123|38|
|1545|$1571_{(5,7,25)}$|123|123|16|
|1546|$1572_{(5,7,26)}$|123|123|13|
|1547|$1573_{(5,7,27)}$|123|123|13|
|1548|$1574_{(5,8,9)}$|123|123|6|
|1549|$1575_{(5,8,10)}$|123|123|8|
|1550|$1576_{(5,8,11)}$|123|123|23|
|1551|$1577_{(5,8,12)}$|123|123|8|
|1552|$1578_{(5,8,13)}$|123|123|25|
|1553|$1579_{(5,8,14)}$|123|123|24|
|1554|$1580_{(5,8,15)}$|123|123|25|
|1555|$1581_{(5,8,16)}$|123|123|8|
|1556|$1582_{(5,8,17)}$|123|123|6|
|1557|$1583_{(5,8,18)}$|123|123|8|
|1558|$1584_{(5,8,19)}$|123|123|28|
|1559|$1585_{(5,8,20)}$|123|123|26|
|1560|$1586_{(5,8,21)}$|123|123|28|
|1561|$1587_{(5,8,22)}$|123|123|29|
|1562|$1588_{(5,8,23)}$|123|123|27|
|1563|$1589_{(5,8,24)}$|123|123|29|
|1564|$1590_{(5,8,25)}$|123|123|8|
|1565|$1591_{(5,8,26)}$|123|123|6|
|1566|$1592_{(5,8,27)}$|123|123|8|
|1567|$1594_{(5,9,11)}$|123|123|35|
|1568|$1595_{(5,9,12)}$|123|123|13|
|1569|$1596_{(5,9,13)}$|123|123|35|
|1570|$1597_{(5,9,14)}$|12|12|69|
|1571|$1598_{(5,9,15)}$|123|123|35|
|1572|$1599_{(5,9,16)}$|123|123|13|
|1573|$1600_{(5,9,17)}$|123|123|35|
|1574|$1603_{(5,9,20)}$|123|123|70|
|1575|$1604_{(5,9,21)}$|123|123|36|
|1576|$1605_{(5,9,22)}$|123|123|70|
|1577|$1607_{(5,9,24)}$|123|123|38|
|1578|$1608_{(5,9,25)}$|123|123|36|
|1579|$1609_{(5,9,26)}$|123|123|38|
|1580|$1611_{(5,10,11)}$|123|123|16|
|1581|$1612_{(5,10,12)}$|123|123|16|
|1582|$1613_{(5,10,13)}$|123|123|16|
|1583|$1615_{(5,10,15)}$|123|123|13|
|1584|$1616_{(5,10,16)}$|123|123|16|
|1585|$1617_{(5,10,17)}$|123|123|13|
|1586|$1620_{(5,10,20)}$|123|123|13|
|1587|$1621_{(5,10,21)}$|123|123|13|
|1588|$1622_{(5,10,22)}$|123|123|13|
|1589|$1624_{(5,10,24)}$|123|123|13|
|1590|$1625_{(5,10,25)}$|123|123|13|
|1591|$1626_{(5,10,26)}$|123|123|13|
|1592|$1628_{(5,11,12)}$|123|123|16|
|1593|$1629_{(5,11,13)}$|123|123|13|
|1594|$1630_{(5,11,14)}$|123|123|30|
|1595|$1631_{(5,11,15)}$|123|123|13|
|1596|$1632_{(5,11,16)}$|123|123|13|
|1597|$1633_{(5,11,17)}$|123|123|31|
|1598|$1634_{(5,11,18)}$|123|123|13|
|1599|$1635_{(5,11,19)}$|123|123|43|
|1600|$1636_{(5,11,20)}$|123|123|10|
|1601|$1637_{(5,11,21)}$|123|123|13|
|1602|$1638_{(5,11,22)}$|123|123|43|
|1603|$1639_{(5,11,23)}$|123|123|11|
|1604|$1640_{(5,11,24)}$|123|123|13|
|1605|$1641_{(5,11,25)}$|123|123|43|
|1606|$1642_{(5,11,26)}$|123|123|32|
|1607|$1643_{(5,11,27)}$|123|123|13|
|1608|$1644_{(5,12,13)}$|123|123|13|
|1609|$1645_{(5,12,14)}$|123|123|15|
|1610|$1646_{(5,12,15)}$|123|123|16|
|1611|$1647_{(5,12,16)}$|123|123|67|
|1612|$1648_{(5,12,17)}$|123|123|13|
|1613|$1649_{(5,12,18)}$|123|123|16|
|1614|$1650_{(5,12,19)}$|123|123|13|
|1615|$1651_{(5,12,20)}$|123|123|13|
|1616|$1652_{(5,12,21)}$|123|123|16|
|1617|$1653_{(5,12,22)}$|123|123|13|
|1618|$1654_{(5,12,23)}$|123|123|15|
|1619|$1655_{(5,12,24)}$|123|123|13|
|1620|$1656_{(5,12,25)}$|123|123|67|
|1621|$1657_{(5,12,26)}$|123|123|13|
|1622|$1658_{(5,12,27)}$|123|123|13|
|1623|$1659_{(5,13,14)}$|123|123|30|
|1624|$1660_{(5,13,15)}$|123|123|31|
|1625|$1661_{(5,13,16)}$|123|123|16|
|1626|$1662_{(5,13,17)}$|123|123|13|
|1627|$1663_{(5,13,18)}$|123|123|13|
|1628|$1664_{(5,13,19)}$|123|123|43|
|1629|$1665_{(5,13,20)}$|123|123|43|
|1630|$1666_{(5,13,21)}$|123|123|43|
|1631|$1667_{(5,13,22)}$|123|123|10|
|1632|$1668_{(5,13,23)}$|123|123|11|
|1633|$1669_{(5,13,24)}$|123|123|32|
|1634|$1670_{(5,13,25)}$|123|123|13|
|1635|$1671_{(5,13,26)}$|123|123|13|
|1636|$1672_{(5,13,27)}$|123|123|13|
|1637|$1673_{(5,14,15)}$|123|123|6|
|1638|$1674_{(5,14,16)}$|123|123|8|
|1639|$1675_{(5,14,17)}$|123|123|6|
|1640|$1678_{(5,14,20)}$|123|123|40|
|1641|$1679_{(5,14,21)}$|123|123|42|
|1642|$1680_{(5,14,22)}$|123|123|40|
|1643|$1681_{(5,14,23)}$|12|12|4|
|1644|$1682_{(5,14,24)}$|123|123|7|
|1645|$1683_{(5,14,25)}$|123|123|42|
|1646|$1684_{(5,14,26)}$|123|123|7|
|1647|$1686_{(5,15,16)}$|123|123|13|
|1648|$1687_{(5,15,17)}$|123|123|13|
|1649|$1688_{(5,15,18)}$|123|123|16|
|1650|$1689_{(5,15,19)}$|123|123|43|

</details>

<details>
<summary>Groups 1,651–1,800</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1651|$1690_{(5,15,20)}$|123|123|43|
|1652|$1691_{(5,15,21)}$|123|123|43|
|1653|$1692_{(5,15,22)}$|123|123|32|
|1654|$1693_{(5,15,23)}$|123|123|11|
|1655|$1694_{(5,15,24)}$|123|123|10|
|1656|$1695_{(5,15,25)}$|123|123|13|
|1657|$1696_{(5,15,26)}$|123|123|13|
|1658|$1697_{(5,15,27)}$|123|123|13|
|1659|$1698_{(5,16,17)}$|123|123|16|
|1660|$1699_{(5,16,18)}$|123|123|16|
|1661|$1700_{(5,16,19)}$|123|123|13|
|1662|$1701_{(5,16,20)}$|123|123|13|
|1663|$1702_{(5,16,21)}$|123|123|67|
|1664|$1703_{(5,16,22)}$|123|123|13|
|1665|$1704_{(5,16,23)}$|123|123|15|
|1666|$1705_{(5,16,24)}$|123|123|13|
|1667|$1706_{(5,16,25)}$|123|123|16|
|1668|$1707_{(5,16,26)}$|123|123|13|
|1669|$1708_{(5,16,27)}$|123|123|13|
|1670|$1709_{(5,17,18)}$|123|123|16|
|1671|$1710_{(5,17,19)}$|123|123|43|
|1672|$1711_{(5,17,20)}$|123|123|32|
|1673|$1712_{(5,17,21)}$|123|123|13|
|1674|$1713_{(5,17,22)}$|123|123|43|
|1675|$1714_{(5,17,23)}$|123|123|11|
|1676|$1715_{(5,17,24)}$|123|123|13|
|1677|$1716_{(5,17,25)}$|123|123|43|
|1678|$1717_{(5,17,26)}$|123|123|10|
|1679|$1718_{(5,17,27)}$|123|123|13|
|1680|$1720_{(5,18,20)}$|123|123|13|
|1681|$1721_{(5,18,21)}$|123|123|13|
|1682|$1722_{(5,18,22)}$|123|123|13|
|1683|$1724_{(5,18,24)}$|123|123|13|
|1684|$1725_{(5,18,25)}$|123|123|13|
|1685|$1726_{(5,18,26)}$|123|123|13|
|1686|$1728_{(5,19,20)}$|123|123|49|
|1687|$1729_{(5,19,21)}$|123|123|16|
|1688|$1730_{(5,19,22)}$|123|123|49|
|1689|$1732_{(5,19,24)}$|123|123|48|
|1690|$1733_{(5,19,25)}$|123|123|16|
|1691|$1734_{(5,19,26)}$|123|123|48|
|1692|$1736_{(5,20,21)}$|123|123|16|
|1693|$1737_{(5,20,22)}$|123|123|71|
|1694|$1738_{(5,20,23)}$|123|123|47|
|1695|$1739_{(5,20,24)}$|123|123|48|
|1696|$1740_{(5,20,25)}$|123|123|36|
|1697|$1741_{(5,20,26)}$|123|123|31|
|1698|$1742_{(5,20,27)}$|123|123|13|
|1699|$1743_{(5,21,22)}$|123|123|48|
|1700|$1744_{(5,21,23)}$|123|123|66|
|1701|$1745_{(5,21,24)}$|123|123|49|
|1702|$1746_{(5,21,25)}$|123|123|67|
|1703|$1747_{(5,21,26)}$|123|123|13|
|1704|$1748_{(5,21,27)}$|123|123|16|
|1705|$1749_{(5,22,23)}$|123|123|47|
|1706|$1750_{(5,22,24)}$|123|123|31|
|1707|$1751_{(5,22,25)}$|123|123|16|
|1708|$1752_{(5,22,26)}$|123|123|48|
|1709|$1753_{(5,22,27)}$|123|123|13|
|1710|$1754_{(5,23,24)}$|123|123|6|
|1711|$1755_{(5,23,25)}$|123|123|28|
|1712|$1756_{(5,23,26)}$|123|123|6|
|1713|$1758_{(5,24,25)}$|123|123|13|
|1714|$1759_{(5,24,26)}$|123|123|13|
|1715|$1760_{(5,24,27)}$|123|123|16|
|1716|$1761_{(5,25,26)}$|123|123|49|
|1717|$1762_{(5,25,27)}$|123|123|16|
|1718|$1763_{(5,26,27)}$|123|123|16|
|1719|$1764_{(6,7,8)}$|123|123|50|
|1720|$1765_{(6,7,9)}$|123|123|30|
|1721|$1766_{(6,7,10)}$|123|123|13|
|1722|$1767_{(6,7,11)}$|123|123|13|
|1723|$1768_{(6,7,12)}$|123|123|13|
|1724|$1769_{(6,7,13)}$|123|123|35|
|1725|$1770_{(6,7,14)}$|123|123|35|
|1726|$1771_{(6,7,15)}$|123|123|34|
|1727|$1772_{(6,7,16)}$|123|123|16|
|1728|$1773_{(6,7,17)}$|123|123|13|
|1729|$1774_{(6,7,18)}$|123|123|13|
|1730|$1775_{(6,7,19)}$|123|123|36|
|1731|$1776_{(6,7,20)}$|123|123|36|
|1732|$1777_{(6,7,21)}$|123|123|36|
|1733|$1778_{(6,7,22)}$|123|123|38|
|1734|$1779_{(6,7,23)}$|123|123|38|
|1735|$1780_{(6,7,24)}$|123|123|37|
|1736|$1781_{(6,7,25)}$|123|123|16|
|1737|$1782_{(6,7,26)}$|123|123|13|
|1738|$1783_{(6,7,27)}$|123|123|13|
|1739|$1784_{(6,8,9)}$|123|123|72|
|1740|$1785_{(6,8,10)}$|123|123|13|
|1741|$1786_{(6,8,11)}$|123|123|51|
|1742|$1787_{(6,8,12)}$|123|123|13|
|1743|$1788_{(6,8,13)}$|123|123|35|
|1744|$1789_{(6,8,14)}$|123|123|73|
|1745|$1790_{(6,8,15)}$|123|123|34|
|1746|$1791_{(6,8,16)}$|123|123|13|
|1747|$1792_{(6,8,17)}$|123|123|52|
|1748|$1793_{(6,8,18)}$|123|123|74|
|1749|$1794_{(6,8,19)}$|123|123|75|
|1750|$1795_{(6,8,20)}$|123|123|76|
|1751|$1796_{(6,8,21)}$|123|123|36|
|1752|$1797_{(6,8,22)}$|123|123|77|
|1753|$1798_{(6,8,23)}$|123|123|78|
|1754|$1799_{(6,8,24)}$|123|123|37|
|1755|$1800_{(6,8,25)}$|123|123|53|
|1756|$1801_{(6,8,26)}$|123|123|55|
|1757|$1802_{(6,8,27)}$|123|123|74|
|1758|$1803_{(6,9,10)}$|123|123|8|
|1759|$1804_{(6,9,11)}$|123|123|79|
|1760|$1805_{(6,9,12)}$|123|123|23|
|1761|$1806_{(6,9,13)}$|123|123|25|
|1762|$1807_{(6,9,14)}$|123|123|25|
|1763|$1808_{(6,9,15)}$|123|123|24|
|1764|$1809_{(6,9,16)}$|123|123|8|
|1765|$1810_{(6,9,17)}$|123|123|42|
|1766|$1811_{(6,9,18)}$|123|123|6|
|1767|$1812_{(6,9,19)}$|123|123|28|
|1768|$1813_{(6,9,20)}$|123|123|80|
|1769|$1814_{(6,9,21)}$|123|123|26|
|1770|$1815_{(6,9,22)}$|123|123|29|
|1771|$1816_{(6,9,23)}$|123|123|29|
|1772|$1817_{(6,9,24)}$|123|123|27|
|1773|$1818_{(6,9,25)}$|123|123|8|
|1774|$1819_{(6,9,26)}$|123|123|42|
|1775|$1820_{(6,9,27)}$|123|123|6|
|1776|$1821_{(6,10,11)}$|123|123|16|
|1777|$1822_{(6,10,12)}$|123|123|16|
|1778|$1823_{(6,10,13)}$|123|123|16|
|1779|$1824_{(6,10,14)}$|123|123|13|
|1780|$1825_{(6,10,15)}$|123|123|15|
|1781|$1826_{(6,10,16)}$|123|123|16|
|1782|$1827_{(6,10,17)}$|123|123|13|
|1783|$1828_{(6,10,18)}$|123|123|13|
|1784|$1829_{(6,10,19)}$|123|123|16|
|1785|$1830_{(6,10,20)}$|123|123|13|
|1786|$1831_{(6,10,21)}$|123|123|13|
|1787|$1832_{(6,10,22)}$|123|123|13|
|1788|$1833_{(6,10,23)}$|123|123|13|
|1789|$1834_{(6,10,24)}$|123|123|15|
|1790|$1835_{(6,10,25)}$|123|123|13|
|1791|$1836_{(6,10,26)}$|123|123|13|
|1792|$1837_{(6,10,27)}$|123|123|13|
|1793|$1838_{(6,11,12)}$|123|123|16|
|1794|$1839_{(6,11,13)}$|123|123|13|
|1795|$1840_{(6,11,14)}$|123|123|16|
|1796|$1841_{(6,11,15)}$|123|123|15|
|1797|$1842_{(6,11,16)}$|123|123|13|
|1798|$1843_{(6,11,17)}$|123|123|16|
|1799|$1844_{(6,11,18)}$|123|123|51|
|1800|$1845_{(6,11,19)}$|123|123|22|

</details>

<details>
<summary>Groups 1,801–1,950</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1801|$1846_{(6,11,20)}$|123|123|61|
|1802|$1847_{(6,11,21)}$|123|123|13|
|1803|$1848_{(6,11,22)}$|123|123|22|
|1804|$1849_{(6,11,23)}$|123|123|60|
|1805|$1850_{(6,11,24)}$|123|123|15|
|1806|$1851_{(6,11,25)}$|123|123|22|
|1807|$1852_{(6,11,26)}$|123|123|60|
|1808|$1853_{(6,11,27)}$|123|123|51|
|1809|$1854_{(6,12,13)}$|123|123|13|
|1810|$1855_{(6,12,14)}$|123|123|13|
|1811|$1856_{(6,12,15)}$|123|123|30|
|1812|$1857_{(6,12,16)}$|123|123|13|
|1813|$1858_{(6,12,17)}$|123|123|13|
|1814|$1859_{(6,12,18)}$|123|123|31|
|1815|$1860_{(6,12,19)}$|123|123|13|
|1816|$1861_{(6,12,20)}$|123|123|13|
|1817|$1862_{(6,12,21)}$|123|123|10|
|1818|$1863_{(6,12,22)}$|123|123|13|
|1819|$1864_{(6,12,23)}$|123|123|13|
|1820|$1865_{(6,12,24)}$|123|123|11|
|1821|$1866_{(6,12,25)}$|123|123|13|
|1822|$1867_{(6,12,26)}$|123|123|13|
|1823|$1868_{(6,12,27)}$|123|123|32|
|1824|$1869_{(6,13,14)}$|123|123|50|
|1825|$1870_{(6,13,15)}$|123|123|30|
|1826|$1871_{(6,13,16)}$|123|123|16|
|1827|$1872_{(6,13,17)}$|123|123|13|
|1828|$1873_{(6,13,18)}$|123|123|13|
|1829|$1874_{(6,13,19)}$|123|123|43|
|1830|$1875_{(6,13,20)}$|123|123|43|
|1831|$1876_{(6,13,21)}$|123|123|43|
|1832|$1877_{(6,13,22)}$|123|123|10|
|1833|$1878_{(6,13,23)}$|123|123|14|
|1834|$1879_{(6,13,24)}$|123|123|11|
|1835|$1880_{(6,13,25)}$|123|123|13|
|1836|$1881_{(6,13,26)}$|123|123|13|
|1837|$1882_{(6,13,27)}$|123|123|13|
|1838|$1883_{(6,14,15)}$|123|123|30|
|1839|$1884_{(6,14,16)}$|123|123|13|
|1840|$1885_{(6,14,17)}$|123|123|16|
|1841|$1886_{(6,14,18)}$|123|123|13|
|1842|$1887_{(6,14,19)}$|123|123|44|
|1843|$1888_{(6,14,20)}$|123|123|81|
|1844|$1889_{(6,14,21)}$|123|123|43|
|1845|$1890_{(6,14,22)}$|12|12|12|
|1846|$1891_{(6,14,23)}$|123|123|58|
|1847|$1892_{(6,14,24)}$|123|123|11|
|1848|$1893_{(6,14,25)}$|123|123|22|
|1849|$1894_{(6,14,26)}$|123|123|60|
|1850|$1895_{(6,14,27)}$|123|123|13|
|1851|$1896_{(6,15,16)}$|123|123|8|
|1852|$1897_{(6,15,17)}$|123|123|8|
|1853|$1898_{(6,15,18)}$|123|123|6|
|1854|$1899_{(6,15,19)}$|123|123|42|
|1855|$1900_{(6,15,20)}$|123|123|42|
|1856|$1901_{(6,15,21)}$|123|123|40|
|1857|$1902_{(6,15,22)}$|123|123|7|
|1858|$1903_{(6,15,23)}$|123|123|7|
|1859|$1904_{(6,15,24)}$|12|12|4|
|1860|$1905_{(6,15,25)}$|123|123|8|
|1861|$1906_{(6,15,26)}$|123|123|8|
|1862|$1907_{(6,15,27)}$|123|123|7|
|1863|$1908_{(6,16,17)}$|123|123|16|
|1864|$1909_{(6,16,18)}$|123|123|16|
|1865|$1910_{(6,16,19)}$|123|123|13|
|1866|$1911_{(6,16,20)}$|123|123|13|
|1867|$1912_{(6,16,21)}$|123|123|13|
|1868|$1913_{(6,16,22)}$|123|123|13|
|1869|$1914_{(6,16,23)}$|123|123|13|
|1870|$1915_{(6,16,24)}$|123|123|15|
|1871|$1916_{(6,16,25)}$|123|123|16|
|1872|$1917_{(6,16,26)}$|123|123|13|
|1873|$1918_{(6,16,27)}$|123|123|13|
|1874|$1919_{(6,17,18)}$|123|123|82|
|1875|$1920_{(6,17,19)}$|123|123|22|
|1876|$1921_{(6,17,20)}$|123|123|60|
|1877|$1922_{(6,17,21)}$|123|123|13|
|1878|$1923_{(6,17,22)}$|123|123|22|
|1879|$1924_{(6,17,23)}$|123|123|60|
|1880|$1925_{(6,17,24)}$|123|123|15|
|1881|$1926_{(6,17,25)}$|123|123|22|
|1882|$1927_{(6,17,26)}$|123|123|61|
|1883|$1928_{(6,17,27)}$|123|123|74|
|1884|$1929_{(6,18,19)}$|123|123|13|
|1885|$1930_{(6,18,20)}$|123|123|83|
|1886|$1931_{(6,18,21)}$|123|123|32|
|1887|$1932_{(6,18,22)}$|123|123|13|
|1888|$1933_{(6,18,23)}$|123|123|13|
|1889|$1934_{(6,18,24)}$|123|123|11|
|1890|$1935_{(6,18,25)}$|123|123|13|
|1891|$1936_{(6,18,26)}$|123|123|43|
|1892|$1937_{(6,18,27)}$|123|123|10|
|1893|$1938_{(6,19,20)}$|123|123|55|
|1894|$1939_{(6,19,21)}$|123|123|16|
|1895|$1940_{(6,19,22)}$|123|123|49|
|1896|$1941_{(6,19,23)}$|123|123|84|
|1897|$1942_{(6,19,24)}$|123|123|66|
|1898|$1943_{(6,19,25)}$|123|123|16|
|1899|$1944_{(6,19,26)}$|123|123|54|
|1900|$1945_{(6,19,27)}$|123|123|13|
|1901|$1946_{(6,20,21)}$|123|123|16|
|1902|$1947_{(6,20,22)}$|123|123|85|
|1903|$1948_{(6,20,23)}$|123|123|49|
|1904|$1949_{(6,20,24)}$|123|123|66|
|1905|$1950_{(6,20,25)}$|123|123|64|
|1906|$1951_{(6,20,26)}$|123|123|16|
|1907|$1952_{(6,20,27)}$|123|123|51|
|1908|$1953_{(6,21,22)}$|123|123|48|
|1909|$1954_{(6,21,23)}$|123|123|48|
|1910|$1955_{(6,21,24)}$|123|123|47|
|1911|$1956_{(6,21,25)}$|123|123|13|
|1912|$1957_{(6,21,26)}$|123|123|13|
|1913|$1958_{(6,21,27)}$|123|123|31|
|1914|$1959_{(6,22,23)}$|123|123|63|
|1915|$1960_{(6,22,24)}$|123|123|30|
|1916|$1961_{(6,22,25)}$|123|123|16|
|1917|$1962_{(6,22,26)}$|123|123|54|
|1918|$1963_{(6,22,27)}$|123|123|13|
|1919|$1964_{(6,23,24)}$|123|123|30|
|1920|$1965_{(6,23,25)}$|123|123|64|
|1921|$1966_{(6,23,26)}$|123|123|16|
|1922|$1967_{(6,23,27)}$|123|123|13|
|1923|$1968_{(6,24,25)}$|123|123|8|
|1924|$1969_{(6,24,26)}$|123|123|8|
|1925|$1970_{(6,24,27)}$|123|123|6|
|1926|$1971_{(6,25,26)}$|123|123|55|
|1927|$1972_{(6,25,27)}$|123|123|16|
|1928|$1973_{(6,26,27)}$|123|123|82|
|1929|$1974_{(7,8,9)}$|12|13|4|
|1930|$1975_{(7,8,10)}$|123|123|8|
|1931|$1976_{(7,8,11)}$|123|123|8|
|1932|$1977_{(7,8,12)}$|123|123|8|
|1933|$1978_{(7,8,13)}$|123|123|8|
|1934|$1979_{(7,8,14)}$|123|123|8|
|1935|$1980_{(7,8,15)}$|123|123|8|
|1936|$1981_{(7,8,16)}$|123|123|5|
|1937|$1982_{(7,8,17)}$|123|123|6|
|1938|$1983_{(7,8,18)}$|123|123|7|
|1939|$1984_{(7,8,19)}$|123|123|8|
|1940|$1985_{(7,8,20)}$|123|123|8|
|1941|$1986_{(7,8,21)}$|123|123|8|
|1942|$1987_{(7,8,22)}$|123|123|8|
|1943|$1988_{(7,8,23)}$|123|123|8|
|1944|$1989_{(7,8,24)}$|123|123|8|
|1945|$1990_{(7,8,25)}$|123|123|5|
|1946|$1991_{(7,8,26)}$|123|123|6|
|1947|$1992_{(7,8,27)}$|123|123|7|
|1948|$1993_{(7,9,10)}$|123|123|8|
|1949|$1994_{(7,9,11)}$|123|123|8|
|1950|$1995_{(7,9,12)}$|123|123|8|

</details>

<details>
<summary>Groups 1,951–2,100</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1951|$1996_{(7,9,13)}$|123|123|8|
|1952|$1997_{(7,9,14)}$|123|123|8|
|1953|$1998_{(7,9,15)}$|123|123|8|
|1954|$1999_{(7,9,16)}$|123|123|5|
|1955|$2000_{(7,9,17)}$|123|123|9|
|1956|$2001_{(7,9,18)}$|123|123|6|
|1957|$2002_{(7,9,19)}$|123|123|8|
|1958|$2003_{(7,9,20)}$|123|123|8|
|1959|$2004_{(7,9,21)}$|123|123|8|
|1960|$2005_{(7,9,22)}$|123|123|8|
|1961|$2006_{(7,9,23)}$|123|123|8|
|1962|$2007_{(7,9,24)}$|123|123|8|
|1963|$2008_{(7,9,25)}$|123|123|5|
|1964|$2009_{(7,9,26)}$|123|123|9|
|1965|$2010_{(7,9,27)}$|123|123|6|
|1966|$2011_{(7,10,11)}$|123|123|16|
|1967|$2012_{(7,10,12)}$|123|123|16|
|1968|$2013_{(7,10,13)}$|123|123|50|
|1969|$2014_{(7,10,14)}$|123|123|13|
|1970|$2015_{(7,10,15)}$|123|123|13|
|1971|$2016_{(7,10,16)}$|123|123|30|
|1972|$2017_{(7,10,17)}$|123|123|13|
|1973|$2018_{(7,10,18)}$|123|123|13|
|1974|$2019_{(7,10,19)}$|123|123|10|
|1975|$2020_{(7,10,20)}$|123|123|20|
|1976|$2021_{(7,10,21)}$|123|123|13|
|1977|$2022_{(7,10,22)}$|123|123|14|
|1978|$2023_{(7,10,23)}$|123|123|20|
|1979|$2024_{(7,10,24)}$|123|123|13|
|1980|$2025_{(7,10,25)}$|123|123|11|
|1981|$2026_{(7,10,26)}$|123|123|20|
|1982|$2027_{(7,10,27)}$|123|123|13|
|1983|$2028_{(7,11,12)}$|123|123|16|
|1984|$2029_{(7,11,13)}$|123|123|13|
|1985|$2030_{(7,11,14)}$|123|123|16|
|1986|$2031_{(7,11,15)}$|123|123|13|
|1987|$2032_{(7,11,16)}$|123|123|15|
|1988|$2033_{(7,11,17)}$|123|123|16|
|1989|$2034_{(7,11,18)}$|123|123|13|
|1990|$2035_{(7,11,19)}$|123|123|13|
|1991|$2036_{(7,11,20)}$|123|123|16|
|1992|$2037_{(7,11,21)}$|123|123|22|
|1993|$2038_{(7,11,22)}$|123|123|13|
|1994|$2039_{(7,11,23)}$|123|123|13|
|1995|$2040_{(7,11,24)}$|123|123|22|
|1996|$2041_{(7,11,25)}$|123|123|15|
|1997|$2042_{(7,11,26)}$|123|123|13|
|1998|$2043_{(7,11,27)}$|123|123|22|
|1999|$2044_{(7,12,13)}$|123|123|13|
|2000|$2045_{(7,12,14)}$|123|123|57|
|2001|$2046_{(7,12,15)}$|123|123|16|
|2002|$2047_{(7,12,16)}$|123|123|15|
|2003|$2048_{(7,12,17)}$|123|123|13|
|2004|$2049_{(7,12,18)}$|123|123|16|
|2005|$2050_{(7,12,19)}$|123|123|13|
|2006|$2051_{(7,12,20)}$|123|123|13|
|2007|$2052_{(7,12,21)}$|123|123|16|
|2008|$2053_{(7,12,22)}$|123|123|13|
|2009|$2054_{(7,12,23)}$|123|123|57|
|2010|$2055_{(7,12,24)}$|123|123|13|
|2011|$2056_{(7,12,25)}$|123|123|15|
|2012|$2057_{(7,12,26)}$|123|123|13|
|2013|$2058_{(7,12,27)}$|123|123|13|
|2014|$2059_{(7,13,14)}$|123|123|16|
|2015|$2060_{(7,13,15)}$|123|123|16|
|2016|$2061_{(7,13,16)}$|123|123|30|
|2017|$2062_{(7,13,17)}$|123|123|13|
|2018|$2063_{(7,13,18)}$|123|123|13|
|2019|$2064_{(7,13,19)}$|12|12|12|
|2020|$2065_{(7,13,20)}$|123|123|21|
|2021|$2066_{(7,13,21)}$|123|123|22|
|2022|$2067_{(7,13,22)}$|123|123|58|
|2023|$2068_{(7,13,23)}$|123|123|59|
|2024|$2069_{(7,13,24)}$|123|123|60|
|2025|$2070_{(7,13,25)}$|123|123|11|
|2026|$2071_{(7,13,26)}$|123|123|20|
|2027|$2072_{(7,13,27)}$|123|123|13|
|2028|$2073_{(7,14,15)}$|123|123|16|
|2029|$2074_{(7,14,16)}$|123|123|15|
|2030|$2075_{(7,14,17)}$|123|123|16|
|2031|$2076_{(7,14,18)}$|123|123|13|
|2032|$2077_{(7,14,19)}$|123|123|22|
|2033|$2078_{(7,14,20)}$|123|123|22|
|2034|$2079_{(7,14,21)}$|12|12|12|
|2035|$2080_{(7,14,22)}$|123|123|60|
|2036|$2081_{(7,14,23)}$|123|123|61|
|2037|$2082_{(7,14,24)}$|123|123|62|
|2038|$2083_{(7,14,25)}$|123|123|15|
|2039|$2084_{(7,14,26)}$|123|123|13|
|2040|$2085_{(7,14,27)}$|123|123|22|
|2041|$2086_{(7,15,16)}$|123|123|15|
|2042|$2087_{(7,15,17)}$|123|123|13|
|2043|$2088_{(7,15,18)}$|123|123|16|
|2044|$2089_{(7,15,19)}$|123|123|22|
|2045|$2090_{(7,15,20)}$|123|123|22|
|2046|$2091_{(7,15,21)}$|123|123|22|
|2047|$2092_{(7,15,22)}$|123|123|60|
|2048|$2093_{(7,15,23)}$|123|123|60|
|2049|$2094_{(7,15,24)}$|123|123|61|
|2050|$2095_{(7,15,25)}$|123|123|15|
|2051|$2096_{(7,15,26)}$|123|123|13|
|2052|$2097_{(7,15,27)}$|123|123|13|
|2053|$2098_{(7,16,17)}$|123|123|6|
|2054|$2099_{(7,16,18)}$|123|123|6|
|2055|$2100_{(7,16,19)}$|123|123|7|
|2056|$2101_{(7,16,20)}$|123|123|19|
|2057|$2102_{(7,16,21)}$|123|123|8|
|2058|$2103_{(7,16,22)}$|123|123|7|
|2059|$2104_{(7,16,23)}$|123|123|19|
|2060|$2105_{(7,16,24)}$|123|123|8|
|2061|$2106_{(7,16,25)}$|12|12|4|
|2062|$2107_{(7,16,26)}$|123|123|17|
|2063|$2108_{(7,16,27)}$|123|123|7|
|2064|$2109_{(7,17,18)}$|123|123|10|
|2065|$2110_{(7,17,19)}$|123|123|13|
|2066|$2111_{(7,17,20)}$|123|123|13|
|2067|$2112_{(7,17,21)}$|123|123|22|
|2068|$2113_{(7,17,22)}$|123|123|13|
|2069|$2114_{(7,17,23)}$|123|123|13|
|2070|$2115_{(7,17,24)}$|123|123|22|
|2071|$2116_{(7,17,25)}$|123|123|11|
|2072|$2117_{(7,17,26)}$|123|123|10|
|2073|$2118_{(7,17,27)}$|12|12|12|
|2074|$2119_{(7,18,19)}$|123|123|13|
|2075|$2120_{(7,18,20)}$|123|123|13|
|2076|$2121_{(7,18,21)}$|123|123|13|
|2077|$2122_{(7,18,22)}$|123|123|13|
|2078|$2123_{(7,18,23)}$|123|123|13|
|2079|$2124_{(7,18,24)}$|123|123|13|
|2080|$2125_{(7,18,25)}$|123|123|11|
|2081|$2126_{(7,18,26)}$|123|123|14|
|2082|$2127_{(7,18,27)}$|123|123|10|
|2083|$2128_{(7,19,20)}$|123|123|16|
|2084|$2129_{(7,19,21)}$|123|123|16|
|2085|$2130_{(7,19,22)}$|123|123|63|
|2086|$2131_{(7,19,23)}$|123|123|54|
|2087|$2132_{(7,19,24)}$|123|123|54|
|2088|$2133_{(7,19,25)}$|123|123|30|
|2089|$2134_{(7,19,26)}$|123|123|13|
|2090|$2135_{(7,19,27)}$|123|123|13|
|2091|$2136_{(7,20,21)}$|123|123|16|
|2092|$2137_{(7,20,22)}$|123|123|54|
|2093|$2138_{(7,20,23)}$|123|123|55|
|2094|$2139_{(7,20,24)}$|123|123|54|
|2095|$2140_{(7,20,25)}$|123|123|15|
|2096|$2141_{(7,20,26)}$|123|123|16|
|2097|$2142_{(7,20,27)}$|123|123|13|
|2098|$2143_{(7,21,22)}$|123|123|54|
|2099|$2144_{(7,21,23)}$|123|123|86|
|2100|$2145_{(7,21,24)}$|123|123|55|

</details>

<details>
<summary>Groups 2,101–2,250</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2101|$2146_{(7,21,25)}$|123|123|15|
|2102|$2147_{(7,21,26)}$|123|123|13|
|2103|$2148_{(7,21,27)}$|123|123|16|
|2104|$2149_{(7,22,23)}$|123|123|16|
|2105|$2150_{(7,22,24)}$|123|123|16|
|2106|$2151_{(7,22,25)}$|123|123|30|
|2107|$2152_{(7,22,26)}$|123|123|13|
|2108|$2153_{(7,22,27)}$|123|123|13|
|2109|$2154_{(7,23,24)}$|123|123|16|
|2110|$2155_{(7,23,25)}$|123|123|15|
|2111|$2156_{(7,23,26)}$|123|123|16|
|2112|$2157_{(7,23,27)}$|123|123|13|
|2113|$2158_{(7,24,25)}$|123|123|15|
|2114|$2159_{(7,24,26)}$|123|123|13|
|2115|$2160_{(7,24,27)}$|123|123|16|
|2116|$2161_{(7,25,26)}$|123|123|6|
|2117|$2162_{(7,25,27)}$|123|123|6|
|2118|$2163_{(7,26,27)}$|123|123|10|
|2119|$2164_{(8,9,10)}$|123|123|8|
|2120|$2165_{(8,9,11)}$|123|123|25|
|2121|$2166_{(8,9,12)}$|123|123|8|
|2122|$2167_{(8,9,13)}$|123|123|79|
|2123|$2168_{(8,9,14)}$|123|123|25|
|2124|$2169_{(8,9,15)}$|123|123|42|
|2125|$2170_{(8,9,16)}$|123|123|23|
|2126|$2171_{(8,9,17)}$|123|123|24|
|2127|$2172_{(8,9,18)}$|123|123|6|
|2128|$2173_{(8,9,19)}$|123|123|28|
|2129|$2174_{(8,9,20)}$|123|123|29|
|2130|$2175_{(8,9,21)}$|123|123|8|
|2131|$2176_{(8,9,22)}$|123|123|80|
|2132|$2177_{(8,9,23)}$|123|123|29|
|2133|$2178_{(8,9,24)}$|123|123|42|
|2134|$2179_{(8,9,25)}$|123|123|26|
|2135|$2180_{(8,9,26)}$|123|123|27|
|2136|$2181_{(8,9,27)}$|123|123|6|
|2137|$2182_{(8,10,11)}$|123|123|16|
|2138|$2183_{(8,10,12)}$|123|123|16|
|2139|$2184_{(8,10,13)}$|123|123|16|
|2140|$2185_{(8,10,14)}$|123|123|13|
|2141|$2186_{(8,10,15)}$|123|123|13|
|2142|$2187_{(8,10,16)}$|123|123|16|
|2143|$2188_{(8,10,17)}$|123|123|15|
|2144|$2189_{(8,10,18)}$|123|123|13|
|2145|$2190_{(8,10,19)}$|123|123|16|
|2146|$2191_{(8,10,20)}$|123|123|13|
|2147|$2192_{(8,10,21)}$|123|123|13|
|2148|$2193_{(8,10,22)}$|123|123|13|
|2149|$2194_{(8,10,23)}$|123|123|13|
|2150|$2195_{(8,10,24)}$|123|123|13|
|2151|$2196_{(8,10,25)}$|123|123|13|
|2152|$2197_{(8,10,26)}$|123|123|15|
|2153|$2198_{(8,10,27)}$|123|123|13|
|2154|$2199_{(8,11,12)}$|123|123|16|
|2155|$2200_{(8,11,13)}$|123|123|13|
|2156|$2201_{(8,11,14)}$|123|123|50|
|2157|$2202_{(8,11,15)}$|123|123|13|
|2158|$2203_{(8,11,16)}$|123|123|13|
|2159|$2204_{(8,11,17)}$|123|123|30|
|2160|$2205_{(8,11,18)}$|123|123|13|
|2161|$2206_{(8,11,19)}$|123|123|43|
|2162|$2207_{(8,11,20)}$|123|123|10|
|2163|$2208_{(8,11,21)}$|123|123|13|
|2164|$2209_{(8,11,22)}$|123|123|43|
|2165|$2210_{(8,11,23)}$|123|123|14|
|2166|$2211_{(8,11,24)}$|123|123|13|
|2167|$2212_{(8,11,25)}$|123|123|43|
|2168|$2213_{(8,11,26)}$|123|123|11|
|2169|$2214_{(8,11,27)}$|123|123|13|
|2170|$2215_{(8,12,13)}$|123|123|13|
|2171|$2216_{(8,12,14)}$|123|123|13|
|2172|$2217_{(8,12,15)}$|123|123|16|
|2173|$2218_{(8,12,16)}$|123|123|13|
|2174|$2219_{(8,12,17)}$|123|123|15|
|2175|$2220_{(8,12,18)}$|123|123|16|
|2176|$2221_{(8,12,19)}$|123|123|13|
|2177|$2222_{(8,12,20)}$|123|123|13|
|2178|$2223_{(8,12,21)}$|123|123|16|
|2179|$2224_{(8,12,22)}$|123|123|13|
|2180|$2225_{(8,12,23)}$|123|123|13|
|2181|$2226_{(8,12,24)}$|123|123|13|
|2182|$2227_{(8,12,25)}$|123|123|13|
|2183|$2228_{(8,12,26)}$|123|123|15|
|2184|$2229_{(8,12,27)}$|123|123|13|
|2185|$2230_{(8,13,14)}$|123|123|16|
|2186|$2231_{(8,13,15)}$|123|123|16|
|2187|$2232_{(8,13,16)}$|123|123|16|
|2188|$2233_{(8,13,17)}$|123|123|15|
|2189|$2234_{(8,13,18)}$|123|123|51|
|2190|$2235_{(8,13,19)}$|123|123|22|
|2191|$2236_{(8,13,20)}$|123|123|22|
|2192|$2237_{(8,13,21)}$|123|123|22|
|2193|$2238_{(8,13,22)}$|123|123|61|
|2194|$2239_{(8,13,23)}$|123|123|60|
|2195|$2240_{(8,13,24)}$|123|123|60|
|2196|$2241_{(8,13,25)}$|123|123|13|
|2197|$2242_{(8,13,26)}$|123|123|15|
|2198|$2243_{(8,13,27)}$|123|123|51|
|2199|$2244_{(8,14,15)}$|123|123|16|
|2200|$2245_{(8,14,16)}$|123|123|13|
|2201|$2246_{(8,14,17)}$|123|123|30|
|2202|$2247_{(8,14,18)}$|123|123|13|
|2203|$2248_{(8,14,19)}$|123|123|44|
|2204|$2249_{(8,14,20)}$|12|12|12|
|2205|$2250_{(8,14,21)}$|123|123|22|
|2206|$2251_{(8,14,22)}$|123|123|81|
|2207|$2252_{(8,14,23)}$|123|123|58|
|2208|$2253_{(8,14,24)}$|123|123|60|
|2209|$2254_{(8,14,25)}$|123|123|43|
|2210|$2255_{(8,14,26)}$|123|123|11|
|2211|$2256_{(8,14,27)}$|123|123|13|
|2212|$2257_{(8,15,16)}$|123|123|13|
|2213|$2258_{(8,15,17)}$|123|123|15|
|2214|$2259_{(8,15,18)}$|123|123|82|
|2215|$2260_{(8,15,19)}$|123|123|22|
|2216|$2261_{(8,15,20)}$|123|123|22|
|2217|$2262_{(8,15,21)}$|123|123|22|
|2218|$2263_{(8,15,22)}$|123|123|60|
|2219|$2264_{(8,15,23)}$|123|123|60|
|2220|$2265_{(8,15,24)}$|123|123|61|
|2221|$2266_{(8,15,25)}$|123|123|13|
|2222|$2267_{(8,15,26)}$|123|123|15|
|2223|$2268_{(8,15,27)}$|123|123|74|
|2224|$2269_{(8,16,17)}$|123|123|30|
|2225|$2270_{(8,16,18)}$|123|123|31|
|2226|$2271_{(8,16,19)}$|123|123|13|
|2227|$2272_{(8,16,20)}$|123|123|13|
|2228|$2273_{(8,16,21)}$|123|123|13|
|2229|$2274_{(8,16,22)}$|123|123|13|
|2230|$2275_{(8,16,23)}$|123|123|13|
|2231|$2276_{(8,16,24)}$|123|123|13|
|2232|$2277_{(8,16,25)}$|123|123|10|
|2233|$2278_{(8,16,26)}$|123|123|11|
|2234|$2279_{(8,16,27)}$|123|123|32|
|2235|$2280_{(8,17,18)}$|123|123|6|
|2236|$2281_{(8,17,19)}$|123|123|42|
|2237|$2282_{(8,17,20)}$|123|123|7|
|2238|$2283_{(8,17,21)}$|123|123|8|
|2239|$2284_{(8,17,22)}$|123|123|42|
|2240|$2285_{(8,17,23)}$|123|123|7|
|2241|$2286_{(8,17,24)}$|123|123|8|
|2242|$2287_{(8,17,25)}$|123|123|40|
|2243|$2288_{(8,17,26)}$|12|12|4|
|2244|$2289_{(8,17,27)}$|123|123|7|
|2245|$2290_{(8,18,19)}$|123|123|13|
|2246|$2291_{(8,18,20)}$|123|123|13|
|2247|$2292_{(8,18,21)}$|123|123|13|
|2248|$2293_{(8,18,22)}$|123|123|83|
|2249|$2294_{(8,18,23)}$|123|123|13|
|2250|$2295_{(8,18,24)}$|123|123|43|

</details>

<details>
<summary>Groups 2,251–2,400</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2251|$2296_{(8,18,25)}$|123|123|32|
|2252|$2297_{(8,18,26)}$|123|123|11|
|2253|$2298_{(8,18,27)}$|123|123|10|
|2254|$2299_{(8,19,20)}$|123|123|49|
|2255|$2300_{(8,19,21)}$|123|123|16|
|2256|$2301_{(8,19,22)}$|123|123|55|
|2257|$2302_{(8,19,23)}$|123|123|84|
|2258|$2303_{(8,19,24)}$|123|123|54|
|2259|$2304_{(8,19,25)}$|123|123|16|
|2260|$2305_{(8,19,26)}$|123|123|66|
|2261|$2306_{(8,19,27)}$|123|123|13|
|2262|$2307_{(8,20,21)}$|123|123|16|
|2263|$2308_{(8,20,22)}$|123|123|76|
|2264|$2309_{(8,20,23)}$|123|123|63|
|2265|$2310_{(8,20,24)}$|123|123|54|
|2266|$2311_{(8,20,25)}$|123|123|36|
|2267|$2312_{(8,20,26)}$|123|123|30|
|2268|$2313_{(8,20,27)}$|123|123|13|
|2269|$2314_{(8,21,22)}$|123|123|54|
|2270|$2315_{(8,21,23)}$|123|123|54|
|2271|$2316_{(8,21,24)}$|123|123|55|
|2272|$2317_{(8,21,25)}$|123|123|13|
|2273|$2318_{(8,21,26)}$|123|123|15|
|2274|$2319_{(8,21,27)}$|123|123|16|
|2275|$2320_{(8,22,23)}$|123|123|49|
|2276|$2321_{(8,22,24)}$|123|123|16|
|2277|$2322_{(8,22,25)}$|123|123|16|
|2278|$2323_{(8,22,26)}$|123|123|66|
|2279|$2324_{(8,22,27)}$|123|123|51|
|2280|$2325_{(8,23,24)}$|123|123|16|
|2281|$2326_{(8,23,25)}$|123|123|36|
|2282|$2327_{(8,23,26)}$|123|123|30|
|2283|$2328_{(8,23,27)}$|123|123|13|
|2284|$2329_{(8,24,25)}$|123|123|13|
|2285|$2330_{(8,24,26)}$|123|123|15|
|2286|$2331_{(8,24,27)}$|123|123|82|
|2287|$2332_{(8,25,26)}$|123|123|47|
|2288|$2333_{(8,25,27)}$|123|123|31|
|2289|$2334_{(8,26,27)}$|123|123|6|
|2290|$2335_{(9,10,11)}$|123|123|16|
|2291|$2336_{(9,10,12)}$|123|123|16|
|2292|$2337_{(9,10,13)}$|123|123|16|
|2293|$2339_{(9,10,15)}$|123|123|13|
|2294|$2340_{(9,10,16)}$|123|123|16|
|2295|$2341_{(9,10,17)}$|123|123|13|
|2296|$2344_{(9,10,20)}$|123|123|13|
|2297|$2345_{(9,10,21)}$|123|123|13|
|2298|$2346_{(9,10,22)}$|123|123|13|
|2299|$2348_{(9,10,24)}$|123|123|13|
|2300|$2349_{(9,10,25)}$|123|123|13|
|2301|$2350_{(9,10,26)}$|123|123|13|
|2302|$2352_{(9,11,12)}$|123|123|16|
|2303|$2353_{(9,11,13)}$|123|123|13|
|2304|$2354_{(9,11,14)}$|123|123|16|
|2305|$2355_{(9,11,15)}$|123|123|20|
|2306|$2356_{(9,11,16)}$|123|123|13|
|2307|$2357_{(9,11,17)}$|123|123|16|
|2308|$2358_{(9,11,18)}$|123|123|15|
|2309|$2359_{(9,11,19)}$|123|123|22|
|2310|$2360_{(9,11,20)}$|123|123|61|
|2311|$2361_{(9,11,21)}$|123|123|13|
|2312|$2362_{(9,11,22)}$|123|123|22|
|2313|$2363_{(9,11,23)}$|123|123|60|
|2314|$2364_{(9,11,24)}$|123|123|20|
|2315|$2365_{(9,11,25)}$|123|123|22|
|2316|$2366_{(9,11,26)}$|123|123|60|
|2317|$2367_{(9,11,27)}$|123|123|15|
|2318|$2368_{(9,12,13)}$|123|123|13|
|2319|$2369_{(9,12,14)}$|123|123|13|
|2320|$2370_{(9,12,15)}$|123|123|50|
|2321|$2371_{(9,12,16)}$|123|123|13|
|2322|$2372_{(9,12,17)}$|123|123|13|
|2323|$2373_{(9,12,18)}$|123|123|30|
|2324|$2374_{(9,12,19)}$|123|123|13|
|2325|$2375_{(9,12,20)}$|123|123|13|
|2326|$2376_{(9,12,21)}$|123|123|10|
|2327|$2377_{(9,12,22)}$|123|123|13|
|2328|$2378_{(9,12,23)}$|123|123|13|
|2329|$2379_{(9,12,24)}$|123|123|14|
|2330|$2380_{(9,12,25)}$|123|123|13|
|2331|$2381_{(9,12,26)}$|123|123|13|
|2332|$2382_{(9,12,27)}$|123|123|11|
|2333|$2383_{(9,13,14)}$|123|123|16|
|2334|$2384_{(9,13,15)}$|123|123|16|
|2335|$2385_{(9,13,16)}$|123|123|16|
|2336|$2386_{(9,13,17)}$|123|123|20|
|2337|$2387_{(9,13,18)}$|123|123|15|
|2338|$2388_{(9,13,19)}$|123|123|22|
|2339|$2389_{(9,13,20)}$|123|123|22|
|2340|$2390_{(9,13,21)}$|123|123|22|
|2341|$2391_{(9,13,22)}$|123|123|61|
|2342|$2392_{(9,13,23)}$|123|123|60|
|2343|$2393_{(9,13,24)}$|123|123|60|
|2344|$2394_{(9,13,25)}$|123|123|13|
|2345|$2395_{(9,13,26)}$|123|123|20|
|2346|$2396_{(9,13,27)}$|123|123|15|
|2347|$2397_{(9,14,15)}$|123|123|16|
|2348|$2398_{(9,14,16)}$|123|123|13|
|2349|$2399_{(9,14,17)}$|123|123|16|
|2350|$2401_{(9,14,19)}$|12|12|12|
|2351|$2402_{(9,14,20)}$|123|123|62|
|2352|$2403_{(9,14,21)}$|123|123|22|
|2353|$2404_{(9,14,22)}$|123|123|62|
|2354|$2406_{(9,14,24)}$|123|123|60|
|2355|$2407_{(9,14,25)}$|123|123|22|
|2356|$2408_{(9,14,26)}$|123|123|60|
|2357|$2410_{(9,15,16)}$|123|123|13|
|2358|$2411_{(9,15,17)}$|123|123|87|
|2359|$2412_{(9,15,18)}$|123|123|30|
|2360|$2413_{(9,15,19)}$|123|123|22|
|2361|$2414_{(9,15,20)}$|123|123|88|
|2362|$2415_{(9,15,21)}$|12|12|12|
|2363|$2416_{(9,15,22)}$|123|123|60|
|2364|$2417_{(9,15,23)}$|123|123|60|
|2365|$2418_{(9,15,24)}$|123|123|58|
|2366|$2419_{(9,15,25)}$|123|123|13|
|2367|$2420_{(9,15,26)}$|123|123|87|
|2368|$2421_{(9,15,27)}$|123|123|11|
|2369|$2422_{(9,16,17)}$|123|123|50|
|2370|$2423_{(9,16,18)}$|123|123|30|
|2371|$2424_{(9,16,19)}$|123|123|13|
|2372|$2425_{(9,16,20)}$|123|123|13|
|2373|$2426_{(9,16,21)}$|123|123|13|
|2374|$2427_{(9,16,22)}$|123|123|13|
|2375|$2428_{(9,16,23)}$|123|123|13|
|2376|$2429_{(9,16,24)}$|123|123|13|
|2377|$2430_{(9,16,25)}$|123|123|10|
|2378|$2431_{(9,16,26)}$|123|123|14|
|2379|$2432_{(9,16,27)}$|123|123|11|
|2380|$2433_{(9,17,18)}$|123|123|30|
|2381|$2434_{(9,17,19)}$|123|123|22|
|2382|$2435_{(9,17,20)}$|123|123|60|
|2383|$2436_{(9,17,21)}$|123|123|13|
|2384|$2437_{(9,17,22)}$|123|123|88|
|2385|$2438_{(9,17,23)}$|123|123|60|
|2386|$2439_{(9,17,24)}$|123|123|87|
|2387|$2440_{(9,17,25)}$|12|12|12|
|2388|$2441_{(9,17,26)}$|123|123|58|
|2389|$2442_{(9,17,27)}$|123|123|11|
|2390|$2444_{(9,18,20)}$|123|123|8|
|2391|$2445_{(9,18,21)}$|123|123|7|
|2392|$2446_{(9,18,22)}$|123|123|8|
|2393|$2448_{(9,18,24)}$|123|123|7|
|2394|$2449_{(9,18,25)}$|123|123|7|
|2395|$2450_{(9,18,26)}$|123|123|7|
|2396|$2451_{(9,18,27)}$|12|12|4|
|2397|$2452_{(9,19,20)}$|123|123|55|
|2398|$2453_{(9,19,21)}$|123|123|16|
|2399|$2454_{(9,19,22)}$|123|123|55|
|2400|$2456_{(9,19,24)}$|123|123|54|

</details>

<details>
<summary>Groups 2,401–2,550</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2401|$2457_{(9,19,25)}$|123|123|16|
|2402|$2458_{(9,19,26)}$|123|123|54|
|2403|$2460_{(9,20,21)}$|123|123|16|
|2404|$2461_{(9,20,22)}$|123|123|89|
|2405|$2462_{(9,20,23)}$|123|123|55|
|2406|$2463_{(9,20,24)}$|123|123|90|
|2407|$2464_{(9,20,25)}$|123|123|64|
|2408|$2465_{(9,20,26)}$|123|123|16|
|2409|$2466_{(9,20,27)}$|123|123|15|
|2410|$2467_{(9,21,22)}$|123|123|54|
|2411|$2468_{(9,21,23)}$|123|123|54|
|2412|$2469_{(9,21,24)}$|123|123|63|
|2413|$2470_{(9,21,25)}$|123|123|13|
|2414|$2471_{(9,21,26)}$|123|123|13|
|2415|$2472_{(9,21,27)}$|123|123|30|
|2416|$2473_{(9,22,23)}$|123|123|55|
|2417|$2474_{(9,22,24)}$|123|123|16|
|2418|$2475_{(9,22,25)}$|123|123|16|
|2419|$2476_{(9,22,26)}$|123|123|90|
|2420|$2477_{(9,22,27)}$|123|123|15|
|2421|$2478_{(9,23,24)}$|123|123|16|
|2422|$2479_{(9,23,25)}$|123|123|64|
|2423|$2480_{(9,23,26)}$|123|123|16|
|2424|$2482_{(9,24,25)}$|123|123|13|
|2425|$2483_{(9,24,26)}$|123|123|87|
|2426|$2484_{(9,24,27)}$|123|123|30|
|2427|$2485_{(9,25,26)}$|123|123|63|
|2428|$2486_{(9,25,27)}$|123|123|30|
|2429|$2487_{(9,26,27)}$|123|123|30|
|2430|$2488_{(10,11,12)}$|12|13|4|
|2431|$2489_{(10,11,13)}$|123|123|5|
|2432|$2490_{(10,11,14)}$|123|123|6|
|2433|$2491_{(10,11,15)}$|123|123|7|
|2434|$2492_{(10,11,16)}$|123|123|5|
|2435|$2493_{(10,11,17)}$|123|123|6|
|2436|$2494_{(10,11,18)}$|123|123|7|
|2437|$2495_{(10,11,19)}$|123|123|5|
|2438|$2496_{(10,11,20)}$|123|123|6|
|2439|$2497_{(10,11,21)}$|123|123|7|
|2440|$2498_{(10,11,22)}$|123|123|8|
|2441|$2499_{(10,11,23)}$|123|123|8|
|2442|$2500_{(10,11,24)}$|123|123|8|
|2443|$2501_{(10,11,25)}$|123|123|8|
|2444|$2502_{(10,11,26)}$|123|123|8|
|2445|$2503_{(10,11,27)}$|123|123|8|
|2446|$2504_{(10,12,13)}$|123|123|5|
|2447|$2505_{(10,12,14)}$|123|123|9|
|2448|$2506_{(10,12,15)}$|123|123|6|
|2449|$2507_{(10,12,16)}$|123|123|5|
|2450|$2508_{(10,12,17)}$|123|123|9|
|2451|$2509_{(10,12,18)}$|123|123|6|
|2452|$2510_{(10,12,19)}$|123|123|5|
|2453|$2511_{(10,12,20)}$|123|123|9|
|2454|$2512_{(10,12,21)}$|123|123|6|
|2455|$2513_{(10,12,22)}$|123|123|8|
|2456|$2514_{(10,12,23)}$|123|123|8|
|2457|$2515_{(10,12,24)}$|123|123|8|
|2458|$2516_{(10,12,25)}$|123|123|8|
|2459|$2517_{(10,12,26)}$|123|123|8|
|2460|$2518_{(10,12,27)}$|123|123|8|
|2461|$2519_{(10,13,14)}$|123|123|6|
|2462|$2520_{(10,13,15)}$|123|123|6|
|2463|$2521_{(10,13,16)}$|12|12|4|
|2464|$2522_{(10,13,17)}$|123|123|7|
|2465|$2523_{(10,13,18)}$|123|123|7|
|2466|$2524_{(10,13,19)}$|123|123|5|
|2467|$2525_{(10,13,20)}$|123|123|8|
|2468|$2526_{(10,13,21)}$|123|123|8|
|2469|$2527_{(10,13,22)}$|123|123|6|
|2470|$2528_{(10,13,23)}$|123|123|8|
|2471|$2529_{(10,13,24)}$|123|123|8|
|2472|$2530_{(10,13,25)}$|123|123|7|
|2473|$2531_{(10,13,26)}$|123|123|8|
|2474|$2532_{(10,13,27)}$|123|123|8|
|2475|$2533_{(10,14,15)}$|123|123|10|
|2476|$2534_{(10,14,16)}$|123|123|11|
|2477|$2535_{(10,14,17)}$|123|123|10|
|2478|$2536_{(10,14,18)}$|12|12|12|
|2479|$2538_{(10,14,20)}$|123|123|13|
|2480|$2539_{(10,14,21)}$|123|123|13|
|2481|$2540_{(10,14,22)}$|123|123|13|
|2482|$2542_{(10,14,24)}$|123|123|13|
|2483|$2543_{(10,14,25)}$|123|123|13|
|2484|$2544_{(10,14,26)}$|123|123|13|
|2485|$2546_{(10,15,16)}$|123|123|11|
|2486|$2547_{(10,15,17)}$|123|123|14|
|2487|$2548_{(10,15,18)}$|123|123|10|
|2488|$2549_{(10,15,19)}$|123|123|15|
|2489|$2550_{(10,15,20)}$|123|123|13|
|2490|$2551_{(10,15,21)}$|123|123|13|
|2491|$2552_{(10,15,22)}$|123|123|13|
|2492|$2553_{(10,15,23)}$|123|123|13|
|2493|$2554_{(10,15,24)}$|123|123|16|
|2494|$2555_{(10,15,25)}$|123|123|13|
|2495|$2556_{(10,15,26)}$|123|123|13|
|2496|$2557_{(10,15,27)}$|123|123|13|
|2497|$2558_{(10,16,17)}$|123|123|6|
|2498|$2559_{(10,16,18)}$|123|123|6|
|2499|$2560_{(10,16,19)}$|123|123|5|
|2500|$2561_{(10,16,20)}$|123|123|8|
|2501|$2562_{(10,16,21)}$|123|123|8|
|2502|$2563_{(10,16,22)}$|123|123|9|
|2503|$2564_{(10,16,23)}$|123|123|8|
|2504|$2565_{(10,16,24)}$|123|123|8|
|2505|$2566_{(10,16,25)}$|123|123|6|
|2506|$2567_{(10,16,26)}$|123|123|8|
|2507|$2568_{(10,16,27)}$|123|123|8|
|2508|$2569_{(10,17,18)}$|123|123|10|
|2509|$2570_{(10,17,19)}$|123|123|15|
|2510|$2571_{(10,17,20)}$|123|123|13|
|2511|$2572_{(10,17,21)}$|123|123|13|
|2512|$2573_{(10,17,22)}$|123|123|13|
|2513|$2574_{(10,17,23)}$|123|123|13|
|2514|$2575_{(10,17,24)}$|123|123|13|
|2515|$2576_{(10,17,25)}$|123|123|13|
|2516|$2577_{(10,17,26)}$|123|123|16|
|2517|$2578_{(10,17,27)}$|123|123|13|
|2518|$2580_{(10,18,20)}$|123|123|13|
|2519|$2581_{(10,18,21)}$|123|123|13|
|2520|$2582_{(10,18,22)}$|123|123|13|
|2521|$2584_{(10,18,24)}$|123|123|13|
|2522|$2585_{(10,18,25)}$|123|123|13|
|2523|$2586_{(10,18,26)}$|123|123|13|
|2524|$2588_{(10,19,20)}$|123|123|6|
|2525|$2589_{(10,19,21)}$|123|123|6|
|2526|$2590_{(10,19,22)}$|123|123|6|
|2527|$2592_{(10,19,24)}$|123|123|8|
|2528|$2593_{(10,19,25)}$|123|123|6|
|2529|$2594_{(10,19,26)}$|123|123|8|
|2530|$2596_{(10,20,21)}$|123|123|10|
|2531|$2597_{(10,20,22)}$|123|123|13|
|2532|$2598_{(10,20,23)}$|123|123|16|
|2533|$2599_{(10,20,24)}$|123|123|13|
|2534|$2600_{(10,20,25)}$|123|123|13|
|2535|$2601_{(10,20,26)}$|123|123|16|
|2536|$2602_{(10,20,27)}$|123|123|13|
|2537|$2603_{(10,21,22)}$|123|123|13|
|2538|$2604_{(10,21,23)}$|123|123|13|
|2539|$2605_{(10,21,24)}$|123|123|16|
|2540|$2606_{(10,21,25)}$|123|123|13|
|2541|$2607_{(10,21,26)}$|123|123|13|
|2542|$2608_{(10,21,27)}$|123|123|16|
|2543|$2609_{(10,22,23)}$|123|123|16|
|2544|$2610_{(10,22,24)}$|123|123|16|
|2545|$2611_{(10,22,25)}$|123|123|10|
|2546|$2612_{(10,22,26)}$|123|123|13|
|2547|$2613_{(10,22,27)}$|123|123|13|
|2548|$2614_{(10,23,24)}$|123|123|16|
|2549|$2615_{(10,23,25)}$|123|123|13|
|2550|$2616_{(10,23,26)}$|123|123|16|

</details>

<details>
<summary>Groups 2,551–2,700</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2551|$2618_{(10,24,25)}$|123|123|13|
|2552|$2619_{(10,24,26)}$|123|123|13|
|2553|$2620_{(10,24,27)}$|123|123|16|
|2554|$2621_{(10,25,26)}$|123|123|16|
|2555|$2622_{(10,25,27)}$|123|123|16|
|2556|$2623_{(10,26,27)}$|123|123|16|
|2557|$2624_{(11,12,13)}$|123|123|23|
|2558|$2625_{(11,12,14)}$|123|123|5|
|2559|$2626_{(11,12,15)}$|123|123|6|
|2560|$2627_{(11,12,16)}$|123|123|23|
|2561|$2628_{(11,12,17)}$|123|123|5|
|2562|$2629_{(11,12,18)}$|123|123|6|
|2563|$2630_{(11,12,19)}$|123|123|23|
|2564|$2631_{(11,12,20)}$|123|123|5|
|2565|$2632_{(11,12,21)}$|123|123|6|
|2566|$2633_{(11,12,22)}$|123|123|8|
|2567|$2634_{(11,12,23)}$|123|123|8|
|2568|$2635_{(11,12,24)}$|123|123|8|
|2569|$2636_{(11,12,25)}$|123|123|8|
|2570|$2637_{(11,12,26)}$|123|123|8|
|2571|$2638_{(11,12,27)}$|123|123|8|
|2572|$2639_{(11,13,14)}$|123|123|30|
|2573|$2640_{(11,13,15)}$|123|123|31|
|2574|$2641_{(11,13,16)}$|123|123|10|
|2575|$2642_{(11,13,17)}$|123|123|11|
|2576|$2643_{(11,13,18)}$|123|123|32|
|2577|$2644_{(11,13,19)}$|123|123|13|
|2578|$2645_{(11,13,20)}$|123|123|15|
|2579|$2646_{(11,13,21)}$|123|123|13|
|2580|$2647_{(11,13,22)}$|123|123|16|
|2581|$2648_{(11,13,23)}$|123|123|13|
|2582|$2649_{(11,13,24)}$|123|123|13|
|2583|$2650_{(11,13,25)}$|123|123|13|
|2584|$2651_{(11,13,26)}$|123|123|13|
|2585|$2652_{(11,13,27)}$|123|123|13|
|2586|$2653_{(11,14,15)}$|123|123|6|
|2587|$2654_{(11,14,16)}$|123|123|7|
|2588|$2655_{(11,14,17)}$|12|12|4|
|2589|$2656_{(11,14,18)}$|123|123|7|
|2590|$2657_{(11,14,19)}$|123|123|8|
|2591|$2658_{(11,14,20)}$|123|123|5|
|2592|$2659_{(11,14,21)}$|123|123|8|
|2593|$2660_{(11,14,22)}$|123|123|8|
|2594|$2661_{(11,14,23)}$|123|123|6|
|2595|$2662_{(11,14,24)}$|123|123|8|
|2596|$2663_{(11,14,25)}$|123|123|8|
|2597|$2664_{(11,14,26)}$|123|123|7|
|2598|$2665_{(11,14,27)}$|123|123|8|
|2599|$2666_{(11,15,16)}$|123|123|32|
|2600|$2667_{(11,15,17)}$|123|123|11|
|2601|$2668_{(11,15,18)}$|123|123|33|
|2602|$2669_{(11,15,19)}$|123|123|13|
|2603|$2670_{(11,15,20)}$|123|123|15|
|2604|$2671_{(11,15,21)}$|123|123|13|
|2605|$2672_{(11,15,22)}$|123|123|13|
|2606|$2673_{(11,15,23)}$|123|123|13|
|2607|$2674_{(11,15,24)}$|123|123|16|
|2608|$2675_{(11,15,25)}$|123|123|13|
|2609|$2676_{(11,15,26)}$|123|123|13|
|2610|$2677_{(11,15,27)}$|123|123|35|
|2611|$2678_{(11,16,17)}$|123|123|30|
|2612|$2679_{(11,16,18)}$|123|123|31|
|2613|$2680_{(11,16,19)}$|123|123|13|
|2614|$2681_{(11,16,20)}$|123|123|15|
|2615|$2682_{(11,16,21)}$|123|123|13|
|2616|$2683_{(11,16,22)}$|123|123|13|
|2617|$2684_{(11,16,23)}$|123|123|13|
|2618|$2685_{(11,16,24)}$|123|123|13|
|2619|$2686_{(11,16,25)}$|123|123|16|
|2620|$2687_{(11,16,26)}$|123|123|13|
|2621|$2688_{(11,16,27)}$|123|123|13|
|2622|$2689_{(11,17,18)}$|123|123|6|
|2623|$2690_{(11,17,19)}$|123|123|8|
|2624|$2691_{(11,17,20)}$|123|123|5|
|2625|$2692_{(11,17,21)}$|123|123|8|
|2626|$2693_{(11,17,22)}$|123|123|8|
|2627|$2694_{(11,17,23)}$|123|123|9|
|2628|$2695_{(11,17,24)}$|123|123|8|
|2629|$2696_{(11,17,25)}$|123|123|8|
|2630|$2697_{(11,17,26)}$|123|123|6|
|2631|$2698_{(11,17,27)}$|123|123|8|
|2632|$2699_{(11,18,19)}$|123|123|13|
|2633|$2700_{(11,18,20)}$|123|123|15|
|2634|$2701_{(11,18,21)}$|123|123|13|
|2635|$2702_{(11,18,22)}$|123|123|13|
|2636|$2703_{(11,18,23)}$|123|123|13|
|2637|$2704_{(11,18,24)}$|123|123|39|
|2638|$2705_{(11,18,25)}$|123|123|13|
|2639|$2706_{(11,18,26)}$|123|123|13|
|2640|$2707_{(11,18,27)}$|123|123|16|
|2641|$2708_{(11,19,20)}$|123|123|91|
|2642|$2709_{(11,19,21)}$|123|123|31|
|2643|$2710_{(11,19,22)}$|123|123|16|
|2644|$2711_{(11,19,23)}$|123|123|20|
|2645|$2712_{(11,19,24)}$|123|123|13|
|2646|$2713_{(11,19,25)}$|123|123|16|
|2647|$2714_{(11,19,26)}$|123|123|20|
|2648|$2715_{(11,19,27)}$|123|123|13|
|2649|$2716_{(11,20,21)}$|123|123|6|
|2650|$2717_{(11,20,22)}$|123|123|92|
|2651|$2718_{(11,20,23)}$|123|123|6|
|2652|$2719_{(11,20,24)}$|123|123|8|
|2653|$2720_{(11,20,25)}$|123|123|92|
|2654|$2721_{(11,20,26)}$|123|123|6|
|2655|$2722_{(11,20,27)}$|123|123|8|
|2656|$2723_{(11,21,22)}$|123|123|13|
|2657|$2724_{(11,21,23)}$|123|123|13|
|2658|$2725_{(11,21,24)}$|123|123|16|
|2659|$2726_{(11,21,25)}$|123|123|13|
|2660|$2727_{(11,21,26)}$|123|123|13|
|2661|$2728_{(11,21,27)}$|123|123|16|
|2662|$2729_{(11,22,23)}$|123|123|93|
|2663|$2730_{(11,22,24)}$|123|123|16|
|2664|$2731_{(11,22,25)}$|123|123|16|
|2665|$2732_{(11,22,26)}$|123|123|20|
|2666|$2733_{(11,22,27)}$|123|123|13|
|2667|$2734_{(11,23,24)}$|123|123|16|
|2668|$2735_{(11,23,25)}$|123|123|94|
|2669|$2736_{(11,23,26)}$|123|123|10|
|2670|$2737_{(11,23,27)}$|123|123|13|
|2671|$2738_{(11,24,25)}$|123|123|13|
|2672|$2739_{(11,24,26)}$|123|123|13|
|2673|$2740_{(11,24,27)}$|123|123|45|
|2674|$2741_{(11,25,26)}$|123|123|93|
|2675|$2742_{(11,25,27)}$|123|123|16|
|2676|$2743_{(11,26,27)}$|123|123|16|
|2677|$2744_{(12,13,14)}$|123|123|50|
|2678|$2745_{(12,13,15)}$|123|123|30|
|2679|$2746_{(12,13,16)}$|123|123|10|
|2680|$2747_{(12,13,17)}$|123|123|14|
|2681|$2748_{(12,13,18)}$|123|123|11|
|2682|$2749_{(12,13,19)}$|123|123|13|
|2683|$2750_{(12,13,20)}$|123|123|13|
|2684|$2751_{(12,13,21)}$|123|123|15|
|2685|$2752_{(12,13,22)}$|123|123|16|
|2686|$2753_{(12,13,23)}$|123|123|13|
|2687|$2754_{(12,13,24)}$|123|123|13|
|2688|$2755_{(12,13,25)}$|123|123|13|
|2689|$2756_{(12,13,26)}$|123|123|13|
|2690|$2757_{(12,13,27)}$|123|123|13|
|2691|$2758_{(12,14,15)}$|123|123|30|
|2692|$2759_{(12,14,16)}$|12|12|12|
|2693|$2760_{(12,14,17)}$|123|123|10|
|2694|$2761_{(12,14,18)}$|123|123|11|
|2695|$2762_{(12,14,19)}$|123|123|13|
|2696|$2763_{(12,14,20)}$|123|123|13|
|2697|$2764_{(12,14,21)}$|123|123|15|
|2698|$2765_{(12,14,22)}$|123|123|13|
|2699|$2766_{(12,14,23)}$|123|123|16|
|2700|$2767_{(12,14,24)}$|123|123|13|

</details>

<details>
<summary>Groups 2,701–2,850</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2701|$2768_{(12,14,25)}$|123|123|22|
|2702|$2769_{(12,14,26)}$|123|123|13|
|2703|$2770_{(12,14,27)}$|123|123|13|
|2704|$2771_{(12,15,16)}$|123|123|7|
|2705|$2772_{(12,15,17)}$|123|123|7|
|2706|$2773_{(12,15,18)}$|12|12|4|
|2707|$2774_{(12,15,19)}$|123|123|8|
|2708|$2775_{(12,15,20)}$|123|123|8|
|2709|$2776_{(12,15,21)}$|123|123|5|
|2710|$2777_{(12,15,22)}$|123|123|8|
|2711|$2778_{(12,15,23)}$|123|123|8|
|2712|$2779_{(12,15,24)}$|123|123|6|
|2713|$2780_{(12,15,25)}$|123|123|8|
|2714|$2781_{(12,15,26)}$|123|123|8|
|2715|$2782_{(12,15,27)}$|123|123|7|
|2716|$2783_{(12,16,17)}$|123|123|50|
|2717|$2784_{(12,16,18)}$|123|123|30|
|2718|$2785_{(12,16,19)}$|123|123|13|
|2719|$2786_{(12,16,20)}$|123|123|13|
|2720|$2787_{(12,16,21)}$|123|123|15|
|2721|$2788_{(12,16,22)}$|123|123|13|
|2722|$2789_{(12,16,23)}$|123|123|57|
|2723|$2790_{(12,16,24)}$|123|123|13|
|2724|$2791_{(12,16,25)}$|123|123|16|
|2725|$2792_{(12,16,26)}$|123|123|13|
|2726|$2793_{(12,16,27)}$|123|123|13|
|2727|$2794_{(12,17,18)}$|123|123|30|
|2728|$2795_{(12,17,19)}$|123|123|13|
|2729|$2796_{(12,17,20)}$|123|123|13|
|2730|$2797_{(12,17,21)}$|123|123|15|
|2731|$2798_{(12,17,22)}$|123|123|13|
|2732|$2799_{(12,17,23)}$|123|123|13|
|2733|$2800_{(12,17,24)}$|123|123|13|
|2734|$2801_{(12,17,25)}$|123|123|13|
|2735|$2802_{(12,17,26)}$|123|123|16|
|2736|$2803_{(12,17,27)}$|123|123|13|
|2737|$2804_{(12,18,19)}$|123|123|8|
|2738|$2805_{(12,18,20)}$|123|123|8|
|2739|$2806_{(12,18,21)}$|123|123|5|
|2740|$2807_{(12,18,22)}$|123|123|8|
|2741|$2808_{(12,18,23)}$|123|123|8|
|2742|$2809_{(12,18,24)}$|123|123|9|
|2743|$2810_{(12,18,25)}$|123|123|8|
|2744|$2811_{(12,18,26)}$|123|123|8|
|2745|$2812_{(12,18,27)}$|123|123|6|
|2746|$2813_{(12,19,20)}$|123|123|95|
|2747|$2814_{(12,19,21)}$|123|123|30|
|2748|$2815_{(12,19,22)}$|123|123|16|
|2749|$2816_{(12,19,23)}$|123|123|39|
|2750|$2817_{(12,19,24)}$|123|123|13|
|2751|$2818_{(12,19,25)}$|123|123|16|
|2752|$2819_{(12,19,26)}$|123|123|39|
|2753|$2820_{(12,19,27)}$|123|123|13|
|2754|$2821_{(12,20,21)}$|123|123|30|
|2755|$2822_{(12,20,22)}$|123|123|35|
|2756|$2823_{(12,20,23)}$|123|123|16|
|2757|$2824_{(12,20,24)}$|123|123|13|
|2758|$2825_{(12,20,25)}$|123|123|35|
|2759|$2826_{(12,20,26)}$|123|123|16|
|2760|$2827_{(12,20,27)}$|123|123|13|
|2761|$2828_{(12,21,22)}$|123|123|8|
|2762|$2829_{(12,21,23)}$|123|123|8|
|2763|$2830_{(12,21,24)}$|123|123|6|
|2764|$2831_{(12,21,25)}$|123|123|8|
|2765|$2832_{(12,21,26)}$|123|123|8|
|2766|$2833_{(12,21,27)}$|123|123|6|
|2767|$2834_{(12,22,23)}$|123|123|96|
|2768|$2835_{(12,22,24)}$|123|123|16|
|2769|$2836_{(12,22,25)}$|123|123|16|
|2770|$2837_{(12,22,26)}$|123|123|39|
|2771|$2838_{(12,22,27)}$|123|123|13|
|2772|$2839_{(12,23,24)}$|123|123|16|
|2773|$2840_{(12,23,25)}$|123|123|46|
|2774|$2841_{(12,23,26)}$|123|123|16|
|2775|$2842_{(12,23,27)}$|123|123|13|
|2776|$2843_{(12,24,25)}$|123|123|13|
|2777|$2844_{(12,24,26)}$|123|123|13|
|2778|$2845_{(12,24,27)}$|123|123|10|
|2779|$2846_{(12,25,26)}$|123|123|96|
|2780|$2847_{(12,25,27)}$|123|123|16|
|2781|$2848_{(12,26,27)}$|123|123|16|
|2782|$2849_{(13,14,15)}$|12|13|4|
|2783|$2850_{(13,14,16)}$|123|123|5|
|2784|$2851_{(13,14,17)}$|123|123|6|
|2785|$2852_{(13,14,18)}$|123|123|7|
|2786|$2853_{(13,14,19)}$|123|123|8|
|2787|$2854_{(13,14,20)}$|123|123|8|
|2788|$2855_{(13,14,21)}$|123|123|8|
|2789|$2856_{(13,14,22)}$|123|123|5|
|2790|$2857_{(13,14,23)}$|123|123|6|
|2791|$2858_{(13,14,24)}$|123|123|7|
|2792|$2859_{(13,14,25)}$|123|123|8|
|2793|$2860_{(13,14,26)}$|123|123|8|
|2794|$2861_{(13,14,27)}$|123|123|8|
|2795|$2862_{(13,15,16)}$|123|123|5|
|2796|$2863_{(13,15,17)}$|123|123|9|
|2797|$2864_{(13,15,18)}$|123|123|6|
|2798|$2865_{(13,15,19)}$|123|123|8|
|2799|$2866_{(13,15,20)}$|123|123|8|
|2800|$2867_{(13,15,21)}$|123|123|8|
|2801|$2868_{(13,15,22)}$|123|123|5|
|2802|$2869_{(13,15,23)}$|123|123|9|
|2803|$2870_{(13,15,24)}$|123|123|6|
|2804|$2871_{(13,15,25)}$|123|123|8|
|2805|$2872_{(13,15,26)}$|123|123|8|
|2806|$2873_{(13,15,27)}$|123|123|8|
|2807|$2874_{(13,16,17)}$|123|123|6|
|2808|$2875_{(13,16,18)}$|123|123|6|
|2809|$2876_{(13,16,19)}$|123|123|23|
|2810|$2877_{(13,16,20)}$|123|123|8|
|2811|$2878_{(13,16,21)}$|123|123|8|
|2812|$2879_{(13,16,22)}$|123|123|5|
|2813|$2880_{(13,16,23)}$|123|123|8|
|2814|$2881_{(13,16,24)}$|123|123|8|
|2815|$2882_{(13,16,25)}$|123|123|6|
|2816|$2883_{(13,16,26)}$|123|123|8|
|2817|$2884_{(13,16,27)}$|123|123|8|
|2818|$2885_{(13,17,18)}$|123|123|33|
|2819|$2886_{(13,17,19)}$|123|123|13|
|2820|$2887_{(13,17,20)}$|123|123|13|
|2821|$2888_{(13,17,21)}$|123|123|13|
|2822|$2889_{(13,17,22)}$|123|123|15|
|2823|$2890_{(13,17,23)}$|123|123|13|
|2824|$2891_{(13,17,24)}$|123|123|13|
|2825|$2892_{(13,17,25)}$|123|123|13|
|2826|$2893_{(13,17,26)}$|123|123|16|
|2827|$2894_{(13,17,27)}$|123|123|35|
|2828|$2895_{(13,18,19)}$|123|123|13|
|2829|$2896_{(13,18,20)}$|123|123|13|
|2830|$2897_{(13,18,21)}$|123|123|13|
|2831|$2898_{(13,18,22)}$|123|123|15|
|2832|$2899_{(13,18,23)}$|123|123|13|
|2833|$2900_{(13,18,24)}$|123|123|13|
|2834|$2901_{(13,18,25)}$|123|123|13|
|2835|$2902_{(13,18,26)}$|123|123|39|
|2836|$2903_{(13,18,27)}$|123|123|16|
|2837|$2904_{(13,19,20)}$|123|123|16|
|2838|$2905_{(13,19,21)}$|123|123|16|
|2839|$2906_{(13,19,22)}$|123|123|91|
|2840|$2907_{(13,19,23)}$|123|123|20|
|2841|$2908_{(13,19,24)}$|123|123|20|
|2842|$2909_{(13,19,25)}$|123|123|31|
|2843|$2910_{(13,19,26)}$|123|123|13|
|2844|$2911_{(13,19,27)}$|123|123|13|
|2845|$2912_{(13,20,21)}$|123|123|16|
|2846|$2913_{(13,20,22)}$|123|123|97|
|2847|$2914_{(13,20,23)}$|123|123|93|
|2848|$2915_{(13,20,24)}$|123|123|20|
|2849|$2916_{(13,20,25)}$|123|123|13|
|2850|$2917_{(13,20,26)}$|123|123|16|

</details>

<details>
<summary>Groups 2,851–3,000</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2851|$2918_{(13,20,27)}$|123|123|13|
|2852|$2919_{(13,21,22)}$|123|123|97|
|2853|$2920_{(13,21,23)}$|123|123|20|
|2854|$2921_{(13,21,24)}$|123|123|93|
|2855|$2922_{(13,21,25)}$|123|123|13|
|2856|$2923_{(13,21,26)}$|123|123|13|
|2857|$2924_{(13,21,27)}$|123|123|16|
|2858|$2925_{(13,22,23)}$|123|123|6|
|2859|$2926_{(13,22,24)}$|123|123|6|
|2860|$2927_{(13,22,25)}$|123|123|6|
|2861|$2928_{(13,22,26)}$|123|123|8|
|2862|$2929_{(13,22,27)}$|123|123|8|
|2863|$2930_{(13,23,24)}$|123|123|10|
|2864|$2931_{(13,23,25)}$|123|123|13|
|2865|$2932_{(13,23,26)}$|123|123|16|
|2866|$2933_{(13,23,27)}$|123|123|13|
|2867|$2934_{(13,24,25)}$|123|123|13|
|2868|$2935_{(13,24,26)}$|123|123|13|
|2869|$2936_{(13,24,27)}$|123|123|16|
|2870|$2937_{(13,25,26)}$|123|123|16|
|2871|$2938_{(13,25,27)}$|123|123|16|
|2872|$2939_{(13,26,27)}$|123|123|45|
|2873|$2940_{(14,15,16)}$|123|123|23|
|2874|$2941_{(14,15,17)}$|123|123|5|
|2875|$2942_{(14,15,18)}$|123|123|6|
|2876|$2943_{(14,15,19)}$|123|123|8|
|2877|$2944_{(14,15,20)}$|123|123|8|
|2878|$2945_{(14,15,21)}$|123|123|8|
|2879|$2946_{(14,15,22)}$|123|123|23|
|2880|$2947_{(14,15,23)}$|123|123|5|
|2881|$2948_{(14,15,24)}$|123|123|6|
|2882|$2949_{(14,15,25)}$|123|123|8|
|2883|$2950_{(14,15,26)}$|123|123|8|
|2884|$2951_{(14,15,27)}$|123|123|8|
|2885|$2952_{(14,16,17)}$|123|123|30|
|2886|$2953_{(14,16,18)}$|123|123|31|
|2887|$2954_{(14,16,19)}$|123|123|13|
|2888|$2955_{(14,16,20)}$|123|123|13|
|2889|$2956_{(14,16,21)}$|123|123|67|
|2890|$2957_{(14,16,22)}$|123|123|13|
|2891|$2958_{(14,16,23)}$|123|123|15|
|2892|$2959_{(14,16,24)}$|123|123|13|
|2893|$2960_{(14,16,25)}$|123|123|16|
|2894|$2961_{(14,16,26)}$|123|123|13|
|2895|$2962_{(14,16,27)}$|123|123|13|
|2896|$2963_{(14,17,18)}$|123|123|6|
|2897|$2964_{(14,17,19)}$|123|123|8|
|2898|$2965_{(14,17,20)}$|123|123|23|
|2899|$2966_{(14,17,21)}$|123|123|8|
|2900|$2967_{(14,17,22)}$|123|123|8|
|2901|$2968_{(14,17,23)}$|123|123|5|
|2902|$2969_{(14,17,24)}$|123|123|8|
|2903|$2970_{(14,17,25)}$|123|123|8|
|2904|$2971_{(14,17,26)}$|123|123|6|
|2905|$2972_{(14,17,27)}$|123|123|8|
|2906|$2974_{(14,18,20)}$|123|123|13|
|2907|$2975_{(14,18,21)}$|123|123|13|
|2908|$2976_{(14,18,22)}$|123|123|13|
|2909|$2978_{(14,18,24)}$|123|123|13|
|2910|$2979_{(14,18,25)}$|123|123|13|
|2911|$2980_{(14,18,26)}$|123|123|13|
|2912|$2982_{(14,19,20)}$|123|123|93|
|2913|$2983_{(14,19,21)}$|123|123|16|
|2914|$2984_{(14,19,22)}$|123|123|93|
|2915|$2986_{(14,19,24)}$|123|123|20|
|2916|$2987_{(14,19,25)}$|123|123|16|
|2917|$2988_{(14,19,26)}$|123|123|20|
|2918|$2990_{(14,20,21)}$|123|123|16|
|2919|$2991_{(14,20,22)}$|123|123|98|
|2920|$2992_{(14,20,23)}$|123|123|91|
|2921|$2993_{(14,20,24)}$|123|123|20|
|2922|$2994_{(14,20,25)}$|123|123|94|
|2923|$2995_{(14,20,26)}$|123|123|31|
|2924|$2996_{(14,20,27)}$|123|123|13|
|2925|$2997_{(14,21,22)}$|123|123|20|
|2926|$2998_{(14,21,23)}$|123|123|97|
|2927|$2999_{(14,21,24)}$|123|123|93|
|2928|$3000_{(14,21,25)}$|123|123|67|
|2929|$3001_{(14,21,26)}$|123|123|13|
|2930|$3002_{(14,21,27)}$|123|123|16|
|2931|$3003_{(14,22,23)}$|123|123|91|
|2932|$3004_{(14,22,24)}$|123|123|31|
|2933|$3005_{(14,22,25)}$|123|123|16|
|2934|$3006_{(14,22,26)}$|123|123|20|
|2935|$3007_{(14,22,27)}$|123|123|13|
|2936|$3008_{(14,23,24)}$|123|123|6|
|2937|$3009_{(14,23,25)}$|123|123|92|
|2938|$3010_{(14,23,26)}$|123|123|6|
|2939|$3012_{(14,24,25)}$|123|123|13|
|2940|$3013_{(14,24,26)}$|123|123|13|
|2941|$3014_{(14,24,27)}$|123|123|16|
|2942|$3015_{(14,25,26)}$|123|123|93|
|2943|$3016_{(14,25,27)}$|123|123|16|
|2944|$3017_{(14,26,27)}$|123|123|16|
|2945|$3018_{(15,16,17)}$|123|123|50|
|2946|$3019_{(15,16,18)}$|123|123|30|
|2947|$3020_{(15,16,19)}$|123|123|13|
|2948|$3021_{(15,16,20)}$|123|123|13|
|2949|$3022_{(15,16,21)}$|123|123|13|
|2950|$3023_{(15,16,22)}$|123|123|13|
|2951|$3024_{(15,16,23)}$|123|123|13|
|2952|$3025_{(15,16,24)}$|123|123|15|
|2953|$3026_{(15,16,25)}$|123|123|16|
|2954|$3027_{(15,16,26)}$|123|123|13|
|2955|$3028_{(15,16,27)}$|123|123|13|
|2956|$3029_{(15,17,18)}$|123|123|72|
|2957|$3030_{(15,17,19)}$|123|123|13|
|2958|$3031_{(15,17,20)}$|123|123|13|
|2959|$3032_{(15,17,21)}$|123|123|13|
|2960|$3033_{(15,17,22)}$|123|123|13|
|2961|$3034_{(15,17,23)}$|123|123|13|
|2962|$3035_{(15,17,24)}$|123|123|15|
|2963|$3036_{(15,17,25)}$|123|123|13|
|2964|$3037_{(15,17,26)}$|123|123|16|
|2965|$3038_{(15,17,27)}$|123|123|74|
|2966|$3039_{(15,18,19)}$|123|123|8|
|2967|$3040_{(15,18,20)}$|123|123|79|
|2968|$3041_{(15,18,21)}$|123|123|23|
|2969|$3042_{(15,18,22)}$|123|123|8|
|2970|$3043_{(15,18,23)}$|123|123|8|
|2971|$3044_{(15,18,24)}$|123|123|5|
|2972|$3045_{(15,18,25)}$|123|123|8|
|2973|$3046_{(15,18,26)}$|123|123|42|
|2974|$3047_{(15,18,27)}$|123|123|6|
|2975|$3048_{(15,19,20)}$|123|123|96|
|2976|$3049_{(15,19,21)}$|123|123|16|
|2977|$3050_{(15,19,22)}$|123|123|93|
|2978|$3051_{(15,19,23)}$|123|123|99|
|2979|$3052_{(15,19,24)}$|123|123|97|
|2980|$3053_{(15,19,25)}$|123|123|16|
|2981|$3054_{(15,19,26)}$|123|123|39|
|2982|$3055_{(15,19,27)}$|123|123|13|
|2983|$3056_{(15,20,21)}$|123|123|16|
|2984|$3057_{(15,20,22)}$|123|123|100|
|2985|$3058_{(15,20,23)}$|123|123|93|
|2986|$3059_{(15,20,24)}$|123|123|97|
|2987|$3060_{(15,20,25)}$|123|123|35|
|2988|$3061_{(15,20,26)}$|123|123|16|
|2989|$3062_{(15,20,27)}$|123|123|51|
|2990|$3063_{(15,21,22)}$|123|123|20|
|2991|$3064_{(15,21,23)}$|123|123|20|
|2992|$3065_{(15,21,24)}$|123|123|91|
|2993|$3066_{(15,21,25)}$|123|123|13|
|2994|$3067_{(15,21,26)}$|123|123|13|
|2995|$3068_{(15,21,27)}$|123|123|31|
|2996|$3069_{(15,22,23)}$|123|123|95|
|2997|$3070_{(15,22,24)}$|123|123|30|
|2998|$3071_{(15,22,25)}$|123|123|16|
|2999|$3072_{(15,22,26)}$|123|123|39|
|3000|$3073_{(15,22,27)}$|123|123|13|

</details>

<details>
<summary>Groups 3,001–3,150</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3001|$3074_{(15,23,24)}$|123|123|30|
|3002|$3075_{(15,23,25)}$|123|123|35|
|3003|$3076_{(15,23,26)}$|123|123|16|
|3004|$3077_{(15,23,27)}$|123|123|13|
|3005|$3078_{(15,24,25)}$|123|123|8|
|3006|$3079_{(15,24,26)}$|123|123|8|
|3007|$3080_{(15,24,27)}$|123|123|6|
|3008|$3081_{(15,25,26)}$|123|123|96|
|3009|$3082_{(15,25,27)}$|123|123|16|
|3010|$3083_{(15,26,27)}$|123|123|82|
|3011|$3084_{(16,17,18)}$|12|13|4|
|3012|$3085_{(16,17,19)}$|123|123|8|
|3013|$3086_{(16,17,20)}$|123|123|8|
|3014|$3087_{(16,17,21)}$|123|123|8|
|3015|$3088_{(16,17,22)}$|123|123|8|
|3016|$3089_{(16,17,23)}$|123|123|8|
|3017|$3090_{(16,17,24)}$|123|123|8|
|3018|$3091_{(16,17,25)}$|123|123|5|
|3019|$3092_{(16,17,26)}$|123|123|6|
|3020|$3093_{(16,17,27)}$|123|123|7|
|3021|$3094_{(16,18,19)}$|123|123|8|
|3022|$3095_{(16,18,20)}$|123|123|8|
|3023|$3096_{(16,18,21)}$|123|123|8|
|3024|$3097_{(16,18,22)}$|123|123|8|
|3025|$3098_{(16,18,23)}$|123|123|8|
|3026|$3099_{(16,18,24)}$|123|123|8|
|3027|$3100_{(16,18,25)}$|123|123|5|
|3028|$3101_{(16,18,26)}$|123|123|9|
|3029|$3102_{(16,18,27)}$|123|123|6|
|3030|$3103_{(16,19,20)}$|123|123|16|
|3031|$3104_{(16,19,21)}$|123|123|16|
|3032|$3105_{(16,19,22)}$|123|123|95|
|3033|$3106_{(16,19,23)}$|123|123|39|
|3034|$3107_{(16,19,24)}$|123|123|39|
|3035|$3108_{(16,19,25)}$|123|123|30|
|3036|$3109_{(16,19,26)}$|123|123|13|
|3037|$3110_{(16,19,27)}$|123|123|13|
|3038|$3111_{(16,20,21)}$|123|123|16|
|3039|$3112_{(16,20,22)}$|123|123|39|
|3040|$3113_{(16,20,23)}$|123|123|96|
|3041|$3114_{(16,20,24)}$|123|123|39|
|3042|$3115_{(16,20,25)}$|123|123|15|
|3043|$3116_{(16,20,26)}$|123|123|16|
|3044|$3117_{(16,20,27)}$|123|123|13|
|3045|$3118_{(16,21,22)}$|123|123|39|
|3046|$3119_{(16,21,23)}$|123|123|101|
|3047|$3120_{(16,21,24)}$|123|123|96|
|3048|$3121_{(16,21,25)}$|123|123|15|
|3049|$3122_{(16,21,26)}$|123|123|13|
|3050|$3123_{(16,21,27)}$|123|123|16|
|3051|$3124_{(16,22,23)}$|123|123|16|
|3052|$3125_{(16,22,24)}$|123|123|16|
|3053|$3126_{(16,22,25)}$|123|123|30|
|3054|$3127_{(16,22,26)}$|123|123|13|
|3055|$3128_{(16,22,27)}$|123|123|13|
|3056|$3129_{(16,23,24)}$|123|123|16|
|3057|$3130_{(16,23,25)}$|123|123|15|
|3058|$3131_{(16,23,26)}$|123|123|16|
|3059|$3132_{(16,23,27)}$|123|123|13|
|3060|$3133_{(16,24,25)}$|123|123|15|
|3061|$3134_{(16,24,26)}$|123|123|13|
|3062|$3135_{(16,24,27)}$|123|123|16|
|3063|$3136_{(16,25,26)}$|123|123|6|
|3064|$3137_{(16,25,27)}$|123|123|6|
|3065|$3138_{(16,26,27)}$|123|123|10|
|3066|$3139_{(17,18,19)}$|123|123|8|
|3067|$3140_{(17,18,20)}$|123|123|8|
|3068|$3141_{(17,18,21)}$|123|123|8|
|3069|$3142_{(17,18,22)}$|123|123|79|
|3070|$3143_{(17,18,23)}$|123|123|8|
|3071|$3144_{(17,18,24)}$|123|123|42|
|3072|$3145_{(17,18,25)}$|123|123|23|
|3073|$3146_{(17,18,26)}$|123|123|5|
|3074|$3147_{(17,18,27)}$|123|123|6|
|3075|$3148_{(17,19,20)}$|123|123|93|
|3076|$3149_{(17,19,21)}$|123|123|16|
|3077|$3150_{(17,19,22)}$|123|123|96|
|3078|$3151_{(17,19,23)}$|123|123|99|
|3079|$3152_{(17,19,24)}$|123|123|39|
|3080|$3153_{(17,19,25)}$|123|123|16|
|3081|$3154_{(17,19,26)}$|123|123|97|
|3082|$3155_{(17,19,27)}$|123|123|13|
|3083|$3156_{(17,20,21)}$|123|123|16|
|3084|$3157_{(17,20,22)}$|123|123|102|
|3085|$3158_{(17,20,23)}$|123|123|95|
|3086|$3159_{(17,20,24)}$|123|123|39|
|3087|$3160_{(17,20,25)}$|123|123|94|
|3088|$3161_{(17,20,26)}$|123|123|30|
|3089|$3162_{(17,20,27)}$|123|123|13|
|3090|$3163_{(17,21,22)}$|123|123|39|
|3091|$3164_{(17,21,23)}$|123|123|39|
|3092|$3165_{(17,21,24)}$|123|123|96|
|3093|$3166_{(17,21,25)}$|123|123|13|
|3094|$3167_{(17,21,26)}$|123|123|15|
|3095|$3168_{(17,21,27)}$|123|123|16|
|3096|$3169_{(17,22,23)}$|123|123|93|
|3097|$3170_{(17,22,24)}$|123|123|16|
|3098|$3171_{(17,22,25)}$|123|123|16|
|3099|$3172_{(17,22,26)}$|123|123|97|
|3100|$3173_{(17,22,27)}$|123|123|51|
|3101|$3174_{(17,23,24)}$|123|123|16|
|3102|$3175_{(17,23,25)}$|123|123|94|
|3103|$3176_{(17,23,26)}$|123|123|30|
|3104|$3177_{(17,23,27)}$|123|123|13|
|3105|$3178_{(17,24,25)}$|123|123|13|
|3106|$3179_{(17,24,26)}$|123|123|15|
|3107|$3180_{(17,24,27)}$|123|123|82|
|3108|$3181_{(17,25,26)}$|123|123|91|
|3109|$3182_{(17,25,27)}$|123|123|31|
|3110|$3183_{(17,26,27)}$|123|123|6|
|3111|$3184_{(18,19,20)}$|123|123|96|
|3112|$3185_{(18,19,21)}$|123|123|16|
|3113|$3186_{(18,19,22)}$|123|123|96|
|3114|$3187_{(18,19,23)}$|12|12|103|
|3115|$3188_{(18,19,24)}$|123|123|39|
|3116|$3189_{(18,19,25)}$|123|123|16|
|3117|$3190_{(18,19,26)}$|123|123|39|
|3118|$3192_{(18,20,21)}$|123|123|16|
|3119|$3193_{(18,20,22)}$|123|123|104|
|3120|$3194_{(18,20,23)}$|123|123|96|
|3121|$3195_{(18,20,24)}$|123|123|99|
|3122|$3196_{(18,20,25)}$|123|123|35|
|3123|$3197_{(18,20,26)}$|123|123|16|
|3124|$3198_{(18,20,27)}$|123|123|15|
|3125|$3199_{(18,21,22)}$|123|123|39|
|3126|$3200_{(18,21,23)}$|123|123|39|
|3127|$3201_{(18,21,24)}$|123|123|95|
|3128|$3202_{(18,21,25)}$|123|123|13|
|3129|$3203_{(18,21,26)}$|123|123|13|
|3130|$3204_{(18,21,27)}$|123|123|30|
|3131|$3205_{(18,22,23)}$|123|123|96|
|3132|$3206_{(18,22,24)}$|123|123|16|
|3133|$3207_{(18,22,25)}$|123|123|16|
|3134|$3208_{(18,22,26)}$|123|123|99|
|3135|$3209_{(18,22,27)}$|123|123|15|
|3136|$3210_{(18,23,24)}$|123|123|16|
|3137|$3211_{(18,23,25)}$|123|123|35|
|3138|$3212_{(18,23,26)}$|123|123|16|
|3139|$3214_{(18,24,25)}$|123|123|13|
|3140|$3215_{(18,24,26)}$|123|123|87|
|3141|$3216_{(18,24,27)}$|123|123|30|
|3142|$3217_{(18,25,26)}$|123|123|95|
|3143|$3218_{(18,25,27)}$|123|123|30|
|3144|$3219_{(18,26,27)}$|123|123|30|
|3145|$3220_{(19,20,21)}$|12|13|4|
|3146|$3221_{(19,20,22)}$|123|123|5|
|3147|$3222_{(19,20,23)}$|123|123|6|
|3148|$3223_{(19,20,24)}$|123|123|7|
|3149|$3224_{(19,20,25)}$|123|123|5|
|3150|$3225_{(19,20,26)}$|123|123|6|

</details>

<details>
<summary>Groups 3,151–3,300</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3151|$3226_{(19,20,27)}$|123|123|7|
|3152|$3227_{(19,21,22)}$|123|123|5|
|3153|$3228_{(19,21,23)}$|123|123|9|
|3154|$3229_{(19,21,24)}$|123|123|6|
|3155|$3230_{(19,21,25)}$|123|123|5|
|3156|$3231_{(19,21,26)}$|123|123|9|
|3157|$3232_{(19,21,27)}$|123|123|6|
|3158|$3233_{(19,22,23)}$|123|123|6|
|3159|$3234_{(19,22,24)}$|123|123|6|
|3160|$3235_{(19,22,25)}$|12|12|4|
|3161|$3236_{(19,22,26)}$|123|123|7|
|3162|$3237_{(19,22,27)}$|123|123|7|
|3163|$3238_{(19,23,24)}$|123|123|10|
|3164|$3239_{(19,23,25)}$|123|123|11|
|3165|$3240_{(19,23,26)}$|123|123|10|
|3166|$3241_{(19,23,27)}$|12|12|12|
|3167|$3242_{(19,24,25)}$|123|123|11|
|3168|$3243_{(19,24,26)}$|123|123|14|
|3169|$3244_{(19,24,27)}$|123|123|10|
|3170|$3245_{(19,25,26)}$|123|123|6|
|3171|$3246_{(19,25,27)}$|123|123|6|
|3172|$3247_{(19,26,27)}$|123|123|10|
|3173|$3248_{(20,21,22)}$|123|123|23|
|3174|$3249_{(20,21,23)}$|123|123|5|
|3175|$3250_{(20,21,24)}$|123|123|6|
|3176|$3251_{(20,21,25)}$|123|123|23|
|3177|$3252_{(20,21,26)}$|123|123|5|
|3178|$3253_{(20,21,27)}$|123|123|6|
|3179|$3254_{(20,22,23)}$|123|123|30|
|3180|$3255_{(20,22,24)}$|123|123|31|
|3181|$3256_{(20,22,25)}$|123|123|10|
|3182|$3257_{(20,22,26)}$|123|123|11|
|3183|$3258_{(20,22,27)}$|123|123|32|
|3184|$3259_{(20,23,24)}$|123|123|6|
|3185|$3260_{(20,23,25)}$|123|123|7|
|3186|$3261_{(20,23,26)}$|12|12|4|
|3187|$3262_{(20,23,27)}$|123|123|7|
|3188|$3263_{(20,24,25)}$|123|123|32|
|3189|$3264_{(20,24,26)}$|123|123|11|
|3190|$3265_{(20,24,27)}$|123|123|33|
|3191|$3266_{(20,25,26)}$|123|123|30|
|3192|$3267_{(20,25,27)}$|123|123|31|
|3193|$3268_{(20,26,27)}$|123|123|6|
|3194|$3269_{(21,22,23)}$|123|123|50|
|3195|$3270_{(21,22,24)}$|123|123|30|
|3196|$3271_{(21,22,25)}$|123|123|10|
|3197|$3272_{(21,22,26)}$|123|123|14|
|3198|$3273_{(21,22,27)}$|123|123|11|
|3199|$3274_{(21,23,24)}$|123|123|30|
|3200|$3275_{(21,23,25)}$|12|12|12|
|3201|$3276_{(21,23,26)}$|123|123|10|
|3202|$3277_{(21,23,27)}$|123|123|11|
|3203|$3278_{(21,24,25)}$|123|123|7|
|3204|$3279_{(21,24,26)}$|123|123|7|
|3205|$3280_{(21,24,27)}$|12|12|4|
|3206|$3281_{(21,25,26)}$|123|123|50|
|3207|$3282_{(21,25,27)}$|123|123|30|
|3208|$3283_{(21,26,27)}$|123|123|30|
|3209|$3284_{(22,23,24)}$|12|13|4|
|3210|$3285_{(22,23,25)}$|123|123|5|
|3211|$3286_{(22,23,26)}$|123|123|6|
|3212|$3287_{(22,23,27)}$|123|123|7|
|3213|$3288_{(22,24,25)}$|123|123|5|
|3214|$3289_{(22,24,26)}$|123|123|9|
|3215|$3290_{(22,24,27)}$|123|123|6|
|3216|$3291_{(22,25,26)}$|123|123|6|
|3217|$3292_{(22,25,27)}$|123|123|6|
|3218|$3293_{(22,26,27)}$|123|123|33|
|3219|$3294_{(23,24,25)}$|123|123|23|
|3220|$3295_{(23,24,26)}$|123|123|5|
|3221|$3296_{(23,24,27)}$|123|123|6|
|3222|$3297_{(23,25,26)}$|123|123|30|
|3223|$3298_{(23,25,27)}$|123|123|31|
|3224|$3299_{(23,26,27)}$|123|123|6|
|3225|$3300_{(24,25,26)}$|123|123|50|
|3226|$3301_{(24,25,27)}$|123|123|30|
|3227|$3302_{(24,26,27)}$|123|123|72|
|3228|$3303_{(25,26,27)}$|12|13|4|
|3229\*|$3304_{(1,2,3,4)}$|124|123|105|
|3230\*|$3305_{(1,2,3,5)}$|124|123|106|
|3231\*|$3306_{(1,2,3,6)}$|124|123|107|
|3232\*|$3307_{(1,2,3,7)}$|124|123|105|
|3233\*|$3308_{(1,2,3,8)}$|124|123|106|
|3234\*|$3309_{(1,2,3,9)}$|124|123|107|
|3235\*|$3310_{(1,2,3,10)}$|124|123|105|
|3236\*|$3311_{(1,2,3,11)}$|124|123|106|
|3237\*|$3312_{(1,2,3,12)}$|124|123|107|
|3238\*|$3313_{(1,2,3,13)}$|124|123|108|
|3239\*|$3314_{(1,2,3,14)}$|124|123|108|
|3240\*|$3315_{(1,2,3,15)}$|124|123|108|
|3241\*|$3316_{(1,2,3,16)}$|124|123|108|
|3242\*|$3317_{(1,2,3,17)}$|124|123|108|
|3243\*|$3318_{(1,2,3,18)}$|124|123|108|
|3244\*|$3319_{(1,2,3,19)}$|124|123|105|
|3245\*|$3320_{(1,2,3,20)}$|124|123|106|
|3246\*|$3321_{(1,2,3,21)}$|124|123|107|
|3247\*|$3322_{(1,2,3,22)}$|124|123|108|
|3248\*|$3323_{(1,2,3,23)}$|124|123|108|
|3249\*|$3324_{(1,2,3,24)}$|124|123|108|
|3250\*|$3325_{(1,2,3,25)}$|124|123|108|
|3251\*|$3326_{(1,2,3,26)}$|124|123|108|
|3252\*|$3327_{(1,2,3,27)}$|124|123|108|
|3253\*|$3328_{(1,2,4,5)}$|123|123|109|
|3254\*|$3329_{(1,2,4,6)}$|123|123|110|
|3255\*|$3330_{(1,2,4,7)}$|123|123|111|
|3256\*|$3334_{(1,2,4,11)}$|123|123|112|
|3257\*|$3335_{(1,2,4,12)}$|123|123|113|
|3258\*|$3336_{(1,2,4,13)}$|123|123|114|
|3259\*|$3341_{(1,2,4,18)}$|123|123|115|
|3260\*|$3351_{(1,2,5,6)}$|123|123|116|
|3261\*|$3352_{(1,2,5,7)}$|123|123|117|
|3262\*|$3353_{(1,2,5,8)}$|123|123|118|
|3263\*|$3354_{(1,2,5,9)}$|123|123|119|
|3264\*|$3375_{(1,2,6,9)}$|123|123|120|
|3265\*|$3394_{(1,2,7,8)}$|123|123|109|
|3266\*|$3395_{(1,2,7,9)}$|123|123|110|
|3267\*|$3399_{(1,2,7,13)}$|123|123|112|
|3268\*|$3414_{(1,2,8,9)}$|123|123|116|
|3269\*|$3451_{(1,2,10,11)}$|123|123|109|
|3270\*|$3452_{(1,2,10,12)}$|123|123|110|
|3271\*|$3453_{(1,2,10,13)}$|123|123|121|
|3272\*|$3455_{(1,2,10,15)}$|123|123|122|
|3273\*|$3459_{(1,2,10,19)}$|123|123|111|
|3274\*|$3463_{(1,2,10,23)}$|123|123|123|
|3275\*|$3468_{(1,2,11,12)}$|123|123|116|
|3276\*|$3475_{(1,2,11,19)}$|123|123|117|
|3277\*|$3476_{(1,2,11,20)}$|123|123|118|
|3278\*|$3477_{(1,2,11,21)}$|123|123|119|
|3279\*|$3484_{(1,2,12,13)}$|123|123|124|
|3280\*|$3492_{(1,2,12,21)}$|123|123|120|
|3281\*|$3499_{(1,2,13,14)}$|123|123|125|
|3282\*|$3500_{(1,2,13,15)}$|123|123|126|
|3283\*|$3504_{(1,2,13,19)}$|123|123|113|
|3284\*|$3505_{(1,2,13,20)}$|123|123|127|
|3285\*|$3510_{(1,2,13,25)}$|123|123|128|
|3286\*|$3511_{(1,2,13,26)}$|123|123|116|
|3287\*|$3513_{(1,2,14,15)}$|123|123|125|
|3288\*|$3523_{(1,2,14,25)}$|123|123|129|
|3289\*|$3524_{(1,2,14,26)}$|123|123|130|
|3290\*|$3525_{(1,2,14,27)}$|123|123|128|
|3291\*|$3526_{(1,2,15,16)}$|123|123|131|
|3292\*|$3527_{(1,2,15,17)}$|123|123|121|
|3293\*|$3534_{(1,2,15,24)}$|123|123|132|
|3294\*|$3535_{(1,2,15,25)}$|123|123|117|
|3295\*|$3537_{(1,2,15,27)}$|123|123|129|
|3296\*|$3538_{(1,2,16,17)}$|123|123|125|
|3297\*|$3539_{(1,2,16,18)}$|123|123|126|
|3298\*|$3543_{(1,2,16,22)}$|123|123|112|
|3299\*|$3549_{(1,2,17,18)}$|123|123|125|
|3300\*|$3568_{(1,2,19,20)}$|123|123|109|

</details>

<details>
<summary>Groups 3,301–3,450</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3301\*|$3569_{(1,2,19,21)}$|123|123|110|
|3302\*|$3576_{(1,2,20,21)}$|123|123|116|
|3303\*|$3589_{(1,2,22,23)}$|123|123|125|
|3304\*|$3590_{(1,2,22,24)}$|123|123|126|
|3305\*|$3594_{(1,2,23,24)}$|123|123|125|
|3306\*|$3601_{(1,2,25,26)}$|123|123|125|
|3307\*|$3602_{(1,2,25,27)}$|123|123|126|
|3308\*|$3603_{(1,2,26,27)}$|123|123|125|
|3309\*|$3605_{(1,3,4,6)}$|123|123|109|
|3310\*|$3606_{(1,3,4,7)}$|123|123|111|
|3311\*|$3608_{(1,3,4,9)}$|123|123|110|
|3312\*|$3610_{(1,3,4,11)}$|123|123|114|
|3313\*|$3627_{(1,3,5,6)}$|123|123|133|
|3314\*|$3628_{(1,3,5,7)}$|123|123|134|
|3315\*|$3630_{(1,3,5,9)}$|123|123|135|
|3316\*|$3649_{(1,3,6,7)}$|123|123|117|
|3317\*|$3651_{(1,3,6,9)}$|123|123|118|
|3318\*|$3670_{(1,3,7,8)}$|123|123|136|
|3319\*|$3671_{(1,3,7,9)}$|123|123|109|
|3320\*|$3690_{(1,3,8,9)}$|123|123|133|
|3321\*|$3728_{(1,3,10,12)}$|123|123|109|
|3322\*|$3735_{(1,3,10,19)}$|123|123|111|
|3323\*|$3737_{(1,3,10,21)}$|123|123|110|
|3324\*|$3739_{(1,3,10,23)}$|123|123|123|
|3325\*|$3744_{(1,3,11,12)}$|123|123|133|
|3326\*|$3751_{(1,3,11,19)}$|123|123|134|
|3327\*|$3753_{(1,3,11,21)}$|123|123|135|
|3328\*|$3766_{(1,3,12,19)}$|123|123|117|
|3329\*|$3768_{(1,3,12,21)}$|123|123|118|
|3330\*|$3770_{(1,3,12,23)}$|123|123|137|
|3331\*|$3775_{(1,3,13,14)}$|123|123|138|
|3332\*|$3776_{(1,3,13,15)}$|123|123|125|
|3333\*|$3780_{(1,3,13,19)}$|123|123|115|
|3334\*|$3786_{(1,3,13,25)}$|123|123|128|
|3335\*|$3788_{(1,3,13,27)}$|123|123|116|
|3336\*|$3789_{(1,3,14,15)}$|123|123|138|
|3337\*|$3799_{(1,3,14,25)}$|123|123|130|
|3338\*|$3801_{(1,3,14,27)}$|123|123|128|
|3339\*|$3811_{(1,3,15,25)}$|123|123|129|
|3340\*|$3813_{(1,3,15,27)}$|123|123|130|
|3341\*|$3814_{(1,3,16,17)}$|123|123|138|
|3342\*|$3815_{(1,3,16,18)}$|123|123|125|
|3343\*|$3825_{(1,3,17,18)}$|123|123|138|
|3344\*|$3844_{(1,3,19,20)}$|123|123|136|
|3345\*|$3845_{(1,3,19,21)}$|123|123|109|
|3346\*|$3852_{(1,3,20,21)}$|123|123|133|
|3347\*|$3865_{(1,3,22,23)}$|123|123|138|
|3348\*|$3866_{(1,3,22,24)}$|123|123|125|
|3349\*|$3870_{(1,3,23,24)}$|123|123|138|
|3350\*|$3877_{(1,3,25,26)}$|123|123|138|
|3351\*|$3878_{(1,3,25,27)}$|123|123|125|
|3352\*|$3879_{(1,3,26,27)}$|123|123|138|
|3353\*|$3880_{(1,4,5,6)}$|123|123|118|
|3354\*|$3881_{(1,4,5,7)}$|123|123|106|
|3355\*|$3882_{(1,4,5,8)}$|123|123|116|
|3356\*|$3883_{(1,4,5,9)}$|123|123|119|
|3357\*|$3902_{(1,4,6,7)}$|123|123|106|
|3358\*|$3904_{(1,4,6,9)}$|123|123|116|
|3359\*|$3923_{(1,4,7,8)}$|124|123|107|
|3360\*|$3924_{(1,4,7,9)}$|124|123|107|
|3361\*|$3925_{(1,4,7,10)}$|124|123|105|
|3362\*|$3926_{(1,4,7,11)}$|124|123|108|
|3363\*|$3927_{(1,4,7,12)}$|124|123|108|
|3364\*|$3928_{(1,4,7,13)}$|124|123|106|
|3365\*|$3929_{(1,4,7,14)}$|124|123|108|
|3366\*|$3930_{(1,4,7,15)}$|124|123|108|
|3367\*|$3931_{(1,4,7,16)}$|124|123|107|
|3368\*|$3932_{(1,4,7,17)}$|124|123|108|
|3369\*|$3933_{(1,4,7,18)}$|124|123|108|
|3370\*|$3934_{(1,4,7,19)}$|124|123|105|
|3371\*|$3935_{(1,4,7,20)}$|124|123|108|
|3372\*|$3936_{(1,4,7,21)}$|124|123|108|
|3373\*|$3937_{(1,4,7,22)}$|124|123|106|
|3374\*|$3938_{(1,4,7,23)}$|124|123|108|
|3375\*|$3939_{(1,4,7,24)}$|124|123|108|
|3376\*|$3940_{(1,4,7,25)}$|124|123|107|
|3377\*|$3941_{(1,4,7,26)}$|124|123|108|
|3378\*|$3942_{(1,4,7,27)}$|124|123|108|
|3379\*|$3943_{(1,4,8,9)}$|123|123|120|
|3380\*|$3980_{(1,4,10,11)}$|123|123|121|
|3381\*|$3982_{(1,4,10,13)}$|123|123|109|
|3382\*|$3985_{(1,4,10,16)}$|123|123|110|
|3383\*|$3986_{(1,4,10,17)}$|123|123|122|
|3384\*|$3988_{(1,4,10,19)}$|123|123|111|
|3385\*|$3992_{(1,4,10,23)}$|123|123|123|
|3386\*|$3999_{(1,4,11,14)}$|123|123|125|
|3387\*|$4001_{(1,4,11,16)}$|123|123|124|
|3388\*|$4002_{(1,4,11,17)}$|123|123|126|
|3389\*|$4004_{(1,4,11,19)}$|123|123|113|
|3390\*|$4006_{(1,4,11,21)}$|123|123|128|
|3391\*|$4007_{(1,4,11,22)}$|123|123|127|
|3392\*|$4009_{(1,4,11,24)}$|123|123|116|
|3393\*|$4015_{(1,4,12,15)}$|123|123|125|
|3394\*|$4017_{(1,4,12,17)}$|123|123|139|
|3395\*|$4018_{(1,4,12,18)}$|123|123|126|
|3396\*|$4020_{(1,4,12,20)}$|123|123|112|
|3397\*|$4030_{(1,4,13,16)}$|123|123|116|
|3398\*|$4033_{(1,4,13,19)}$|123|123|117|
|3399\*|$4036_{(1,4,13,22)}$|123|123|118|
|3400\*|$4039_{(1,4,13,25)}$|123|123|119|
|3401\*|$4044_{(1,4,14,17)}$|123|123|125|
|3402\*|$4048_{(1,4,14,21)}$|123|123|129|
|3403\*|$4051_{(1,4,14,24)}$|123|123|130|
|3404\*|$4054_{(1,4,14,27)}$|123|123|128|
|3405\*|$4056_{(1,4,15,17)}$|123|123|140|
|3406\*|$4057_{(1,4,15,18)}$|123|123|125|
|3407\*|$4075_{(1,4,16,25)}$|123|123|120|
|3408\*|$4081_{(1,4,17,21)}$|123|123|117|
|3409\*|$4086_{(1,4,17,26)}$|123|123|132|
|3410\*|$4087_{(1,4,17,27)}$|123|123|129|
|3411\*|$4099_{(1,4,19,22)}$|123|123|109|
|3412\*|$4102_{(1,4,19,25)}$|123|123|110|
|3413\*|$4107_{(1,4,20,23)}$|123|123|125|
|3414\*|$4110_{(1,4,20,26)}$|123|123|126|
|3415\*|$4114_{(1,4,21,24)}$|123|123|125|
|3416\*|$4117_{(1,4,21,27)}$|123|123|126|
|3417\*|$4120_{(1,4,22,25)}$|123|123|116|
|3418\*|$4125_{(1,4,23,26)}$|123|123|125|
|3419\*|$4129_{(1,4,24,27)}$|123|123|125|
|3420\*|$4135_{(1,5,6,9)}$|123|123|141|
|3421\*|$4137_{(1,5,6,11)}$|123|123|142|
|3422\*|$4138_{(1,5,6,12)}$|123|123|112|
|3423\*|$4147_{(1,5,6,21)}$|123|123|143|
|3424\*|$4154_{(1,5,7,8)}$|123|123|144|
|3425\*|$4155_{(1,5,7,9)}$|123|123|145|
|3426\*|$4174_{(1,5,8,9)}$|123|123|141|
|3427\*|$4178_{(1,5,8,13)}$|123|123|142|
|3428\*|$4181_{(1,5,8,16)}$|123|123|112|
|3429\*|$4190_{(1,5,8,25)}$|123|123|143|
|3430\*|$4194_{(1,5,9,11)}$|124|123|146|
|3431\*|$4195_{(1,5,9,12)}$|124|123|146|
|3432\*|$4196_{(1,5,9,13)}$|124|123|146|
|3433\*|$4198_{(1,5,9,15)}$|124|123|146|
|3434\*|$4199_{(1,5,9,16)}$|124|123|146|
|3435\*|$4200_{(1,5,9,17)}$|124|123|146|
|3436\*|$4203_{(1,5,9,20)}$|124|123|146|
|3437\*|$4204_{(1,5,9,21)}$|124|123|146|
|3438\*|$4205_{(1,5,9,22)}$|124|123|146|
|3439\*|$4207_{(1,5,9,24)}$|124|123|146|
|3440\*|$4208_{(1,5,9,25)}$|124|123|146|
|3441\*|$4209_{(1,5,9,26)}$|124|123|146|
|3442\*|$4231_{(1,5,11,15)}$|123|123|147|
|3443\*|$4237_{(1,5,11,21)}$|123|123|148|
|3444\*|$4262_{(1,5,13,17)}$|123|123|147|
|3445\*|$4270_{(1,5,13,25)}$|123|123|148|
|3446\*|$4290_{(1,5,15,20)}$|123|123|142|
|3447\*|$4291_{(1,5,15,21)}$|123|123|149|
|3448\*|$4313_{(1,5,17,22)}$|123|123|142|
|3449\*|$4316_{(1,5,17,25)}$|123|123|149|
|3450\*|$4339_{(1,5,20,24)}$|123|123|147|

</details>

<details>
<summary>Groups 3,451–3,600</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3451\*|$4352_{(1,5,22,26)}$|123|123|147|
|3452\*|$4365_{(1,6,7,9)}$|123|123|144|
|3453\*|$4425_{(1,6,10,15)}$|123|123|150|
|3454\*|$4429_{(1,6,10,19)}$|123|123|151|
|3455\*|$4433_{(1,6,10,23)}$|123|123|152|
|3456\*|$4434_{(1,6,10,24)}$|123|123|153|
|3457\*|$4445_{(1,6,11,19)}$|123|123|143|
|3458\*|$4447_{(1,6,11,21)}$|123|123|148|
|3459\*|$4469_{(1,6,13,14)}$|123|123|115|
|3460\*|$4473_{(1,6,13,18)}$|123|123|147|
|3461\*|$4480_{(1,6,13,25)}$|123|123|148|
|3462\*|$4481_{(1,6,13,26)}$|123|123|140|
|3463\*|$4490_{(1,6,14,22)}$|123|123|154|
|3464\*|$4495_{(1,6,14,27)}$|123|123|148|
|3465\*|$4499_{(1,6,15,19)}$|123|123|155|
|3466\*|$4503_{(1,6,15,23)}$|123|123|156|
|3467\*|$4504_{(1,6,15,24)}$|123|123|157|
|3468\*|$4535_{(1,6,18,25)}$|123|123|149|
|3469\*|$4542_{(1,6,19,24)}$|123|123|150|
|3470\*|$4563_{(1,6,22,27)}$|123|123|147|
|3471\*|$4564_{(1,6,23,24)}$|123|123|140|
|3472\*|$4574_{(1,7,8,9)}$|123|123|118|
|3473\*|$4616_{(1,7,10,16)}$|123|123|109|
|3474\*|$4619_{(1,7,10,19)}$|123|123|111|
|3475\*|$4623_{(1,7,10,23)}$|123|123|123|
|3476\*|$4625_{(1,7,10,25)}$|123|123|110|
|3477\*|$4630_{(1,7,11,14)}$|123|123|138|
|3478\*|$4633_{(1,7,11,17)}$|123|123|125|
|3479\*|$4635_{(1,7,11,19)}$|123|123|115|
|3480\*|$4637_{(1,7,11,21)}$|123|123|128|
|3481\*|$4643_{(1,7,11,27)}$|123|123|116|
|3482\*|$4646_{(1,7,12,15)}$|123|123|138|
|3483\*|$4649_{(1,7,12,18)}$|123|123|125|
|3484\*|$4661_{(1,7,13,16)}$|123|123|133|
|3485\*|$4664_{(1,7,13,19)}$|123|123|134|
|3486\*|$4670_{(1,7,13,25)}$|123|123|135|
|3487\*|$4675_{(1,7,14,17)}$|123|123|138|
|3488\*|$4679_{(1,7,14,21)}$|123|123|130|
|3489\*|$4685_{(1,7,14,27)}$|123|123|128|
|3490\*|$4688_{(1,7,15,18)}$|123|123|138|
|3491\*|$4700_{(1,7,16,19)}$|123|123|117|
|3492\*|$4704_{(1,7,16,23)}$|123|123|137|
|3493\*|$4706_{(1,7,16,25)}$|123|123|118|
|3494\*|$4712_{(1,7,17,21)}$|123|123|129|
|3495\*|$4718_{(1,7,17,27)}$|123|123|130|
|3496\*|$4730_{(1,7,19,22)}$|123|123|136|
|3497\*|$4733_{(1,7,19,25)}$|123|123|109|
|3498\*|$4738_{(1,7,20,23)}$|123|123|138|
|3499\*|$4741_{(1,7,20,26)}$|123|123|125|
|3500\*|$4745_{(1,7,21,24)}$|123|123|138|
|3501\*|$4748_{(1,7,21,27)}$|123|123|125|
|3502\*|$4751_{(1,7,22,25)}$|123|123|133|
|3503\*|$4756_{(1,7,23,26)}$|123|123|138|
|3504\*|$4760_{(1,7,24,27)}$|123|123|138|
|3505\*|$4788_{(1,8,10,17)}$|123|123|150|
|3506\*|$4790_{(1,8,10,19)}$|123|123|151|
|3507\*|$4794_{(1,8,10,23)}$|123|123|152|
|3508\*|$4797_{(1,8,10,26)}$|123|123|153|
|3509\*|$4801_{(1,8,11,14)}$|123|123|115|
|3510\*|$4805_{(1,8,11,18)}$|123|123|147|
|3511\*|$4808_{(1,8,11,21)}$|123|123|148|
|3512\*|$4811_{(1,8,11,24)}$|123|123|140|
|3513\*|$4835_{(1,8,13,19)}$|123|123|143|
|3514\*|$4841_{(1,8,13,25)}$|123|123|148|
|3515\*|$4849_{(1,8,14,20)}$|123|123|154|
|3516\*|$4856_{(1,8,14,27)}$|123|123|148|
|3517\*|$4881_{(1,8,17,19)}$|123|123|155|
|3518\*|$4885_{(1,8,17,23)}$|123|123|156|
|3519\*|$4888_{(1,8,17,26)}$|123|123|157|
|3520\*|$4892_{(1,8,18,21)}$|123|123|149|
|3521\*|$4905_{(1,8,19,26)}$|123|123|150|
|3522\*|$4913_{(1,8,20,27)}$|123|123|147|
|3523\*|$4927_{(1,8,23,26)}$|123|123|140|
|3524\*|$4955_{(1,9,11,15)}$|123|123|158|
|3525\*|$4961_{(1,9,11,21)}$|123|123|148|
|3526\*|$4986_{(1,9,13,17)}$|123|123|158|
|3527\*|$4994_{(1,9,13,25)}$|123|123|148|
|3528\*|$5015_{(1,9,15,21)}$|123|123|154|
|3529\*|$5040_{(1,9,17,25)}$|123|123|154|
|3530\*|$5063_{(1,9,20,24)}$|123|123|158|
|3531\*|$5076_{(1,9,22,26)}$|123|123|158|
|3532\*|$5088_{(1,10,11,12)}$|123|123|118|
|3533\*|$5089_{(1,10,11,13)}$|123|123|159|
|3534\*|$5095_{(1,10,11,19)}$|123|123|106|
|3535\*|$5096_{(1,10,11,20)}$|123|123|116|
|3536\*|$5097_{(1,10,11,21)}$|123|123|119|
|3537\*|$5110_{(1,10,12,19)}$|123|123|106|
|3538\*|$5112_{(1,10,12,21)}$|123|123|116|
|3539\*|$5114_{(1,10,12,23)}$|123|123|159|
|3540\*|$5121_{(1,10,13,16)}$|123|123|118|
|3541\*|$5124_{(1,10,13,19)}$|123|123|106|
|3542\*|$5127_{(1,10,13,22)}$|123|123|116|
|3543\*|$5130_{(1,10,13,25)}$|123|123|119|
|3544\*|$5149_{(1,10,15,19)}$|123|123|108|
|3545\*|$5153_{(1,10,15,23)}$|123|123|160|
|3546\*|$5154_{(1,10,15,24)}$|123|123|125|
|3547\*|$5160_{(1,10,16,19)}$|123|123|106|
|3548\*|$5164_{(1,10,16,23)}$|123|123|159|
|3549\*|$5166_{(1,10,16,25)}$|123|123|116|
|3550\*|$5170_{(1,10,17,19)}$|123|123|108|
|3551\*|$5174_{(1,10,17,23)}$|123|123|160|
|3552\*|$5177_{(1,10,17,26)}$|123|123|125|
|3553\*|$5188_{(1,10,19,20)}$|124|123|107|
|3554\*|$5189_{(1,10,19,21)}$|124|123|107|
|3555\*|$5190_{(1,10,19,22)}$|124|123|107|
|3556\*|$5192_{(1,10,19,24)}$|124|123|108|
|3557\*|$5193_{(1,10,19,25)}$|124|123|107|
|3558\*|$5194_{(1,10,19,26)}$|124|123|108|
|3559\*|$5196_{(1,10,20,21)}$|123|123|120|
|3560\*|$5204_{(1,10,21,23)}$|123|123|160|
|3561\*|$5206_{(1,10,21,25)}$|123|123|161|
|3562\*|$5211_{(1,10,22,25)}$|123|123|120|
|3563\*|$5214_{(1,10,23,24)}$|124|123|162|
|3564\*|$5215_{(1,10,23,25)}$|124|123|160|
|3565\*|$5216_{(1,10,23,26)}$|124|123|162|
|3566\*|$5232_{(1,11,12,21)}$|123|123|141|
|3567\*|$5246_{(1,11,13,21)}$|123|123|146|
|3568\*|$5248_{(1,11,13,23)}$|123|123|147|
|3569\*|$5250_{(1,11,13,25)}$|123|123|148|
|3570\*|$5255_{(1,11,14,17)}$|123|123|157|
|3571\*|$5259_{(1,11,14,21)}$|123|123|163|
|3572\*|$5262_{(1,11,14,24)}$|123|123|164|
|3573\*|$5265_{(1,11,14,27)}$|123|123|165|
|3574\*|$5271_{(1,11,15,21)}$|123|123|146|
|3575\*|$5282_{(1,11,16,21)}$|123|123|146|
|3576\*|$5287_{(1,11,16,26)}$|123|123|147|
|3577\*|$5292_{(1,11,17,21)}$|123|123|163|
|3578\*|$5298_{(1,11,17,27)}$|123|123|164|
|3579\*|$5301_{(1,11,18,21)}$|123|123|146|
|3580\*|$5308_{(1,11,19,20)}$|123|123|144|
|3581\*|$5309_{(1,11,19,21)}$|123|123|145|
|3582\*|$5316_{(1,11,20,21)}$|123|123|141|
|3583\*|$5323_{(1,11,21,22)}$|124|123|146|
|3584\*|$5324_{(1,11,21,23)}$|124|123|146|
|3585\*|$5325_{(1,11,21,24)}$|124|123|166|
|3586\*|$5326_{(1,11,21,25)}$|124|123|146|
|3587\*|$5327_{(1,11,21,26)}$|124|123|146|
|3588\*|$5328_{(1,11,21,27)}$|124|123|166|
|3589\*|$5330_{(1,11,22,24)}$|123|123|167|
|3590\*|$5335_{(1,11,23,25)}$|123|123|149|
|3591\*|$5338_{(1,11,24,25)}$|123|123|168|
|3592\*|$5340_{(1,11,24,27)}$|123|123|169|
|3593\*|$5354_{(1,12,13,24)}$|123|123|147|
|3594\*|$5355_{(1,12,13,25)}$|123|123|148|
|3595\*|$5359_{(1,12,14,16)}$|123|123|154|
|3596\*|$5370_{(1,12,14,27)}$|123|123|148|
|3597\*|$5373_{(1,12,15,18)}$|123|123|157|
|3598\*|$5393_{(1,12,16,27)}$|123|123|147|
|3599\*|$5414_{(1,12,19,21)}$|123|123|144|
|3600\*|$5423_{(1,12,20,23)}$|123|123|170|

</details>

<details>
<summary>Groups 3,601–3,750</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3601\*|$5443_{(1,12,24,25)}$|123|123|149|
|3602\*|$5449_{(1,13,14,15)}$|123|123|157|
|3603\*|$5459_{(1,13,14,25)}$|123|123|163|
|3604\*|$5460_{(1,13,14,26)}$|123|123|164|
|3605\*|$5461_{(1,13,14,27)}$|123|123|165|
|3606\*|$5471_{(1,13,15,25)}$|123|123|163|
|3607\*|$5473_{(1,13,15,27)}$|123|123|164|
|3608\*|$5482_{(1,13,16,25)}$|123|123|141|
|3609\*|$5492_{(1,13,17,25)}$|123|123|146|
|3610\*|$5501_{(1,13,18,25)}$|123|123|146|
|3611\*|$5506_{(1,13,19,22)}$|123|123|144|
|3612\*|$5509_{(1,13,19,25)}$|123|123|145|
|3613\*|$5516_{(1,13,20,25)}$|123|123|146|
|3614\*|$5517_{(1,13,20,26)}$|123|123|167|
|3615\*|$5520_{(1,13,21,23)}$|123|123|171|
|3616\*|$5522_{(1,13,21,25)}$|123|123|146|
|3617\*|$5523_{(1,13,21,26)}$|123|123|172|
|3618\*|$5527_{(1,13,22,25)}$|123|123|141|
|3619\*|$5531_{(1,13,23,25)}$|123|123|146|
|3620\*|$5534_{(1,13,24,25)}$|123|123|146|
|3621\*|$5537_{(1,13,25,26)}$|124|123|166|
|3622\*|$5538_{(1,13,25,27)}$|124|123|166|
|3623\*|$5539_{(1,13,26,27)}$|123|123|169|
|3624\*|$5551_{(1,14,15,27)}$|123|123|163|
|3625\*|$5562_{(1,14,16,27)}$|123|123|146|
|3626\*|$5572_{(1,14,17,27)}$|123|123|163|
|3627\*|$5594_{(1,14,20,25)}$|123|123|143|
|3628\*|$5596_{(1,14,20,27)}$|123|123|146|
|3629\*|$5597_{(1,14,21,22)}$|123|123|112|
|3630\*|$5599_{(1,14,21,24)}$|123|123|173|
|3631\*|$5602_{(1,14,21,27)}$|123|123|166|
|3632\*|$5607_{(1,14,22,27)}$|123|123|146|
|3633\*|$5614_{(1,14,24,27)}$|123|123|166|
|3634\*|$5615_{(1,14,25,26)}$|123|123|173|
|3635\*|$5616_{(1,14,25,27)}$|123|123|166|
|3636\*|$5617_{(1,14,26,27)}$|123|123|166|
|3637\*|$5648_{(1,15,19,20)}$|123|123|112|
|3638\*|$5652_{(1,15,19,24)}$|123|123|174|
|3639\*|$5682_{(1,15,25,27)}$|123|123|173|
|3640\*|$5684_{(1,16,17,18)}$|123|123|157|
|3641\*|$5708_{(1,16,19,25)}$|123|123|144|
|3642\*|$5722_{(1,16,21,26)}$|123|123|171|
|3643\*|$5724_{(1,16,22,23)}$|123|123|170|
|3644\*|$5750_{(1,17,19,22)}$|123|123|112|
|3645\*|$5754_{(1,17,19,26)}$|123|123|174|
|3646\*|$5768_{(1,17,21,27)}$|123|123|173|
|3647\*|$5820_{(1,19,20,21)}$|123|123|118|
|3648\*|$5835_{(1,19,22,25)}$|123|123|118|
|3649\*|$5861_{(1,20,23,26)}$|123|123|157|
|3650\*|$5875_{(1,21,23,25)}$|123|123|154|
|3651\*|$5880_{(1,21,24,27)}$|123|123|157|
|3652\*|$5884_{(1,22,23,24)}$|123|123|157|
|3653\*|$5903_{(1,25,26,27)}$|123|123|157|
|3654\*|$5904_{(2,3,4,5)}$|123|123|135|
|3655\*|$5905_{(2,3,4,6)}$|123|123|175|
|3656\*|$5906_{(2,3,4,7)}$|123|123|176|
|3657\*|$5909_{(2,3,4,10)}$|123|123|177|
|3658\*|$5912_{(2,3,4,13)}$|123|123|124|
|3659\*|$5914_{(2,3,4,15)}$|123|123|178|
|3660\*|$5916_{(2,3,4,17)}$|123|123|179|
|3661\*|$5927_{(2,3,5,6)}$|123|123|109|
|3662\*|$5928_{(2,3,5,7)}$|123|123|180|
|3663\*|$5929_{(2,3,5,8)}$|123|123|111|
|3664\*|$5939_{(2,3,5,18)}$|123|123|113|
|3665\*|$5951_{(2,3,6,9)}$|123|123|118|
|3666\*|$5958_{(2,3,6,16)}$|123|123|112|
|3667\*|$5970_{(2,3,7,8)}$|123|123|135|
|3668\*|$5971_{(2,3,7,9)}$|123|123|175|
|3669\*|$5975_{(2,3,7,13)}$|123|123|181|
|3670\*|$5976_{(2,3,7,14)}$|123|123|114|
|3671\*|$5980_{(2,3,7,18)}$|123|123|143|
|3672\*|$5990_{(2,3,8,9)}$|123|123|109|
|3673\*|$5996_{(2,3,8,15)}$|123|123|112|
|3674\*|$6012_{(2,3,9,13)}$|123|123|112|
|3675\*|$6027_{(2,3,10,11)}$|123|123|135|
|3676\*|$6028_{(2,3,10,12)}$|123|123|175|
|3677\*|$6035_{(2,3,10,19)}$|123|123|176|
|3678\*|$6039_{(2,3,10,23)}$|123|123|182|
|3679\*|$6044_{(2,3,11,12)}$|123|123|109|
|3680\*|$6051_{(2,3,11,19)}$|123|123|183|
|3681\*|$6052_{(2,3,11,20)}$|123|123|184|
|3682\*|$6068_{(2,3,12,21)}$|123|123|118|
|3683\*|$6075_{(2,3,13,14)}$|123|123|125|
|3684\*|$6076_{(2,3,13,15)}$|123|123|126|
|3685\*|$6086_{(2,3,13,25)}$|123|123|116|
|3686\*|$6089_{(2,3,14,15)}$|123|123|125|
|3687\*|$6099_{(2,3,14,25)}$|123|123|185|
|3688\*|$6100_{(2,3,14,26)}$|123|123|186|
|3689\*|$6101_{(2,3,14,27)}$|123|123|116|
|3690\*|$6108_{(2,3,15,22)}$|123|123|168|
|3691\*|$6112_{(2,3,15,26)}$|123|123|129|
|3692\*|$6113_{(2,3,15,27)}$|123|123|130|
|3693\*|$6114_{(2,3,16,17)}$|123|123|125|
|3694\*|$6115_{(2,3,16,18)}$|123|123|126|
|3695\*|$6119_{(2,3,16,22)}$|123|123|114|
|3696\*|$6121_{(2,3,16,24)}$|123|123|178|
|3697\*|$6125_{(2,3,17,18)}$|123|123|125|
|3698\*|$6131_{(2,3,17,24)}$|123|123|187|
|3699\*|$6140_{(2,3,18,24)}$|123|123|115|
|3700\*|$6144_{(2,3,19,20)}$|123|123|188|
|3701\*|$6145_{(2,3,19,21)}$|123|123|175|
|3702\*|$6152_{(2,3,20,21)}$|123|123|109|
|3703\*|$6165_{(2,3,22,23)}$|123|123|189|
|3704\*|$6166_{(2,3,22,24)}$|123|123|126|
|3705\*|$6170_{(2,3,23,24)}$|123|123|125|
|3706\*|$6177_{(2,3,25,26)}$|123|123|189|
|3707\*|$6178_{(2,3,25,27)}$|123|123|126|
|3708\*|$6179_{(2,3,26,27)}$|123|123|125|
|3709\*|$6180_{(2,4,5,6)}$|123|123|190|
|3710\*|$6181_{(2,4,5,7)}$|123|123|191|
|3711\*|$6186_{(2,4,5,12)}$|123|123|161|
|3712\*|$6189_{(2,4,5,15)}$|123|123|132|
|3713\*|$6203_{(2,4,6,8)}$|123|123|192|
|3714\*|$6205_{(2,4,6,10)}$|123|123|193|
|3715\*|$6226_{(2,4,7,11)}$|123|123|194|
|3716\*|$6227_{(2,4,7,12)}$|123|123|195|
|3717\*|$6244_{(2,4,8,10)}$|123|123|196|
|3718\*|$6290_{(2,4,10,21)}$|123|123|177|
|3719\*|$6294_{(2,4,10,25)}$|123|123|122|
|3720\*|$6298_{(2,4,11,13)}$|123|123|150|
|3721\*|$6305_{(2,4,11,20)}$|123|123|151|
|3722\*|$6307_{(2,4,11,22)}$|123|123|153|
|3723\*|$6314_{(2,4,12,14)}$|123|123|147|
|3724\*|$6315_{(2,4,12,15)}$|123|123|123|
|3725\*|$6316_{(2,4,12,16)}$|123|123|197|
|3726\*|$6324_{(2,4,12,24)}$|123|123|198|
|3727\*|$6326_{(2,4,12,26)}$|123|123|199|
|3728\*|$6334_{(2,4,13,20)}$|123|123|155|
|3729\*|$6336_{(2,4,13,22)}$|123|123|157|
|3730\*|$6343_{(2,4,14,16)}$|123|123|147|
|3731\*|$6351_{(2,4,14,24)}$|123|123|154|
|3732\*|$6353_{(2,4,14,26)}$|123|123|148|
|3733\*|$6356_{(2,4,15,17)}$|123|123|147|
|3734\*|$6362_{(2,4,15,23)}$|123|123|115|
|3735\*|$6367_{(2,4,16,17)}$|123|123|200|
|3736\*|$6376_{(2,4,16,26)}$|123|123|149|
|3737\*|$6383_{(2,4,17,23)}$|123|123|201|
|3738\*|$6406_{(2,4,20,22)}$|123|123|150|
|3739\*|$6413_{(2,4,21,23)}$|123|123|147|
|3740\*|$6415_{(2,4,21,25)}$|123|123|197|
|3741\*|$6424_{(2,4,23,25)}$|123|123|147|
|3742\*|$6428_{(2,4,24,26)}$|123|123|147|
|3743\*|$6435_{(2,5,6,9)}$|123|123|116|
|3744\*|$6464_{(2,5,7,18)}$|123|123|202|
|3745\*|$6475_{(2,5,8,10)}$|124|123|108|
|3746\*|$6476_{(2,5,8,11)}$|124|123|105|
|3747\*|$6477_{(2,5,8,12)}$|124|123|108|
|3748\*|$6478_{(2,5,8,13)}$|124|123|108|
|3749\*|$6479_{(2,5,8,14)}$|124|123|106|
|3750\*|$6480_{(2,5,8,15)}$|124|123|108|

</details>

<details>
<summary>Groups 3,751–3,900</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3751\*|$6481_{(2,5,8,16)}$|124|123|108|
|3752\*|$6482_{(2,5,8,17)}$|124|123|107|
|3753\*|$6483_{(2,5,8,18)}$|124|123|108|
|3754\*|$6484_{(2,5,8,19)}$|124|123|108|
|3755\*|$6485_{(2,5,8,20)}$|124|123|105|
|3756\*|$6486_{(2,5,8,21)}$|124|123|108|
|3757\*|$6487_{(2,5,8,22)}$|124|123|108|
|3758\*|$6488_{(2,5,8,23)}$|124|123|106|
|3759\*|$6489_{(2,5,8,24)}$|124|123|108|
|3760\*|$6490_{(2,5,8,25)}$|124|123|108|
|3761\*|$6491_{(2,5,8,26)}$|124|123|107|
|3762\*|$6492_{(2,5,8,27)}$|124|123|108|
|3763\*|$6494_{(2,5,9,11)}$|123|123|161|
|3764\*|$6497_{(2,5,9,14)}$|123|123|203|
|3765\*|$6499_{(2,5,9,16)}$|123|123|182|
|3766\*|$6513_{(2,5,10,13)}$|123|123|125|
|3767\*|$6516_{(2,5,10,16)}$|123|123|126|
|3768\*|$6517_{(2,5,10,17)}$|123|123|172|
|3769\*|$6530_{(2,5,11,14)}$|123|123|109|
|3770\*|$6533_{(2,5,11,17)}$|123|123|110|
|3771\*|$6536_{(2,5,11,20)}$|123|123|111|
|3772\*|$6546_{(2,5,12,15)}$|123|123|125|
|3773\*|$6549_{(2,5,12,18)}$|123|123|126|
|3774\*|$6561_{(2,5,13,16)}$|123|123|125|
|3775\*|$6575_{(2,5,14,17)}$|123|123|116|
|3776\*|$6578_{(2,5,14,20)}$|123|123|117|
|3777\*|$6581_{(2,5,14,23)}$|123|123|118|
|3778\*|$6584_{(2,5,14,26)}$|123|123|119|
|3779\*|$6588_{(2,5,15,18)}$|123|123|125|
|3780\*|$6617_{(2,5,17,26)}$|123|123|120|
|3781\*|$6630_{(2,5,19,22)}$|123|123|125|
|3782\*|$6633_{(2,5,19,25)}$|123|123|126|
|3783\*|$6638_{(2,5,20,23)}$|123|123|109|
|3784\*|$6641_{(2,5,20,26)}$|123|123|110|
|3785\*|$6645_{(2,5,21,24)}$|123|123|125|
|3786\*|$6648_{(2,5,21,27)}$|123|123|126|
|3787\*|$6651_{(2,5,22,25)}$|123|123|125|
|3788\*|$6656_{(2,5,23,26)}$|123|123|116|
|3789\*|$6660_{(2,5,24,27)}$|123|123|125|
|3790\*|$6669_{(2,6,7,13)}$|123|123|142|
|3791\*|$6675_{(2,6,7,19)}$|123|123|143|
|3792\*|$6685_{(2,6,8,10)}$|123|123|204|
|3793\*|$6689_{(2,6,8,14)}$|123|123|112|
|3794\*|$6706_{(2,6,9,13)}$|123|123|121|
|3795\*|$6708_{(2,6,9,15)}$|123|123|143|
|3796\*|$6709_{(2,6,9,16)}$|123|123|170|
|3797\*|$6723_{(2,6,10,13)}$|123|123|113|
|3798\*|$6724_{(2,6,10,14)}$|123|123|147|
|3799\*|$6727_{(2,6,10,17)}$|123|123|127|
|3800\*|$6728_{(2,6,10,18)}$|123|123|197|
|3801\*|$6732_{(2,6,10,22)}$|123|123|198|
|3802\*|$6735_{(2,6,10,25)}$|123|123|140|
|3803\*|$6736_{(2,6,10,26)}$|123|123|199|
|3804\*|$6741_{(2,6,11,15)}$|123|123|150|
|3805\*|$6746_{(2,6,11,20)}$|123|123|205|
|3806\*|$6750_{(2,6,11,24)}$|123|123|153|
|3807\*|$6753_{(2,6,11,27)}$|123|123|114|
|3808\*|$6772_{(2,6,13,17)}$|123|123|147|
|3809\*|$6774_{(2,6,13,19)}$|123|123|142|
|3810\*|$6786_{(2,6,14,18)}$|123|123|147|
|3811\*|$6788_{(2,6,14,20)}$|123|123|143|
|3812\*|$6790_{(2,6,14,22)}$|123|123|206|
|3813\*|$6794_{(2,6,14,26)}$|123|123|207|
|3814\*|$6800_{(2,6,15,20)}$|123|123|155|
|3815\*|$6801_{(2,6,15,21)}$|123|123|142|
|3816\*|$6804_{(2,6,15,24)}$|123|123|157|
|3817\*|$6813_{(2,6,16,22)}$|123|123|142|
|3818\*|$6820_{(2,6,17,19)}$|123|123|115|
|3819\*|$6824_{(2,6,17,23)}$|123|123|143|
|3820\*|$6829_{(2,6,18,19)}$|123|123|170|
|3821\*|$6834_{(2,6,18,24)}$|123|123|143|
|3822\*|$6836_{(2,6,18,26)}$|123|123|149|
|3823\*|$6841_{(2,6,19,23)}$|123|123|208|
|3824\*|$6845_{(2,6,19,27)}$|123|123|197|
|3825\*|$6849_{(2,6,20,24)}$|123|123|150|
|3826\*|$6862_{(2,6,22,26)}$|123|123|208|
|3827\*|$6867_{(2,6,23,27)}$|123|123|147|
|3828\*|$6874_{(2,7,8,9)}$|123|123|190|
|3829\*|$6879_{(2,7,8,14)}$|123|123|161|
|3830\*|$6932_{(2,7,11,16)}$|123|123|150|
|3831\*|$6936_{(2,7,11,20)}$|123|123|151|
|3832\*|$6941_{(2,7,11,25)}$|123|123|153|
|3833\*|$6948_{(2,7,12,17)}$|123|123|147|
|3834\*|$6953_{(2,7,12,22)}$|123|123|140|
|3835\*|$6958_{(2,7,12,27)}$|123|123|198|
|3836\*|$6964_{(2,7,13,19)}$|123|123|154|
|3837\*|$6970_{(2,7,13,25)}$|123|123|209|
|3838\*|$6979_{(2,7,14,21)}$|123|123|154|
|3839\*|$6984_{(2,7,14,26)}$|123|123|148|
|3840\*|$7001_{(2,7,16,20)}$|123|123|155|
|3841\*|$7006_{(2,7,16,25)}$|123|123|157|
|3842\*|$7018_{(2,7,17,27)}$|123|123|154|
|3843\*|$7040_{(2,7,20,25)}$|123|123|150|
|3844\*|$7047_{(2,7,21,26)}$|123|123|147|
|3845\*|$7084_{(2,8,10,13)}$|123|123|138|
|3846\*|$7085_{(2,8,10,14)}$|123|123|210|
|3847\*|$7087_{(2,8,10,16)}$|123|123|125|
|3848\*|$7093_{(2,8,10,22)}$|123|123|211|
|3849\*|$7104_{(2,8,11,17)}$|123|123|109|
|3850\*|$7107_{(2,8,11,20)}$|123|123|111|
|3851\*|$7113_{(2,8,11,26)}$|123|123|110|
|3852\*|$7117_{(2,8,12,15)}$|123|123|138|
|3853\*|$7120_{(2,8,12,18)}$|123|123|125|
|3854\*|$7132_{(2,8,13,16)}$|123|123|138|
|3855\*|$7146_{(2,8,14,17)}$|123|123|133|
|3856\*|$7149_{(2,8,14,20)}$|123|123|134|
|3857\*|$7155_{(2,8,14,26)}$|123|123|135|
|3858\*|$7159_{(2,8,15,18)}$|123|123|138|
|3859\*|$7162_{(2,8,15,21)}$|123|123|161|
|3860\*|$7168_{(2,8,15,27)}$|123|123|212|
|3861\*|$7182_{(2,8,17,20)}$|123|123|117|
|3862\*|$7188_{(2,8,17,26)}$|123|123|118|
|3863\*|$7201_{(2,8,19,22)}$|123|123|138|
|3864\*|$7204_{(2,8,19,25)}$|123|123|125|
|3865\*|$7209_{(2,8,20,23)}$|123|123|136|
|3866\*|$7212_{(2,8,20,26)}$|123|123|109|
|3867\*|$7216_{(2,8,21,24)}$|123|123|138|
|3868\*|$7219_{(2,8,21,27)}$|123|123|125|
|3869\*|$7222_{(2,8,22,25)}$|123|123|138|
|3870\*|$7227_{(2,8,23,26)}$|123|123|133|
|3871\*|$7231_{(2,8,24,27)}$|123|123|138|
|3872\*|$7241_{(2,9,10,17)}$|123|123|147|
|3873\*|$7249_{(2,9,10,25)}$|123|123|198|
|3874\*|$7255_{(2,9,11,15)}$|123|123|122|
|3875\*|$7258_{(2,9,11,18)}$|123|123|150|
|3876\*|$7260_{(2,9,11,20)}$|123|123|205|
|3877\*|$7264_{(2,9,11,24)}$|123|123|213|
|3878\*|$7267_{(2,9,11,27)}$|123|123|153|
|3879\*|$7286_{(2,9,13,17)}$|123|123|182|
|3880\*|$7294_{(2,9,13,25)}$|123|123|214|
|3881\*|$7301_{(2,9,14,19)}$|123|123|206|
|3882\*|$7308_{(2,9,14,26)}$|123|123|207|
|3883\*|$7315_{(2,9,15,21)}$|123|123|154|
|3884\*|$7318_{(2,9,15,24)}$|123|123|215|
|3885\*|$7340_{(2,9,17,25)}$|123|123|206|
|3886\*|$7344_{(2,9,18,20)}$|123|123|155|
|3887\*|$7351_{(2,9,18,27)}$|123|123|157|
|3888\*|$7358_{(2,9,19,26)}$|123|123|208|
|3889\*|$7363_{(2,9,20,24)}$|123|123|167|
|3890\*|$7366_{(2,9,20,27)}$|123|123|150|
|3891\*|$7388_{(2,10,11,12)}$|123|123|190|
|3892\*|$7389_{(2,10,11,13)}$|123|123|216|
|3893\*|$7395_{(2,10,11,19)}$|123|123|191|
|3894\*|$7411_{(2,10,12,20)}$|123|123|192|
|3895\*|$7421_{(2,10,13,16)}$|123|123|157|
|3896\*|$7422_{(2,10,13,17)}$|123|123|217|
|3897\*|$7427_{(2,10,13,22)}$|123|123|218|
|3898\*|$7436_{(2,10,14,18)}$|123|123|154|
|3899\*|$7440_{(2,10,14,22)}$|123|123|147|
|3900\*|$7444_{(2,10,14,26)}$|123|123|148|

</details>

<details>
<summary>Groups 3,901–4,050</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3901\*|$7453_{(2,10,15,23)}$|123|123|147|
|3902\*|$7476_{(2,10,17,25)}$|123|123|147|
|3903\*|$7486_{(2,10,18,26)}$|123|123|147|
|3904\*|$7512_{(2,10,22,26)}$|123|123|149|
|3905\*|$7514_{(2,10,23,24)}$|123|123|219|
|3906\*|$7532_{(2,11,12,21)}$|123|123|116|
|3907\*|$7545_{(2,11,13,20)}$|123|123|108|
|3908\*|$7547_{(2,11,13,22)}$|123|123|125|
|3909\*|$7555_{(2,11,14,17)}$|123|123|118|
|3910\*|$7558_{(2,11,14,20)}$|123|123|106|
|3911\*|$7561_{(2,11,14,23)}$|123|123|116|
|3912\*|$7564_{(2,11,14,26)}$|123|123|119|
|3913\*|$7570_{(2,11,15,20)}$|123|123|108|
|3914\*|$7574_{(2,11,15,24)}$|123|123|125|
|3915\*|$7581_{(2,11,16,20)}$|123|123|108|
|3916\*|$7586_{(2,11,16,25)}$|123|123|125|
|3917\*|$7591_{(2,11,17,20)}$|123|123|106|
|3918\*|$7597_{(2,11,17,26)}$|123|123|116|
|3919\*|$7600_{(2,11,18,20)}$|123|123|108|
|3920\*|$7607_{(2,11,18,27)}$|123|123|125|
|3921\*|$7612_{(2,11,19,24)}$|123|123|182|
|3922\*|$7617_{(2,11,20,22)}$|124|123|220|
|3923\*|$7618_{(2,11,20,23)}$|124|123|107|
|3924\*|$7619_{(2,11,20,24)}$|124|123|108|
|3925\*|$7620_{(2,11,20,25)}$|124|123|220|
|3926\*|$7621_{(2,11,20,26)}$|124|123|107|
|3927\*|$7622_{(2,11,20,27)}$|124|123|108|
|3928\*|$7636_{(2,11,23,26)}$|123|123|120|
|3929\*|$7653_{(2,12,13,23)}$|123|123|147|
|3930\*|$7659_{(2,12,14,16)}$|123|123|154|
|3931\*|$7665_{(2,12,14,22)}$|123|123|161|
|3932\*|$7667_{(2,12,14,24)}$|123|123|147|
|3933\*|$7669_{(2,12,14,26)}$|123|123|148|
|3934\*|$7673_{(2,12,15,18)}$|123|123|157|
|3935\*|$7692_{(2,12,16,26)}$|123|123|147|
|3936\*|$7703_{(2,12,17,27)}$|123|123|147|
|3937\*|$7744_{(2,12,24,26)}$|123|123|149|
|3938\*|$7749_{(2,13,14,15)}$|123|123|157|
|3939\*|$7759_{(2,13,14,25)}$|123|123|164|
|3940\*|$7760_{(2,13,14,26)}$|123|123|165|
|3941\*|$7772_{(2,13,15,26)}$|123|123|164|
|3942\*|$7786_{(2,13,17,19)}$|123|123|196|
|3943\*|$7813_{(2,13,20,22)}$|123|123|174|
|3944\*|$7837_{(2,13,25,26)}$|123|123|169|
|3945\*|$7850_{(2,14,15,26)}$|123|123|163|
|3946\*|$7851_{(2,14,15,27)}$|123|123|164|
|3947\*|$7861_{(2,14,16,26)}$|123|123|146|
|3948\*|$7871_{(2,14,17,26)}$|123|123|141|
|3949\*|$7874_{(2,14,18,20)}$|123|123|196|
|3950\*|$7880_{(2,14,18,26)}$|123|123|146|
|3951\*|$7888_{(2,14,19,26)}$|123|123|221|
|3952\*|$7892_{(2,14,20,23)}$|123|123|144|
|3953\*|$7895_{(2,14,20,26)}$|123|123|145|
|3954\*|$7901_{(2,14,21,26)}$|123|123|146|
|3955\*|$7904_{(2,14,22,24)}$|123|123|222|
|3956\*|$7906_{(2,14,22,26)}$|123|123|221|
|3957\*|$7910_{(2,14,23,26)}$|123|123|141|
|3958\*|$7913_{(2,14,24,26)}$|123|123|146|
|3959\*|$7915_{(2,14,25,26)}$|123|123|223|
|3960\*|$7917_{(2,14,26,27)}$|124|123|166|
|3961\*|$7918_{(2,15,16,17)}$|123|123|224|
|3962\*|$7932_{(2,15,17,21)}$|123|123|222|
|3963\*|$7934_{(2,15,17,23)}$|123|123|112|
|3964\*|$7952_{(2,15,19,24)}$|123|123|112|
|3965\*|$7959_{(2,15,20,24)}$|123|123|174|
|3966\*|$7983_{(2,15,26,27)}$|123|123|173|
|3967\*|$7984_{(2,16,17,18)}$|123|123|157|
|3968\*|$7988_{(2,16,17,22)}$|123|123|161|
|3969\*|$7990_{(2,16,17,24)}$|123|123|225|
|3970\*|$8015_{(2,16,20,25)}$|123|123|174|
|3971\*|$8024_{(2,16,22,23)}$|123|123|226|
|3972\*|$8061_{(2,17,20,26)}$|123|123|144|
|3973\*|$8087_{(2,18,19,23)}$|123|123|227|
|3974\*|$8095_{(2,18,20,24)}$|123|123|122|
|3975\*|$8098_{(2,18,20,27)}$|123|123|174|
|3976\*|$8120_{(2,19,20,21)}$|123|123|190|
|3977\*|$8135_{(2,19,22,25)}$|123|123|157|
|3978\*|$8141_{(2,19,23,27)}$|123|123|154|
|3979\*|$8161_{(2,20,23,26)}$|123|123|118|
|3980\*|$8175_{(2,21,23,25)}$|123|123|154|
|3981\*|$8180_{(2,21,24,27)}$|123|123|157|
|3982\*|$8184_{(2,22,23,24)}$|123|123|157|
|3983\*|$8203_{(2,25,26,27)}$|123|123|157|
|3984\*|$8204_{(3,4,5,6)}$|123|123|228|
|3985\*|$8205_{(3,4,5,7)}$|123|123|229|
|3986\*|$8216_{(3,4,5,18)}$|123|123|230|
|3987\*|$8226_{(3,4,6,7)}$|123|123|191|
|3988\*|$8228_{(3,4,6,9)}$|123|123|190|
|3989\*|$8233_{(3,4,6,14)}$|123|123|114|
|3990\*|$8237_{(3,4,6,18)}$|123|123|231|
|3991\*|$8248_{(3,4,7,9)}$|123|123|232|
|3992\*|$8250_{(3,4,7,11)}$|123|123|233|
|3993\*|$8253_{(3,4,7,14)}$|123|123|182|
|3994\*|$8269_{(3,4,8,11)}$|123|123|196|
|3995\*|$8277_{(3,4,8,19)}$|123|123|231|
|3996\*|$8328_{(3,4,11,19)}$|123|123|148|
|3997\*|$8330_{(3,4,11,21)}$|123|123|234|
|3998\*|$8337_{(3,4,12,13)}$|123|123|150|
|3999\*|$8345_{(3,4,12,21)}$|123|123|151|
|4000\*|$8346_{(3,4,12,22)}$|123|123|153|
|4001\*|$8359_{(3,4,13,21)}$|123|123|155|
|4002\*|$8360_{(3,4,13,22)}$|123|123|157|
|4003\*|$8375_{(3,4,14,24)}$|123|123|154|
|4004\*|$8376_{(3,4,14,25)}$|123|123|148|
|4005\*|$8379_{(3,4,15,16)}$|123|123|147|
|4006\*|$8390_{(3,4,15,27)}$|123|123|148|
|4007\*|$8394_{(3,4,16,20)}$|123|123|168|
|4008\*|$8401_{(3,4,16,27)}$|123|123|149|
|4009\*|$8436_{(3,4,21,22)}$|123|123|150|
|4010\*|$8451_{(3,4,24,25)}$|123|123|147|
|4011\*|$8457_{(3,5,6,7)}$|123|123|235|
|4012\*|$8458_{(3,5,6,8)}$|123|123|191|
|4013\*|$8459_{(3,5,6,9)}$|123|123|190|
|4014\*|$8461_{(3,5,6,11)}$|123|123|230|
|4015\*|$8462_{(3,5,6,12)}$|123|123|236|
|4016\*|$8478_{(3,5,7,8)}$|124|123|141|
|4017\*|$8479_{(3,5,7,9)}$|124|123|145|
|4018\*|$8480_{(3,5,7,10)}$|124|123|146|
|4019\*|$8481_{(3,5,7,11)}$|124|123|146|
|4020\*|$8482_{(3,5,7,12)}$|124|123|237|
|4021\*|$8483_{(3,5,7,13)}$|124|123|146|
|4022\*|$8484_{(3,5,7,14)}$|124|123|163|
|4023\*|$8485_{(3,5,7,15)}$|124|123|146|
|4024\*|$8486_{(3,5,7,16)}$|124|123|166|
|4025\*|$8487_{(3,5,7,17)}$|124|123|146|
|4026\*|$8488_{(3,5,7,18)}$|124|123|146|
|4027\*|$8489_{(3,5,7,19)}$|124|123|146|
|4028\*|$8490_{(3,5,7,20)}$|124|123|146|
|4029\*|$8491_{(3,5,7,21)}$|124|123|237|
|4030\*|$8492_{(3,5,7,22)}$|124|123|146|
|4031\*|$8493_{(3,5,7,23)}$|124|123|163|
|4032\*|$8494_{(3,5,7,24)}$|124|123|146|
|4033\*|$8495_{(3,5,7,25)}$|124|123|166|
|4034\*|$8496_{(3,5,7,26)}$|124|123|146|
|4035\*|$8497_{(3,5,7,27)}$|124|123|146|
|4036\*|$8498_{(3,5,8,9)}$|123|123|232|
|4037\*|$8519_{(3,5,9,12)}$|123|123|196|
|4038\*|$8536_{(3,5,10,12)}$|123|123|179|
|4039\*|$8540_{(3,5,10,16)}$|123|123|172|
|4040\*|$8553_{(3,5,11,13)}$|123|123|147|
|4041\*|$8559_{(3,5,11,19)}$|123|123|238|
|4042\*|$8569_{(3,5,12,14)}$|123|123|150|
|4043\*|$8571_{(3,5,12,16)}$|123|123|191|
|4044\*|$8576_{(3,5,12,21)}$|123|123|151|
|4045\*|$8578_{(3,5,12,23)}$|123|123|153|
|4046\*|$8588_{(3,5,13,19)}$|123|123|149|
|4047\*|$8598_{(3,5,14,16)}$|123|123|164|
|4048\*|$8603_{(3,5,14,21)}$|123|123|155|
|4049\*|$8605_{(3,5,14,23)}$|123|123|239|
|4050\*|$8607_{(3,5,14,25)}$|123|123|240|

</details>

<details>
<summary>Groups 4,051–4,200</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4051\*|$8610_{(3,5,15,16)}$|123|123|241|
|4052\*|$8611_{(3,5,15,17)}$|123|123|147|
|4053\*|$8621_{(3,5,15,27)}$|123|123|148|
|4054\*|$8623_{(3,5,16,18)}$|123|123|222|
|4055\*|$8626_{(3,5,16,21)}$|123|123|232|
|4056\*|$8630_{(3,5,16,25)}$|123|123|169|
|4057\*|$8642_{(3,5,17,27)}$|123|123|149|
|4058\*|$8661_{(3,5,20,22)}$|123|123|242|
|4059\*|$8668_{(3,5,21,23)}$|123|123|150|
|4060\*|$8670_{(3,5,21,25)}$|123|123|191|
|4061\*|$8679_{(3,5,23,25)}$|123|123|243|
|4062\*|$8683_{(3,5,24,26)}$|123|123|147|
|4063\*|$8688_{(3,6,7,8)}$|123|123|176|
|4064\*|$8689_{(3,6,7,9)}$|123|123|107|
|4065\*|$8697_{(3,6,7,17)}$|123|123|170|
|4066\*|$8707_{(3,6,7,27)}$|123|123|121|
|4067\*|$8708_{(3,6,8,9)}$|123|123|107|
|4068\*|$8727_{(3,6,9,10)}$|124|123|108|
|4069\*|$8728_{(3,6,9,11)}$|124|123|108|
|4070\*|$8729_{(3,6,9,12)}$|124|123|105|
|4071\*|$8730_{(3,6,9,13)}$|124|123|108|
|4072\*|$8731_{(3,6,9,14)}$|124|123|108|
|4073\*|$8732_{(3,6,9,15)}$|124|123|106|
|4074\*|$8733_{(3,6,9,16)}$|124|123|108|
|4075\*|$8734_{(3,6,9,17)}$|124|123|108|
|4076\*|$8735_{(3,6,9,18)}$|124|123|107|
|4077\*|$8736_{(3,6,9,19)}$|124|123|108|
|4078\*|$8737_{(3,6,9,20)}$|124|123|108|
|4079\*|$8738_{(3,6,9,21)}$|124|123|105|
|4080\*|$8739_{(3,6,9,22)}$|124|123|108|
|4081\*|$8740_{(3,6,9,23)}$|124|123|108|
|4082\*|$8741_{(3,6,9,24)}$|124|123|106|
|4083\*|$8742_{(3,6,9,25)}$|124|123|108|
|4084\*|$8743_{(3,6,9,26)}$|124|123|108|
|4085\*|$8744_{(3,6,9,27)}$|124|123|107|
|4086\*|$8747_{(3,6,10,13)}$|123|123|125|
|4087\*|$8748_{(3,6,10,14)}$|123|123|167|
|4088\*|$8750_{(3,6,10,16)}$|123|123|126|
|4089\*|$8751_{(3,6,10,17)}$|123|123|161|
|4090\*|$8754_{(3,6,10,20)}$|123|123|143|
|4091\*|$8764_{(3,6,11,14)}$|123|123|125|
|4092\*|$8767_{(3,6,11,17)}$|123|123|126|
|4093\*|$8769_{(3,6,11,19)}$|123|123|128|
|4094\*|$8772_{(3,6,11,22)}$|123|123|116|
|4095\*|$8777_{(3,6,11,27)}$|123|123|122|
|4096\*|$8780_{(3,6,12,15)}$|123|123|109|
|4097\*|$8783_{(3,6,12,18)}$|123|123|110|
|4098\*|$8786_{(3,6,12,21)}$|123|123|111|
|4099\*|$8795_{(3,6,13,16)}$|123|123|125|
|4100\*|$8796_{(3,6,13,17)}$|123|123|244|
|4101\*|$8799_{(3,6,13,20)}$|123|123|245|
|4102\*|$8809_{(3,6,14,17)}$|123|123|125|
|4103\*|$8811_{(3,6,14,19)}$|123|123|129|
|4104\*|$8814_{(3,6,14,22)}$|123|123|130|
|4105\*|$8817_{(3,6,14,25)}$|123|123|128|
|4106\*|$8822_{(3,6,15,18)}$|123|123|116|
|4107\*|$8825_{(3,6,15,21)}$|123|123|117|
|4108\*|$8828_{(3,6,15,24)}$|123|123|118|
|4109\*|$8831_{(3,6,15,27)}$|123|123|119|
|4110\*|$8838_{(3,6,16,23)}$|123|123|246|
|4111\*|$8841_{(3,6,16,26)}$|123|123|222|
|4112\*|$8844_{(3,6,17,19)}$|123|123|117|
|4113\*|$8850_{(3,6,17,25)}$|123|123|129|
|4114\*|$8861_{(3,6,18,27)}$|123|123|120|
|4115\*|$8864_{(3,6,19,22)}$|123|123|125|
|4116\*|$8867_{(3,6,19,25)}$|123|123|126|
|4117\*|$8872_{(3,6,20,23)}$|123|123|125|
|4118\*|$8875_{(3,6,20,26)}$|123|123|126|
|4119\*|$8879_{(3,6,21,24)}$|123|123|109|
|4120\*|$8882_{(3,6,21,27)}$|123|123|110|
|4121\*|$8885_{(3,6,22,25)}$|123|123|125|
|4122\*|$8890_{(3,6,23,26)}$|123|123|125|
|4123\*|$8894_{(3,6,24,27)}$|123|123|116|
|4124\*|$8898_{(3,7,8,9)}$|123|123|228|
|4125\*|$8904_{(3,7,8,15)}$|123|123|247|
|4126\*|$8916_{(3,7,8,27)}$|123|123|114|
|4127\*|$8938_{(3,7,10,14)}$|123|123|210|
|4128\*|$8953_{(3,7,11,13)}$|123|123|158|
|4129\*|$8954_{(3,7,11,14)}$|123|123|248|
|4130\*|$8959_{(3,7,11,19)}$|123|123|148|
|4131\*|$8969_{(3,7,12,14)}$|123|123|249|
|4132\*|$8971_{(3,7,12,16)}$|123|123|150|
|4133\*|$8976_{(3,7,12,21)}$|123|123|151|
|4134\*|$8980_{(3,7,12,25)}$|123|123|153|
|4135\*|$8983_{(3,7,13,14)}$|123|123|250|
|4136\*|$8988_{(3,7,13,19)}$|123|123|154|
|4137\*|$8998_{(3,7,14,16)}$|123|123|251|
|4138\*|$9003_{(3,7,14,21)}$|123|123|252|
|4139\*|$9007_{(3,7,14,25)}$|123|123|253|
|4140\*|$9011_{(3,7,15,17)}$|123|123|158|
|4141\*|$9021_{(3,7,15,27)}$|123|123|148|
|4142\*|$9026_{(3,7,16,21)}$|123|123|155|
|4143\*|$9030_{(3,7,16,25)}$|123|123|157|
|4144\*|$9042_{(3,7,17,27)}$|123|123|154|
|4145\*|$9061_{(3,7,20,22)}$|123|123|158|
|4146\*|$9068_{(3,7,21,23)}$|123|123|249|
|4147\*|$9070_{(3,7,21,25)}$|123|123|150|
|4148\*|$9079_{(3,7,23,25)}$|123|123|251|
|4149\*|$9083_{(3,7,24,26)}$|123|123|158|
|4150\*|$9091_{(3,8,9,13)}$|123|123|247|
|4151\*|$9126_{(3,8,11,15)}$|123|123|210|
|4152\*|$9127_{(3,8,11,16)}$|123|123|147|
|4153\*|$9130_{(3,8,11,19)}$|123|123|238|
|4154\*|$9143_{(3,8,12,17)}$|123|123|150|
|4155\*|$9147_{(3,8,12,21)}$|123|123|151|
|4156\*|$9152_{(3,8,12,26)}$|123|123|153|
|4157\*|$9173_{(3,8,14,20)}$|123|123|254|
|4158\*|$9178_{(3,8,14,25)}$|123|123|238|
|4159\*|$9180_{(3,8,14,27)}$|123|123|214|
|4160\*|$9188_{(3,8,15,23)}$|123|123|255|
|4161\*|$9192_{(3,8,15,27)}$|123|123|148|
|4162\*|$9195_{(3,8,16,19)}$|123|123|149|
|4163\*|$9207_{(3,8,17,21)}$|123|123|155|
|4164\*|$9212_{(3,8,17,26)}$|123|123|239|
|4165\*|$9235_{(3,8,20,25)}$|123|123|242|
|4166\*|$9242_{(3,8,21,26)}$|123|123|150|
|4167\*|$9252_{(3,8,23,27)}$|123|123|256|
|4168\*|$9261_{(3,9,10,13)}$|123|123|138|
|4169\*|$9264_{(3,9,10,16)}$|123|123|125|
|4170\*|$9278_{(3,9,11,14)}$|123|123|138|
|4171\*|$9281_{(3,9,11,17)}$|123|123|125|
|4172\*|$9283_{(3,9,11,19)}$|123|123|128|
|4173\*|$9289_{(3,9,11,25)}$|123|123|116|
|4174\*|$9297_{(3,9,12,18)}$|123|123|109|
|4175\*|$9300_{(3,9,12,21)}$|123|123|111|
|4176\*|$9306_{(3,9,12,27)}$|123|123|110|
|4177\*|$9309_{(3,9,13,16)}$|123|123|138|
|4178\*|$9323_{(3,9,14,17)}$|123|123|138|
|4179\*|$9325_{(3,9,14,19)}$|123|123|130|
|4180\*|$9331_{(3,9,14,25)}$|123|123|128|
|4181\*|$9336_{(3,9,15,18)}$|123|123|133|
|4182\*|$9339_{(3,9,15,21)}$|123|123|134|
|4183\*|$9345_{(3,9,15,27)}$|123|123|135|
|4184\*|$9358_{(3,9,17,19)}$|123|123|129|
|4185\*|$9364_{(3,9,17,25)}$|123|123|130|
|4186\*|$9369_{(3,9,18,21)}$|123|123|117|
|4187\*|$9375_{(3,9,18,27)}$|123|123|118|
|4188\*|$9378_{(3,9,19,22)}$|123|123|138|
|4189\*|$9381_{(3,9,19,25)}$|123|123|125|
|4190\*|$9386_{(3,9,20,23)}$|123|123|138|
|4191\*|$9389_{(3,9,20,26)}$|123|123|125|
|4192\*|$9393_{(3,9,21,24)}$|123|123|136|
|4193\*|$9396_{(3,9,21,27)}$|123|123|109|
|4194\*|$9399_{(3,9,22,25)}$|123|123|138|
|4195\*|$9404_{(3,9,23,26)}$|123|123|138|
|4196\*|$9408_{(3,9,24,27)}$|123|123|133|
|4197\*|$9412_{(3,10,11,12)}$|123|123|228|
|4198\*|$9414_{(3,10,11,14)}$|123|123|231|
|4199\*|$9419_{(3,10,11,19)}$|123|123|229|
|4200\*|$9423_{(3,10,11,23)}$|123|123|257|

</details>

<details>
<summary>Groups 4,201–4,350</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4201\*|$9434_{(3,10,12,19)}$|123|123|191|
|4202\*|$9436_{(3,10,12,21)}$|123|123|190|
|4203\*|$9445_{(3,10,13,16)}$|123|123|157|
|4204\*|$9449_{(3,10,13,20)}$|123|123|258|
|4205\*|$9460_{(3,10,14,18)}$|123|123|154|
|4206\*|$9467_{(3,10,14,25)}$|123|123|148|
|4207\*|$9476_{(3,10,15,22)}$|123|123|147|
|4208\*|$9481_{(3,10,15,27)}$|123|123|148|
|4209\*|$9485_{(3,10,16,20)}$|123|123|201|
|4210\*|$9509_{(3,10,18,25)}$|123|123|147|
|4211\*|$9513_{(3,10,19,21)}$|123|123|232|
|4212\*|$9537_{(3,10,22,27)}$|123|123|149|
|4213\*|$9538_{(3,10,23,24)}$|123|123|259|
|4214\*|$9554_{(3,11,12,19)}$|123|123|235|
|4215\*|$9555_{(3,11,12,20)}$|123|123|191|
|4216\*|$9556_{(3,11,12,21)}$|123|123|190|
|4217\*|$9568_{(3,11,13,19)}$|123|123|146|
|4218\*|$9579_{(3,11,14,17)}$|123|123|157|
|4219\*|$9581_{(3,11,14,19)}$|123|123|163|
|4220\*|$9584_{(3,11,14,22)}$|123|123|164|
|4221\*|$9587_{(3,11,14,25)}$|123|123|165|
|4222\*|$9592_{(3,11,15,18)}$|123|123|260|
|4223\*|$9593_{(3,11,15,19)}$|123|123|146|
|4224\*|$9594_{(3,11,15,20)}$|123|123|258|
|4225\*|$9597_{(3,11,15,23)}$|123|123|147|
|4226\*|$9601_{(3,11,15,27)}$|123|123|148|
|4227\*|$9604_{(3,11,16,19)}$|123|123|146|
|4228\*|$9614_{(3,11,17,19)}$|123|123|163|
|4229\*|$9620_{(3,11,17,25)}$|123|123|164|
|4230\*|$9623_{(3,11,18,19)}$|123|123|146|
|4231\*|$9630_{(3,11,18,26)}$|123|123|147|
|4232\*|$9632_{(3,11,19,20)}$|124|123|261|
|4233\*|$9633_{(3,11,19,21)}$|124|123|145|
|4234\*|$9634_{(3,11,19,22)}$|124|123|166|
|4235\*|$9635_{(3,11,19,23)}$|124|123|262|
|4236\*|$9636_{(3,11,19,24)}$|124|123|146|
|4237\*|$9637_{(3,11,19,25)}$|124|123|166|
|4238\*|$9638_{(3,11,19,26)}$|124|123|262|
|4239\*|$9639_{(3,11,19,27)}$|124|123|146|
|4240\*|$9640_{(3,11,20,21)}$|123|123|232|
|4241\*|$9646_{(3,11,20,27)}$|123|123|201|
|4242\*|$9655_{(3,11,22,25)}$|123|123|169|
|4243\*|$9661_{(3,11,23,27)}$|123|123|149|
|4244\*|$9668_{(3,12,13,14)}$|123|123|263|
|4245\*|$9675_{(3,12,13,21)}$|123|123|108|
|4246\*|$9676_{(3,12,13,22)}$|123|123|125|
|4247\*|$9683_{(3,12,14,16)}$|123|123|130|
|4248\*|$9688_{(3,12,14,21)}$|123|123|108|
|4249\*|$9690_{(3,12,14,23)}$|123|123|125|
|4250\*|$9692_{(3,12,14,25)}$|123|123|128|
|4251\*|$9697_{(3,12,15,18)}$|123|123|118|
|4252\*|$9699_{(3,12,15,20)}$|123|123|187|
|4253\*|$9700_{(3,12,15,21)}$|123|123|106|
|4254\*|$9703_{(3,12,15,24)}$|123|123|116|
|4255\*|$9706_{(3,12,15,27)}$|123|123|119|
|4256\*|$9711_{(3,12,16,21)}$|123|123|108|
|4257\*|$9715_{(3,12,16,25)}$|123|123|125|
|4258\*|$9721_{(3,12,17,21)}$|123|123|108|
|4259\*|$9726_{(3,12,17,26)}$|123|123|125|
|4260\*|$9730_{(3,12,18,21)}$|123|123|106|
|4261\*|$9736_{(3,12,18,27)}$|123|123|116|
|4262\*|$9737_{(3,12,19,20)}$|123|123|176|
|4263\*|$9738_{(3,12,19,21)}$|123|123|107|
|4264\*|$9745_{(3,12,20,21)}$|123|123|107|
|4265\*|$9748_{(3,12,20,24)}$|123|123|112|
|4266\*|$9752_{(3,12,21,22)}$|124|123|108|
|4267\*|$9753_{(3,12,21,23)}$|124|123|108|
|4268\*|$9754_{(3,12,21,24)}$|124|123|107|
|4269\*|$9755_{(3,12,21,25)}$|124|123|108|
|4270\*|$9756_{(3,12,21,26)}$|124|123|108|
|4271\*|$9757_{(3,12,21,27)}$|124|123|107|
|4272\*|$9764_{(3,12,23,25)}$|123|123|129|
|4273\*|$9769_{(3,12,24,27)}$|123|123|120|
|4274\*|$9773_{(3,13,14,15)}$|123|123|157|
|4275\*|$9783_{(3,13,14,25)}$|123|123|165|
|4276\*|$9795_{(3,13,15,25)}$|123|123|164|
|4277\*|$9797_{(3,13,15,27)}$|123|123|165|
|4278\*|$9801_{(3,13,16,20)}$|123|123|194|
|4279\*|$9811_{(3,13,17,20)}$|123|123|196|
|4280\*|$9828_{(3,13,19,20)}$|123|123|264|
|4281\*|$9843_{(3,13,21,22)}$|123|123|174|
|4282\*|$9862_{(3,13,25,27)}$|123|123|169|
|4283\*|$9873_{(3,14,15,25)}$|123|123|163|
|4284\*|$9874_{(3,14,15,26)}$|123|123|164|
|4285\*|$9875_{(3,14,15,27)}$|123|123|165|
|4286\*|$9884_{(3,14,16,25)}$|123|123|166|
|4287\*|$9894_{(3,14,17,25)}$|123|123|163|
|4288\*|$9899_{(3,14,18,21)}$|123|123|196|
|4289\*|$9903_{(3,14,18,25)}$|123|123|146|
|4290\*|$9908_{(3,14,19,22)}$|123|123|173|
|4291\*|$9911_{(3,14,19,25)}$|123|123|166|
|4292\*|$9918_{(3,14,20,25)}$|123|123|262|
|4293\*|$9922_{(3,14,21,23)}$|123|123|174|
|4294\*|$9924_{(3,14,21,25)}$|123|123|237|
|4295\*|$9929_{(3,14,22,25)}$|123|123|166|
|4296\*|$9933_{(3,14,23,25)}$|123|123|265|
|4297\*|$9936_{(3,14,24,25)}$|123|123|146|
|4298\*|$9939_{(3,14,25,26)}$|124|123|266|
|4299\*|$9940_{(3,14,25,27)}$|124|123|166|
|4300\*|$9941_{(3,14,26,27)}$|123|123|169|
|4301\*|$9945_{(3,15,16,20)}$|123|123|222|
|4302\*|$9952_{(3,15,16,27)}$|123|123|146|
|4303\*|$9962_{(3,15,17,27)}$|123|123|146|
|4304\*|$9971_{(3,15,18,27)}$|123|123|141|
|4305\*|$9975_{(3,15,19,23)}$|123|123|171|
|4306\*|$9979_{(3,15,19,27)}$|123|123|146|
|4307\*|$9985_{(3,15,20,26)}$|123|123|179|
|4308\*|$9986_{(3,15,20,27)}$|123|123|146|
|4309\*|$9989_{(3,15,21,24)}$|123|123|144|
|4310\*|$9992_{(3,15,21,27)}$|123|123|145|
|4311\*|$9997_{(3,15,22,27)}$|123|123|146|
|4312\*|$10001_{(3,15,23,27)}$|123|123|146|
|4313\*|$10004_{(3,15,24,27)}$|123|123|141|
|4314\*|$10005_{(3,15,25,26)}$|123|123|173|
|4315\*|$10006_{(3,15,25,27)}$|123|123|166|
|4316\*|$10007_{(3,15,26,27)}$|123|123|166|
|4317\*|$10008_{(3,16,17,18)}$|123|123|157|
|4318\*|$10014_{(3,16,17,24)}$|123|123|230|
|4319\*|$10023_{(3,16,18,24)}$|123|123|231|
|4320\*|$10045_{(3,16,21,25)}$|123|123|174|
|4321\*|$10048_{(3,16,22,23)}$|123|123|267|
|4322\*|$10055_{(3,16,23,26)}$|123|123|122|
|4323\*|$10066_{(3,17,18,22)}$|123|123|161|
|4324\*|$10068_{(3,17,18,24)}$|123|123|225|
|4325\*|$10077_{(3,17,19,25)}$|123|123|173|
|4326\*|$10083_{(3,17,20,24)}$|123|123|210|
|4327\*|$10091_{(3,17,21,26)}$|123|123|174|
|4328\*|$10093_{(3,17,22,23)}$|123|123|268|
|4329\*|$10111_{(3,18,19,23)}$|123|123|227|
|4330\*|$10114_{(3,18,19,26)}$|123|123|171|
|4331\*|$10117_{(3,18,20,22)}$|123|123|112|
|4332\*|$10126_{(3,18,21,25)}$|123|123|112|
|4333\*|$10128_{(3,18,21,27)}$|123|123|144|
|4334\*|$10129_{(3,18,22,23)}$|123|123|170|
|4335\*|$10144_{(3,19,20,21)}$|123|123|228|
|4336\*|$10159_{(3,19,22,25)}$|123|123|157|
|4337\*|$10165_{(3,19,23,27)}$|123|123|154|
|4338\*|$10185_{(3,20,23,26)}$|123|123|157|
|4339\*|$10199_{(3,21,23,25)}$|123|123|130|
|4340\*|$10204_{(3,21,24,27)}$|123|123|118|
|4341\*|$10208_{(3,22,23,24)}$|123|123|157|
|4342\*|$10227_{(3,25,26,27)}$|123|123|157|
|4343\*|$10231_{(4,5,6,10)}$|124|123|108|
|4344\*|$10232_{(4,5,6,11)}$|124|123|108|
|4345\*|$10233_{(4,5,6,12)}$|124|123|108|
|4346\*|$10234_{(4,5,6,13)}$|124|123|105|
|4347\*|$10235_{(4,5,6,14)}$|124|123|106|
|4348\*|$10236_{(4,5,6,15)}$|124|123|107|
|4349\*|$10237_{(4,5,6,16)}$|124|123|108|
|4350\*|$10238_{(4,5,6,17)}$|124|123|108|

</details>

<details>
<summary>Groups 4,351–4,500</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4351\*|$10239_{(4,5,6,18)}$|124|123|108|
|4352\*|$10240_{(4,5,6,19)}$|124|123|108|
|4353\*|$10241_{(4,5,6,20)}$|124|123|108|
|4354\*|$10242_{(4,5,6,21)}$|124|123|108|
|4355\*|$10243_{(4,5,6,22)}$|124|123|105|
|4356\*|$10244_{(4,5,6,23)}$|124|123|106|
|4357\*|$10245_{(4,5,6,24)}$|124|123|107|
|4358\*|$10246_{(4,5,6,25)}$|124|123|108|
|4359\*|$10247_{(4,5,6,26)}$|124|123|108|
|4360\*|$10248_{(4,5,6,27)}$|124|123|108|
|4361\*|$10249_{(4,5,7,8)}$|123|123|109|
|4362\*|$10259_{(4,5,7,18)}$|123|123|113|
|4363\*|$10269_{(4,5,8,9)}$|123|123|116|
|4364\*|$10290_{(4,5,9,12)}$|123|123|182|
|4365\*|$10291_{(4,5,9,13)}$|123|123|161|
|4366\*|$10292_{(4,5,9,14)}$|123|123|203|
|4367\*|$10306_{(4,5,10,11)}$|123|123|125|
|4368\*|$10307_{(4,5,10,12)}$|123|123|126|
|4369\*|$10310_{(4,5,10,15)}$|123|123|172|
|4370\*|$10323_{(4,5,11,12)}$|123|123|125|
|4371\*|$10354_{(4,5,13,14)}$|123|123|109|
|4372\*|$10355_{(4,5,13,15)}$|123|123|110|
|4373\*|$10362_{(4,5,13,22)}$|123|123|111|
|4374\*|$10368_{(4,5,14,15)}$|123|123|116|
|4375\*|$10375_{(4,5,14,22)}$|123|123|117|
|4376\*|$10376_{(4,5,14,23)}$|123|123|118|
|4377\*|$10377_{(4,5,14,24)}$|123|123|119|
|4378\*|$10389_{(4,5,15,24)}$|123|123|120|
|4379\*|$10393_{(4,5,16,17)}$|123|123|125|
|4380\*|$10394_{(4,5,16,18)}$|123|123|126|
|4381\*|$10404_{(4,5,17,18)}$|123|123|125|
|4382\*|$10423_{(4,5,19,20)}$|123|123|125|
|4383\*|$10424_{(4,5,19,21)}$|123|123|126|
|4384\*|$10431_{(4,5,20,21)}$|123|123|125|
|4385\*|$10444_{(4,5,22,23)}$|123|123|109|
|4386\*|$10445_{(4,5,22,24)}$|123|123|110|
|4387\*|$10449_{(4,5,23,24)}$|123|123|116|
|4388\*|$10456_{(4,5,25,26)}$|123|123|125|
|4389\*|$10457_{(4,5,25,27)}$|123|123|126|
|4390\*|$10458_{(4,5,26,27)}$|123|123|125|
|4391\*|$10460_{(4,6,7,9)}$|123|123|109|
|4392\*|$10468_{(4,6,7,17)}$|123|123|114|
|4393\*|$10480_{(4,6,8,10)}$|123|123|269|
|4394\*|$10482_{(4,6,8,12)}$|123|123|114|
|4395\*|$10516_{(4,6,10,11)}$|123|123|138|
|4396\*|$10517_{(4,6,10,12)}$|123|123|125|
|4397\*|$10519_{(4,6,10,14)}$|123|123|210|
|4398\*|$10525_{(4,6,10,20)}$|123|123|211|
|4399\*|$10533_{(4,6,11,12)}$|123|123|138|
|4400\*|$10565_{(4,6,13,15)}$|123|123|109|
|4401\*|$10572_{(4,6,13,22)}$|123|123|111|
|4402\*|$10574_{(4,6,13,24)}$|123|123|110|
|4403\*|$10578_{(4,6,14,15)}$|123|123|133|
|4404\*|$10585_{(4,6,14,22)}$|123|123|134|
|4405\*|$10587_{(4,6,14,24)}$|123|123|135|
|4406\*|$10597_{(4,6,15,22)}$|123|123|117|
|4407\*|$10599_{(4,6,15,24)}$|123|123|118|
|4408\*|$10603_{(4,6,16,17)}$|123|123|138|
|4409\*|$10604_{(4,6,16,18)}$|123|123|125|
|4410\*|$10614_{(4,6,17,18)}$|123|123|138|
|4411\*|$10621_{(4,6,17,25)}$|123|123|161|
|4412\*|$10623_{(4,6,17,27)}$|123|123|212|
|4413\*|$10633_{(4,6,19,20)}$|123|123|138|
|4414\*|$10634_{(4,6,19,21)}$|123|123|125|
|4415\*|$10641_{(4,6,20,21)}$|123|123|138|
|4416\*|$10654_{(4,6,22,23)}$|123|123|136|
|4417\*|$10655_{(4,6,22,24)}$|123|123|109|
|4418\*|$10659_{(4,6,23,24)}$|123|123|133|
|4419\*|$10666_{(4,6,25,26)}$|123|123|138|
|4420\*|$10667_{(4,6,25,27)}$|123|123|125|
|4421\*|$10668_{(4,6,26,27)}$|123|123|138|
|4422\*|$10669_{(4,7,8,9)}$|123|123|118|
|4423\*|$10672_{(4,7,8,12)}$|123|123|112|
|4424\*|$10689_{(4,7,9,11)}$|123|123|112|
|4425\*|$10708_{(4,7,10,13)}$|123|123|135|
|4426\*|$10711_{(4,7,10,16)}$|123|123|175|
|4427\*|$10714_{(4,7,10,19)}$|123|123|176|
|4428\*|$10718_{(4,7,10,23)}$|123|123|182|
|4429\*|$10725_{(4,7,11,14)}$|123|123|125|
|4430\*|$10728_{(4,7,11,17)}$|123|123|126|
|4431\*|$10732_{(4,7,11,21)}$|123|123|116|
|4432\*|$10741_{(4,7,12,15)}$|123|123|125|
|4433\*|$10744_{(4,7,12,18)}$|123|123|126|
|4434\*|$10746_{(4,7,12,20)}$|123|123|114|
|4435\*|$10752_{(4,7,12,26)}$|123|123|178|
|4436\*|$10756_{(4,7,13,16)}$|123|123|109|
|4437\*|$10759_{(4,7,13,19)}$|123|123|183|
|4438\*|$10762_{(4,7,13,22)}$|123|123|184|
|4439\*|$10770_{(4,7,14,17)}$|123|123|125|
|4440\*|$10774_{(4,7,14,21)}$|123|123|185|
|4441\*|$10777_{(4,7,14,24)}$|123|123|186|
|4442\*|$10780_{(4,7,14,27)}$|123|123|116|
|4443\*|$10783_{(4,7,15,18)}$|123|123|125|
|4444\*|$10791_{(4,7,15,26)}$|123|123|187|
|4445\*|$10801_{(4,7,16,25)}$|123|123|118|
|4446\*|$10806_{(4,7,17,20)}$|123|123|168|
|4447\*|$10810_{(4,7,17,24)}$|123|123|129|
|4448\*|$10813_{(4,7,17,27)}$|123|123|130|
|4449\*|$10821_{(4,7,18,26)}$|123|123|115|
|4450\*|$10825_{(4,7,19,22)}$|123|123|188|
|4451\*|$10828_{(4,7,19,25)}$|123|123|175|
|4452\*|$10833_{(4,7,20,23)}$|123|123|189|
|4453\*|$10836_{(4,7,20,26)}$|123|123|126|
|4454\*|$10840_{(4,7,21,24)}$|123|123|189|
|4455\*|$10843_{(4,7,21,27)}$|123|123|126|
|4456\*|$10846_{(4,7,22,25)}$|123|123|109|
|4457\*|$10851_{(4,7,23,26)}$|123|123|125|
|4458\*|$10855_{(4,7,24,27)}$|123|123|125|
|4459\*|$10860_{(4,8,9,11)}$|123|123|121|
|4460\*|$10861_{(4,8,9,12)}$|123|123|170|
|4461\*|$10866_{(4,8,9,17)}$|123|123|143|
|4462\*|$10877_{(4,8,10,11)}$|123|123|113|
|4463\*|$10880_{(4,8,10,14)}$|123|123|147|
|4464\*|$10881_{(4,8,10,15)}$|123|123|127|
|4465\*|$10884_{(4,8,10,18)}$|123|123|197|
|4466\*|$10886_{(4,8,10,20)}$|123|123|198|
|4467\*|$10887_{(4,8,10,21)}$|123|123|140|
|4468\*|$10890_{(4,8,10,24)}$|123|123|199|
|4469\*|$10897_{(4,8,11,15)}$|123|123|147|
|4470\*|$10901_{(4,8,11,19)}$|123|123|142|
|4471\*|$10917_{(4,8,12,20)}$|123|123|142|
|4472\*|$10928_{(4,8,13,17)}$|123|123|150|
|4473\*|$10933_{(4,8,13,22)}$|123|123|205|
|4474\*|$10937_{(4,8,13,26)}$|123|123|153|
|4475\*|$10938_{(4,8,13,27)}$|123|123|114|
|4476\*|$10942_{(4,8,14,18)}$|123|123|147|
|4477\*|$10944_{(4,8,14,20)}$|123|123|206|
|4478\*|$10946_{(4,8,14,22)}$|123|123|143|
|4479\*|$10948_{(4,8,14,24)}$|123|123|207|
|4480\*|$10955_{(4,8,15,19)}$|123|123|115|
|4481\*|$10959_{(4,8,15,23)}$|123|123|143|
|4482\*|$10979_{(4,8,17,22)}$|123|123|155|
|4483\*|$10982_{(4,8,17,25)}$|123|123|142|
|4484\*|$10983_{(4,8,17,26)}$|123|123|157|
|4485\*|$10985_{(4,8,18,19)}$|123|123|170|
|4486\*|$10990_{(4,8,18,24)}$|123|123|149|
|4487\*|$10992_{(4,8,18,26)}$|123|123|143|
|4488\*|$10997_{(4,8,19,23)}$|123|123|208|
|4489\*|$11001_{(4,8,19,27)}$|123|123|197|
|4490\*|$11005_{(4,8,20,24)}$|123|123|208|
|4491\*|$11018_{(4,8,22,26)}$|123|123|150|
|4492\*|$11023_{(4,8,23,27)}$|123|123|147|
|4493\*|$11034_{(4,9,10,15)}$|123|123|147|
|4494\*|$11040_{(4,9,10,21)}$|123|123|198|
|4495\*|$11050_{(4,9,11,15)}$|123|123|182|
|4496\*|$11056_{(4,9,11,21)}$|123|123|214|
|4497\*|$11081_{(4,9,13,17)}$|123|123|122|
|4498\*|$11082_{(4,9,13,18)}$|123|123|150|
|4499\*|$11086_{(4,9,13,22)}$|123|123|205|
|4500\*|$11090_{(4,9,13,26)}$|123|123|213|

</details>

<details>
<summary>Groups 4,501–4,650</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4501\*|$11091_{(4,9,13,27)}$|123|123|153|
|4502\*|$11096_{(4,9,14,19)}$|123|123|206|
|4503\*|$11101_{(4,9,14,24)}$|123|123|207|
|4504\*|$11110_{(4,9,15,21)}$|123|123|206|
|4505\*|$11135_{(4,9,17,25)}$|123|123|154|
|4506\*|$11136_{(4,9,17,26)}$|123|123|215|
|4507\*|$11141_{(4,9,18,22)}$|123|123|155|
|4508\*|$11146_{(4,9,18,27)}$|123|123|157|
|4509\*|$11151_{(4,9,19,24)}$|123|123|208|
|4510\*|$11171_{(4,9,22,26)}$|123|123|167|
|4511\*|$11172_{(4,9,22,27)}$|123|123|150|
|4512\*|$11183_{(4,10,11,12)}$|123|123|157|
|4513\*|$11184_{(4,10,11,13)}$|123|123|225|
|4514\*|$11186_{(4,10,11,15)}$|123|123|217|
|4515\*|$11191_{(4,10,11,20)}$|123|123|218|
|4516\*|$11216_{(4,10,13,16)}$|123|123|190|
|4517\*|$11219_{(4,10,13,19)}$|123|123|191|
|4518\*|$11231_{(4,10,14,18)}$|123|123|154|
|4519\*|$11233_{(4,10,14,20)}$|123|123|147|
|4520\*|$11237_{(4,10,14,24)}$|123|123|148|
|4521\*|$11246_{(4,10,15,21)}$|123|123|147|
|4522\*|$11258_{(4,10,16,22)}$|123|123|192|
|4523\*|$11269_{(4,10,17,23)}$|123|123|147|
|4524\*|$11279_{(4,10,18,24)}$|123|123|147|
|4525\*|$11294_{(4,10,20,24)}$|123|123|149|
|4526\*|$11311_{(4,10,23,26)}$|123|123|219|
|4527\*|$11340_{(4,11,13,20)}$|123|123|150|
|4528\*|$11342_{(4,11,13,22)}$|123|123|151|
|4529\*|$11350_{(4,11,14,17)}$|123|123|157|
|4530\*|$11354_{(4,11,14,21)}$|123|123|164|
|4531\*|$11357_{(4,11,14,24)}$|123|123|165|
|4532\*|$11364_{(4,11,15,19)}$|123|123|196|
|4533\*|$11379_{(4,11,16,23)}$|123|123|147|
|4534\*|$11390_{(4,11,17,24)}$|123|123|164|
|4535\*|$11412_{(4,11,20,22)}$|123|123|155|
|4536\*|$11420_{(4,11,21,24)}$|123|123|169|
|4537\*|$11446_{(4,12,13,21)}$|123|123|150|
|4538\*|$11447_{(4,12,13,22)}$|123|123|151|
|4539\*|$11454_{(4,12,14,16)}$|123|123|154|
|4540\*|$11462_{(4,12,14,24)}$|123|123|148|
|4541\*|$11467_{(4,12,15,17)}$|123|123|194|
|4542\*|$11468_{(4,12,15,18)}$|123|123|157|
|4543\*|$11470_{(4,12,15,20)}$|123|123|161|
|4544\*|$11476_{(4,12,15,26)}$|123|123|225|
|4545\*|$11485_{(4,12,16,24)}$|123|123|147|
|4546\*|$11518_{(4,12,20,23)}$|123|123|226|
|4547\*|$11523_{(4,12,21,22)}$|123|123|155|
|4548\*|$11544_{(4,13,14,15)}$|123|123|118|
|4549\*|$11551_{(4,13,14,22)}$|123|123|106|
|4550\*|$11552_{(4,13,14,23)}$|123|123|116|
|4551\*|$11553_{(4,13,14,24)}$|123|123|119|
|4552\*|$11563_{(4,13,15,22)}$|123|123|106|
|4553\*|$11565_{(4,13,15,24)}$|123|123|116|
|4554\*|$11577_{(4,13,16,25)}$|123|123|116|
|4555\*|$11584_{(4,13,17,22)}$|123|123|108|
|4556\*|$11588_{(4,13,17,26)}$|123|123|125|
|4557\*|$11593_{(4,13,18,22)}$|123|123|108|
|4558\*|$11598_{(4,13,18,27)}$|123|123|125|
|4559\*|$11605_{(4,13,19,26)}$|123|123|182|
|4560\*|$11608_{(4,13,20,22)}$|123|123|220|
|4561\*|$11614_{(4,13,21,22)}$|123|123|220|
|4562\*|$11620_{(4,13,22,23)}$|124|123|107|
|4563\*|$11621_{(4,13,22,24)}$|124|123|107|
|4564\*|$11623_{(4,13,22,26)}$|124|123|108|
|4565\*|$11624_{(4,13,22,27)}$|124|123|108|
|4566\*|$11625_{(4,13,23,24)}$|123|123|120|
|4567\*|$11643_{(4,14,15,24)}$|123|123|141|
|4568\*|$11650_{(4,14,16,20)}$|123|123|121|
|4569\*|$11654_{(4,14,16,24)}$|123|123|146|
|4570\*|$11656_{(4,14,16,26)}$|123|123|147|
|4571\*|$11664_{(4,14,17,24)}$|123|123|163|
|4572\*|$11667_{(4,14,17,27)}$|123|123|164|
|4573\*|$11671_{(4,14,18,22)}$|123|123|196|
|4574\*|$11673_{(4,14,18,24)}$|123|123|146|
|4575\*|$11681_{(4,14,19,24)}$|123|123|221|
|4576\*|$11688_{(4,14,20,24)}$|123|123|221|
|4577\*|$11690_{(4,14,20,26)}$|123|123|222|
|4578\*|$11694_{(4,14,21,24)}$|123|123|223|
|4579\*|$11698_{(4,14,22,23)}$|123|123|144|
|4580\*|$11699_{(4,14,22,24)}$|123|123|145|
|4581\*|$11703_{(4,14,23,24)}$|123|123|141|
|4582\*|$11707_{(4,14,24,25)}$|124|123|146|
|4583\*|$11708_{(4,14,24,26)}$|124|123|146|
|4584\*|$11709_{(4,14,24,27)}$|124|123|166|
|4585\*|$11723_{(4,15,16,27)}$|123|123|147|
|4586\*|$11729_{(4,15,17,23)}$|123|123|114|
|4587\*|$11731_{(4,15,17,25)}$|123|123|132|
|4588\*|$11765_{(4,15,22,24)}$|123|123|144|
|4589\*|$11779_{(4,16,17,18)}$|123|123|157|
|4590\*|$11829_{(4,16,24,26)}$|123|123|171|
|4591\*|$11849_{(4,17,19,26)}$|123|123|112|
|4592\*|$11867_{(4,17,22,26)}$|123|123|174|
|4593\*|$11875_{(4,17,24,27)}$|123|123|173|
|4594\*|$11882_{(4,18,19,23)}$|123|123|227|
|4595\*|$11903_{(4,18,22,26)}$|123|123|122|
|4596\*|$11904_{(4,18,22,27)}$|123|123|174|
|4597\*|$11915_{(4,19,20,21)}$|123|123|157|
|4598\*|$11930_{(4,19,22,25)}$|123|123|190|
|4599\*|$11936_{(4,19,23,27)}$|123|123|154|
|4600\*|$11956_{(4,20,23,26)}$|123|123|157|
|4601\*|$11970_{(4,21,23,25)}$|123|123|154|
|4602\*|$11975_{(4,21,24,27)}$|123|123|157|
|4603\*|$11979_{(4,22,23,24)}$|123|123|118|
|4604\*|$11998_{(4,25,26,27)}$|123|123|157|
|4605\*|$11999_{(5,6,7,8)}$|123|123|135|
|4606\*|$12019_{(5,6,8,9)}$|123|123|109|
|4607\*|$12056_{(5,6,10,11)}$|123|123|125|
|4608\*|$12057_{(5,6,10,12)}$|123|123|126|
|4609\*|$12073_{(5,6,11,12)}$|123|123|125|
|4610\*|$12076_{(5,6,11,15)}$|123|123|210|
|4611\*|$12082_{(5,6,11,21)}$|123|123|211|
|4612\*|$12104_{(5,6,13,14)}$|123|123|135|
|4613\*|$12105_{(5,6,13,15)}$|123|123|175|
|4614\*|$12108_{(5,6,13,18)}$|123|123|270|
|4615\*|$12112_{(5,6,13,22)}$|123|123|176|
|4616\*|$12115_{(5,6,13,25)}$|123|123|200|
|4617\*|$12118_{(5,6,14,15)}$|123|123|109|
|4618\*|$12125_{(5,6,14,22)}$|123|123|183|
|4619\*|$12126_{(5,6,14,23)}$|123|123|184|
|4620\*|$12139_{(5,6,15,24)}$|123|123|118|
|4621\*|$12143_{(5,6,16,17)}$|123|123|125|
|4622\*|$12144_{(5,6,16,18)}$|123|123|126|
|4623\*|$12154_{(5,6,17,18)}$|123|123|125|
|4624\*|$12170_{(5,6,18,25)}$|123|123|168|
|4625\*|$12173_{(5,6,19,20)}$|123|123|189|
|4626\*|$12174_{(5,6,19,21)}$|123|123|126|
|4627\*|$12181_{(5,6,20,21)}$|123|123|125|
|4628\*|$12194_{(5,6,22,23)}$|123|123|188|
|4629\*|$12195_{(5,6,22,24)}$|123|123|175|
|4630\*|$12199_{(5,6,23,24)}$|123|123|109|
|4631\*|$12206_{(5,6,25,26)}$|123|123|189|
|4632\*|$12207_{(5,6,25,27)}$|123|123|126|
|4633\*|$12208_{(5,6,26,27)}$|123|123|125|
|4634\*|$12209_{(5,7,8,9)}$|123|123|190|
|4635\*|$12230_{(5,7,9,12)}$|123|123|193|
|4636\*|$12264_{(5,7,11,13)}$|123|123|147|
|4637\*|$12270_{(5,7,11,19)}$|123|123|198|
|4638\*|$12280_{(5,7,12,14)}$|123|123|271|
|4639\*|$12281_{(5,7,12,15)}$|123|123|272|
|4640\*|$12282_{(5,7,12,16)}$|123|123|141|
|4641\*|$12284_{(5,7,12,18)}$|123|123|270|
|4642\*|$12287_{(5,7,12,21)}$|123|123|229|
|4643\*|$12289_{(5,7,12,23)}$|123|123|273|
|4644\*|$12299_{(5,7,13,19)}$|123|123|206|
|4645\*|$12309_{(5,7,14,16)}$|123|123|150|
|4646\*|$12314_{(5,7,14,21)}$|123|123|274|
|4647\*|$12316_{(5,7,14,23)}$|123|123|205|
|4648\*|$12318_{(5,7,14,25)}$|123|123|153|
|4649\*|$12322_{(5,7,15,17)}$|123|123|147|
|4650\*|$12332_{(5,7,15,27)}$|123|123|198|

</details>

<details>
<summary>Groups 4,651–4,800</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4651\*|$12341_{(5,7,16,25)}$|123|123|157|
|4652\*|$12353_{(5,7,17,27)}$|123|123|154|
|4653\*|$12372_{(5,7,20,22)}$|123|123|208|
|4654\*|$12379_{(5,7,21,23)}$|123|123|275|
|4655\*|$12381_{(5,7,21,25)}$|123|123|141|
|4656\*|$12390_{(5,7,23,25)}$|123|123|150|
|4657\*|$12394_{(5,7,24,26)}$|123|123|147|
|4658\*|$12419_{(5,8,10,13)}$|123|123|125|
|4659\*|$12422_{(5,8,10,16)}$|123|123|126|
|4660\*|$12436_{(5,8,11,14)}$|123|123|135|
|4661\*|$12439_{(5,8,11,17)}$|123|123|175|
|4662\*|$12440_{(5,8,11,18)}$|123|123|270|
|4663\*|$12442_{(5,8,11,20)}$|123|123|176|
|4664\*|$12443_{(5,8,11,21)}$|123|123|200|
|4665\*|$12452_{(5,8,12,15)}$|123|123|125|
|4666\*|$12455_{(5,8,12,18)}$|123|123|126|
|4667\*|$12467_{(5,8,13,16)}$|123|123|125|
|4668\*|$12468_{(5,8,13,17)}$|123|123|210|
|4669\*|$12476_{(5,8,13,25)}$|123|123|211|
|4670\*|$12481_{(5,8,14,17)}$|123|123|109|
|4671\*|$12484_{(5,8,14,20)}$|123|123|183|
|4672\*|$12487_{(5,8,14,23)}$|123|123|184|
|4673\*|$12494_{(5,8,15,18)}$|123|123|125|
|4674\*|$12523_{(5,8,17,26)}$|123|123|118|
|4675\*|$12527_{(5,8,18,21)}$|123|123|168|
|4676\*|$12536_{(5,8,19,22)}$|123|123|189|
|4677\*|$12539_{(5,8,19,25)}$|123|123|126|
|4678\*|$12544_{(5,8,20,23)}$|123|123|188|
|4679\*|$12547_{(5,8,20,26)}$|123|123|175|
|4680\*|$12551_{(5,8,21,24)}$|123|123|189|
|4681\*|$12554_{(5,8,21,27)}$|123|123|126|
|4682\*|$12557_{(5,8,22,25)}$|123|123|125|
|4683\*|$12562_{(5,8,23,26)}$|123|123|109|
|4684\*|$12566_{(5,8,24,27)}$|123|123|125|
|4685\*|$12589_{(5,9,11,14)}$|123|123|276|
|4686\*|$12590_{(5,9,11,15)}$|123|123|147|
|4687\*|$12596_{(5,9,11,21)}$|123|123|198|
|4688\*|$12604_{(5,9,12,14)}$|123|123|277|
|4689\*|$12618_{(5,9,13,14)}$|123|123|276|
|4690\*|$12621_{(5,9,13,17)}$|123|123|147|
|4691\*|$12629_{(5,9,13,25)}$|123|123|198|
|4692\*|$12650_{(5,9,15,21)}$|123|123|206|
|4693\*|$12675_{(5,9,17,25)}$|123|123|206|
|4694\*|$12698_{(5,9,20,24)}$|123|123|208|
|4695\*|$12711_{(5,9,22,26)}$|123|123|208|
|4696\*|$12723_{(5,10,11,12)}$|123|123|157|
|4697\*|$12747_{(5,10,12,21)}$|123|123|214|
|4698\*|$12756_{(5,10,13,16)}$|123|123|157|
|4699\*|$12785_{(5,10,15,20)}$|123|123|147|
|4700\*|$12789_{(5,10,15,24)}$|123|123|214|
|4701\*|$12801_{(5,10,16,25)}$|123|123|214|
|4702\*|$12808_{(5,10,17,22)}$|123|123|147|
|4703\*|$12812_{(5,10,17,26)}$|123|123|214|
|4704\*|$12879_{(5,11,13,19)}$|123|123|147|
|4705\*|$12890_{(5,11,14,17)}$|123|123|190|
|4706\*|$12893_{(5,11,14,20)}$|123|123|191|
|4707\*|$12906_{(5,11,15,21)}$|123|123|147|
|4708\*|$12918_{(5,11,16,22)}$|123|123|147|
|4709\*|$12929_{(5,11,17,23)}$|123|123|192|
|4710\*|$12936_{(5,11,18,21)}$|123|123|278|
|4711\*|$12939_{(5,11,18,24)}$|123|123|147|
|4712\*|$12973_{(5,11,24,25)}$|123|123|201|
|4713\*|$12985_{(5,12,13,20)}$|123|123|147|
|4714\*|$12994_{(5,12,14,16)}$|123|123|279|
|4715\*|$12999_{(5,12,14,21)}$|123|123|150|
|4716\*|$13001_{(5,12,14,23)}$|123|123|151|
|4717\*|$13008_{(5,12,15,18)}$|123|123|157|
|4718\*|$13024_{(5,12,16,23)}$|123|123|271|
|4719\*|$13035_{(5,12,17,24)}$|123|123|147|
|4720\*|$13084_{(5,13,14,15)}$|123|123|190|
|4721\*|$13091_{(5,13,14,22)}$|123|123|191|
|4722\*|$13104_{(5,13,15,23)}$|123|123|192|
|4723\*|$13127_{(5,13,17,25)}$|123|123|147|
|4724\*|$13136_{(5,13,18,25)}$|123|123|278|
|4725\*|$13137_{(5,13,18,26)}$|123|123|147|
|4726\*|$13158_{(5,13,21,26)}$|123|123|182|
|4727\*|$13183_{(5,14,15,24)}$|123|123|116|
|4728\*|$13195_{(5,14,16,25)}$|123|123|125|
|4729\*|$13206_{(5,14,17,26)}$|123|123|116|
|4730\*|$13262_{(5,15,16,26)}$|123|123|147|
|4731\*|$13273_{(5,15,17,27)}$|123|123|147|
|4732\*|$13276_{(5,15,18,21)}$|123|123|121|
|4733\*|$13319_{(5,16,17,18)}$|123|123|157|
|4734\*|$13380_{(5,17,18,25)}$|123|123|121|
|4735\*|$13438_{(5,18,21,26)}$|123|123|112|
|4736\*|$13449_{(5,18,24,25)}$|123|123|143|
|4737\*|$13455_{(5,19,20,21)}$|123|123|157|
|4738\*|$13470_{(5,19,22,25)}$|123|123|157|
|4739\*|$13496_{(5,20,23,26)}$|123|123|190|
|4740\*|$13510_{(5,21,23,25)}$|123|123|279|
|4741\*|$13515_{(5,21,24,27)}$|123|123|157|
|4742\*|$13519_{(5,22,23,24)}$|123|123|190|
|4743\*|$13538_{(5,25,26,27)}$|123|123|157|
|4744\*|$13539_{(6,7,8,9)}$|123|123|228|
|4745\*|$13559_{(6,7,9,11)}$|123|123|215|
|4746\*|$13609_{(6,7,12,13)}$|123|123|147|
|4747\*|$13615_{(6,7,12,19)}$|123|123|198|
|4748\*|$13627_{(6,7,13,17)}$|123|123|210|
|4749\*|$13629_{(6,7,13,19)}$|123|123|206|
|4750\*|$13644_{(6,7,14,21)}$|123|123|206|
|4751\*|$13645_{(6,7,14,22)}$|123|123|207|
|4752\*|$13650_{(6,7,14,27)}$|123|123|214|
|4753\*|$13651_{(6,7,15,16)}$|123|123|150|
|4754\*|$13659_{(6,7,15,24)}$|123|123|205|
|4755\*|$13660_{(6,7,15,25)}$|123|123|153|
|4756\*|$13670_{(6,7,16,24)}$|123|123|155|
|4757\*|$13671_{(6,7,16,25)}$|123|123|157|
|4758\*|$13679_{(6,7,17,23)}$|123|123|255|
|4759\*|$13683_{(6,7,17,27)}$|123|123|154|
|4760\*|$13708_{(6,7,21,22)}$|123|123|208|
|4761\*|$13722_{(6,7,23,27)}$|123|123|256|
|4762\*|$13723_{(6,7,24,25)}$|123|123|150|
|4763\*|$13750_{(6,8,10,14)}$|123|123|280|
|4764\*|$13765_{(6,8,11,13)}$|123|123|147|
|4765\*|$13781_{(6,8,12,14)}$|123|123|147|
|4766\*|$13783_{(6,8,12,16)}$|123|123|197|
|4767\*|$13785_{(6,8,12,18)}$|123|123|281|
|4768\*|$13787_{(6,8,12,20)}$|123|123|198|
|4769\*|$13789_{(6,8,12,22)}$|123|123|199|
|4770\*|$13810_{(6,8,14,16)}$|123|123|147|
|4771\*|$13812_{(6,8,14,18)}$|123|123|210|
|4772\*|$13816_{(6,8,14,22)}$|123|123|282|
|4773\*|$13823_{(6,8,15,17)}$|123|123|150|
|4774\*|$13830_{(6,8,15,24)}$|123|123|205|
|4775\*|$13832_{(6,8,15,26)}$|123|123|153|
|4776\*|$13835_{(6,8,16,18)}$|123|123|179|
|4777\*|$13851_{(6,8,17,24)}$|123|123|155|
|4778\*|$13853_{(6,8,17,26)}$|123|123|239|
|4779\*|$13857_{(6,8,18,21)}$|123|123|168|
|4780\*|$13861_{(6,8,18,25)}$|123|123|140|
|4781\*|$13873_{(6,8,20,22)}$|123|123|283|
|4782\*|$13880_{(6,8,21,23)}$|123|123|208|
|4783\*|$13882_{(6,8,21,25)}$|123|123|197|
|4784\*|$13891_{(6,8,23,25)}$|123|123|242|
|4785\*|$13895_{(6,8,24,26)}$|123|123|150|
|4786\*|$13902_{(6,9,10,13)}$|123|123|125|
|4787\*|$13905_{(6,9,10,16)}$|123|123|126|
|4788\*|$13919_{(6,9,11,14)}$|123|123|125|
|4789\*|$13922_{(6,9,11,17)}$|123|123|126|
|4790\*|$13924_{(6,9,11,19)}$|123|123|116|
|4791\*|$13935_{(6,9,12,15)}$|123|123|135|
|4792\*|$13938_{(6,9,12,18)}$|123|123|175|
|4793\*|$13941_{(6,9,12,21)}$|123|123|176|
|4794\*|$13950_{(6,9,13,16)}$|123|123|125|
|4795\*|$13964_{(6,9,14,17)}$|123|123|125|
|4796\*|$13966_{(6,9,14,19)}$|123|123|185|
|4797\*|$13969_{(6,9,14,22)}$|123|123|186|
|4798\*|$13972_{(6,9,14,25)}$|123|123|116|
|4799\*|$13977_{(6,9,15,18)}$|123|123|109|
|4800\*|$13980_{(6,9,15,21)}$|123|123|183|

</details>

<details>
<summary>Groups 4,801–4,950</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4801\*|$13983_{(6,9,15,24)}$|123|123|184|
|4802\*|$14002_{(6,9,17,22)}$|123|123|129|
|4803\*|$14005_{(6,9,17,25)}$|123|123|130|
|4804\*|$14016_{(6,9,18,27)}$|123|123|118|
|4805\*|$14019_{(6,9,19,22)}$|123|123|189|
|4806\*|$14022_{(6,9,19,25)}$|123|123|126|
|4807\*|$14027_{(6,9,20,23)}$|123|123|189|
|4808\*|$14030_{(6,9,20,26)}$|123|123|126|
|4809\*|$14034_{(6,9,21,24)}$|123|123|188|
|4810\*|$14037_{(6,9,21,27)}$|123|123|175|
|4811\*|$14040_{(6,9,22,25)}$|123|123|125|
|4812\*|$14045_{(6,9,23,26)}$|123|123|125|
|4813\*|$14049_{(6,9,24,27)}$|123|123|109|
|4814\*|$14053_{(6,10,11,12)}$|123|123|157|
|4815\*|$14086_{(6,10,13,16)}$|123|123|157|
|4816\*|$14087_{(6,10,13,17)}$|123|123|222|
|4817\*|$14101_{(6,10,14,18)}$|123|123|154|
|4818\*|$14105_{(6,10,14,22)}$|123|123|148|
|4819\*|$14114_{(6,10,15,19)}$|123|123|150|
|4820\*|$14119_{(6,10,15,24)}$|123|123|151|
|4821\*|$14147_{(6,10,18,22)}$|123|123|147|
|4822\*|$14157_{(6,10,19,24)}$|123|123|155|
|4823\*|$14211_{(6,11,13,21)}$|123|123|213|
|4824\*|$14220_{(6,11,14,17)}$|123|123|157|
|4825\*|$14222_{(6,11,14,19)}$|123|123|164|
|4826\*|$14225_{(6,11,14,22)}$|123|123|165|
|4827\*|$14235_{(6,11,15,20)}$|123|123|150|
|4828\*|$14239_{(6,11,15,24)}$|123|123|151|
|4829\*|$14242_{(6,11,15,27)}$|123|123|114|
|4830\*|$14258_{(6,11,17,22)}$|123|123|164|
|4831\*|$14264_{(6,11,18,19)}$|123|123|143|
|4832\*|$14268_{(6,11,18,23)}$|123|123|147|
|4833\*|$14270_{(6,11,18,25)}$|123|123|231|
|4834\*|$14274_{(6,11,19,21)}$|123|123|213|
|4835\*|$14275_{(6,11,19,22)}$|123|123|169|
|4836\*|$14276_{(6,11,19,23)}$|123|123|268|
|4837\*|$14284_{(6,11,20,24)}$|123|123|155|
|4838\*|$14300_{(6,11,23,25)}$|123|123|196|
|4839\*|$14314_{(6,12,13,19)}$|123|123|147|
|4840\*|$14324_{(6,12,14,16)}$|123|123|154|
|4841\*|$14328_{(6,12,14,20)}$|123|123|147|
|4842\*|$14330_{(6,12,14,22)}$|123|123|148|
|4843\*|$14338_{(6,12,15,18)}$|123|123|190|
|4844\*|$14341_{(6,12,15,21)}$|123|123|191|
|4845\*|$14353_{(6,12,16,22)}$|123|123|147|
|4846\*|$14357_{(6,12,16,26)}$|123|123|214|
|4847\*|$14364_{(6,12,17,23)}$|123|123|147|
|4848\*|$14368_{(6,12,17,27)}$|123|123|214|
|4849\*|$14374_{(6,12,18,24)}$|123|123|192|
|4850\*|$14387_{(6,12,20,22)}$|123|123|149|
|4851\*|$14414_{(6,13,14,15)}$|123|123|228|
|4852\*|$14421_{(6,13,14,22)}$|123|123|229|
|4853\*|$14433_{(6,13,15,22)}$|123|123|191|
|4854\*|$14435_{(6,13,15,24)}$|123|123|190|
|4855\*|$14445_{(6,13,16,23)}$|123|123|159|
|4856\*|$14448_{(6,13,16,26)}$|123|123|161|
|4857\*|$14451_{(6,13,17,19)}$|123|123|203|
|4858\*|$14466_{(6,13,18,25)}$|123|123|147|
|4859\*|$14491_{(6,13,22,24)}$|123|123|232|
|4860\*|$14511_{(6,14,15,22)}$|123|123|235|
|4861\*|$14512_{(6,14,15,23)}$|123|123|191|
|4862\*|$14513_{(6,14,15,24)}$|123|123|190|
|4863\*|$14522_{(6,14,16,22)}$|123|123|146|
|4864\*|$14532_{(6,14,17,22)}$|123|123|163|
|4865\*|$14535_{(6,14,17,25)}$|123|123|164|
|4866\*|$14539_{(6,14,18,20)}$|123|123|203|
|4867\*|$14541_{(6,14,18,22)}$|123|123|146|
|4868\*|$14545_{(6,14,18,26)}$|123|123|147|
|4869\*|$14549_{(6,14,19,22)}$|123|123|223|
|4870\*|$14562_{(6,14,21,22)}$|123|123|221|
|4871\*|$14567_{(6,14,21,27)}$|123|123|182|
|4872\*|$14568_{(6,14,22,23)}$|124|123|261|
|4873\*|$14569_{(6,14,22,24)}$|124|123|145|
|4874\*|$14570_{(6,14,22,25)}$|124|123|166|
|4875\*|$14571_{(6,14,22,26)}$|124|123|262|
|4876\*|$14572_{(6,14,22,27)}$|124|123|146|
|4877\*|$14573_{(6,14,23,24)}$|123|123|232|
|4878\*|$14590_{(6,15,16,24)}$|123|123|108|
|4879\*|$14591_{(6,15,16,25)}$|123|123|125|
|4880\*|$14600_{(6,15,17,24)}$|123|123|108|
|4881\*|$14602_{(6,15,17,26)}$|123|123|125|
|4882\*|$14612_{(6,15,18,27)}$|123|123|116|
|4883\*|$14617_{(6,15,19,24)}$|123|123|220|
|4884\*|$14624_{(6,15,20,24)}$|123|123|220|
|4885\*|$14634_{(6,15,22,23)}$|123|123|176|
|4886\*|$14635_{(6,15,22,24)}$|123|123|107|
|4887\*|$14639_{(6,15,23,24)}$|123|123|107|
|4888\*|$14643_{(6,15,24,25)}$|124|123|108|
|4889\*|$14644_{(6,15,24,26)}$|124|123|108|
|4890\*|$14649_{(6,16,17,18)}$|123|123|157|
|4891\*|$14692_{(6,16,22,26)}$|123|123|210|
|4892\*|$14696_{(6,16,23,26)}$|123|123|284|
|4893\*|$14698_{(6,16,24,25)}$|123|123|174|
|4894\*|$14736_{(6,17,22,25)}$|123|123|173|
|4895\*|$14742_{(6,17,23,27)}$|123|123|210|
|4896\*|$14744_{(6,17,24,26)}$|123|123|174|
|4897\*|$14752_{(6,18,19,23)}$|123|123|227|
|4898\*|$14773_{(6,18,22,26)}$|123|123|171|
|4899\*|$14785_{(6,19,20,21)}$|123|123|157|
|4900\*|$14800_{(6,19,22,25)}$|123|123|157|
|4901\*|$14806_{(6,19,23,27)}$|123|123|154|
|4902\*|$14826_{(6,20,23,26)}$|123|123|157|
|4903\*|$14840_{(6,21,23,25)}$|123|123|154|
|4904\*|$14845_{(6,21,24,27)}$|123|123|190|
|4905\*|$14849_{(6,22,23,24)}$|123|123|228|
|4906\*|$14868_{(6,25,26,27)}$|123|123|157|
|4907\*|$14869_{(7,8,9,10)}$|124|123|108|
|4908\*|$14870_{(7,8,9,11)}$|124|123|108|
|4909\*|$14871_{(7,8,9,12)}$|124|123|108|
|4910\*|$14872_{(7,8,9,13)}$|124|123|108|
|4911\*|$14873_{(7,8,9,14)}$|124|123|108|
|4912\*|$14874_{(7,8,9,15)}$|124|123|108|
|4913\*|$14875_{(7,8,9,16)}$|124|123|105|
|4914\*|$14876_{(7,8,9,17)}$|124|123|106|
|4915\*|$14877_{(7,8,9,18)}$|124|123|107|
|4916\*|$14878_{(7,8,9,19)}$|124|123|108|
|4917\*|$14879_{(7,8,9,20)}$|124|123|108|
|4918\*|$14880_{(7,8,9,21)}$|124|123|108|
|4919\*|$14881_{(7,8,9,22)}$|124|123|108|
|4920\*|$14882_{(7,8,9,23)}$|124|123|108|
|4921\*|$14883_{(7,8,9,24)}$|124|123|108|
|4922\*|$14884_{(7,8,9,25)}$|124|123|105|
|4923\*|$14885_{(7,8,9,26)}$|124|123|106|
|4924\*|$14886_{(7,8,9,27)}$|124|123|107|
|4925\*|$14887_{(7,8,10,11)}$|123|123|125|
|4926\*|$14888_{(7,8,10,12)}$|123|123|126|
|4927\*|$14890_{(7,8,10,14)}$|123|123|167|
|4928\*|$14891_{(7,8,10,15)}$|123|123|161|
|4929\*|$14898_{(7,8,10,22)}$|123|123|143|
|4930\*|$14904_{(7,8,11,12)}$|123|123|125|
|4931\*|$14907_{(7,8,11,15)}$|123|123|244|
|4932\*|$14914_{(7,8,11,22)}$|123|123|245|
|4933\*|$14930_{(7,8,12,23)}$|123|123|246|
|4934\*|$14931_{(7,8,12,24)}$|123|123|222|
|4935\*|$14935_{(7,8,13,14)}$|123|123|125|
|4936\*|$14936_{(7,8,13,15)}$|123|123|126|
|4937\*|$14940_{(7,8,13,19)}$|123|123|128|
|4938\*|$14941_{(7,8,13,20)}$|123|123|116|
|4939\*|$14948_{(7,8,13,27)}$|123|123|122|
|4940\*|$14949_{(7,8,14,15)}$|123|123|125|
|4941\*|$14953_{(7,8,14,19)}$|123|123|129|
|4942\*|$14954_{(7,8,14,20)}$|123|123|130|
|4943\*|$14955_{(7,8,14,21)}$|123|123|128|
|4944\*|$14965_{(7,8,15,19)}$|123|123|117|
|4945\*|$14967_{(7,8,15,21)}$|123|123|129|
|4946\*|$14974_{(7,8,16,17)}$|123|123|109|
|4947\*|$14975_{(7,8,16,18)}$|123|123|110|
|4948\*|$14982_{(7,8,16,25)}$|123|123|111|
|4949\*|$14985_{(7,8,17,18)}$|123|123|116|
|4950\*|$14992_{(7,8,17,25)}$|123|123|117|

</details>

<details>
<summary>Groups 4,951–5,100</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4951\*|$14993_{(7,8,17,26)}$|123|123|118|
|4952\*|$14994_{(7,8,17,27)}$|123|123|119|
|4953\*|$15003_{(7,8,18,27)}$|123|123|120|
|4954\*|$15004_{(7,8,19,20)}$|123|123|125|
|4955\*|$15005_{(7,8,19,21)}$|123|123|126|
|4956\*|$15012_{(7,8,20,21)}$|123|123|125|
|4957\*|$15025_{(7,8,22,23)}$|123|123|125|
|4958\*|$15026_{(7,8,22,24)}$|123|123|126|
|4959\*|$15030_{(7,8,23,24)}$|123|123|125|
|4960\*|$15037_{(7,8,25,26)}$|123|123|109|
|4961\*|$15038_{(7,8,25,27)}$|123|123|110|
|4962\*|$15039_{(7,8,26,27)}$|123|123|116|
|4963\*|$15040_{(7,9,10,11)}$|123|123|138|
|4964\*|$15041_{(7,9,10,12)}$|123|123|125|
|4965\*|$15057_{(7,9,11,12)}$|123|123|138|
|4966\*|$15088_{(7,9,13,14)}$|123|123|138|
|4967\*|$15089_{(7,9,13,15)}$|123|123|125|
|4968\*|$15093_{(7,9,13,19)}$|123|123|128|
|4969\*|$15095_{(7,9,13,21)}$|123|123|116|
|4970\*|$15102_{(7,9,14,15)}$|123|123|138|
|4971\*|$15106_{(7,9,14,19)}$|123|123|130|
|4972\*|$15108_{(7,9,14,21)}$|123|123|128|
|4973\*|$15118_{(7,9,15,19)}$|123|123|129|
|4974\*|$15120_{(7,9,15,21)}$|123|123|130|
|4975\*|$15128_{(7,9,16,18)}$|123|123|109|
|4976\*|$15135_{(7,9,16,25)}$|123|123|111|
|4977\*|$15137_{(7,9,16,27)}$|123|123|110|
|4978\*|$15138_{(7,9,17,18)}$|123|123|133|
|4979\*|$15145_{(7,9,17,25)}$|123|123|134|
|4980\*|$15147_{(7,9,17,27)}$|123|123|135|
|4981\*|$15154_{(7,9,18,25)}$|123|123|117|
|4982\*|$15156_{(7,9,18,27)}$|123|123|118|
|4983\*|$15157_{(7,9,19,20)}$|123|123|138|
|4984\*|$15158_{(7,9,19,21)}$|123|123|125|
|4985\*|$15165_{(7,9,20,21)}$|123|123|138|
|4986\*|$15178_{(7,9,22,23)}$|123|123|138|
|4987\*|$15179_{(7,9,22,24)}$|123|123|125|
|4988\*|$15183_{(7,9,23,24)}$|123|123|138|
|4989\*|$15190_{(7,9,25,26)}$|123|123|136|
|4990\*|$15191_{(7,9,25,27)}$|123|123|109|
|4991\*|$15192_{(7,9,26,27)}$|123|123|133|
|4992\*|$15193_{(7,10,11,12)}$|123|123|157|
|4993\*|$15203_{(7,10,11,22)}$|123|123|258|
|4994\*|$15218_{(7,10,12,22)}$|123|123|201|
|4995\*|$15224_{(7,10,13,14)}$|123|123|231|
|4996\*|$15226_{(7,10,13,16)}$|123|123|228|
|4997\*|$15229_{(7,10,13,19)}$|123|123|229|
|4998\*|$15233_{(7,10,13,23)}$|123|123|257|
|4999\*|$15241_{(7,10,14,18)}$|123|123|154|
|5000\*|$15244_{(7,10,14,21)}$|123|123|148|
|5001\*|$15265_{(7,10,16,19)}$|123|123|191|
|5002\*|$15271_{(7,10,16,25)}$|123|123|190|
|5003\*|$15276_{(7,10,17,20)}$|123|123|147|
|5004\*|$15283_{(7,10,17,27)}$|123|123|148|
|5005\*|$15286_{(7,10,18,21)}$|123|123|147|
|5006\*|$15298_{(7,10,19,25)}$|123|123|232|
|5007\*|$15307_{(7,10,20,27)}$|123|123|149|
|5008\*|$15321_{(7,10,23,26)}$|123|123|259|
|5009\*|$15330_{(7,11,12,14)}$|123|123|285|
|5010\*|$15338_{(7,11,12,22)}$|123|123|194|
|5011\*|$15349_{(7,11,13,19)}$|123|123|148|
|5012\*|$15360_{(7,11,14,17)}$|123|123|157|
|5013\*|$15364_{(7,11,14,21)}$|123|123|165|
|5014\*|$15377_{(7,11,15,22)}$|123|123|196|
|5015\*|$15386_{(7,11,16,20)}$|123|123|150|
|5016\*|$15391_{(7,11,16,25)}$|123|123|151|
|5017\*|$15397_{(7,11,17,21)}$|123|123|164|
|5018\*|$15403_{(7,11,17,27)}$|123|123|165|
|5019\*|$15415_{(7,11,19,22)}$|123|123|264|
|5020\*|$15425_{(7,11,20,25)}$|123|123|155|
|5021\*|$15433_{(7,11,21,27)}$|123|123|169|
|5022\*|$15454_{(7,12,13,19)}$|123|123|148|
|5023\*|$15464_{(7,12,14,16)}$|123|123|252|
|5024\*|$15469_{(7,12,14,21)}$|123|123|253|
|5025\*|$15478_{(7,12,15,18)}$|123|123|157|
|5026\*|$15486_{(7,12,15,26)}$|123|123|230|
|5027\*|$15492_{(7,12,16,21)}$|123|123|150|
|5028\*|$15496_{(7,12,16,25)}$|123|123|151|
|5029\*|$15503_{(7,12,17,22)}$|123|123|132|
|5030\*|$15508_{(7,12,17,27)}$|123|123|148|
|5031\*|$15516_{(7,12,18,26)}$|123|123|231|
|5032\*|$15528_{(7,12,20,23)}$|123|123|267|
|5033\*|$15536_{(7,12,21,25)}$|123|123|155|
|5034\*|$15544_{(7,12,23,24)}$|123|123|122|
|5035\*|$15554_{(7,13,14,15)}$|123|123|157|
|5036\*|$15558_{(7,13,14,19)}$|123|123|163|
|5037\*|$15559_{(7,13,14,20)}$|123|123|164|
|5038\*|$15560_{(7,13,14,21)}$|123|123|165|
|5039\*|$15570_{(7,13,15,19)}$|123|123|163|
|5040\*|$15572_{(7,13,15,21)}$|123|123|164|
|5041\*|$15581_{(7,13,16,19)}$|123|123|235|
|5042\*|$15584_{(7,13,16,22)}$|123|123|191|
|5043\*|$15587_{(7,13,16,25)}$|123|123|190|
|5044\*|$15590_{(7,13,17,18)}$|123|123|260|
|5045\*|$15591_{(7,13,17,19)}$|123|123|146|
|5046\*|$15594_{(7,13,17,22)}$|123|123|258|
|5047\*|$15595_{(7,13,17,23)}$|123|123|147|
|5048\*|$15599_{(7,13,17,27)}$|123|123|148|
|5049\*|$15600_{(7,13,18,19)}$|123|123|146|
|5050\*|$15605_{(7,13,18,24)}$|123|123|147|
|5051\*|$15609_{(7,13,19,20)}$|124|123|166|
|5052\*|$15610_{(7,13,19,21)}$|124|123|166|
|5053\*|$15611_{(7,13,19,22)}$|124|123|261|
|5054\*|$15612_{(7,13,19,23)}$|124|123|262|
|5055\*|$15613_{(7,13,19,24)}$|124|123|262|
|5056\*|$15614_{(7,13,19,25)}$|124|123|145|
|5057\*|$15615_{(7,13,19,26)}$|124|123|146|
|5058\*|$15616_{(7,13,19,27)}$|124|123|146|
|5059\*|$15617_{(7,13,20,21)}$|123|123|169|
|5060\*|$15632_{(7,13,22,25)}$|123|123|232|
|5061\*|$15634_{(7,13,22,27)}$|123|123|201|
|5062\*|$15638_{(7,13,23,27)}$|123|123|149|
|5063\*|$15650_{(7,14,15,21)}$|123|123|163|
|5064\*|$15661_{(7,14,16,21)}$|123|123|237|
|5065\*|$15663_{(7,14,16,23)}$|123|123|150|
|5066\*|$15665_{(7,14,16,25)}$|123|123|151|
|5067\*|$15671_{(7,14,17,21)}$|123|123|163|
|5068\*|$15674_{(7,14,17,24)}$|123|123|164|
|5069\*|$15677_{(7,14,17,27)}$|123|123|165|
|5070\*|$15680_{(7,14,18,21)}$|123|123|146|
|5071\*|$15684_{(7,14,18,25)}$|123|123|196|
|5072\*|$15687_{(7,14,19,20)}$|123|123|173|
|5073\*|$15688_{(7,14,19,21)}$|123|123|166|
|5074\*|$15695_{(7,14,20,21)}$|123|123|166|
|5075\*|$15702_{(7,14,21,22)}$|124|123|262|
|5076\*|$15703_{(7,14,21,23)}$|124|123|265|
|5077\*|$15704_{(7,14,21,24)}$|124|123|266|
|5078\*|$15705_{(7,14,21,25)}$|124|123|237|
|5079\*|$15706_{(7,14,21,26)}$|124|123|146|
|5080\*|$15707_{(7,14,21,27)}$|124|123|166|
|5081\*|$15714_{(7,14,23,25)}$|123|123|155|
|5082\*|$15719_{(7,14,24,27)}$|123|123|169|
|5083\*|$15730_{(7,15,16,24)}$|123|123|150|
|5084\*|$15731_{(7,15,16,25)}$|123|123|151|
|5085\*|$15743_{(7,15,17,27)}$|123|123|148|
|5086\*|$15745_{(7,15,18,20)}$|123|123|161|
|5087\*|$15751_{(7,15,18,26)}$|123|123|225|
|5088\*|$15754_{(7,15,19,21)}$|123|123|173|
|5089\*|$15763_{(7,15,20,23)}$|123|123|268|
|5090\*|$15777_{(7,15,22,26)}$|123|123|210|
|5091\*|$15783_{(7,15,24,25)}$|123|123|155|
|5092\*|$15789_{(7,16,17,18)}$|123|123|118|
|5093\*|$15793_{(7,16,17,22)}$|123|123|187|
|5094\*|$15796_{(7,16,17,25)}$|123|123|106|
|5095\*|$15797_{(7,16,17,26)}$|123|123|116|
|5096\*|$15798_{(7,16,17,27)}$|123|123|119|
|5097\*|$15805_{(7,16,18,25)}$|123|123|106|
|5098\*|$15807_{(7,16,18,27)}$|123|123|116|
|5099\*|$15810_{(7,16,19,22)}$|123|123|176|
|5100\*|$15813_{(7,16,19,25)}$|123|123|107|

</details>

<details>
<summary>Groups 5,101–5,250</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5101\*|$15820_{(7,16,20,25)}$|123|123|108|
|5102\*|$15824_{(7,16,21,23)}$|123|123|286|
|5103\*|$15826_{(7,16,21,25)}$|123|123|108|
|5104\*|$15831_{(7,16,22,25)}$|123|123|107|
|5105\*|$15832_{(7,16,22,26)}$|123|123|112|
|5106\*|$15835_{(7,16,23,25)}$|123|123|108|
|5107\*|$15838_{(7,16,24,25)}$|123|123|108|
|5108\*|$15841_{(7,16,25,26)}$|124|123|107|
|5109\*|$15842_{(7,16,25,27)}$|124|123|107|
|5110\*|$15843_{(7,16,26,27)}$|123|123|120|
|5111\*|$15852_{(7,17,18,27)}$|123|123|141|
|5112\*|$15856_{(7,17,19,23)}$|123|123|171|
|5113\*|$15860_{(7,17,19,27)}$|123|123|146|
|5114\*|$15867_{(7,17,20,27)}$|123|123|146|
|5115\*|$15870_{(7,17,21,24)}$|123|123|173|
|5116\*|$15873_{(7,17,21,27)}$|123|123|166|
|5117\*|$15875_{(7,17,22,24)}$|123|123|179|
|5118\*|$15878_{(7,17,22,27)}$|123|123|146|
|5119\*|$15882_{(7,17,23,27)}$|123|123|146|
|5120\*|$15885_{(7,17,24,27)}$|123|123|166|
|5121\*|$15886_{(7,17,25,26)}$|123|123|144|
|5122\*|$15887_{(7,17,25,27)}$|123|123|145|
|5123\*|$15888_{(7,17,26,27)}$|123|123|141|
|5124\*|$15892_{(7,18,19,23)}$|123|123|227|
|5125\*|$15893_{(7,18,19,24)}$|123|123|171|
|5126\*|$15898_{(7,18,20,22)}$|123|123|143|
|5127\*|$15899_{(7,18,20,23)}$|123|123|170|
|5128\*|$15907_{(7,18,21,25)}$|123|123|143|
|5129\*|$15923_{(7,18,25,27)}$|123|123|144|
|5130\*|$15925_{(7,19,20,21)}$|123|123|157|
|5131\*|$15940_{(7,19,22,25)}$|123|123|228|
|5132\*|$15946_{(7,19,23,27)}$|123|123|154|
|5133\*|$15966_{(7,20,23,26)}$|123|123|157|
|5134\*|$15980_{(7,21,23,25)}$|123|123|252|
|5135\*|$15985_{(7,21,24,27)}$|123|123|157|
|5136\*|$15989_{(7,22,23,24)}$|123|123|157|
|5137\*|$16008_{(7,25,26,27)}$|123|123|118|
|5138\*|$16009_{(8,9,10,11)}$|123|123|125|
|5139\*|$16010_{(8,9,10,12)}$|123|123|126|
|5140\*|$16026_{(8,9,11,12)}$|123|123|125|
|5141\*|$16057_{(8,9,13,14)}$|123|123|125|
|5142\*|$16058_{(8,9,13,15)}$|123|123|126|
|5143\*|$16062_{(8,9,13,19)}$|123|123|116|
|5144\*|$16071_{(8,9,14,15)}$|123|123|125|
|5145\*|$16075_{(8,9,14,19)}$|123|123|185|
|5146\*|$16076_{(8,9,14,20)}$|123|123|186|
|5147\*|$16077_{(8,9,14,21)}$|123|123|116|
|5148\*|$16088_{(8,9,15,20)}$|123|123|129|
|5149\*|$16089_{(8,9,15,21)}$|123|123|130|
|5150\*|$16096_{(8,9,16,17)}$|123|123|135|
|5151\*|$16097_{(8,9,16,18)}$|123|123|175|
|5152\*|$16104_{(8,9,16,25)}$|123|123|176|
|5153\*|$16107_{(8,9,17,18)}$|123|123|109|
|5154\*|$16114_{(8,9,17,25)}$|123|123|183|
|5155\*|$16115_{(8,9,17,26)}$|123|123|184|
|5156\*|$16125_{(8,9,18,27)}$|123|123|118|
|5157\*|$16126_{(8,9,19,20)}$|123|123|189|
|5158\*|$16127_{(8,9,19,21)}$|123|123|126|
|5159\*|$16134_{(8,9,20,21)}$|123|123|125|
|5160\*|$16147_{(8,9,22,23)}$|123|123|189|
|5161\*|$16148_{(8,9,22,24)}$|123|123|126|
|5162\*|$16152_{(8,9,23,24)}$|123|123|125|
|5163\*|$16159_{(8,9,25,26)}$|123|123|188|
|5164\*|$16160_{(8,9,25,27)}$|123|123|175|
|5165\*|$16161_{(8,9,26,27)}$|123|123|109|
|5166\*|$16162_{(8,10,11,12)}$|123|123|157|
|5167\*|$16165_{(8,10,11,15)}$|123|123|222|
|5168\*|$16195_{(8,10,13,16)}$|123|123|157|
|5169\*|$16210_{(8,10,14,18)}$|123|123|154|
|5170\*|$16212_{(8,10,14,20)}$|123|123|148|
|5171\*|$16244_{(8,10,17,19)}$|123|123|150|
|5172\*|$16251_{(8,10,17,26)}$|123|123|151|
|5173\*|$16254_{(8,10,18,20)}$|123|123|147|
|5174\*|$16268_{(8,10,19,26)}$|123|123|155|
|5175\*|$16308_{(8,11,12,23)}$|123|123|159|
|5176\*|$16309_{(8,11,12,24)}$|123|123|161|
|5177\*|$16322_{(8,11,13,23)}$|123|123|287|
|5178\*|$16329_{(8,11,14,17)}$|123|123|228|
|5179\*|$16332_{(8,11,14,20)}$|123|123|229|
|5180\*|$16343_{(8,11,15,19)}$|123|123|203|
|5181\*|$16354_{(8,11,16,19)}$|123|123|147|
|5182\*|$16365_{(8,11,17,20)}$|123|123|191|
|5183\*|$16371_{(8,11,17,26)}$|123|123|190|
|5184\*|$16375_{(8,11,18,21)}$|123|123|147|
|5185\*|$16395_{(8,11,20,26)}$|123|123|232|
|5186\*|$16433_{(8,12,14,16)}$|123|123|154|
|5187\*|$16437_{(8,12,14,20)}$|123|123|148|
|5188\*|$16447_{(8,12,15,18)}$|123|123|157|
|5189\*|$16460_{(8,12,16,20)}$|123|123|147|
|5190\*|$16464_{(8,12,16,24)}$|123|123|281|
|5191\*|$16471_{(8,12,17,21)}$|123|123|150|
|5192\*|$16476_{(8,12,17,26)}$|123|123|151|
|5193\*|$16498_{(8,12,20,24)}$|123|123|210|
|5194\*|$16506_{(8,12,21,26)}$|123|123|155|
|5195\*|$16513_{(8,12,23,24)}$|123|123|284|
|5196\*|$16523_{(8,13,14,15)}$|123|123|157|
|5197\*|$16527_{(8,13,14,19)}$|123|123|164|
|5198\*|$16528_{(8,13,14,20)}$|123|123|165|
|5199\*|$16540_{(8,13,15,20)}$|123|123|164|
|5200\*|$16563_{(8,13,17,22)}$|123|123|150|
|5201\*|$16567_{(8,13,17,26)}$|123|123|151|
|5202\*|$16568_{(8,13,17,27)}$|123|123|114|
|5203\*|$16569_{(8,13,18,19)}$|123|123|143|
|5204\*|$16571_{(8,13,18,21)}$|123|123|231|
|5205\*|$16573_{(8,13,18,23)}$|123|123|147|
|5206\*|$16578_{(8,13,19,20)}$|123|123|169|
|5207\*|$16581_{(8,13,19,23)}$|123|123|268|
|5208\*|$16583_{(8,13,19,25)}$|123|123|213|
|5209\*|$16594_{(8,13,21,23)}$|123|123|215|
|5210\*|$16602_{(8,13,22,26)}$|123|123|155|
|5211\*|$16618_{(8,14,15,20)}$|123|123|163|
|5212\*|$16619_{(8,14,15,21)}$|123|123|164|
|5213\*|$16629_{(8,14,16,20)}$|123|123|146|
|5214\*|$16631_{(8,14,16,22)}$|123|123|147|
|5215\*|$16639_{(8,14,17,20)}$|123|123|235|
|5216\*|$16642_{(8,14,17,23)}$|123|123|191|
|5217\*|$16645_{(8,14,17,26)}$|123|123|190|
|5218\*|$16648_{(8,14,18,20)}$|123|123|146|
|5219\*|$16650_{(8,14,18,22)}$|123|123|203|
|5220\*|$16652_{(8,14,18,24)}$|123|123|147|
|5221\*|$16656_{(8,14,19,20)}$|123|123|223|
|5222\*|$16664_{(8,14,20,21)}$|124|123|166|
|5223\*|$16665_{(8,14,20,22)}$|124|123|288|
|5224\*|$16666_{(8,14,20,23)}$|124|123|261|
|5225\*|$16667_{(8,14,20,24)}$|124|123|262|
|5226\*|$16668_{(8,14,20,25)}$|124|123|221|
|5227\*|$16669_{(8,14,20,26)}$|124|123|145|
|5228\*|$16670_{(8,14,20,27)}$|124|123|146|
|5229\*|$16684_{(8,14,23,26)}$|123|123|232|
|5230\*|$16690_{(8,14,25,27)}$|123|123|182|
|5231\*|$16698_{(8,15,16,23)}$|123|123|147|
|5232\*|$16702_{(8,15,16,27)}$|123|123|281|
|5233\*|$16709_{(8,15,17,24)}$|123|123|150|
|5234\*|$16711_{(8,15,17,26)}$|123|123|151|
|5235\*|$16730_{(8,15,20,21)}$|123|123|173|
|5236\*|$16751_{(8,15,23,27)}$|123|123|210|
|5237\*|$16753_{(8,15,24,26)}$|123|123|155|
|5238\*|$16758_{(8,16,17,18)}$|123|123|190|
|5239\*|$16765_{(8,16,17,25)}$|123|123|191|
|5240\*|$16775_{(8,16,18,26)}$|123|123|192|
|5241\*|$16821_{(8,17,18,27)}$|123|123|116|
|5242\*|$16828_{(8,17,19,26)}$|123|123|220|
|5243\*|$16832_{(8,17,20,23)}$|123|123|176|
|5244\*|$16835_{(8,17,20,26)}$|123|123|107|
|5245\*|$16841_{(8,17,21,26)}$|123|123|108|
|5246\*|$16846_{(8,17,22,26)}$|123|123|220|
|5247\*|$16850_{(8,17,23,26)}$|123|123|107|
|5248\*|$16853_{(8,17,24,26)}$|123|123|108|
|5249\*|$16861_{(8,18,19,23)}$|123|123|227|
|5250\*|$16869_{(8,18,20,24)}$|123|123|171|

</details>

<details>
<summary>Groups 5,251–5,400</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5251\*|$16894_{(8,19,20,21)}$|123|123|157|
|5252\*|$16909_{(8,19,22,25)}$|123|123|157|
|5253\*|$16915_{(8,19,23,27)}$|123|123|154|
|5254\*|$16935_{(8,20,23,26)}$|123|123|228|
|5255\*|$16949_{(8,21,23,25)}$|123|123|154|
|5256\*|$16954_{(8,21,24,27)}$|123|123|157|
|5257\*|$16958_{(8,22,23,24)}$|123|123|157|
|5258\*|$16977_{(8,25,26,27)}$|123|123|190|
|5259\*|$16978_{(9,10,11,12)}$|123|123|157|
|5260\*|$16988_{(9,10,11,22)}$|123|123|161|
|5261\*|$17011_{(9,10,13,16)}$|123|123|157|
|5262\*|$17015_{(9,10,13,20)}$|123|123|161|
|5263\*|$17041_{(9,10,15,21)}$|123|123|148|
|5264\*|$17066_{(9,10,17,25)}$|123|123|148|
|5265\*|$17124_{(9,11,12,23)}$|123|123|258|
|5266\*|$17145_{(9,11,14,17)}$|123|123|157|
|5267\*|$17147_{(9,11,14,19)}$|123|123|165|
|5268\*|$17161_{(9,11,15,21)}$|123|123|148|
|5269\*|$17174_{(9,11,16,23)}$|123|123|213|
|5270\*|$17180_{(9,11,17,19)}$|123|123|164|
|5271\*|$17186_{(9,11,17,25)}$|123|123|165|
|5272\*|$17190_{(9,11,18,20)}$|123|123|150|
|5273\*|$17197_{(9,11,18,27)}$|123|123|151|
|5274\*|$17203_{(9,11,19,25)}$|123|123|169|
|5275\*|$17212_{(9,11,20,27)}$|123|123|155|
|5276\*|$17243_{(9,12,13,23)}$|123|123|287|
|5277\*|$17249_{(9,12,14,16)}$|123|123|154|
|5278\*|$17252_{(9,12,14,19)}$|123|123|148|
|5279\*|$17263_{(9,12,15,18)}$|123|123|228|
|5280\*|$17266_{(9,12,15,21)}$|123|123|229|
|5281\*|$17275_{(9,12,16,19)}$|123|123|147|
|5282\*|$17286_{(9,12,17,20)}$|123|123|147|
|5283\*|$17291_{(9,12,17,25)}$|123|123|148|
|5284\*|$17296_{(9,12,18,21)}$|123|123|191|
|5285\*|$17302_{(9,12,18,27)}$|123|123|190|
|5286\*|$17315_{(9,12,20,25)}$|123|123|149|
|5287\*|$17323_{(9,12,21,27)}$|123|123|232|
|5288\*|$17324_{(9,12,22,23)}$|123|123|289|
|5289\*|$17325_{(9,12,22,24)}$|123|123|256|
|5290\*|$17339_{(9,13,14,15)}$|123|123|157|
|5291\*|$17343_{(9,13,14,19)}$|123|123|165|
|5292\*|$17355_{(9,13,15,19)}$|123|123|164|
|5293\*|$17357_{(9,13,15,21)}$|123|123|165|
|5294\*|$17370_{(9,13,16,23)}$|123|123|258|
|5295\*|$17382_{(9,13,17,25)}$|123|123|148|
|5296\*|$17388_{(9,13,18,22)}$|123|123|150|
|5297\*|$17393_{(9,13,18,27)}$|123|123|151|
|5298\*|$17395_{(9,13,19,21)}$|123|123|169|
|5299\*|$17419_{(9,13,22,27)}$|123|123|155|
|5300\*|$17433_{(9,14,15,19)}$|123|123|163|
|5301\*|$17434_{(9,14,15,20)}$|123|123|164|
|5302\*|$17435_{(9,14,15,21)}$|123|123|165|
|5303\*|$17444_{(9,14,16,19)}$|123|123|146|
|5304\*|$17454_{(9,14,17,19)}$|123|123|163|
|5305\*|$17457_{(9,14,17,22)}$|123|123|164|
|5306\*|$17460_{(9,14,17,25)}$|123|123|165|
|5307\*|$17472_{(9,14,19,20)}$|124|123|266|
|5308\*|$17473_{(9,14,19,21)}$|124|123|166|
|5309\*|$17474_{(9,14,19,22)}$|124|123|266|
|5310\*|$17476_{(9,14,19,24)}$|124|123|262|
|5311\*|$17477_{(9,14,19,25)}$|124|123|166|
|5312\*|$17478_{(9,14,19,26)}$|124|123|262|
|5313\*|$17480_{(9,14,20,21)}$|123|123|169|
|5314\*|$17495_{(9,14,22,25)}$|123|123|169|
|5315\*|$17512_{(9,15,16,21)}$|123|123|146|
|5316\*|$17513_{(9,15,16,22)}$|123|123|147|
|5317\*|$17522_{(9,15,17,21)}$|123|123|146|
|5318\*|$17524_{(9,15,17,23)}$|123|123|147|
|5319\*|$17526_{(9,15,17,25)}$|123|123|148|
|5320\*|$17531_{(9,15,18,21)}$|123|123|235|
|5321\*|$17534_{(9,15,18,24)}$|123|123|191|
|5322\*|$17537_{(9,15,18,27)}$|123|123|190|
|5323\*|$17538_{(9,15,19,20)}$|123|123|173|
|5324\*|$17539_{(9,15,19,21)}$|123|123|166|
|5325\*|$17546_{(9,15,20,21)}$|123|123|166|
|5326\*|$17553_{(9,15,21,22)}$|124|123|262|
|5327\*|$17554_{(9,15,21,23)}$|124|123|262|
|5328\*|$17555_{(9,15,21,24)}$|124|123|261|
|5329\*|$17556_{(9,15,21,25)}$|124|123|146|
|5330\*|$17557_{(9,15,21,26)}$|124|123|146|
|5331\*|$17558_{(9,15,21,27)}$|124|123|145|
|5332\*|$17565_{(9,15,23,25)}$|123|123|149|
|5333\*|$17570_{(9,15,24,27)}$|123|123|232|
|5334\*|$17574_{(9,16,17,18)}$|123|123|228|
|5335\*|$17581_{(9,16,17,25)}$|123|123|229|
|5336\*|$17590_{(9,16,18,25)}$|123|123|191|
|5337\*|$17592_{(9,16,18,27)}$|123|123|190|
|5338\*|$17603_{(9,16,20,23)}$|123|123|289|
|5339\*|$17606_{(9,16,20,26)}$|123|123|256|
|5340\*|$17608_{(9,16,21,22)}$|123|123|171|
|5341\*|$17627_{(9,16,25,27)}$|123|123|232|
|5342\*|$17635_{(9,17,18,25)}$|123|123|235|
|5343\*|$17636_{(9,17,18,26)}$|123|123|191|
|5344\*|$17637_{(9,17,18,27)}$|123|123|190|
|5345\*|$17640_{(9,17,19,22)}$|123|123|173|
|5346\*|$17643_{(9,17,19,25)}$|123|123|166|
|5347\*|$17650_{(9,17,20,25)}$|123|123|262|
|5348\*|$17654_{(9,17,21,23)}$|123|123|171|
|5349\*|$17656_{(9,17,21,25)}$|123|123|146|
|5350\*|$17661_{(9,17,22,25)}$|123|123|166|
|5351\*|$17665_{(9,17,23,25)}$|123|123|262|
|5352\*|$17668_{(9,17,24,25)}$|123|123|146|
|5353\*|$17671_{(9,17,25,26)}$|124|123|261|
|5354\*|$17672_{(9,17,25,27)}$|124|123|145|
|5355\*|$17673_{(9,17,26,27)}$|123|123|232|
|5356\*|$17688_{(9,18,20,27)}$|123|123|108|
|5357\*|$17691_{(9,18,21,24)}$|123|123|176|
|5358\*|$17694_{(9,18,21,27)}$|123|123|107|
|5359\*|$17699_{(9,18,22,27)}$|123|123|108|
|5360\*|$17706_{(9,18,24,27)}$|123|123|107|
|5361\*|$17707_{(9,18,25,26)}$|123|123|176|
|5362\*|$17708_{(9,18,25,27)}$|123|123|107|
|5363\*|$17709_{(9,18,26,27)}$|123|123|107|
|5364\*|$17710_{(9,19,20,21)}$|123|123|157|
|5365\*|$17725_{(9,19,22,25)}$|123|123|157|
|5366\*|$17751_{(9,20,23,26)}$|123|123|157|
|5367\*|$17765_{(9,21,23,25)}$|123|123|154|
|5368\*|$17770_{(9,21,24,27)}$|123|123|228|
|5369\*|$17774_{(9,22,23,24)}$|123|123|157|
|5370\*|$17793_{(9,25,26,27)}$|123|123|228|
|5371\*|$17794_{(10,11,12,13)}$|124|123|105|
|5372\*|$17795_{(10,11,12,14)}$|124|123|106|
|5373\*|$17796_{(10,11,12,15)}$|124|123|107|
|5374\*|$17797_{(10,11,12,16)}$|124|123|105|
|5375\*|$17798_{(10,11,12,17)}$|124|123|106|
|5376\*|$17799_{(10,11,12,18)}$|124|123|107|
|5377\*|$17803_{(10,11,12,22)}$|124|123|108|
|5378\*|$17804_{(10,11,12,23)}$|124|123|108|
|5379\*|$17805_{(10,11,12,24)}$|124|123|108|
|5380\*|$17806_{(10,11,12,25)}$|124|123|108|
|5381\*|$17807_{(10,11,12,26)}$|124|123|108|
|5382\*|$17808_{(10,11,12,27)}$|124|123|108|
|5383\*|$17809_{(10,11,13,14)}$|123|123|109|
|5384\*|$17810_{(10,11,13,15)}$|123|123|110|
|5385\*|$17811_{(10,11,13,16)}$|123|123|111|
|5386\*|$17823_{(10,11,14,15)}$|123|123|116|
|5387\*|$17824_{(10,11,14,16)}$|123|123|117|
|5388\*|$17825_{(10,11,14,17)}$|123|123|118|
|5389\*|$17826_{(10,11,14,18)}$|123|123|119|
|5390\*|$17838_{(10,11,15,18)}$|123|123|120|
|5391\*|$17848_{(10,11,16,17)}$|123|123|109|
|5392\*|$17849_{(10,11,16,18)}$|123|123|110|
|5393\*|$17859_{(10,11,17,18)}$|123|123|116|
|5394\*|$17878_{(10,11,19,20)}$|123|123|109|
|5395\*|$17886_{(10,11,20,21)}$|123|123|116|
|5396\*|$17893_{(10,11,21,22)}$|123|123|246|
|5397\*|$17899_{(10,11,22,23)}$|123|123|125|
|5398\*|$17900_{(10,11,22,24)}$|123|123|126|
|5399\*|$17904_{(10,11,23,24)}$|123|123|125|
|5400\*|$17908_{(10,11,24,25)}$|123|123|290|

</details>

<details>
<summary>Groups 5,401–5,550</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5401\*|$17909_{(10,11,24,26)}$|123|123|112|
|5402\*|$17911_{(10,11,25,26)}$|123|123|125|
|5403\*|$17912_{(10,11,25,27)}$|123|123|126|
|5404\*|$17913_{(10,11,26,27)}$|123|123|125|
|5405\*|$17915_{(10,12,13,15)}$|123|123|109|
|5406\*|$17916_{(10,12,13,16)}$|123|123|111|
|5407\*|$17918_{(10,12,13,18)}$|123|123|110|
|5408\*|$17928_{(10,12,14,15)}$|123|123|133|
|5409\*|$17929_{(10,12,14,16)}$|123|123|134|
|5410\*|$17931_{(10,12,14,18)}$|123|123|135|
|5411\*|$17941_{(10,12,15,16)}$|123|123|117|
|5412\*|$17943_{(10,12,15,18)}$|123|123|118|
|5413\*|$17953_{(10,12,16,17)}$|123|123|136|
|5414\*|$17954_{(10,12,16,18)}$|123|123|109|
|5415\*|$17964_{(10,12,17,18)}$|123|123|133|
|5416\*|$17984_{(10,12,19,21)}$|123|123|109|
|5417\*|$18004_{(10,12,22,23)}$|123|123|138|
|5418\*|$18005_{(10,12,22,24)}$|123|123|125|
|5419\*|$18009_{(10,12,23,24)}$|123|123|138|
|5420\*|$18013_{(10,12,24,25)}$|123|123|143|
|5421\*|$18016_{(10,12,25,26)}$|123|123|138|
|5422\*|$18017_{(10,12,25,27)}$|123|123|125|
|5423\*|$18018_{(10,12,26,27)}$|123|123|138|
|5424\*|$18019_{(10,13,14,15)}$|123|123|118|
|5425\*|$18020_{(10,13,14,16)}$|123|123|106|
|5426\*|$18021_{(10,13,14,17)}$|123|123|116|
|5427\*|$18022_{(10,13,14,18)}$|123|123|119|
|5428\*|$18032_{(10,13,15,16)}$|123|123|106|
|5429\*|$18034_{(10,13,15,18)}$|123|123|116|
|5430\*|$18044_{(10,13,16,17)}$|124|123|107|
|5431\*|$18045_{(10,13,16,18)}$|124|123|107|
|5432\*|$18047_{(10,13,16,20)}$|124|123|108|
|5433\*|$18048_{(10,13,16,21)}$|124|123|108|
|5434\*|$18050_{(10,13,16,23)}$|124|123|108|
|5435\*|$18051_{(10,13,16,24)}$|124|123|108|
|5436\*|$18053_{(10,13,16,26)}$|124|123|108|
|5437\*|$18054_{(10,13,16,27)}$|124|123|108|
|5438\*|$18055_{(10,13,17,18)}$|123|123|120|
|5439\*|$18076_{(10,13,19,22)}$|123|123|109|
|5440\*|$18084_{(10,13,20,23)}$|123|123|125|
|5441\*|$18086_{(10,13,20,25)}$|123|123|267|
|5442\*|$18087_{(10,13,20,26)}$|123|123|126|
|5443\*|$18091_{(10,13,21,24)}$|123|123|125|
|5444\*|$18093_{(10,13,21,26)}$|123|123|187|
|5445\*|$18094_{(10,13,21,27)}$|123|123|126|
|5446\*|$18097_{(10,13,22,25)}$|123|123|116|
|5447\*|$18102_{(10,13,23,26)}$|123|123|125|
|5448\*|$18105_{(10,13,24,26)}$|123|123|115|
|5449\*|$18106_{(10,13,24,27)}$|123|123|125|
|5450\*|$18112_{(10,14,15,18)}$|123|123|141|
|5451\*|$18122_{(10,14,16,17)}$|123|123|144|
|5452\*|$18123_{(10,14,16,18)}$|123|123|145|
|5453\*|$18133_{(10,14,17,18)}$|123|123|141|
|5454\*|$18144_{(10,14,18,20)}$|124|123|146|
|5455\*|$18145_{(10,14,18,21)}$|124|123|146|
|5456\*|$18146_{(10,14,18,22)}$|124|123|146|
|5457\*|$18148_{(10,14,18,24)}$|124|123|146|
|5458\*|$18149_{(10,14,18,25)}$|124|123|146|
|5459\*|$18150_{(10,14,18,26)}$|124|123|146|
|5460\*|$18163_{(10,14,20,24)}$|123|123|147|
|5461\*|$18176_{(10,14,22,26)}$|123|123|147|
|5462\*|$18189_{(10,15,16,18)}$|123|123|144|
|5463\*|$18222_{(10,15,19,24)}$|123|123|150|
|5464\*|$18243_{(10,15,22,27)}$|123|123|147|
|5465\*|$18254_{(10,16,17,18)}$|123|123|118|
|5466\*|$18278_{(10,16,19,25)}$|123|123|109|
|5467\*|$18283_{(10,16,20,23)}$|123|123|138|
|5468\*|$18286_{(10,16,20,26)}$|123|123|125|
|5469\*|$18290_{(10,16,21,24)}$|123|123|138|
|5470\*|$18292_{(10,16,21,26)}$|123|123|115|
|5471\*|$18293_{(10,16,21,27)}$|123|123|125|
|5472\*|$18301_{(10,16,23,26)}$|123|123|138|
|5473\*|$18305_{(10,16,24,27)}$|123|123|138|
|5474\*|$18324_{(10,17,19,26)}$|123|123|150|
|5475\*|$18332_{(10,17,20,27)}$|123|123|147|
|5476\*|$18365_{(10,18,20,24)}$|123|123|158|
|5477\*|$18378_{(10,18,22,26)}$|123|123|158|
|5478\*|$18390_{(10,19,20,21)}$|123|123|118|
|5479\*|$18405_{(10,19,22,25)}$|123|123|118|
|5480\*|$18418_{(10,20,21,22)}$|123|123|215|
|5481\*|$18421_{(10,20,21,25)}$|123|123|161|
|5482\*|$18424_{(10,20,22,23)}$|123|123|291|
|5483\*|$18426_{(10,20,22,25)}$|123|123|210|
|5484\*|$18430_{(10,20,23,25)}$|123|123|292|
|5485\*|$18431_{(10,20,23,26)}$|123|123|157|
|5486\*|$18439_{(10,21,22,23)}$|123|123|293|
|5487\*|$18445_{(10,21,23,25)}$|123|123|154|
|5488\*|$18450_{(10,21,24,27)}$|123|123|157|
|5489\*|$18454_{(10,22,23,24)}$|123|123|157|
|5490\*|$18473_{(10,25,26,27)}$|123|123|157|
|5491\*|$18474_{(11,12,13,14)}$|123|123|135|
|5492\*|$18475_{(11,12,13,15)}$|123|123|175|
|5493\*|$18476_{(11,12,13,16)}$|123|123|176|
|5494\*|$18480_{(11,12,13,20)}$|123|123|124|
|5495\*|$18484_{(11,12,13,24)}$|123|123|114|
|5496\*|$18485_{(11,12,13,25)}$|123|123|294|
|5497\*|$18487_{(11,12,13,27)}$|123|123|112|
|5498\*|$18488_{(11,12,14,15)}$|123|123|109|
|5499\*|$18489_{(11,12,14,16)}$|123|123|180|
|5500\*|$18490_{(11,12,14,17)}$|123|123|111|
|5501\*|$18503_{(11,12,15,18)}$|123|123|118|
|5502\*|$18504_{(11,12,15,19)}$|123|123|113|
|5503\*|$18511_{(11,12,15,26)}$|123|123|112|
|5504\*|$18513_{(11,12,16,17)}$|123|123|135|
|5505\*|$18514_{(11,12,16,18)}$|123|123|175|
|5506\*|$18524_{(11,12,17,18)}$|123|123|109|
|5507\*|$18543_{(11,12,19,20)}$|123|123|135|
|5508\*|$18551_{(11,12,20,21)}$|123|123|109|
|5509\*|$18564_{(11,12,22,23)}$|123|123|125|
|5510\*|$18565_{(11,12,22,24)}$|123|123|126|
|5511\*|$18569_{(11,12,23,24)}$|123|123|125|
|5512\*|$18573_{(11,12,24,25)}$|123|123|170|
|5513\*|$18574_{(11,12,24,26)}$|123|123|290|
|5514\*|$18576_{(11,12,25,26)}$|123|123|125|
|5515\*|$18577_{(11,12,25,27)}$|123|123|126|
|5516\*|$18578_{(11,12,26,27)}$|123|123|125|
|5517\*|$18579_{(11,13,14,15)}$|123|123|190|
|5518\*|$18580_{(11,13,14,16)}$|123|123|191|
|5519\*|$18593_{(11,13,15,17)}$|123|123|192|
|5520\*|$18607_{(11,13,16,20)}$|123|123|194|
|5521\*|$18608_{(11,13,16,21)}$|123|123|295|
|5522\*|$18611_{(11,13,16,24)}$|123|123|182|
|5523\*|$18614_{(11,13,16,27)}$|123|123|161|
|5524\*|$18643_{(11,13,20,22)}$|123|123|150|
|5525\*|$18644_{(11,13,20,23)}$|123|123|296|
|5526\*|$18650_{(11,13,21,23)}$|123|123|147|
|5527\*|$18652_{(11,13,21,25)}$|123|123|197|
|5528\*|$18661_{(11,13,23,25)}$|123|123|147|
|5529\*|$18665_{(11,13,24,26)}$|123|123|147|
|5530\*|$18672_{(11,14,15,18)}$|123|123|116|
|5531\*|$18714_{(11,14,19,22)}$|123|123|125|
|5532\*|$18717_{(11,14,19,25)}$|123|123|126|
|5533\*|$18722_{(11,14,20,23)}$|123|123|109|
|5534\*|$18729_{(11,14,21,24)}$|123|123|125|
|5535\*|$18732_{(11,14,21,27)}$|123|123|126|
|5536\*|$18735_{(11,14,22,25)}$|123|123|125|
|5537\*|$18740_{(11,14,23,26)}$|123|123|116|
|5538\*|$18744_{(11,14,24,27)}$|123|123|125|
|5539\*|$18769_{(11,15,18,19)}$|123|123|170|
|5540\*|$18781_{(11,15,19,23)}$|123|123|147|
|5541\*|$18785_{(11,15,19,27)}$|123|123|197|
|5542\*|$18789_{(11,15,20,24)}$|123|123|150|
|5543\*|$18802_{(11,15,22,26)}$|123|123|147|
|5544\*|$18807_{(11,15,23,27)}$|123|123|147|
|5545\*|$18814_{(11,16,17,18)}$|123|123|190|
|5546\*|$18845_{(11,16,20,25)}$|123|123|150|
|5547\*|$18850_{(11,16,21,24)}$|123|123|289|
|5548\*|$18852_{(11,16,21,26)}$|123|123|147|
|5549\*|$18865_{(11,16,24,27)}$|123|123|297|
|5550\*|$18883_{(11,17,19,25)}$|123|123|125|

</details>

<details>
<summary>Groups 5,551–5,700</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5551\*|$18891_{(11,17,20,26)}$|123|123|109|
|5552\*|$18898_{(11,17,21,27)}$|123|123|125|
|5553\*|$18917_{(11,18,19,23)}$|123|123|227|
|5554\*|$18920_{(11,18,19,26)}$|123|123|147|
|5555\*|$18928_{(11,18,20,27)}$|123|123|150|
|5556\*|$18941_{(11,18,23,25)}$|123|123|269|
|5557\*|$18950_{(11,19,20,21)}$|123|123|190|
|5558\*|$18965_{(11,19,22,25)}$|123|123|157|
|5559\*|$18970_{(11,19,23,26)}$|123|123|298|
|5560\*|$18971_{(11,19,23,27)}$|123|123|154|
|5561\*|$18991_{(11,20,23,26)}$|123|123|118|
|5562\*|$18999_{(11,21,22,23)}$|123|123|299|
|5563\*|$19005_{(11,21,23,25)}$|123|123|154|
|5564\*|$19008_{(11,21,24,25)}$|123|123|132|
|5565\*|$19010_{(11,21,24,27)}$|123|123|157|
|5566\*|$19014_{(11,22,23,24)}$|123|123|157|
|5567\*|$19030_{(11,24,25,26)}$|123|123|272|
|5568\*|$19033_{(11,25,26,27)}$|123|123|157|
|5569\*|$19034_{(12,13,14,15)}$|123|123|228|
|5570\*|$19035_{(12,13,14,16)}$|123|123|229|
|5571\*|$19047_{(12,13,15,16)}$|123|123|191|
|5572\*|$19049_{(12,13,15,18)}$|123|123|190|
|5573\*|$19060_{(12,13,16,18)}$|123|123|232|
|5574\*|$19104_{(12,13,21,22)}$|123|123|150|
|5575\*|$19119_{(12,13,24,25)}$|123|123|147|
|5576\*|$19120_{(12,13,24,26)}$|123|123|250|
|5577\*|$19124_{(12,13,26,27)}$|123|123|300|
|5578\*|$19125_{(12,14,15,16)}$|123|123|235|
|5579\*|$19126_{(12,14,15,17)}$|123|123|191|
|5580\*|$19127_{(12,14,15,18)}$|123|123|190|
|5581\*|$19137_{(12,14,16,17)}$|124|123|141|
|5582\*|$19138_{(12,14,16,18)}$|124|123|145|
|5583\*|$19139_{(12,14,16,19)}$|124|123|146|
|5584\*|$19140_{(12,14,16,20)}$|124|123|146|
|5585\*|$19141_{(12,14,16,21)}$|124|123|237|
|5586\*|$19142_{(12,14,16,22)}$|124|123|146|
|5587\*|$19143_{(12,14,16,23)}$|124|123|163|
|5588\*|$19144_{(12,14,16,24)}$|124|123|146|
|5589\*|$19145_{(12,14,16,25)}$|124|123|166|
|5590\*|$19146_{(12,14,16,26)}$|124|123|146|
|5591\*|$19147_{(12,14,16,27)}$|124|123|146|
|5592\*|$19148_{(12,14,17,18)}$|123|123|232|
|5593\*|$19161_{(12,14,18,22)}$|123|123|182|
|5594\*|$19176_{(12,14,20,22)}$|123|123|147|
|5595\*|$19183_{(12,14,21,23)}$|123|123|150|
|5596\*|$19185_{(12,14,21,25)}$|123|123|191|
|5597\*|$19194_{(12,14,23,25)}$|123|123|164|
|5598\*|$19198_{(12,14,24,26)}$|123|123|147|
|5599\*|$19203_{(12,15,16,17)}$|123|123|176|
|5600\*|$19204_{(12,15,16,18)}$|123|123|107|
|5601\*|$19214_{(12,15,17,18)}$|123|123|107|
|5602\*|$19224_{(12,15,18,19)}$|124|123|108|
|5603\*|$19225_{(12,15,18,20)}$|124|123|108|
|5604\*|$19227_{(12,15,18,22)}$|124|123|108|
|5605\*|$19228_{(12,15,18,23)}$|124|123|108|
|5606\*|$19230_{(12,15,18,25)}$|124|123|108|
|5607\*|$19231_{(12,15,18,26)}$|124|123|108|
|5608\*|$19235_{(12,15,19,22)}$|123|123|125|
|5609\*|$19238_{(12,15,19,25)}$|123|123|126|
|5610\*|$19243_{(12,15,20,23)}$|123|123|125|
|5611\*|$19246_{(12,15,20,26)}$|123|123|126|
|5612\*|$19250_{(12,15,21,24)}$|123|123|109|
|5613\*|$19256_{(12,15,22,25)}$|123|123|125|
|5614\*|$19261_{(12,15,23,26)}$|123|123|125|
|5615\*|$19265_{(12,15,24,27)}$|123|123|116|
|5616\*|$19269_{(12,16,17,18)}$|123|123|228|
|5617\*|$19297_{(12,16,20,22)}$|123|123|158|
|5618\*|$19304_{(12,16,21,23)}$|123|123|249|
|5619\*|$19306_{(12,16,21,25)}$|123|123|150|
|5620\*|$19315_{(12,16,23,25)}$|123|123|251|
|5621\*|$19319_{(12,16,24,26)}$|123|123|158|
|5622\*|$19345_{(12,17,20,25)}$|123|123|147|
|5623\*|$19352_{(12,17,21,26)}$|123|123|150|
|5624\*|$19371_{(12,18,19,22)}$|123|123|138|
|5625\*|$19372_{(12,18,19,23)}$|123|123|233|
|5626\*|$19374_{(12,18,19,25)}$|123|123|125|
|5627\*|$19379_{(12,18,20,23)}$|123|123|138|
|5628\*|$19382_{(12,18,20,26)}$|123|123|125|
|5629\*|$19389_{(12,18,21,27)}$|123|123|109|
|5630\*|$19392_{(12,18,22,25)}$|123|123|138|
|5631\*|$19396_{(12,18,23,25)}$|123|123|161|
|5632\*|$19397_{(12,18,23,26)}$|123|123|138|
|5633\*|$19405_{(12,19,20,21)}$|123|123|228|
|5634\*|$19418_{(12,19,22,23)}$|123|123|301|
|5635\*|$19420_{(12,19,22,25)}$|123|123|157|
|5636\*|$19421_{(12,19,22,26)}$|123|123|280|
|5637\*|$19422_{(12,19,22,27)}$|123|123|121|
|5638\*|$19424_{(12,19,23,25)}$|123|123|302|
|5639\*|$19426_{(12,19,23,27)}$|123|123|154|
|5640\*|$19435_{(12,20,21,24)}$|123|123|231|
|5641\*|$19446_{(12,20,23,26)}$|123|123|157|
|5642\*|$19449_{(12,20,24,26)}$|123|123|132|
|5643\*|$19450_{(12,20,24,27)}$|123|123|194|
|5644\*|$19460_{(12,21,23,25)}$|123|123|130|
|5645\*|$19465_{(12,21,24,27)}$|123|123|118|
|5646\*|$19469_{(12,22,23,24)}$|123|123|157|
|5647\*|$19472_{(12,22,23,27)}$|123|123|196|
|5648\*|$19488_{(12,25,26,27)}$|123|123|157|
|5649\*|$19501_{(13,14,16,17)}$|123|123|109|
|5650\*|$19512_{(13,14,17,18)}$|123|123|116|
|5651\*|$19531_{(13,14,19,20)}$|123|123|125|
|5652\*|$19532_{(13,14,19,21)}$|123|123|126|
|5653\*|$19539_{(13,14,20,21)}$|123|123|125|
|5654\*|$19552_{(13,14,22,23)}$|123|123|109|
|5655\*|$19557_{(13,14,23,24)}$|123|123|116|
|5656\*|$19564_{(13,14,25,26)}$|123|123|125|
|5657\*|$19565_{(13,14,25,27)}$|123|123|126|
|5658\*|$19566_{(13,14,26,27)}$|123|123|125|
|5659\*|$19568_{(13,15,16,18)}$|123|123|109|
|5660\*|$19598_{(13,15,19,21)}$|123|123|125|
|5661\*|$19619_{(13,15,22,24)}$|123|123|109|
|5662\*|$19631_{(13,15,25,27)}$|123|123|125|
|5663\*|$19633_{(13,16,17,18)}$|123|123|118|
|5664\*|$19634_{(13,16,17,19)}$|123|123|113|
|5665\*|$19639_{(13,16,17,24)}$|123|123|112|
|5666\*|$19654_{(13,16,19,22)}$|123|123|135|
|5667\*|$19662_{(13,16,20,23)}$|123|123|125|
|5668\*|$19665_{(13,16,20,26)}$|123|123|126|
|5669\*|$19669_{(13,16,21,24)}$|123|123|125|
|5670\*|$19671_{(13,16,21,26)}$|123|123|178|
|5671\*|$19672_{(13,16,21,27)}$|123|123|126|
|5672\*|$19675_{(13,16,22,25)}$|123|123|109|
|5673\*|$19680_{(13,16,23,26)}$|123|123|125|
|5674\*|$19683_{(13,16,24,26)}$|123|123|187|
|5675\*|$19684_{(13,16,24,27)}$|123|123|125|
|5676\*|$19688_{(13,17,18,19)}$|123|123|170|
|5677\*|$19700_{(13,17,19,23)}$|123|123|147|
|5678\*|$19704_{(13,17,19,27)}$|123|123|197|
|5679\*|$19708_{(13,17,20,24)}$|123|123|147|
|5680\*|$19721_{(13,17,22,26)}$|123|123|150|
|5681\*|$19726_{(13,17,23,27)}$|123|123|147|
|5682\*|$19736_{(13,18,19,23)}$|123|123|227|
|5683\*|$19737_{(13,18,19,24)}$|123|123|147|
|5684\*|$19749_{(13,18,21,23)}$|123|123|290|
|5685\*|$19758_{(13,18,22,27)}$|123|123|150|
|5686\*|$19769_{(13,19,20,21)}$|123|123|157|
|5687\*|$19784_{(13,19,22,25)}$|123|123|190|
|5688\*|$19787_{(13,19,23,24)}$|123|123|298|
|5689\*|$19790_{(13,19,23,27)}$|123|123|154|
|5690\*|$19809_{(13,20,23,25)}$|123|123|303|
|5691\*|$19810_{(13,20,23,26)}$|123|123|157|
|5692\*|$19824_{(13,21,23,25)}$|123|123|154|
|5693\*|$19828_{(13,21,24,26)}$|123|123|225|
|5694\*|$19829_{(13,21,24,27)}$|123|123|157|
|5695\*|$19830_{(13,21,25,26)}$|123|123|304|
|5696\*|$19833_{(13,22,23,24)}$|123|123|118|
|5697\*|$19852_{(13,25,26,27)}$|123|123|157|
|5698\*|$19853_{(14,15,16,17)}$|123|123|135|
|5699\*|$19864_{(14,15,17,18)}$|123|123|109|
|5700\*|$19883_{(14,15,19,20)}$|123|123|125|

</details>

<details>
<summary>Groups 5,701–5,850</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5701\*|$19884_{(14,15,19,21)}$|123|123|126|
|5702\*|$19891_{(14,15,20,21)}$|123|123|125|
|5703\*|$19904_{(14,15,22,23)}$|123|123|135|
|5704\*|$19909_{(14,15,23,24)}$|123|123|109|
|5705\*|$19916_{(14,15,25,26)}$|123|123|125|
|5706\*|$19917_{(14,15,25,27)}$|123|123|126|
|5707\*|$19918_{(14,15,26,27)}$|123|123|125|
|5708\*|$19919_{(14,16,17,18)}$|123|123|190|
|5709\*|$19930_{(14,16,18,20)}$|123|123|112|
|5710\*|$19947_{(14,16,20,22)}$|123|123|147|
|5711\*|$19954_{(14,16,21,23)}$|123|123|271|
|5712\*|$19956_{(14,16,21,25)}$|123|123|141|
|5713\*|$19965_{(14,16,23,25)}$|123|123|150|
|5714\*|$19969_{(14,16,24,26)}$|123|123|147|
|5715\*|$19985_{(14,17,19,22)}$|123|123|125|
|5716\*|$19988_{(14,17,19,25)}$|123|123|126|
|5717\*|$19993_{(14,17,20,23)}$|123|123|135|
|5718\*|$20000_{(14,17,21,24)}$|123|123|125|
|5719\*|$20003_{(14,17,21,27)}$|123|123|126|
|5720\*|$20006_{(14,17,22,25)}$|123|123|125|
|5721\*|$20011_{(14,17,23,26)}$|123|123|109|
|5722\*|$20015_{(14,17,24,27)}$|123|123|125|
|5723\*|$20030_{(14,18,20,24)}$|123|123|147|
|5724\*|$20037_{(14,18,21,25)}$|123|123|142|
|5725\*|$20043_{(14,18,22,26)}$|123|123|147|
|5726\*|$20055_{(14,19,20,21)}$|123|123|157|
|5727\*|$20070_{(14,19,22,25)}$|123|123|157|
|5728\*|$20096_{(14,20,23,26)}$|123|123|190|
|5729\*|$20110_{(14,21,23,25)}$|123|123|279|
|5730\*|$20115_{(14,21,24,27)}$|123|123|157|
|5731\*|$20119_{(14,22,23,24)}$|123|123|190|
|5732\*|$20138_{(14,25,26,27)}$|123|123|157|
|5733\*|$20139_{(15,16,17,18)}$|123|123|228|
|5734\*|$20173_{(15,16,21,22)}$|123|123|147|
|5735\*|$20188_{(15,16,24,25)}$|123|123|150|
|5736\*|$20212_{(15,17,20,22)}$|123|123|147|
|5737\*|$20219_{(15,17,21,23)}$|123|123|147|
|5738\*|$20221_{(15,17,21,25)}$|123|123|197|
|5739\*|$20230_{(15,17,23,25)}$|123|123|147|
|5740\*|$20234_{(15,17,24,26)}$|123|123|150|
|5741\*|$20241_{(15,18,19,22)}$|123|123|125|
|5742\*|$20244_{(15,18,19,25)}$|123|123|126|
|5743\*|$20249_{(15,18,20,23)}$|123|123|125|
|5744\*|$20252_{(15,18,20,26)}$|123|123|126|
|5745\*|$20256_{(15,18,21,24)}$|123|123|135|
|5746\*|$20262_{(15,18,22,25)}$|123|123|125|
|5747\*|$20267_{(15,18,23,26)}$|123|123|125|
|5748\*|$20271_{(15,18,24,27)}$|123|123|109|
|5749\*|$20275_{(15,19,20,21)}$|123|123|157|
|5750\*|$20290_{(15,19,22,25)}$|123|123|157|
|5751\*|$20296_{(15,19,23,27)}$|123|123|154|
|5752\*|$20306_{(15,20,21,25)}$|123|123|194|
|5753\*|$20307_{(15,20,21,26)}$|123|123|236|
|5754\*|$20316_{(15,20,23,26)}$|123|123|157|
|5755\*|$20323_{(15,20,26,27)}$|123|123|304|
|5756\*|$20330_{(15,21,23,25)}$|123|123|154|
|5757\*|$20335_{(15,21,24,27)}$|123|123|190|
|5758\*|$20336_{(15,21,25,26)}$|123|123|305|
|5759\*|$20339_{(15,22,23,24)}$|123|123|228|
|5760\*|$20358_{(15,25,26,27)}$|123|123|157|
|5761\*|$20359_{(16,17,18,19)}$|124|123|108|
|5762\*|$20360_{(16,17,18,20)}$|124|123|108|
|5763\*|$20361_{(16,17,18,21)}$|124|123|108|
|5764\*|$20362_{(16,17,18,22)}$|124|123|108|
|5765\*|$20363_{(16,17,18,23)}$|124|123|108|
|5766\*|$20364_{(16,17,18,24)}$|124|123|108|
|5767\*|$20368_{(16,17,19,20)}$|123|123|125|
|5768\*|$20369_{(16,17,19,21)}$|123|123|126|
|5769\*|$20376_{(16,17,20,21)}$|123|123|125|
|5770\*|$20389_{(16,17,22,23)}$|123|123|125|
|5771\*|$20390_{(16,17,22,24)}$|123|123|126|
|5772\*|$20394_{(16,17,23,24)}$|123|123|125|
|5773\*|$20401_{(16,17,25,26)}$|123|123|109|
|5774\*|$20403_{(16,17,26,27)}$|123|123|116|
|5775\*|$20404_{(16,18,19,20)}$|123|123|138|
|5776\*|$20405_{(16,18,19,21)}$|123|123|125|
|5777\*|$20407_{(16,18,19,23)}$|123|123|233|
|5778\*|$20412_{(16,18,20,21)}$|123|123|138|
|5779\*|$20420_{(16,18,21,23)}$|123|123|122|
|5780\*|$20425_{(16,18,22,23)}$|123|123|138|
|5781\*|$20426_{(16,18,22,24)}$|123|123|125|
|5782\*|$20430_{(16,18,23,24)}$|123|123|138|
|5783\*|$20438_{(16,18,25,27)}$|123|123|109|
|5784\*|$20440_{(16,19,20,21)}$|123|123|157|
|5785\*|$20442_{(16,19,20,23)}$|123|123|301|
|5786\*|$20443_{(16,19,20,24)}$|123|123|280|
|5787\*|$20446_{(16,19,20,27)}$|123|123|121|
|5788\*|$20448_{(16,19,21,23)}$|123|123|306|
|5789\*|$20455_{(16,19,22,25)}$|123|123|228|
|5790\*|$20461_{(16,19,23,27)}$|123|123|154|
|5791\*|$20481_{(16,20,23,26)}$|123|123|157|
|5792\*|$20482_{(16,20,23,27)}$|123|123|196|
|5793\*|$20495_{(16,21,23,25)}$|123|123|252|
|5794\*|$20500_{(16,21,24,27)}$|123|123|157|
|5795\*|$20504_{(16,22,23,24)}$|123|123|157|
|5796\*|$20509_{(16,22,24,26)}$|123|123|244|
|5797\*|$20511_{(16,22,25,26)}$|123|123|231|
|5798\*|$20513_{(16,22,26,27)}$|123|123|194|
|5799\*|$20523_{(16,25,26,27)}$|123|123|118|
|5800\*|$20524_{(17,18,19,20)}$|123|123|125|
|5801\*|$20525_{(17,18,19,21)}$|123|123|126|
|5802\*|$20532_{(17,18,20,21)}$|123|123|125|
|5803\*|$20545_{(17,18,22,23)}$|123|123|125|
|5804\*|$20546_{(17,18,22,24)}$|123|123|126|
|5805\*|$20550_{(17,18,23,24)}$|123|123|125|
|5806\*|$20557_{(17,18,25,26)}$|123|123|135|
|5807\*|$20559_{(17,18,26,27)}$|123|123|109|
|5808\*|$20560_{(17,19,20,21)}$|123|123|157|
|5809\*|$20575_{(17,19,22,25)}$|123|123|157|
|5810\*|$20581_{(17,19,23,27)}$|123|123|154|
|5811\*|$20601_{(17,20,23,26)}$|123|123|228|
|5812\*|$20610_{(17,21,22,24)}$|123|123|256|
|5813\*|$20611_{(17,21,22,25)}$|123|123|264|
|5814\*|$20615_{(17,21,23,25)}$|123|123|154|
|5815\*|$20618_{(17,21,24,25)}$|123|123|194|
|5816\*|$20620_{(17,21,24,27)}$|123|123|157|
|5817\*|$20624_{(17,22,23,24)}$|123|123|157|
|5818\*|$20630_{(17,22,24,27)}$|123|123|304|
|5819\*|$20643_{(17,25,26,27)}$|123|123|190|
|5820\*|$20644_{(18,19,20,21)}$|123|123|157|
|5821\*|$20652_{(18,19,21,23)}$|123|123|294|
|5822\*|$20654_{(18,19,21,25)}$|123|123|114|
|5823\*|$20659_{(18,19,22,25)}$|123|123|157|
|5824\*|$20663_{(18,19,23,25)}$|124|123|294|
|5825\*|$20685_{(18,20,23,26)}$|123|123|157|
|5826\*|$20699_{(18,21,23,25)}$|123|123|154|
|5827\*|$20704_{(18,21,24,27)}$|123|123|228|
|5828\*|$20708_{(18,22,23,24)}$|123|123|157|
|5829\*|$20727_{(18,25,26,27)}$|123|123|228|
|5830\*|$20728_{(19,20,21,22)}$|124|123|105|
|5831\*|$20729_{(19,20,21,23)}$|124|123|106|
|5832\*|$20730_{(19,20,21,24)}$|124|123|107|
|5833\*|$20731_{(19,20,21,25)}$|124|123|105|
|5834\*|$20732_{(19,20,21,26)}$|124|123|106|
|5835\*|$20733_{(19,20,21,27)}$|124|123|107|
|5836\*|$20734_{(19,20,22,23)}$|123|123|109|
|5837\*|$20735_{(19,20,22,24)}$|123|123|110|
|5838\*|$20736_{(19,20,22,25)}$|123|123|111|
|5839\*|$20739_{(19,20,23,24)}$|123|123|116|
|5840\*|$20740_{(19,20,23,25)}$|123|123|117|
|5841\*|$20741_{(19,20,23,26)}$|123|123|118|
|5842\*|$20742_{(19,20,23,27)}$|123|123|119|
|5843\*|$20745_{(19,20,24,27)}$|123|123|120|
|5844\*|$20746_{(19,20,25,26)}$|123|123|109|
|5845\*|$20747_{(19,20,25,27)}$|123|123|110|
|5846\*|$20748_{(19,20,26,27)}$|123|123|116|
|5847\*|$20750_{(19,21,22,24)}$|123|123|109|
|5848\*|$20751_{(19,21,22,25)}$|123|123|111|
|5849\*|$20753_{(19,21,22,27)}$|123|123|110|
|5850\*|$20754_{(19,21,23,24)}$|123|123|133|

</details>

<details>
<summary>Groups 5,851–6,000</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5851\*|$20755_{(19,21,23,25)}$|123|123|134|
|5852\*|$20757_{(19,21,23,27)}$|123|123|135|
|5853\*|$20758_{(19,21,24,25)}$|123|123|117|
|5854\*|$20760_{(19,21,24,27)}$|123|123|118|
|5855\*|$20761_{(19,21,25,26)}$|123|123|136|
|5856\*|$20762_{(19,21,25,27)}$|123|123|109|
|5857\*|$20763_{(19,21,26,27)}$|123|123|133|
|5858\*|$20764_{(19,22,23,24)}$|123|123|118|
|5859\*|$20765_{(19,22,23,25)}$|123|123|106|
|5860\*|$20766_{(19,22,23,26)}$|123|123|116|
|5861\*|$20767_{(19,22,23,27)}$|123|123|119|
|5862\*|$20768_{(19,22,24,25)}$|123|123|106|
|5863\*|$20770_{(19,22,24,27)}$|123|123|116|
|5864\*|$20771_{(19,22,25,26)}$|124|123|107|
|5865\*|$20772_{(19,22,25,27)}$|124|123|107|
|5866\*|$20773_{(19,22,26,27)}$|123|123|120|
|5867\*|$20776_{(19,23,24,27)}$|123|123|141|
|5868\*|$20777_{(19,23,25,26)}$|123|123|144|
|5869\*|$20778_{(19,23,25,27)}$|123|123|145|
|5870\*|$20779_{(19,23,26,27)}$|123|123|141|
|5871\*|$20781_{(19,24,25,27)}$|123|123|144|
|5872\*|$20783_{(19,25,26,27)}$|123|123|118|
|5873\*|$20784_{(20,21,22,23)}$|123|123|135|
|5874\*|$20785_{(20,21,22,24)}$|123|123|175|
|5875\*|$20786_{(20,21,22,25)}$|123|123|176|
|5876\*|$20789_{(20,21,23,24)}$|123|123|109|
|5877\*|$20790_{(20,21,23,25)}$|123|123|180|
|5878\*|$20791_{(20,21,23,26)}$|123|123|111|
|5879\*|$20795_{(20,21,24,27)}$|123|123|118|
|5880\*|$20796_{(20,21,25,26)}$|123|123|135|
|5881\*|$20797_{(20,21,25,27)}$|123|123|175|
|5882\*|$20798_{(20,21,26,27)}$|123|123|109|
|5883\*|$20799_{(20,22,23,24)}$|123|123|190|
|5884\*|$20800_{(20,22,23,25)}$|123|123|191|
|5885\*|$20804_{(20,22,24,26)}$|123|123|192|
|5886\*|$20811_{(20,23,24,27)}$|123|123|116|
|5887\*|$20818_{(20,25,26,27)}$|123|123|190|
|5888\*|$20819_{(21,22,23,24)}$|123|123|228|
|5889\*|$20820_{(21,22,23,25)}$|123|123|229|
|5890\*|$20823_{(21,22,24,25)}$|123|123|191|
|5891\*|$20825_{(21,22,24,27)}$|123|123|190|
|5892\*|$20827_{(21,22,25,27)}$|123|123|232|
|5893\*|$20829_{(21,23,24,25)}$|123|123|235|
|5894\*|$20830_{(21,23,24,26)}$|123|123|191|
|5895\*|$20831_{(21,23,24,27)}$|123|123|190|
|5896\*|$20832_{(21,23,25,26)}$|124|123|141|
|5897\*|$20833_{(21,23,25,27)}$|124|123|145|
|5898\*|$20834_{(21,23,26,27)}$|123|123|232|
|5899\*|$20835_{(21,24,25,26)}$|123|123|176|
|5900\*|$20836_{(21,24,25,27)}$|123|123|107|
|5901\*|$20837_{(21,24,26,27)}$|123|123|107|
|5902\*|$20838_{(21,25,26,27)}$|123|123|228|
|5903\*|$20842_{(22,23,25,26)}$|123|123|109|
|5904\*|$20844_{(22,23,26,27)}$|123|123|116|
|5905\*|$20846_{(22,24,25,27)}$|123|123|109|
|5906\*|$20848_{(22,25,26,27)}$|123|123|118|
|5907\*|$20849_{(23,24,25,26)}$|123|123|135|
|5908\*|$20851_{(23,24,26,27)}$|123|123|109|
|5909\*|$20852_{(23,25,26,27)}$|123|123|190|
|5910\*|$20853_{(24,25,26,27)}$|123|123|228|
|5911\*|$21065_{(1,2,3,16,18)}$|124|123|175|
|5912\*|$21116_{(1,2,3,22,24)}$|124|123|175|
|5913\*|$22787_{(1,2,13,25,26)}$|123|123|176|
|5914\*|$22867_{(1,2,14,26,27)}$|123|123|307|
|5915\*|$24812_{(1,3,13,25,27)}$|123|123|176|
|5916\*|$24890_{(1,3,14,25,27)}$|123|123|307|
|5917\*|$25694_{(1,4,7,12,18)}$|124|123|175|
|5918\*|$25786_{(1,4,7,20,26)}$|124|123|175|
|5919\*|$26370_{(1,4,11,21,24)}$|123|123|176|
|5920\*|$26659_{(1,4,14,24,27)}$|123|123|307|
|5921\*|$27546_{(1,5,9,11,21)}$|124|123|308|
|5922\*|$27579_{(1,5,9,13,25)}$|124|123|308|
|5923\*|$29107_{(1,6,10,19,24)}$|123|123|232|
|5924\*|$29522_{(1,6,14,22,27)}$|123|123|309|
|5925\*|$30383_{(1,7,11,21,27)}$|123|123|176|
|5926\*|$30657_{(1,7,14,21,27)}$|123|123|307|
|5927\*|$31218_{(1,8,10,19,26)}$|123|123|232|
|5928\*|$31620_{(1,8,14,20,27)}$|123|123|309|
|5929\*|$33602_{(1,11,13,21,25)}$|123|123|308|
|5930\*|$34097_{(1,12,14,16,27)}$|123|123|309|
|5931\*|$37539_{(2,3,14,25,26)}$|123|123|310|
|5932\*|$37541_{(2,3,14,26,27)}$|123|123|176|
|5933\*|$37614_{(2,3,16,17,24)}$|123|123|179|
|5934\*|$39012_{(2,4,11,20,22)}$|123|123|232|
|5935\*|$39308_{(2,4,14,24,26)}$|123|123|309|
|5936\*|$40022_{(2,5,8,10,16)}$|124|123|175|
|5937\*|$40055_{(2,5,8,12,18)}$|124|123|175|
|5938\*|$40139_{(2,5,8,19,25)}$|124|123|175|
|5939\*|$40154_{(2,5,8,21,27)}$|124|123|175|
|5940\*|$41687_{(2,6,10,13,17)}$|123|123|114|
|5941\*|$41884_{(2,6,11,20,24)}$|123|123|232|
|5942\*|$42171_{(2,6,14,22,26)}$|123|123|311|
|5943\*|$43025_{(2,7,11,20,25)}$|123|123|232|
|5944\*|$43306_{(2,7,14,21,26)}$|123|123|309|
|5945\*|$44812_{(2,9,11,20,27)}$|123|123|232|
|5946\*|$45078_{(2,9,14,19,26)}$|123|123|311|
|5947\*|$45750_{(2,10,14,18,26)}$|123|123|309|
|5948\*|$46746_{(2,12,14,16,26)}$|123|123|309|
|5949\*|$49749_{(3,4,12,21,22)}$|123|123|232|
|5950\*|$49933_{(3,4,14,24,25)}$|123|123|309|
|5951\*|$50496_{(3,5,7,11,19)}$|124|123|308|
|5952\*|$50508_{(3,5,7,12,16)}$|124|123|312|
|5953\*|$50558_{(3,5,7,15,27)}$|124|123|308|
|5954\*|$50607_{(3,5,7,21,25)}$|124|123|312|
|5955\*|$52131_{(3,6,9,10,16)}$|124|123|175|
|5956\*|$52256_{(3,6,9,20,26)}$|124|123|175|
|5957\*|$52501_{(3,6,11,19,22)}$|123|123|176|
|5958\*|$52796_{(3,6,14,22,25)}$|123|123|307|
|5959\*|$53931_{(3,7,14,21,25)}$|123|123|313|
|5960\*|$54732_{(3,8,12,21,26)}$|123|123|232|
|5961\*|$54894_{(3,8,14,20,25)}$|123|123|314|
|5962\*|$55429_{(3,9,11,19,25)}$|123|123|176|
|5963\*|$55703_{(3,9,14,19,25)}$|123|123|307|
|5964\*|$56375_{(3,10,14,18,25)}$|123|123|309|
|5965\*|$57011_{(3,11,15,19,27)}$|123|123|308|
|5966\*|$57371_{(3,12,14,16,25)}$|123|123|307|
|5967\*|$59138_{(4,5,6,10,12)}$|124|123|175|
|5968\*|$59225_{(4,5,6,16,18)}$|124|123|175|
|5969\*|$59255_{(4,5,6,19,21)}$|124|123|175|
|5970\*|$59288_{(4,5,6,25,27)}$|124|123|175|
|5971\*|$62567_{(4,7,12,15,26)}$|123|123|179|
|5972\*|$62785_{(4,7,14,21,24)}$|123|123|310|
|5973\*|$62800_{(4,7,14,24,27)}$|123|123|176|
|5974\*|$63246_{(4,8,10,11,15)}$|123|123|114|
|5975\*|$63683_{(4,8,13,22,26)}$|123|123|232|
|5976\*|$63748_{(4,8,14,20,24)}$|123|123|311|
|5977\*|$64500_{(4,9,13,22,27)}$|123|123|232|
|5978\*|$64557_{(4,9,14,19,24)}$|123|123|311|
|5979\*|$65229_{(4,10,14,18,24)}$|123|123|309|
|5980\*|$66225_{(4,12,14,16,24)}$|123|123|309|
|5981\*|$76083_{(6,7,14,21,22)}$|123|123|311|
|5982\*|$76164_{(6,7,15,24,25)}$|123|123|232|
|5983\*|$77134_{(6,8,15,24,26)}$|123|123|232|
|5984\*|$77855_{(6,9,14,19,22)}$|123|123|310|
|5985\*|$77876_{(6,9,14,22,25)}$|123|123|176|
|5986\*|$78527_{(6,10,14,18,22)}$|123|123|309|
|5987\*|$79523_{(6,12,14,16,22)}$|123|123|309|
|5988\*|$81236_{(7,8,9,10,12)}$|124|123|175|
|5989\*|$81374_{(7,8,9,22,24)}$|124|123|175|
|5990\*|$81804_{(7,8,13,19,20)}$|123|123|176|
|5991\*|$81890_{(7,8,14,20,21)}$|123|123|307|
|5992\*|$82621_{(7,9,13,19,21)}$|123|123|176|
|5993\*|$82699_{(7,9,14,19,21)}$|123|123|307|
|5994\*|$83371_{(7,10,14,18,21)}$|123|123|309|
|5995\*|$84367_{(7,12,14,16,21)}$|123|123|313|
|5996\*|$84930_{(7,13,17,19,27)}$|123|123|308|
|5997\*|$86574_{(8,9,14,19,20)}$|123|123|310|
|5998\*|$86582_{(8,9,14,20,21)}$|123|123|176|
|5999\*|$87246_{(8,10,14,18,20)}$|123|123|309|
|6000\*|$88242_{(8,12,14,16,20)}$|123|123|309|

</details>

<details>
<summary>Groups 6,001–6,011</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|6001\*|$91301_{(9,12,14,16,19)}$|123|123|309|
|6002\*|$92383_{(9,15,17,21,25)}$|123|123|308|
|6003\*|$93107_{(10,11,12,22,24)}$|124|123|175|
|6004\*|$93119_{(10,11,12,25,27)}$|124|123|175|
|6005\*|$94207_{(10,13,16,20,26)}$|124|123|175|
|6006\*|$94214_{(10,13,16,21,27)}$|124|123|175|
|6007\*|$97683_{(12,14,16,21,25)}$|124|123|312|
|6008\*|$97971_{(12,15,18,19,25)}$|124|123|175|
|6009\*|$97979_{(12,15,18,20,26)}$|124|123|175|
|6010\*|$100793_{(16,17,18,19,21)}$|124|123|175|
|6011\*|$100814_{(16,17,18,22,24)}$|124|123|175|

</details>

### Example 3.12b

Groups 3,271–5,942 consist entirely of overdetermined systems. The complete catalogue gives their representatives, closures and right-hand sides.

The [tab-separated table](../julia%20codes/catalogues/3_cubic/example_3_12_b.tsv) contains one record per group. Read the fields as text to preserve lists of row indices and words.

| Field | Meaning |
|---|---|
| `group` | Group number in this catalogue |
| `representative`, `rows` | Smallest system number in the group and its ordered row indices |
| `k_min`, `members` | Minimum number of rows and total number of systems in the group |
| `closure` | Indices of all rows satisfied by every admissible triple of the representative |
| `per_k` | Number of group members with $k$ rows, starting at $k=1$ and ending at the size of the closure |
| `B`, `P` | Positions of independent rows in the representative and indices of pivot columns |
| `words` | All admissible right-hand sides for the rows in $B$, separated by spaces |

Each group has one closure and the transformation is the identity. Thus, all members of a group have the same solution set. A group consists entirely of overdetermined systems if and only if `k_min` exceeds 3.

Let $A$ be the matrix whose rows are given by `rows`. Read the digits of $B$ and $P$ separately. For instance, `13` selects positions 1 and 3. Put $(g_1,g_2,g_3)=(-4,0,4)$ and let $J$ consist of the columns outside $P$ in increasing order. For each word $w$ of length $r$ in `words`, take

$$
c_J=t,\qquad
c_P=(A_{B,P})^{-1}\left((g_{w_1},\ldots,g_{w_r})^{\mathsf T}-A_{B,J}t\right).
$$

The parameters range over all complex values for which every entry of $c$ is nonzero. If $J$ is empty, each word gives a single triple. The union over the listed words gives the complete solution set.

For instance, in group 1 we have $c_1+10c_2-36c_3\in\Gamma$. In group 4071, $B=P=(1,2,3)$ and the words `112` and `332` give $(4,2,1)$ and $(-4,-2,-1)$, respectively.

#### Group 4071\*

**Representative** $8462_{(3,5,6,12)}$

$$
F(\{3,5,6,12\})=\{(4,2,1),\,(-4,-2,-1)\}.
$$

| Member | $\tau$ |
|:---|:---:|
| $132862266_{(3,5,6,7,8,9,11,12,13,14,15,16,17,19,20,21,22,23,25)}$ | $(1,2,3)$ |

The rows for which $4x+2y+z\in\Gamma$ form the only feasible system with 19 rows. The admissible triples are $(4,2,1)$ and $(-4,-2,-1)$. In this case $-\Gamma=\Gamma$.

| Quantity | Value |
|---|---|
| System number | 132862266 |
| Row indices | 3, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21, 22, 23, 25 |
| Group | 4071 |
| Smallest system number in the group | 8462 |
| Rows of the representative | 3, 5, 6, 12 |
| Systems in the group | 521,115 |

The four rows of system 8462 already determine the full solution set of system 132862266. Every system in group 4071 has this solution set. The last column below counts these systems by size.

<details>
<summary>Counts by number of rows</summary>

Algorithm 1 and Algorithm 2 give the same groups and the same number of systems of each size in each group. A group first appears at $k$ if its smallest member has $k$ rows.

| Rows $k$ | Possible | Feasible | First appearances | In group 4071 |
|---:|---:|---:|---:|---:|
| 1 | 27 | 27 | 27 | 0 |
| 2 | 351 | 351 | 351 | 0 |
| 3 | 2,925 | 2,925 | 2,892 | 0 |
| 4 | 17,550 | 8,408 | 2,573 | 2,745 |
| 5 | 80,730 | 17,182 | 99 | 10,995 |
| 6 | 296,010 | 32,435 | 0 | 26,924 |
| 7 | 888,030 | 54,701 | 0 | 50,350 |
| 8 | 2,220,075 | 78,442 | 0 | 75,579 |
| 9 | 4,686,825 | 93,864 | 0 | 92,378 |
| 10 | 8,436,285 | 92,955 | 0 | 92,378 |
| 11 | 13,037,895 | 75,738 | 0 | 75,582 |
| 12 | 17,383,860 | 50,414 | 0 | 50,388 |
| 13 | 20,058,300 | 27,134 | 0 | 27,132 |
| 14 | 20,058,300 | 11,628 | 0 | 11,628 |
| 15 | 17,383,860 | 3,876 | 0 | 3,876 |
| 16 | 13,037,895 | 969 | 0 | 969 |
| 17 | 8,436,285 | 171 | 0 | 171 |
| 18 | 4,686,825 | 19 | 0 | 19 |
| 19 | 2,220,075 | 1 | 0 | 1 |
| 20 | 888,030 | 0 | 0 | 0 |
| 21 | 296,010 | 0 | 0 | 0 |
| 22 | 80,730 | 0 | 0 | 0 |
| 23 | 17,550 | 0 | 0 | 0 |
| 24 | 2,925 | 0 | 0 | 0 |
| 25 | 351 | 0 | 0 | 0 |
| 26 | 27 | 0 | 0 | 0 |
| 27 | 1 | 0 | 0 | 0 |
| **Total** | **134,217,727** | **551,240** | **5,942** | **521,115** |

</details>

In the tables below, $L$ identifies the list of words for the representative. An asterisk marks each group consisting entirely of overdetermined systems.

<details>
<summary>Lists of words for this case</summary>

| $L$ | Words |
| :--- | ---: |
| 1 | 1 2 3 |
| 2 | 12 13 21 23 31 32 |
| 3 | 11 12 13 21 22 23 31 32 33 |
| 4 | 12 32 |
| 5 | 122 123 132 133 211 213 231 233 311 312 321 322 |
| 6 | 121 123 131 132 212 213 231 232 312 313 321 323 |
| 7 | 121 122 131 132 133 211 212 213 231 232 233 311 312 313 322 323 |
| 8 | 121 122 123 131 132 133 211 212 213 231 232 233 311 312 313 321 322 323 |
| 9 | 121 122 123 131 133 211 212 213 231 232 233 311 313 321 322 323 |
| 10 | 112 113 121 131 132 212 213 221 223 231 232 312 313 323 331 332 |
| 11 | 112 113 122 132 133 211 213 221 223 231 233 311 312 322 331 332 |
| 12 | 11 12 22 32 33 |
| 13 | 112 113 122 123 132 133 211 213 221 223 231 233 311 312 321 322 331 332 |
| 14 | 111 112 113 121 122 123 131 132 133 211 212 213 221 223 231 232 233 311 312 313 321 322 323 331 332 333 |
| 15 | 112 113 121 123 131 132 212 213 221 223 231 232 312 313 321 323 331 332 |
| 16 | 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 332 |
| 17 | 112 113 121 122 131 133 211 212 213 221 223 231 232 233 311 313 322 323 331 332 |
| 18 | 112 113 121 122 123 131 133 211 212 213 221 223 231 232 233 311 313 321 322 323 331 332 |
| 19 | 22 |
| 20 | 113 121 122 131 133 211 212 213 221 223 231 232 233 311 313 322 323 331 |
| 21 | 111 113 121 122 123 131 132 133 211 212 213 221 223 231 232 233 311 312 313 321 322 323 331 333 |
| 22 | 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 |
| 23 | 113 121 122 123 131 133 211 212 213 221 223 231 232 233 311 313 321 322 323 331 |
| 24 | 121 122 123 131 133 211 212 232 233 311 313 321 322 323 |
| 25 | 121 122 123 131 132 133 211 212 232 233 311 312 313 321 322 323 |
| 26 | 112 113 123 132 213 221 223 231 312 321 331 332 |
| 27 | 112 113 121 123 131 132 212 221 223 232 312 313 321 323 331 332 |
| 28 | 113 121 122 131 132 133 211 212 221 223 232 233 311 312 313 322 323 331 |
| 29 | 111 112 113 121 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 323 331 332 333 |
| 30 | 112 113 121 122 131 132 133 211 212 221 223 232 233 311 312 313 322 323 331 332 |
| 31 | 111 112 113 122 123 131 132 133 211 212 213 221 223 231 232 233 311 312 313 321 322 331 332 333 |
| 32 | 111 112 113 121 122 123 131 133 211 212 213 221 223 231 232 233 311 313 321 322 323 331 332 333 |
| 33 | 111 113 122 123 131 132 133 211 212 213 221 223 231 232 233 311 312 313 321 322 331 333 |
| 34 | 112 113 121 123 131 212 213 221 223 231 232 313 321 323 331 332 |
| 35 | 113 122 132 133 211 213 221 223 231 233 311 312 322 331 |
| 36 | 113 123 132 213 221 223 231 312 321 331 |
| 37 | 122 123 131 132 133 211 212 213 231 232 233 311 312 313 321 322 |
| 38 | 113 121 123 131 132 212 213 221 223 231 232 312 313 321 323 331 |
| 39 | 111 112 113 121 122 123 131 132 133 211 212 221 223 232 233 311 312 313 321 322 323 331 332 333 |
| 40 | 113 121 123 131 132 212 221 223 232 312 313 321 323 331 |
| 41 | 112 113 121 122 123 131 132 133 211 212 221 223 232 233 311 312 313 321 322 323 331 332 |
| 42 | 111 112 113 121 122 123 131 132 133 212 213 221 223 231 232 311 312 313 321 322 323 331 332 333 |
| 43 | 112 113 121 122 131 132 133 212 213 221 223 231 232 311 312 313 322 323 331 332 |
| 44 | 121 123 131 212 213 231 232 313 321 323 |
| 45 | 121 123 132 212 213 231 232 312 321 323 |
| 46 | 121 122 123 132 133 211 212 213 231 232 233 311 312 321 322 323 |
| 47 | 111 112 113 121 122 123 132 133 211 212 213 221 223 231 232 233 311 312 321 322 323 331 332 333 |
| 48 | 112 113 121 123 132 212 213 221 223 231 232 312 321 323 331 332 |
| 49 | 112 113 131 132 212 213 221 223 231 232 312 313 331 332 |
| 50 | 112 113 123 131 132 212 213 221 223 231 232 312 313 321 331 332 |
| 51 | 112 113 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 331 332 |
| 52 | 112 113 121 131 132 212 221 223 232 312 313 323 331 332 |
| 53 | 111 112 113 121 122 131 133 211 212 213 221 223 231 232 233 311 313 322 323 331 332 333 |
| 54 | 111 112 113 121 122 132 133 211 212 213 221 223 231 232 233 311 312 322 323 331 332 333 |
| 55 | 13 22 31 |
| 56 | 111 112 113 121 122 123 133 211 212 213 221 223 231 232 233 311 321 322 323 331 332 333 |
| 57 | 111 113 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 331 333 |
| 58 | 111 112 113 122 123 131 133 211 212 213 221 223 231 232 233 311 313 321 322 331 332 333 |
| 59 | 112 113 121 131 212 213 221 223 231 232 313 323 331 332 |
| 60 | 111 112 113 122 131 132 133 211 212 213 221 223 231 232 233 311 312 313 322 331 332 333 |
| 61 | 112 113 122 131 133 211 212 213 221 223 231 232 233 311 313 322 331 332 |
| 62 | 112 113 121 122 123 131 133 211 212 221 223 232 233 311 313 321 322 323 331 332 |
| 63 | 113 121 131 132 212 213 221 223 231 232 312 313 323 331 |
| 64 | 111 112 113 121 122 123 131 133 212 213 221 223 231 232 311 313 321 322 323 331 332 333 |
| 65 | 122 123 321 322 |
| 66 | 121 123 321 323 |
| 67 | 121 122 322 323 |
| 68 | 121 122 123 321 322 323 |
| 69 | 122 213 231 322 |
| 70 | 213 231 |
| 71 | 122 132 312 322 |
| 72 | 123 321 |
| 73 | 121 131 212 213 231 232 313 323 |
| 74 | 132 212 232 312 |
| 75 | 121 131 132 212 232 312 313 323 |
| 76 | 122 133 211 233 311 322 |
| 77 | 121 132 211 233 312 323 |
| 78 | 132 211 233 312 |
| 79 | 121 132 312 323 |
| 80 | 121 122 131 212 213 231 232 313 322 323 |
| 81 | 121 213 231 323 |
| 82 | 123 211 233 321 |
| 83 | 121 122 131 132 212 232 312 313 322 323 |
| 84 | 122 123 133 211 233 311 321 322 |
| 85 | 122 132 133 211 212 232 233 311 312 322 |
| 86 | 123 132 213 231 312 321 |
| 87 | 131 313 |
| 88 | 211 233 |
| 89 | 122 322 |
| 90 | 133 211 233 311 |
| 91 | 122 133 311 322 |
| 92 | 122 133 211 212 232 233 311 322 |
| 93 | 121 122 131 212 232 313 322 323 |
| 94 | 132 312 |
| 95 | 123 131 313 321 |
| 96 | 131 132 312 313 |
| 97 | 122 211 233 322 |
| 98 | 112 113 121 221 223 323 331 332 |
| 99 | 113 331 |
| 100 | 112 113 122 221 223 322 331 332 |
| 101 | 112 113 122 123 221 223 321 322 331 332 |
| 102 | 111 112 113 121 122 123 221 223 321 322 323 331 332 333 |
| 103 | 112 113 121 123 221 223 321 323 331 332 |
| 104 | 112 113 121 122 221 223 322 323 331 332 |
| 105 | 112 113 122 213 221 223 231 322 331 332 |
| 106 | 112 113 213 221 223 231 331 332 |
| 107 | 112 122 132 312 322 332 |
| 108 | 112 213 231 332 |
| 109 | 111 112 113 121 122 131 212 213 221 223 231 232 313 322 323 331 332 333 |
| 110 | 212 232 |
| 111 | 111 112 121 122 131 132 212 232 312 313 322 323 332 333 |
| 112 | 112 123 321 332 |
| 113 | 112 132 212 232 312 332 |
| 114 | 112 121 131 132 212 232 312 313 323 332 |
| 115 | 111 112 122 123 133 211 233 311 321 322 332 333 |
| 116 | 112 332 |
| 117 | 112 122 133 211 233 311 322 332 |
| 118 | 111 112 122 132 133 211 212 232 233 311 312 322 332 333 |
| 119 | 133 311 |
| 120 | 112 113 132 221 223 312 331 332 |
| 121 | 111 112 113 131 132 221 223 312 313 331 332 333 |
| 122 | 112 113 131 221 223 313 331 332 |
| 123 | 112 122 133 211 212 232 233 311 322 332 |
| 124 | 112 121 122 131 212 232 313 322 323 332 |
| 125 | 123 132 312 321 |
| 126 | 132 213 231 312 |
| 127 | 111 132 312 333 |
| 128 | 112 121 213 231 323 332 |
| 129 | 113 122 131 213 231 313 322 331 |
| 130 | 111 122 322 333 |
| 131 | 111 113 121 123 131 212 232 313 321 323 331 333 |
| 132 | 113 123 321 331 |
| 133 | 113 121 131 212 232 313 323 331 |
| 134 | 121 323 |
| 135 | 121 131 212 232 313 323 |
| 136 | 121 211 233 323 |
| 137 | 122 132 133 211 233 311 312 322 |
| 138 | 112 132 312 332 |
| 139 | 112 113 121 131 212 221 223 232 313 323 331 332 |
| 140 | 112 113 221 223 331 332 |
| 141 | 113 221 223 331 |
| 142 | 111 112 113 121 213 221 223 231 323 331 332 333 |
| 143 | 112 211 233 332 |
| 144 | 111 112 121 131 212 213 231 232 313 323 332 333 |
| 145 | 111 112 121 213 231 323 332 333 |
| 146 | 112 123 211 233 321 332 |
| 147 | 112 131 313 332 |
| 148 | 122 131 213 231 313 322 |
| 149 | 113 122 213 231 322 331 |
| 150 | 122 212 232 322 |
| 151 | 113 121 323 331 |
| 152 | 112 212 232 332 |
| 153 | 112 121 131 212 232 313 323 332 |
| 154 | 213 221 223 231 |
| 155 | 212 213 231 232 |
| 156 | 221 223 |
| 157 | 113 211 233 331 |
| 158 | 111 213 231 333 |
| 159 | 111 121 212 232 323 333 |
| 160 | 112 113 123 221 223 321 331 332 |
| 161 | 112 113 331 332 |
| 162 | 113 122 221 223 322 331 |
| 163 | 111 113 121 122 123 221 223 321 322 323 331 333 |
| 164 | 121 212 232 323 |
| 165 | 111 333 |
| 166 | 112 133 311 332 |
| 167 | 113 132 312 331 |
| 168 | 122 131 132 212 232 312 313 322 |
| 169 | 113 122 322 331 |
| 170 | 121 133 311 323 |
| 171 | 111 112 221 223 332 333 |
| 172 | 113 121 122 221 223 322 323 331 |
| 173 | 112 221 223 332 |
| 174 | 111 112 332 333 |
| 175 | 132 133 221 223 311 312 |
| 176 | 113 122 131 313 322 331 |
| 177 | 112 113 121 122 131 212 221 223 232 313 322 323 331 332 |
| 178 | 112 121 323 332 |
| 179 | 112 122 132 133 211 233 311 312 322 332 |
| 180 | 113 123 212 232 321 331 |
| 181 | 123 133 212 232 311 321 |
| 182 | 133 213 231 311 |
| 183 | 121 123 131 212 232 313 321 323 |
| 184 | 111 112 122 132 133 212 232 311 312 322 332 333 |
| 185 | 111 122 211 233 322 333 |
| 186 | 111 112 122 133 211 212 232 233 311 322 332 333 |
| 187 | 113 133 212 232 311 331 |
| 188 | 113 123 133 212 232 311 321 331 |
| 189 | 131 133 221 223 311 313 |
| 190 | 131 221 223 313 |
| 191 | 132 221 223 312 |
| 192 | 211 213 231 233 |
| 193 | 113 213 231 331 |
| 194 | 122 132 212 232 312 322 |
| 195 | 111 112 121 122 322 323 332 333 |
| 196 | 111 112 122 132 212 232 312 322 332 333 |
| 197 | 112 122 212 232 322 332 |

</details>

<details>
<summary>Groups 1–150</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1|$1_{(1)}$|1|1|1|
|2|$2_{(2)}$|1|1|1|
|3|$3_{(3)}$|1|1|1|
|4|$4_{(4)}$|1|1|1|
|5|$5_{(5)}$|1|1|1|
|6|$6_{(6)}$|1|1|1|
|7|$7_{(7)}$|1|1|1|
|8|$8_{(8)}$|1|1|1|
|9|$9_{(9)}$|1|1|1|
|10|$10_{(10)}$|1|1|1|
|11|$11_{(11)}$|1|1|1|
|12|$12_{(12)}$|1|1|1|
|13|$13_{(13)}$|1|1|1|
|14|$14_{(14)}$|1|1|1|
|15|$15_{(15)}$|1|1|1|
|16|$16_{(16)}$|1|1|1|
|17|$17_{(17)}$|1|1|1|
|18|$18_{(18)}$|1|1|1|
|19|$19_{(19)}$|1|1|1|
|20|$20_{(20)}$|1|1|1|
|21|$21_{(21)}$|1|1|1|
|22|$22_{(22)}$|1|1|1|
|23|$23_{(23)}$|1|1|1|
|24|$24_{(24)}$|1|1|1|
|25|$25_{(25)}$|1|1|1|
|26|$26_{(26)}$|1|1|1|
|27|$27_{(27)}$|1|1|1|
|28|$28_{(1,2)}$|12|13|2|
|29|$29_{(1,3)}$|12|13|2|
|30|$30_{(1,4)}$|12|12|2|
|31|$31_{(1,5)}$|12|12|3|
|32|$32_{(1,6)}$|12|12|3|
|33|$33_{(1,7)}$|12|12|2|
|34|$34_{(1,8)}$|12|12|3|
|35|$35_{(1,9)}$|12|12|3|
|36|$36_{(1,10)}$|12|12|2|
|37|$37_{(1,11)}$|12|12|3|
|38|$38_{(1,12)}$|12|12|3|
|39|$39_{(1,13)}$|12|12|3|
|40|$40_{(1,14)}$|12|12|3|
|41|$41_{(1,15)}$|12|12|3|
|42|$42_{(1,16)}$|12|12|3|
|43|$43_{(1,17)}$|12|12|3|
|44|$44_{(1,18)}$|12|12|3|
|45|$45_{(1,19)}$|12|12|2|
|46|$46_{(1,20)}$|12|12|3|
|47|$47_{(1,21)}$|12|12|3|
|48|$48_{(1,22)}$|12|12|3|
|49|$49_{(1,23)}$|12|12|3|
|50|$50_{(1,24)}$|12|12|3|
|51|$51_{(1,25)}$|12|12|3|
|52|$52_{(1,26)}$|12|12|3|
|53|$53_{(1,27)}$|12|12|3|
|54|$54_{(2,3)}$|12|13|2|
|55|$55_{(2,4)}$|12|12|3|
|56|$56_{(2,5)}$|12|12|2|
|57|$57_{(2,6)}$|12|12|3|
|58|$58_{(2,7)}$|12|12|3|
|59|$59_{(2,8)}$|12|12|2|
|60|$60_{(2,9)}$|12|12|3|
|61|$61_{(2,10)}$|12|12|3|
|62|$62_{(2,11)}$|12|12|2|
|63|$63_{(2,12)}$|12|12|3|
|64|$64_{(2,13)}$|12|12|3|
|65|$65_{(2,14)}$|12|12|3|
|66|$66_{(2,15)}$|12|12|3|
|67|$67_{(2,16)}$|12|12|3|
|68|$68_{(2,17)}$|12|12|3|
|69|$69_{(2,18)}$|12|12|3|
|70|$70_{(2,19)}$|12|12|3|
|71|$71_{(2,20)}$|12|12|2|
|72|$72_{(2,21)}$|12|12|3|
|73|$73_{(2,22)}$|12|12|3|
|74|$74_{(2,23)}$|12|12|3|
|75|$75_{(2,24)}$|12|12|3|
|76|$76_{(2,25)}$|12|12|3|
|77|$77_{(2,26)}$|12|12|3|
|78|$78_{(2,27)}$|12|12|3|
|79|$79_{(3,4)}$|12|12|3|
|80|$80_{(3,5)}$|12|12|3|
|81|$81_{(3,6)}$|12|12|2|
|82|$82_{(3,7)}$|12|12|3|
|83|$83_{(3,8)}$|12|12|3|
|84|$84_{(3,9)}$|12|12|2|
|85|$85_{(3,10)}$|12|12|3|
|86|$86_{(3,11)}$|12|12|3|
|87|$87_{(3,12)}$|12|12|2|
|88|$88_{(3,13)}$|12|12|3|
|89|$89_{(3,14)}$|12|12|3|
|90|$90_{(3,15)}$|12|12|3|
|91|$91_{(3,16)}$|12|12|3|
|92|$92_{(3,17)}$|12|12|3|
|93|$93_{(3,18)}$|12|12|3|
|94|$94_{(3,19)}$|12|12|3|
|95|$95_{(3,20)}$|12|12|3|
|96|$96_{(3,21)}$|12|12|2|
|97|$97_{(3,22)}$|12|12|3|
|98|$98_{(3,23)}$|12|12|3|
|99|$99_{(3,24)}$|12|12|3|
|100|$100_{(3,25)}$|12|12|3|
|101|$101_{(3,26)}$|12|12|3|
|102|$102_{(3,27)}$|12|12|3|
|103|$103_{(4,5)}$|12|13|2|
|104|$104_{(4,6)}$|12|13|2|
|105|$105_{(4,7)}$|12|12|2|
|106|$106_{(4,8)}$|12|12|3|
|107|$107_{(4,9)}$|12|12|3|
|108|$108_{(4,10)}$|12|12|3|
|109|$109_{(4,11)}$|12|12|3|
|110|$110_{(4,12)}$|12|12|3|
|111|$111_{(4,13)}$|12|12|2|
|112|$112_{(4,14)}$|12|12|3|
|113|$113_{(4,15)}$|12|12|3|
|114|$114_{(4,16)}$|12|12|3|
|115|$115_{(4,17)}$|12|12|3|
|116|$116_{(4,18)}$|12|12|3|
|117|$117_{(4,19)}$|12|12|3|
|118|$118_{(4,20)}$|12|12|3|
|119|$119_{(4,21)}$|12|12|3|
|120|$120_{(4,22)}$|12|12|2|
|121|$121_{(4,23)}$|12|12|3|
|122|$122_{(4,24)}$|12|12|3|
|123|$123_{(4,25)}$|12|12|3|
|124|$124_{(4,26)}$|12|12|3|
|125|$125_{(4,27)}$|12|12|3|
|126|$126_{(5,6)}$|12|13|2|
|127|$127_{(5,7)}$|12|12|3|
|128|$128_{(5,8)}$|12|12|2|
|129|$129_{(5,9)}$|12|12|3|
|130|$130_{(5,10)}$|12|12|3|
|131|$131_{(5,11)}$|12|12|3|
|132|$132_{(5,12)}$|12|12|3|
|133|$133_{(5,13)}$|12|12|3|
|134|$134_{(5,14)}$|12|12|2|
|135|$135_{(5,15)}$|12|12|3|
|136|$136_{(5,16)}$|12|12|3|
|137|$137_{(5,17)}$|12|12|3|
|138|$138_{(5,18)}$|12|12|3|
|139|$139_{(5,19)}$|12|12|3|
|140|$140_{(5,20)}$|12|12|3|
|141|$141_{(5,21)}$|12|12|3|
|142|$142_{(5,22)}$|12|12|3|
|143|$143_{(5,23)}$|12|12|2|
|144|$144_{(5,24)}$|12|12|3|
|145|$145_{(5,25)}$|12|12|3|
|146|$146_{(5,26)}$|12|12|3|
|147|$147_{(5,27)}$|12|12|3|
|148|$148_{(6,7)}$|12|12|3|
|149|$149_{(6,8)}$|12|12|3|
|150|$150_{(6,9)}$|12|12|2|

</details>

<details>
<summary>Groups 151–300</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|151|$151_{(6,10)}$|12|12|3|
|152|$152_{(6,11)}$|12|12|3|
|153|$153_{(6,12)}$|12|12|3|
|154|$154_{(6,13)}$|12|12|3|
|155|$155_{(6,14)}$|12|12|3|
|156|$156_{(6,15)}$|12|12|2|
|157|$157_{(6,16)}$|12|12|3|
|158|$158_{(6,17)}$|12|12|3|
|159|$159_{(6,18)}$|12|12|3|
|160|$160_{(6,19)}$|12|12|3|
|161|$161_{(6,20)}$|12|12|3|
|162|$162_{(6,21)}$|12|12|3|
|163|$163_{(6,22)}$|12|12|3|
|164|$164_{(6,23)}$|12|12|3|
|165|$165_{(6,24)}$|12|12|2|
|166|$166_{(6,25)}$|12|12|3|
|167|$167_{(6,26)}$|12|12|3|
|168|$168_{(6,27)}$|12|12|3|
|169|$169_{(7,8)}$|12|13|2|
|170|$170_{(7,9)}$|12|13|2|
|171|$171_{(7,10)}$|12|12|3|
|172|$172_{(7,11)}$|12|12|3|
|173|$173_{(7,12)}$|12|12|3|
|174|$174_{(7,13)}$|12|12|3|
|175|$175_{(7,14)}$|12|12|3|
|176|$176_{(7,15)}$|12|12|3|
|177|$177_{(7,16)}$|12|12|2|
|178|$178_{(7,17)}$|12|12|3|
|179|$179_{(7,18)}$|12|12|3|
|180|$180_{(7,19)}$|12|12|3|
|181|$181_{(7,20)}$|12|12|3|
|182|$182_{(7,21)}$|12|12|3|
|183|$183_{(7,22)}$|12|12|3|
|184|$184_{(7,23)}$|12|12|3|
|185|$185_{(7,24)}$|12|12|3|
|186|$186_{(7,25)}$|12|12|2|
|187|$187_{(7,26)}$|12|12|3|
|188|$188_{(7,27)}$|12|12|3|
|189|$189_{(8,9)}$|12|13|2|
|190|$190_{(8,10)}$|12|12|3|
|191|$191_{(8,11)}$|12|12|3|
|192|$192_{(8,12)}$|12|12|3|
|193|$193_{(8,13)}$|12|12|3|
|194|$194_{(8,14)}$|12|12|3|
|195|$195_{(8,15)}$|12|12|3|
|196|$196_{(8,16)}$|12|12|3|
|197|$197_{(8,17)}$|12|12|2|
|198|$198_{(8,18)}$|12|12|3|
|199|$199_{(8,19)}$|12|12|3|
|200|$200_{(8,20)}$|12|12|3|
|201|$201_{(8,21)}$|12|12|3|
|202|$202_{(8,22)}$|12|12|3|
|203|$203_{(8,23)}$|12|12|3|
|204|$204_{(8,24)}$|12|12|3|
|205|$205_{(8,25)}$|12|12|3|
|206|$206_{(8,26)}$|12|12|2|
|207|$207_{(8,27)}$|12|12|3|
|208|$208_{(9,10)}$|12|12|3|
|209|$209_{(9,11)}$|12|12|3|
|210|$210_{(9,12)}$|12|12|3|
|211|$211_{(9,13)}$|12|12|3|
|212|$212_{(9,14)}$|12|12|3|
|213|$213_{(9,15)}$|12|12|3|
|214|$214_{(9,16)}$|12|12|3|
|215|$215_{(9,17)}$|12|12|3|
|216|$216_{(9,18)}$|12|12|2|
|217|$217_{(9,19)}$|12|12|3|
|218|$218_{(9,20)}$|12|12|3|
|219|$219_{(9,21)}$|12|12|3|
|220|$220_{(9,22)}$|12|12|3|
|221|$221_{(9,23)}$|12|12|3|
|222|$222_{(9,24)}$|12|12|3|
|223|$223_{(9,25)}$|12|12|3|
|224|$224_{(9,26)}$|12|12|3|
|225|$225_{(9,27)}$|12|12|2|
|226|$226_{(10,11)}$|12|13|2|
|227|$227_{(10,12)}$|12|13|2|
|228|$228_{(10,13)}$|12|12|2|
|229|$229_{(10,14)}$|12|12|3|
|230|$230_{(10,15)}$|12|12|3|
|231|$231_{(10,16)}$|12|12|2|
|232|$232_{(10,17)}$|12|12|3|
|233|$233_{(10,18)}$|12|12|3|
|234|$234_{(10,19)}$|12|12|2|
|235|$235_{(10,20)}$|12|12|3|
|236|$236_{(10,21)}$|12|12|3|
|237|$237_{(10,22)}$|12|12|3|
|238|$238_{(10,23)}$|12|12|3|
|239|$239_{(10,24)}$|12|12|3|
|240|$240_{(10,25)}$|12|12|3|
|241|$241_{(10,26)}$|12|12|3|
|242|$242_{(10,27)}$|12|12|3|
|243|$243_{(11,12)}$|12|13|2|
|244|$244_{(11,13)}$|12|12|3|
|245|$245_{(11,14)}$|12|12|2|
|246|$246_{(11,15)}$|12|12|3|
|247|$247_{(11,16)}$|12|12|3|
|248|$248_{(11,17)}$|12|12|2|
|249|$249_{(11,18)}$|12|12|3|
|250|$250_{(11,19)}$|12|12|3|
|251|$251_{(11,20)}$|12|12|2|
|252|$252_{(11,21)}$|12|12|3|
|253|$253_{(11,22)}$|12|12|3|
|254|$254_{(11,23)}$|12|12|3|
|255|$255_{(11,24)}$|12|12|3|
|256|$256_{(11,25)}$|12|12|3|
|257|$257_{(11,26)}$|12|12|3|
|258|$258_{(11,27)}$|12|12|3|
|259|$259_{(12,13)}$|12|12|3|
|260|$260_{(12,14)}$|12|12|3|
|261|$261_{(12,15)}$|12|12|2|
|262|$262_{(12,16)}$|12|12|3|
|263|$263_{(12,17)}$|12|12|3|
|264|$264_{(12,18)}$|12|12|2|
|265|$265_{(12,19)}$|12|12|3|
|266|$266_{(12,20)}$|12|12|3|
|267|$267_{(12,21)}$|12|12|2|
|268|$268_{(12,22)}$|12|12|3|
|269|$269_{(12,23)}$|12|12|3|
|270|$270_{(12,24)}$|12|12|3|
|271|$271_{(12,25)}$|12|12|3|
|272|$272_{(12,26)}$|12|12|3|
|273|$273_{(12,27)}$|12|12|3|
|274|$274_{(13,14)}$|12|13|2|
|275|$275_{(13,15)}$|12|13|2|
|276|$276_{(13,16)}$|12|12|2|
|277|$277_{(13,17)}$|12|12|3|
|278|$278_{(13,18)}$|12|12|3|
|279|$279_{(13,19)}$|12|12|3|
|280|$280_{(13,20)}$|12|12|3|
|281|$281_{(13,21)}$|12|12|3|
|282|$282_{(13,22)}$|12|12|2|
|283|$283_{(13,23)}$|12|12|3|
|284|$284_{(13,24)}$|12|12|3|
|285|$285_{(13,25)}$|12|12|3|
|286|$286_{(13,26)}$|12|12|3|
|287|$287_{(13,27)}$|12|12|3|
|288|$288_{(14,15)}$|12|13|2|
|289|$289_{(14,16)}$|12|12|3|
|290|$290_{(14,17)}$|12|12|2|
|291|$291_{(14,18)}$|12|12|3|
|292|$292_{(14,19)}$|12|12|3|
|293|$293_{(14,20)}$|12|12|3|
|294|$294_{(14,21)}$|12|12|3|
|295|$295_{(14,22)}$|12|12|3|
|296|$296_{(14,23)}$|12|12|2|
|297|$297_{(14,24)}$|12|12|3|
|298|$298_{(14,25)}$|12|12|3|
|299|$299_{(14,26)}$|12|12|3|
|300|$300_{(14,27)}$|12|12|3|

</details>

<details>
<summary>Groups 301–450</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|301|$301_{(15,16)}$|12|12|3|
|302|$302_{(15,17)}$|12|12|3|
|303|$303_{(15,18)}$|12|12|2|
|304|$304_{(15,19)}$|12|12|3|
|305|$305_{(15,20)}$|12|12|3|
|306|$306_{(15,21)}$|12|12|3|
|307|$307_{(15,22)}$|12|12|3|
|308|$308_{(15,23)}$|12|12|3|
|309|$309_{(15,24)}$|12|12|2|
|310|$310_{(15,25)}$|12|12|3|
|311|$311_{(15,26)}$|12|12|3|
|312|$312_{(15,27)}$|12|12|3|
|313|$313_{(16,17)}$|12|13|2|
|314|$314_{(16,18)}$|12|13|2|
|315|$315_{(16,19)}$|12|12|3|
|316|$316_{(16,20)}$|12|12|3|
|317|$317_{(16,21)}$|12|12|3|
|318|$318_{(16,22)}$|12|12|3|
|319|$319_{(16,23)}$|12|12|3|
|320|$320_{(16,24)}$|12|12|3|
|321|$321_{(16,25)}$|12|12|2|
|322|$322_{(16,26)}$|12|12|3|
|323|$323_{(16,27)}$|12|12|3|
|324|$324_{(17,18)}$|12|13|2|
|325|$325_{(17,19)}$|12|12|3|
|326|$326_{(17,20)}$|12|12|3|
|327|$327_{(17,21)}$|12|12|3|
|328|$328_{(17,22)}$|12|12|3|
|329|$329_{(17,23)}$|12|12|3|
|330|$330_{(17,24)}$|12|12|3|
|331|$331_{(17,25)}$|12|12|3|
|332|$332_{(17,26)}$|12|12|2|
|333|$333_{(17,27)}$|12|12|3|
|334|$334_{(18,19)}$|12|12|3|
|335|$335_{(18,20)}$|12|12|3|
|336|$336_{(18,21)}$|12|12|3|
|337|$337_{(18,22)}$|12|12|3|
|338|$338_{(18,23)}$|12|12|3|
|339|$339_{(18,24)}$|12|12|3|
|340|$340_{(18,25)}$|12|12|3|
|341|$341_{(18,26)}$|12|12|3|
|342|$342_{(18,27)}$|12|12|2|
|343|$343_{(19,20)}$|12|13|2|
|344|$344_{(19,21)}$|12|13|2|
|345|$345_{(19,22)}$|12|12|2|
|346|$346_{(19,23)}$|12|12|3|
|347|$347_{(19,24)}$|12|12|3|
|348|$348_{(19,25)}$|12|12|2|
|349|$349_{(19,26)}$|12|12|3|
|350|$350_{(19,27)}$|12|12|3|
|351|$351_{(20,21)}$|12|13|2|
|352|$352_{(20,22)}$|12|12|3|
|353|$353_{(20,23)}$|12|12|2|
|354|$354_{(20,24)}$|12|12|3|
|355|$355_{(20,25)}$|12|12|3|
|356|$356_{(20,26)}$|12|12|2|
|357|$357_{(20,27)}$|12|12|3|
|358|$358_{(21,22)}$|12|12|3|
|359|$359_{(21,23)}$|12|12|3|
|360|$360_{(21,24)}$|12|12|2|
|361|$361_{(21,25)}$|12|12|3|
|362|$362_{(21,26)}$|12|12|3|
|363|$363_{(21,27)}$|12|12|2|
|364|$364_{(22,23)}$|12|13|2|
|365|$365_{(22,24)}$|12|13|2|
|366|$366_{(22,25)}$|12|12|2|
|367|$367_{(22,26)}$|12|12|3|
|368|$368_{(22,27)}$|12|12|3|
|369|$369_{(23,24)}$|12|13|2|
|370|$370_{(23,25)}$|12|12|3|
|371|$371_{(23,26)}$|12|12|2|
|372|$372_{(23,27)}$|12|12|3|
|373|$373_{(24,25)}$|12|12|3|
|374|$374_{(24,26)}$|12|12|3|
|375|$375_{(24,27)}$|12|12|2|
|376|$376_{(25,26)}$|12|13|2|
|377|$377_{(25,27)}$|12|13|2|
|378|$378_{(26,27)}$|12|13|2|
|379|$379_{(1,2,3)}$|12|13|4|
|380|$380_{(1,2,4)}$|123|123|5|
|381|$381_{(1,2,5)}$|123|123|6|
|382|$382_{(1,2,6)}$|123|123|7|
|383|$383_{(1,2,7)}$|123|123|5|
|384|$384_{(1,2,8)}$|123|123|6|
|385|$385_{(1,2,9)}$|123|123|7|
|386|$386_{(1,2,10)}$|123|123|5|
|387|$387_{(1,2,11)}$|123|123|6|
|388|$388_{(1,2,12)}$|123|123|7|
|389|$389_{(1,2,13)}$|123|123|8|
|390|$390_{(1,2,14)}$|123|123|8|
|391|$391_{(1,2,15)}$|123|123|8|
|392|$392_{(1,2,16)}$|123|123|8|
|393|$393_{(1,2,17)}$|123|123|8|
|394|$394_{(1,2,18)}$|123|123|8|
|395|$395_{(1,2,19)}$|123|123|5|
|396|$396_{(1,2,20)}$|123|123|6|
|397|$397_{(1,2,21)}$|123|123|7|
|398|$398_{(1,2,22)}$|123|123|8|
|399|$399_{(1,2,23)}$|123|123|8|
|400|$400_{(1,2,24)}$|123|123|8|
|401|$401_{(1,2,25)}$|123|123|8|
|402|$402_{(1,2,26)}$|123|123|8|
|403|$403_{(1,2,27)}$|123|123|8|
|404|$404_{(1,3,4)}$|123|123|5|
|405|$405_{(1,3,5)}$|123|123|9|
|406|$406_{(1,3,6)}$|123|123|6|
|407|$407_{(1,3,7)}$|123|123|5|
|408|$408_{(1,3,8)}$|123|123|9|
|409|$409_{(1,3,9)}$|123|123|6|
|410|$410_{(1,3,10)}$|123|123|5|
|411|$411_{(1,3,11)}$|123|123|9|
|412|$412_{(1,3,12)}$|123|123|6|
|413|$413_{(1,3,13)}$|123|123|8|
|414|$414_{(1,3,14)}$|123|123|8|
|415|$415_{(1,3,15)}$|123|123|8|
|416|$416_{(1,3,16)}$|123|123|8|
|417|$417_{(1,3,17)}$|123|123|8|
|418|$418_{(1,3,18)}$|123|123|8|
|419|$419_{(1,3,19)}$|123|123|5|
|420|$420_{(1,3,20)}$|123|123|9|
|421|$421_{(1,3,21)}$|123|123|6|
|422|$422_{(1,3,22)}$|123|123|8|
|423|$423_{(1,3,23)}$|123|123|8|
|424|$424_{(1,3,24)}$|123|123|8|
|425|$425_{(1,3,25)}$|123|123|8|
|426|$426_{(1,3,26)}$|123|123|8|
|427|$427_{(1,3,27)}$|123|123|8|
|428|$428_{(1,4,5)}$|123|123|6|
|429|$429_{(1,4,6)}$|123|123|6|
|430|$430_{(1,4,7)}$|12|12|4|
|431|$431_{(1,4,8)}$|123|123|7|
|432|$432_{(1,4,9)}$|123|123|7|
|433|$433_{(1,4,10)}$|123|123|5|
|434|$434_{(1,4,11)}$|123|123|8|
|435|$435_{(1,4,12)}$|123|123|8|
|436|$436_{(1,4,13)}$|123|123|6|
|437|$437_{(1,4,14)}$|123|123|8|
|438|$438_{(1,4,15)}$|123|123|8|
|439|$439_{(1,4,16)}$|123|123|7|
|440|$440_{(1,4,17)}$|123|123|8|
|441|$441_{(1,4,18)}$|123|123|8|
|442|$442_{(1,4,19)}$|123|123|5|
|443|$443_{(1,4,20)}$|123|123|8|
|444|$444_{(1,4,21)}$|123|123|8|
|445|$445_{(1,4,22)}$|123|123|6|
|446|$446_{(1,4,23)}$|123|123|8|
|447|$447_{(1,4,24)}$|123|123|8|
|448|$448_{(1,4,25)}$|123|123|7|
|449|$449_{(1,4,26)}$|123|123|8|
|450|$450_{(1,4,27)}$|123|123|8|

</details>

<details>
<summary>Groups 451–600</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|451|$451_{(1,5,6)}$|123|123|10|
|452|$452_{(1,5,7)}$|123|123|11|
|453|$453_{(1,5,8)}$|123|123|10|
|454|$454_{(1,5,9)}$|12|12|12|
|455|$455_{(1,5,10)}$|123|123|13|
|456|$456_{(1,5,11)}$|123|123|14|
|457|$457_{(1,5,12)}$|123|123|14|
|458|$458_{(1,5,13)}$|123|123|14|
|459|$459_{(1,5,14)}$|123|123|15|
|460|$460_{(1,5,15)}$|123|123|14|
|461|$461_{(1,5,16)}$|123|123|14|
|462|$462_{(1,5,17)}$|123|123|14|
|463|$463_{(1,5,18)}$|123|123|16|
|464|$464_{(1,5,19)}$|123|123|13|
|465|$465_{(1,5,20)}$|123|123|14|
|466|$466_{(1,5,21)}$|123|123|14|
|467|$467_{(1,5,22)}$|123|123|14|
|468|$468_{(1,5,23)}$|123|123|15|
|469|$469_{(1,5,24)}$|123|123|14|
|470|$470_{(1,5,25)}$|123|123|14|
|471|$471_{(1,5,26)}$|123|123|14|
|472|$472_{(1,5,27)}$|123|123|16|
|473|$473_{(1,6,7)}$|123|123|11|
|474|$474_{(1,6,8)}$|123|123|17|
|475|$475_{(1,6,9)}$|123|123|10|
|476|$476_{(1,6,10)}$|123|123|13|
|477|$477_{(1,6,11)}$|123|123|14|
|478|$478_{(1,6,12)}$|123|123|14|
|479|$479_{(1,6,13)}$|123|123|14|
|480|$480_{(1,6,14)}$|123|123|14|
|481|$481_{(1,6,15)}$|123|123|15|
|482|$482_{(1,6,16)}$|123|123|14|
|483|$483_{(1,6,17)}$|123|123|14|
|484|$484_{(1,6,18)}$|123|123|14|
|485|$485_{(1,6,19)}$|123|123|13|
|486|$486_{(1,6,20)}$|123|123|14|
|487|$487_{(1,6,21)}$|123|123|14|
|488|$488_{(1,6,22)}$|123|123|14|
|489|$489_{(1,6,23)}$|123|123|14|
|490|$490_{(1,6,24)}$|123|123|15|
|491|$491_{(1,6,25)}$|123|123|14|
|492|$492_{(1,6,26)}$|123|123|14|
|493|$493_{(1,6,27)}$|123|123|14|
|494|$494_{(1,7,8)}$|123|123|6|
|495|$495_{(1,7,9)}$|123|123|6|
|496|$496_{(1,7,10)}$|123|123|5|
|497|$497_{(1,7,11)}$|123|123|8|
|498|$498_{(1,7,12)}$|123|123|8|
|499|$499_{(1,7,13)}$|123|123|9|
|500|$500_{(1,7,14)}$|123|123|8|
|501|$501_{(1,7,15)}$|123|123|8|
|502|$502_{(1,7,16)}$|123|123|6|
|503|$503_{(1,7,17)}$|123|123|8|
|504|$504_{(1,7,18)}$|123|123|8|
|505|$505_{(1,7,19)}$|123|123|5|
|506|$506_{(1,7,20)}$|123|123|8|
|507|$507_{(1,7,21)}$|123|123|8|
|508|$508_{(1,7,22)}$|123|123|9|
|509|$509_{(1,7,23)}$|123|123|8|
|510|$510_{(1,7,24)}$|123|123|8|
|511|$511_{(1,7,25)}$|123|123|6|
|512|$512_{(1,7,26)}$|123|123|8|
|513|$513_{(1,7,27)}$|123|123|8|
|514|$514_{(1,8,9)}$|123|123|10|
|515|$515_{(1,8,10)}$|123|123|13|
|516|$516_{(1,8,11)}$|123|123|14|
|517|$517_{(1,8,12)}$|123|123|14|
|518|$518_{(1,8,13)}$|123|123|14|
|519|$519_{(1,8,14)}$|123|123|14|
|520|$520_{(1,8,15)}$|123|123|14|
|521|$521_{(1,8,16)}$|123|123|14|
|522|$522_{(1,8,17)}$|123|123|15|
|523|$523_{(1,8,18)}$|123|123|14|
|524|$524_{(1,8,19)}$|123|123|13|
|525|$525_{(1,8,20)}$|123|123|14|
|526|$526_{(1,8,21)}$|123|123|14|
|527|$527_{(1,8,22)}$|123|123|14|
|528|$528_{(1,8,23)}$|123|123|14|
|529|$529_{(1,8,24)}$|123|123|14|
|530|$530_{(1,8,25)}$|123|123|14|
|531|$531_{(1,8,26)}$|123|123|15|
|532|$532_{(1,8,27)}$|123|123|14|
|533|$533_{(1,9,10)}$|123|123|13|
|534|$534_{(1,9,11)}$|123|123|14|
|535|$535_{(1,9,12)}$|123|123|14|
|536|$536_{(1,9,13)}$|123|123|14|
|537|$537_{(1,9,14)}$|123|123|18|
|538|$538_{(1,9,15)}$|123|123|14|
|539|$539_{(1,9,16)}$|123|123|14|
|540|$540_{(1,9,17)}$|123|123|14|
|541|$541_{(1,9,18)}$|123|123|15|
|542|$542_{(1,9,19)}$|123|123|13|
|543|$543_{(1,9,20)}$|123|123|14|
|544|$544_{(1,9,21)}$|123|123|14|
|545|$545_{(1,9,22)}$|123|123|14|
|546|$546_{(1,9,23)}$|123|123|18|
|547|$547_{(1,9,24)}$|123|123|14|
|548|$548_{(1,9,25)}$|123|123|14|
|549|$549_{(1,9,26)}$|123|123|14|
|550|$550_{(1,9,27)}$|123|123|15|
|551|$551_{(1,10,11)}$|123|123|6|
|552|$552_{(1,10,12)}$|123|123|6|
|553|$553_{(1,10,13)}$|123|123|6|
|554|$554_{(1,10,14)}$|123|123|8|
|555|$555_{(1,10,15)}$|123|123|8|
|556|$556_{(1,10,16)}$|123|123|6|
|557|$557_{(1,10,17)}$|123|123|8|
|558|$558_{(1,10,18)}$|123|123|8|
|559|$559_{(1,10,19)}$|12|12|4|
|560|$560_{(1,10,20)}$|123|123|7|
|561|$561_{(1,10,21)}$|123|123|7|
|562|$562_{(1,10,22)}$|123|123|7|
|563|$563_{(1,10,23)}$|123|123|8|
|564|$564_{(1,10,24)}$|123|123|8|
|565|$565_{(1,10,25)}$|123|123|7|
|566|$566_{(1,10,26)}$|123|123|8|
|567|$567_{(1,10,27)}$|123|123|8|
|568|$568_{(1,11,12)}$|123|123|10|
|569|$569_{(1,11,13)}$|123|123|14|
|570|$570_{(1,11,14)}$|123|123|15|
|571|$571_{(1,11,15)}$|123|123|14|
|572|$572_{(1,11,16)}$|123|123|14|
|573|$573_{(1,11,17)}$|123|123|15|
|574|$574_{(1,11,18)}$|123|123|14|
|575|$575_{(1,11,19)}$|123|123|11|
|576|$576_{(1,11,20)}$|123|123|10|
|577|$577_{(1,11,21)}$|12|12|12|
|578|$578_{(1,11,22)}$|12|12|19|
|579|$579_{(1,11,23)}$|123|123|14|
|580|$580_{(1,11,24)}$|123|123|16|
|581|$581_{(1,11,25)}$|123|123|14|
|582|$582_{(1,11,26)}$|123|123|14|
|583|$583_{(1,11,27)}$|123|123|16|
|584|$584_{(1,12,13)}$|123|123|14|
|585|$585_{(1,12,14)}$|123|123|14|
|586|$586_{(1,12,15)}$|123|123|15|
|587|$587_{(1,12,16)}$|123|123|14|
|588|$588_{(1,12,17)}$|123|123|14|
|589|$589_{(1,12,18)}$|123|123|15|
|590|$590_{(1,12,19)}$|123|123|11|
|591|$591_{(1,12,20)}$|123|123|17|
|592|$592_{(1,12,21)}$|123|123|10|
|593|$593_{(1,12,22)}$|123|123|14|
|594|$594_{(1,12,23)}$|123|123|14|
|595|$595_{(1,12,24)}$|123|123|14|
|596|$596_{(1,12,25)}$|123|123|14|
|597|$597_{(1,12,26)}$|123|123|14|
|598|$598_{(1,12,27)}$|123|123|14|
|599|$599_{(1,13,14)}$|123|123|15|
|600|$600_{(1,13,15)}$|123|123|15|

</details>

<details>
<summary>Groups 601–750</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|601|$601_{(1,13,16)}$|123|123|10|
|602|$602_{(1,13,17)}$|123|123|14|
|603|$603_{(1,13,18)}$|123|123|14|
|604|$604_{(1,13,19)}$|123|123|11|
|605|$605_{(1,13,20)}$|123|123|14|
|606|$606_{(1,13,21)}$|123|123|14|
|607|$607_{(1,13,22)}$|123|123|10|
|608|$608_{(1,13,23)}$|123|123|14|
|609|$609_{(1,13,24)}$|123|123|14|
|610|$610_{(1,13,25)}$|12|12|12|
|611|$611_{(1,13,26)}$|123|123|16|
|612|$612_{(1,13,27)}$|123|123|16|
|613|$613_{(1,14,15)}$|123|123|15|
|614|$614_{(1,14,16)}$|123|123|14|
|615|$615_{(1,14,17)}$|123|123|15|
|616|$616_{(1,14,18)}$|123|123|16|
|617|$617_{(1,14,19)}$|123|123|13|
|618|$618_{(1,14,20)}$|123|123|14|
|619|$619_{(1,14,21)}$|123|123|16|
|620|$620_{(1,14,22)}$|123|123|14|
|621|$621_{(1,14,23)}$|123|123|15|
|622|$622_{(1,14,24)}$|123|123|16|
|623|$623_{(1,14,25)}$|123|123|16|
|624|$624_{(1,14,26)}$|123|123|16|
|625|$625_{(1,14,27)}$|12|12|12|
|626|$626_{(1,15,16)}$|123|123|14|
|627|$627_{(1,15,17)}$|123|123|14|
|628|$628_{(1,15,18)}$|123|123|15|
|629|$629_{(1,15,19)}$|123|123|13|
|630|$630_{(1,15,20)}$|123|123|14|
|631|$631_{(1,15,21)}$|123|123|14|
|632|$632_{(1,15,22)}$|123|123|14|
|633|$633_{(1,15,23)}$|123|123|14|
|634|$634_{(1,15,24)}$|123|123|15|
|635|$635_{(1,15,25)}$|123|123|16|
|636|$636_{(1,15,26)}$|123|123|16|
|637|$637_{(1,15,27)}$|123|123|16|
|638|$638_{(1,16,17)}$|123|123|15|
|639|$639_{(1,16,18)}$|123|123|15|
|640|$640_{(1,16,19)}$|123|123|11|
|641|$641_{(1,16,20)}$|123|123|14|
|642|$642_{(1,16,21)}$|123|123|14|
|643|$643_{(1,16,22)}$|123|123|20|
|644|$644_{(1,16,23)}$|123|123|21|
|645|$645_{(1,16,24)}$|123|123|21|
|646|$646_{(1,16,25)}$|123|123|10|
|647|$647_{(1,16,26)}$|123|123|14|
|648|$648_{(1,16,27)}$|123|123|14|
|649|$649_{(1,17,18)}$|123|123|15|
|650|$650_{(1,17,19)}$|123|123|13|
|651|$651_{(1,17,20)}$|123|123|14|
|652|$652_{(1,17,21)}$|123|123|16|
|653|$653_{(1,17,22)}$|123|123|21|
|654|$654_{(1,17,23)}$|123|123|21|
|655|$655_{(1,17,24)}$|123|123|22|
|656|$656_{(1,17,25)}$|123|123|14|
|657|$657_{(1,17,26)}$|123|123|15|
|658|$658_{(1,17,27)}$|123|123|16|
|659|$659_{(1,18,19)}$|123|123|13|
|660|$660_{(1,18,20)}$|123|123|14|
|661|$661_{(1,18,21)}$|123|123|14|
|662|$662_{(1,18,22)}$|123|123|21|
|663|$663_{(1,18,23)}$|123|123|23|
|664|$664_{(1,18,24)}$|123|123|21|
|665|$665_{(1,18,25)}$|123|123|14|
|666|$666_{(1,18,26)}$|123|123|14|
|667|$667_{(1,18,27)}$|123|123|15|
|668|$668_{(1,19,20)}$|123|123|6|
|669|$669_{(1,19,21)}$|123|123|6|
|670|$670_{(1,19,22)}$|123|123|6|
|671|$671_{(1,19,23)}$|123|123|8|
|672|$672_{(1,19,24)}$|123|123|8|
|673|$673_{(1,19,25)}$|123|123|6|
|674|$674_{(1,19,26)}$|123|123|8|
|675|$675_{(1,19,27)}$|123|123|8|
|676|$676_{(1,20,21)}$|123|123|10|
|677|$677_{(1,20,22)}$|123|123|14|
|678|$678_{(1,20,23)}$|123|123|15|
|679|$679_{(1,20,24)}$|123|123|14|
|680|$680_{(1,20,25)}$|123|123|14|
|681|$681_{(1,20,26)}$|123|123|15|
|682|$682_{(1,20,27)}$|123|123|14|
|683|$684_{(1,21,23)}$|123|123|14|
|684|$685_{(1,21,24)}$|123|123|15|
|685|$686_{(1,21,25)}$|123|123|14|
|686|$687_{(1,21,26)}$|123|123|14|
|687|$688_{(1,21,27)}$|123|123|15|
|688|$689_{(1,22,23)}$|123|123|15|
|689|$690_{(1,22,24)}$|123|123|15|
|690|$691_{(1,22,25)}$|123|123|10|
|691|$692_{(1,22,26)}$|123|123|14|
|692|$693_{(1,22,27)}$|123|123|14|
|693|$694_{(1,23,24)}$|123|123|15|
|694|$695_{(1,23,25)}$|123|123|14|
|695|$696_{(1,23,26)}$|123|123|15|
|696|$697_{(1,23,27)}$|123|123|16|
|697|$698_{(1,24,25)}$|123|123|14|
|698|$699_{(1,24,26)}$|123|123|14|
|699|$700_{(1,24,27)}$|123|123|15|
|700|$701_{(1,25,26)}$|123|123|15|
|701|$702_{(1,25,27)}$|123|123|15|
|702|$703_{(1,26,27)}$|123|123|15|
|703|$704_{(2,3,4)}$|123|123|24|
|704|$705_{(2,3,5)}$|123|123|5|
|705|$706_{(2,3,6)}$|123|123|6|
|706|$707_{(2,3,7)}$|123|123|25|
|707|$708_{(2,3,8)}$|123|123|5|
|708|$709_{(2,3,9)}$|123|123|6|
|709|$710_{(2,3,10)}$|123|123|25|
|710|$711_{(2,3,11)}$|123|123|5|
|711|$712_{(2,3,12)}$|123|123|6|
|712|$713_{(2,3,13)}$|123|123|9|
|713|$714_{(2,3,14)}$|123|123|8|
|714|$715_{(2,3,15)}$|123|123|8|
|715|$716_{(2,3,16)}$|123|123|8|
|716|$717_{(2,3,17)}$|123|123|8|
|717|$718_{(2,3,18)}$|123|123|8|
|718|$719_{(2,3,19)}$|123|123|25|
|719|$720_{(2,3,20)}$|123|123|5|
|720|$721_{(2,3,21)}$|123|123|6|
|721|$722_{(2,3,22)}$|123|123|9|
|722|$723_{(2,3,23)}$|123|123|8|
|723|$724_{(2,3,24)}$|123|123|8|
|724|$725_{(2,3,25)}$|123|123|8|
|725|$726_{(2,3,26)}$|123|123|8|
|726|$727_{(2,3,27)}$|123|123|8|
|727|$728_{(2,4,5)}$|123|123|26|
|728|$729_{(2,4,6)}$|123|123|27|
|729|$730_{(2,4,7)}$|123|123|10|
|730|$731_{(2,4,8)}$|123|123|11|
|731|$732_{(2,4,9)}$|123|123|28|
|732|$733_{(2,4,10)}$|123|123|14|
|733|$734_{(2,4,11)}$|123|123|13|
|734|$735_{(2,4,12)}$|123|123|29|
|735|$736_{(2,4,13)}$|123|123|15|
|736|$737_{(2,4,14)}$|123|123|14|
|737|$738_{(2,4,15)}$|123|123|14|
|738|$739_{(2,4,16)}$|123|123|14|
|739|$740_{(2,4,17)}$|123|123|14|
|740|$741_{(2,4,18)}$|123|123|21|
|741|$742_{(2,4,19)}$|123|123|14|
|742|$743_{(2,4,20)}$|123|123|13|
|743|$744_{(2,4,21)}$|123|123|29|
|744|$745_{(2,4,22)}$|123|123|15|
|745|$746_{(2,4,23)}$|123|123|14|
|746|$747_{(2,4,24)}$|123|123|14|
|747|$748_{(2,4,25)}$|123|123|14|
|748|$749_{(2,4,26)}$|123|123|14|
|749|$750_{(2,4,27)}$|123|123|21|
|750|$751_{(2,5,6)}$|123|123|6|

</details>

<details>
<summary>Groups 751–900</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|751|$752_{(2,5,7)}$|123|123|7|
|752|$753_{(2,5,8)}$|12|12|4|
|753|$754_{(2,5,9)}$|123|123|7|
|754|$755_{(2,5,10)}$|123|123|8|
|755|$756_{(2,5,11)}$|123|123|5|
|756|$757_{(2,5,12)}$|123|123|8|
|757|$758_{(2,5,13)}$|123|123|8|
|758|$759_{(2,5,14)}$|123|123|6|
|759|$760_{(2,5,15)}$|123|123|8|
|760|$761_{(2,5,16)}$|123|123|8|
|761|$762_{(2,5,17)}$|123|123|7|
|762|$763_{(2,5,18)}$|123|123|8|
|763|$764_{(2,5,19)}$|123|123|8|
|764|$765_{(2,5,20)}$|123|123|5|
|765|$766_{(2,5,21)}$|123|123|8|
|766|$767_{(2,5,22)}$|123|123|8|
|767|$768_{(2,5,23)}$|123|123|6|
|768|$769_{(2,5,24)}$|123|123|8|
|769|$770_{(2,5,25)}$|123|123|8|
|770|$771_{(2,5,26)}$|123|123|7|
|771|$772_{(2,5,27)}$|123|123|8|
|772|$773_{(2,6,7)}$|123|123|30|
|773|$774_{(2,6,8)}$|123|123|11|
|774|$775_{(2,6,9)}$|123|123|10|
|775|$776_{(2,6,10)}$|123|123|14|
|776|$777_{(2,6,11)}$|123|123|13|
|777|$778_{(2,6,12)}$|123|123|14|
|778|$779_{(2,6,13)}$|123|123|14|
|779|$780_{(2,6,14)}$|123|123|14|
|780|$781_{(2,6,15)}$|123|123|15|
|781|$782_{(2,6,16)}$|123|123|14|
|782|$783_{(2,6,17)}$|123|123|14|
|783|$784_{(2,6,18)}$|123|123|14|
|784|$785_{(2,6,19)}$|123|123|14|
|785|$786_{(2,6,20)}$|123|123|13|
|786|$787_{(2,6,21)}$|123|123|14|
|787|$788_{(2,6,22)}$|123|123|14|
|788|$789_{(2,6,23)}$|123|123|14|
|789|$790_{(2,6,24)}$|123|123|15|
|790|$791_{(2,6,25)}$|123|123|14|
|791|$792_{(2,6,26)}$|123|123|14|
|792|$793_{(2,6,27)}$|123|123|14|
|793|$794_{(2,7,8)}$|123|123|26|
|794|$795_{(2,7,9)}$|123|123|27|
|795|$796_{(2,7,10)}$|123|123|14|
|796|$797_{(2,7,11)}$|123|123|13|
|797|$798_{(2,7,12)}$|123|123|14|
|798|$799_{(2,7,13)}$|123|123|14|
|799|$800_{(2,7,14)}$|123|123|14|
|800|$801_{(2,7,15)}$|123|123|14|
|801|$802_{(2,7,16)}$|123|123|15|
|802|$803_{(2,7,17)}$|123|123|14|
|803|$804_{(2,7,18)}$|123|123|14|
|804|$805_{(2,7,19)}$|123|123|14|
|805|$806_{(2,7,20)}$|123|123|13|
|806|$807_{(2,7,21)}$|123|123|14|
|807|$808_{(2,7,22)}$|123|123|14|
|808|$809_{(2,7,23)}$|123|123|14|
|809|$810_{(2,7,24)}$|123|123|14|
|810|$811_{(2,7,25)}$|123|123|15|
|811|$812_{(2,7,26)}$|123|123|14|
|812|$813_{(2,7,27)}$|123|123|14|
|813|$814_{(2,8,9)}$|123|123|6|
|814|$815_{(2,8,10)}$|123|123|8|
|815|$816_{(2,8,11)}$|123|123|5|
|816|$817_{(2,8,12)}$|123|123|8|
|817|$818_{(2,8,13)}$|123|123|8|
|818|$819_{(2,8,14)}$|123|123|9|
|819|$820_{(2,8,15)}$|123|123|8|
|820|$821_{(2,8,16)}$|123|123|8|
|821|$822_{(2,8,17)}$|123|123|6|
|822|$823_{(2,8,18)}$|123|123|8|
|823|$824_{(2,8,19)}$|123|123|8|
|824|$825_{(2,8,20)}$|123|123|5|
|825|$826_{(2,8,21)}$|123|123|8|
|826|$827_{(2,8,22)}$|123|123|8|
|827|$828_{(2,8,23)}$|123|123|9|
|828|$829_{(2,8,24)}$|123|123|8|
|829|$830_{(2,8,25)}$|123|123|8|
|830|$831_{(2,8,26)}$|123|123|6|
|831|$832_{(2,8,27)}$|123|123|8|
|832|$833_{(2,9,10)}$|123|123|14|
|833|$834_{(2,9,11)}$|123|123|13|
|834|$835_{(2,9,12)}$|123|123|14|
|835|$836_{(2,9,13)}$|123|123|31|
|836|$837_{(2,9,14)}$|123|123|14|
|837|$838_{(2,9,15)}$|123|123|14|
|838|$839_{(2,9,16)}$|123|123|14|
|839|$840_{(2,9,17)}$|123|123|14|
|840|$841_{(2,9,18)}$|123|123|15|
|841|$842_{(2,9,19)}$|123|123|14|
|842|$843_{(2,9,20)}$|123|123|13|
|843|$844_{(2,9,21)}$|123|123|14|
|844|$845_{(2,9,22)}$|123|123|31|
|845|$846_{(2,9,23)}$|123|123|14|
|846|$847_{(2,9,24)}$|123|123|14|
|847|$848_{(2,9,25)}$|123|123|14|
|848|$849_{(2,9,26)}$|123|123|14|
|849|$850_{(2,9,27)}$|123|123|15|
|850|$851_{(2,10,11)}$|123|123|26|
|851|$852_{(2,10,12)}$|123|123|27|
|852|$853_{(2,10,13)}$|123|123|15|
|853|$854_{(2,10,14)}$|123|123|14|
|854|$855_{(2,10,15)}$|123|123|14|
|855|$856_{(2,10,16)}$|123|123|15|
|856|$857_{(2,10,17)}$|123|123|14|
|857|$858_{(2,10,18)}$|123|123|14|
|858|$859_{(2,10,19)}$|123|123|10|
|859|$860_{(2,10,20)}$|123|123|11|
|860|$861_{(2,10,21)}$|123|123|30|
|861|$862_{(2,10,22)}$|123|123|14|
|862|$863_{(2,10,23)}$|123|123|14|
|863|$864_{(2,10,24)}$|123|123|14|
|864|$865_{(2,10,25)}$|123|123|14|
|865|$866_{(2,10,26)}$|123|123|14|
|866|$867_{(2,10,27)}$|123|123|14|
|867|$868_{(2,11,12)}$|123|123|6|
|868|$869_{(2,11,13)}$|123|123|8|
|869|$870_{(2,11,14)}$|123|123|6|
|870|$871_{(2,11,15)}$|123|123|8|
|871|$872_{(2,11,16)}$|123|123|8|
|872|$873_{(2,11,17)}$|123|123|6|
|873|$874_{(2,11,18)}$|123|123|8|
|874|$875_{(2,11,19)}$|123|123|7|
|875|$876_{(2,11,20)}$|12|12|4|
|876|$877_{(2,11,21)}$|123|123|7|
|877|$878_{(2,11,22)}$|123|123|8|
|878|$879_{(2,11,23)}$|123|123|7|
|879|$880_{(2,11,24)}$|123|123|8|
|880|$881_{(2,11,25)}$|123|123|8|
|881|$882_{(2,11,26)}$|123|123|7|
|882|$883_{(2,11,27)}$|123|123|8|
|883|$884_{(2,12,13)}$|123|123|32|
|884|$885_{(2,12,14)}$|123|123|14|
|885|$886_{(2,12,15)}$|123|123|15|
|886|$887_{(2,12,16)}$|123|123|14|
|887|$888_{(2,12,17)}$|123|123|14|
|888|$889_{(2,12,18)}$|123|123|15|
|889|$890_{(2,12,19)}$|123|123|30|
|890|$891_{(2,12,20)}$|123|123|11|
|891|$892_{(2,12,21)}$|123|123|10|
|892|$893_{(2,12,22)}$|123|123|32|
|893|$894_{(2,12,23)}$|123|123|14|
|894|$895_{(2,12,24)}$|123|123|14|
|895|$896_{(2,12,25)}$|123|123|14|
|896|$897_{(2,12,26)}$|123|123|14|
|897|$898_{(2,12,27)}$|123|123|14|
|898|$899_{(2,13,14)}$|123|123|15|
|899|$900_{(2,13,15)}$|123|123|15|
|900|$901_{(2,13,16)}$|123|123|15|

</details>

<details>
<summary>Groups 901–1,050</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|901|$902_{(2,13,17)}$|123|123|14|
|902|$903_{(2,13,18)}$|123|123|21|
|903|$904_{(2,13,19)}$|123|123|14|
|904|$905_{(2,13,20)}$|123|123|13|
|905|$906_{(2,13,21)}$|123|123|29|
|906|$907_{(2,13,22)}$|123|123|15|
|907|$908_{(2,13,23)}$|123|123|14|
|908|$909_{(2,13,24)}$|123|123|14|
|909|$910_{(2,13,25)}$|123|123|16|
|910|$911_{(2,13,26)}$|123|123|16|
|911|$912_{(2,13,27)}$|123|123|22|
|912|$913_{(2,14,15)}$|123|123|15|
|913|$914_{(2,14,16)}$|123|123|14|
|914|$915_{(2,14,17)}$|123|123|10|
|915|$916_{(2,14,18)}$|123|123|14|
|916|$917_{(2,14,19)}$|123|123|14|
|917|$918_{(2,14,20)}$|123|123|11|
|918|$919_{(2,14,21)}$|123|123|14|
|919|$920_{(2,14,22)}$|123|123|14|
|920|$921_{(2,14,23)}$|123|123|10|
|921|$922_{(2,14,24)}$|123|123|14|
|922|$923_{(2,14,25)}$|123|123|16|
|923|$924_{(2,14,26)}$|12|12|12|
|924|$925_{(2,14,27)}$|123|123|16|
|925|$926_{(2,15,16)}$|123|123|14|
|926|$927_{(2,15,17)}$|123|123|14|
|927|$928_{(2,15,18)}$|123|123|15|
|928|$929_{(2,15,19)}$|123|123|14|
|929|$930_{(2,15,20)}$|123|123|13|
|930|$931_{(2,15,21)}$|123|123|14|
|931|$932_{(2,15,22)}$|123|123|14|
|932|$933_{(2,15,23)}$|123|123|14|
|933|$934_{(2,15,24)}$|123|123|15|
|934|$935_{(2,15,25)}$|123|123|16|
|935|$936_{(2,15,26)}$|123|123|16|
|936|$937_{(2,15,27)}$|123|123|16|
|937|$938_{(2,16,17)}$|123|123|15|
|938|$939_{(2,16,18)}$|123|123|15|
|939|$940_{(2,16,19)}$|123|123|14|
|940|$941_{(2,16,20)}$|123|123|13|
|941|$942_{(2,16,21)}$|123|123|14|
|942|$943_{(2,16,22)}$|123|123|21|
|943|$944_{(2,16,23)}$|123|123|21|
|944|$945_{(2,16,24)}$|123|123|21|
|945|$946_{(2,16,25)}$|123|123|15|
|946|$947_{(2,16,26)}$|123|123|14|
|947|$948_{(2,16,27)}$|123|123|14|
|948|$949_{(2,17,18)}$|123|123|15|
|949|$950_{(2,17,19)}$|123|123|14|
|950|$951_{(2,17,20)}$|123|123|11|
|951|$952_{(2,17,21)}$|123|123|14|
|952|$953_{(2,17,22)}$|123|123|21|
|953|$954_{(2,17,23)}$|123|123|20|
|954|$955_{(2,17,24)}$|123|123|21|
|955|$956_{(2,17,25)}$|123|123|14|
|956|$957_{(2,17,26)}$|123|123|10|
|957|$958_{(2,17,27)}$|123|123|14|
|958|$959_{(2,18,19)}$|123|123|14|
|959|$960_{(2,18,20)}$|123|123|13|
|960|$961_{(2,18,21)}$|123|123|14|
|961|$962_{(2,18,22)}$|123|123|33|
|962|$963_{(2,18,23)}$|123|123|21|
|963|$964_{(2,18,24)}$|123|123|21|
|964|$965_{(2,18,25)}$|123|123|14|
|965|$966_{(2,18,26)}$|123|123|14|
|966|$967_{(2,18,27)}$|123|123|15|
|967|$968_{(2,19,20)}$|123|123|26|
|968|$969_{(2,19,21)}$|123|123|27|
|969|$970_{(2,19,22)}$|123|123|15|
|970|$971_{(2,19,23)}$|123|123|14|
|971|$972_{(2,19,24)}$|123|123|14|
|972|$973_{(2,19,25)}$|123|123|15|
|973|$974_{(2,19,26)}$|123|123|14|
|974|$975_{(2,19,27)}$|123|123|14|
|975|$976_{(2,20,21)}$|123|123|6|
|976|$977_{(2,20,22)}$|123|123|8|
|977|$978_{(2,20,23)}$|123|123|6|
|978|$979_{(2,20,24)}$|123|123|8|
|979|$980_{(2,20,25)}$|123|123|8|
|980|$981_{(2,20,26)}$|123|123|6|
|981|$982_{(2,20,27)}$|123|123|8|
|982|$983_{(2,21,22)}$|123|123|32|
|983|$984_{(2,21,23)}$|123|123|14|
|984|$985_{(2,21,24)}$|123|123|15|
|985|$986_{(2,21,25)}$|123|123|14|
|986|$987_{(2,21,26)}$|123|123|14|
|987|$988_{(2,21,27)}$|123|123|15|
|988|$989_{(2,22,23)}$|123|123|15|
|989|$990_{(2,22,24)}$|123|123|15|
|990|$991_{(2,22,25)}$|123|123|15|
|991|$992_{(2,22,26)}$|123|123|14|
|992|$993_{(2,22,27)}$|123|123|21|
|993|$994_{(2,23,24)}$|123|123|15|
|994|$995_{(2,23,25)}$|123|123|14|
|995|$996_{(2,23,26)}$|123|123|10|
|996|$997_{(2,23,27)}$|123|123|14|
|997|$998_{(2,24,25)}$|123|123|14|
|998|$999_{(2,24,26)}$|123|123|14|
|999|$1000_{(2,24,27)}$|123|123|15|
|1000|$1001_{(2,25,26)}$|123|123|15|
|1001|$1002_{(2,25,27)}$|123|123|15|
|1002|$1003_{(2,26,27)}$|123|123|15|
|1003|$1004_{(3,4,5)}$|123|123|34|
|1004|$1005_{(3,4,6)}$|123|123|26|
|1005|$1006_{(3,4,7)}$|123|123|10|
|1006|$1007_{(3,4,8)}$|123|123|17|
|1007|$1008_{(3,4,9)}$|123|123|11|
|1008|$1009_{(3,4,10)}$|123|123|14|
|1009|$1010_{(3,4,11)}$|123|123|29|
|1010|$1011_{(3,4,12)}$|123|123|13|
|1011|$1012_{(3,4,13)}$|123|123|15|
|1012|$1013_{(3,4,14)}$|123|123|14|
|1013|$1014_{(3,4,15)}$|123|123|14|
|1014|$1015_{(3,4,16)}$|123|123|14|
|1015|$1016_{(3,4,17)}$|12|12|19|
|1016|$1017_{(3,4,18)}$|123|123|14|
|1017|$1018_{(3,4,19)}$|123|123|14|
|1018|$1019_{(3,4,20)}$|123|123|29|
|1019|$1020_{(3,4,21)}$|123|123|13|
|1020|$1021_{(3,4,22)}$|123|123|15|
|1021|$1022_{(3,4,23)}$|123|123|14|
|1022|$1023_{(3,4,24)}$|123|123|14|
|1023|$1024_{(3,4,25)}$|123|123|14|
|1024|$1025_{(3,4,26)}$|123|123|14|
|1025|$1026_{(3,4,27)}$|123|123|14|
|1026|$1027_{(3,5,6)}$|123|123|26|
|1027|$1028_{(3,5,7)}$|12|12|12|
|1028|$1029_{(3,5,8)}$|123|123|10|
|1029|$1030_{(3,5,9)}$|123|123|35|
|1030|$1031_{(3,5,10)}$|12|12|19|
|1031|$1032_{(3,5,11)}$|123|123|14|
|1032|$1033_{(3,5,12)}$|123|123|13|
|1033|$1034_{(3,5,13)}$|123|123|14|
|1034|$1035_{(3,5,14)}$|123|123|15|
|1035|$1036_{(3,5,15)}$|123|123|14|
|1036|$1037_{(3,5,16)}$|123|123|16|
|1037|$1038_{(3,5,17)}$|123|123|14|
|1038|$1039_{(3,5,18)}$|123|123|21|
|1039|$1040_{(3,5,19)}$|123|123|14|
|1040|$1041_{(3,5,20)}$|123|123|14|
|1041|$1042_{(3,5,21)}$|123|123|13|
|1042|$1043_{(3,5,22)}$|123|123|14|
|1043|$1044_{(3,5,23)}$|123|123|15|
|1044|$1045_{(3,5,24)}$|123|123|14|
|1045|$1046_{(3,5,25)}$|123|123|16|
|1046|$1047_{(3,5,26)}$|123|123|14|
|1047|$1048_{(3,5,27)}$|123|123|21|
|1048|$1049_{(3,6,7)}$|123|123|7|
|1049|$1050_{(3,6,8)}$|123|123|7|
|1050|$1051_{(3,6,9)}$|12|12|4|

</details>

<details>
<summary>Groups 1,051–1,200</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1051|$1052_{(3,6,10)}$|123|123|8|
|1052|$1053_{(3,6,11)}$|123|123|8|
|1053|$1054_{(3,6,12)}$|123|123|5|
|1054|$1055_{(3,6,13)}$|123|123|8|
|1055|$1056_{(3,6,14)}$|123|123|8|
|1056|$1057_{(3,6,15)}$|123|123|6|
|1057|$1058_{(3,6,16)}$|123|123|8|
|1058|$1059_{(3,6,17)}$|123|123|8|
|1059|$1060_{(3,6,18)}$|123|123|7|
|1060|$1061_{(3,6,19)}$|123|123|8|
|1061|$1062_{(3,6,20)}$|123|123|8|
|1062|$1063_{(3,6,21)}$|123|123|5|
|1063|$1064_{(3,6,22)}$|123|123|8|
|1064|$1065_{(3,6,23)}$|123|123|8|
|1065|$1066_{(3,6,24)}$|123|123|6|
|1066|$1067_{(3,6,25)}$|123|123|8|
|1067|$1068_{(3,6,26)}$|123|123|8|
|1068|$1069_{(3,6,27)}$|123|123|7|
|1069|$1070_{(3,7,8)}$|123|123|34|
|1070|$1071_{(3,7,9)}$|123|123|36|
|1071|$1073_{(3,7,11)}$|123|123|14|
|1072|$1074_{(3,7,12)}$|123|123|13|
|1073|$1075_{(3,7,13)}$|123|123|14|
|1074|$1076_{(3,7,14)}$|123|123|18|
|1075|$1077_{(3,7,15)}$|123|123|14|
|1076|$1078_{(3,7,16)}$|123|123|15|
|1077|$1079_{(3,7,17)}$|123|123|14|
|1078|$1080_{(3,7,18)}$|123|123|21|
|1079|$1081_{(3,7,19)}$|123|123|14|
|1080|$1082_{(3,7,20)}$|123|123|14|
|1081|$1083_{(3,7,21)}$|123|123|13|
|1082|$1084_{(3,7,22)}$|123|123|14|
|1083|$1085_{(3,7,23)}$|123|123|18|
|1084|$1086_{(3,7,24)}$|123|123|14|
|1085|$1087_{(3,7,25)}$|123|123|15|
|1086|$1088_{(3,7,26)}$|123|123|14|
|1087|$1089_{(3,7,27)}$|123|123|21|
|1088|$1090_{(3,8,9)}$|123|123|26|
|1089|$1091_{(3,8,10)}$|123|123|14|
|1090|$1092_{(3,8,11)}$|123|123|14|
|1091|$1093_{(3,8,12)}$|123|123|13|
|1092|$1094_{(3,8,13)}$|123|123|14|
|1093|$1095_{(3,8,14)}$|123|123|14|
|1094|$1096_{(3,8,15)}$|123|123|14|
|1095|$1097_{(3,8,16)}$|123|123|14|
|1096|$1098_{(3,8,17)}$|123|123|15|
|1097|$1099_{(3,8,18)}$|123|123|14|
|1098|$1100_{(3,8,19)}$|123|123|14|
|1099|$1101_{(3,8,20)}$|123|123|14|
|1100|$1102_{(3,8,21)}$|123|123|13|
|1101|$1103_{(3,8,22)}$|123|123|14|
|1102|$1104_{(3,8,23)}$|123|123|14|
|1103|$1105_{(3,8,24)}$|123|123|14|
|1104|$1106_{(3,8,25)}$|123|123|14|
|1105|$1107_{(3,8,26)}$|123|123|15|
|1106|$1108_{(3,8,27)}$|123|123|14|
|1107|$1109_{(3,9,10)}$|123|123|8|
|1108|$1110_{(3,9,11)}$|123|123|8|
|1109|$1111_{(3,9,12)}$|123|123|5|
|1110|$1112_{(3,9,13)}$|123|123|8|
|1111|$1113_{(3,9,14)}$|123|123|37|
|1112|$1114_{(3,9,15)}$|123|123|9|
|1113|$1115_{(3,9,16)}$|123|123|37|
|1114|$1116_{(3,9,17)}$|123|123|8|
|1115|$1117_{(3,9,18)}$|123|123|6|
|1116|$1118_{(3,9,19)}$|123|123|8|
|1117|$1119_{(3,9,20)}$|123|123|8|
|1118|$1120_{(3,9,21)}$|123|123|5|
|1119|$1121_{(3,9,22)}$|123|123|8|
|1120|$1122_{(3,9,23)}$|123|123|37|
|1121|$1123_{(3,9,24)}$|123|123|9|
|1122|$1124_{(3,9,25)}$|123|123|37|
|1123|$1125_{(3,9,26)}$|123|123|8|
|1124|$1126_{(3,9,27)}$|123|123|6|
|1125|$1127_{(3,10,11)}$|123|123|34|
|1126|$1128_{(3,10,12)}$|123|123|26|
|1127|$1129_{(3,10,13)}$|123|123|15|
|1128|$1130_{(3,10,14)}$|123|123|14|
|1129|$1131_{(3,10,15)}$|123|123|14|
|1130|$1132_{(3,10,16)}$|123|123|15|
|1131|$1133_{(3,10,17)}$|123|123|14|
|1132|$1134_{(3,10,18)}$|123|123|14|
|1133|$1135_{(3,10,19)}$|123|123|10|
|1134|$1136_{(3,10,20)}$|123|123|17|
|1135|$1137_{(3,10,21)}$|123|123|11|
|1136|$1138_{(3,10,22)}$|123|123|14|
|1137|$1139_{(3,10,23)}$|123|123|14|
|1138|$1140_{(3,10,24)}$|123|123|14|
|1139|$1141_{(3,10,25)}$|123|123|14|
|1140|$1142_{(3,10,26)}$|123|123|14|
|1141|$1143_{(3,10,27)}$|123|123|14|
|1142|$1144_{(3,11,12)}$|123|123|26|
|1143|$1145_{(3,11,13)}$|123|123|32|
|1144|$1146_{(3,11,14)}$|123|123|15|
|1145|$1147_{(3,11,15)}$|123|123|14|
|1146|$1148_{(3,11,16)}$|123|123|14|
|1147|$1149_{(3,11,17)}$|123|123|15|
|1148|$1150_{(3,11,18)}$|123|123|14|
|1149|$1151_{(3,11,19)}$|12|12|12|
|1150|$1152_{(3,11,20)}$|123|123|10|
|1151|$1153_{(3,11,21)}$|123|123|11|
|1152|$1154_{(3,11,22)}$|123|123|17|
|1153|$1155_{(3,11,23)}$|123|123|14|
|1154|$1156_{(3,11,24)}$|123|123|14|
|1155|$1157_{(3,11,25)}$|123|123|16|
|1156|$1158_{(3,11,26)}$|123|123|14|
|1157|$1159_{(3,11,27)}$|123|123|14|
|1158|$1160_{(3,12,13)}$|123|123|8|
|1159|$1161_{(3,12,14)}$|123|123|8|
|1160|$1162_{(3,12,15)}$|123|123|6|
|1161|$1163_{(3,12,16)}$|123|123|8|
|1162|$1164_{(3,12,17)}$|123|123|8|
|1163|$1165_{(3,12,18)}$|123|123|6|
|1164|$1166_{(3,12,19)}$|123|123|7|
|1165|$1167_{(3,12,20)}$|123|123|7|
|1166|$1168_{(3,12,21)}$|12|12|4|
|1167|$1169_{(3,12,22)}$|123|123|8|
|1168|$1170_{(3,12,23)}$|123|123|8|
|1169|$1171_{(3,12,24)}$|123|123|7|
|1170|$1172_{(3,12,25)}$|123|123|8|
|1171|$1173_{(3,12,26)}$|123|123|8|
|1172|$1174_{(3,12,27)}$|123|123|7|
|1173|$1175_{(3,13,14)}$|123|123|15|
|1174|$1176_{(3,13,15)}$|123|123|15|
|1175|$1177_{(3,13,16)}$|123|123|15|
|1176|$1178_{(3,13,17)}$|123|123|14|
|1177|$1179_{(3,13,18)}$|123|123|14|
|1178|$1180_{(3,13,19)}$|123|123|14|
|1179|$1181_{(3,13,20)}$|123|123|29|
|1180|$1182_{(3,13,21)}$|123|123|13|
|1181|$1183_{(3,13,22)}$|123|123|15|
|1182|$1184_{(3,13,23)}$|123|123|14|
|1183|$1185_{(3,13,24)}$|123|123|14|
|1184|$1186_{(3,13,25)}$|123|123|16|
|1185|$1187_{(3,13,26)}$|123|123|16|
|1186|$1188_{(3,13,27)}$|123|123|16|
|1187|$1189_{(3,14,15)}$|123|123|15|
|1188|$1190_{(3,14,16)}$|123|123|16|
|1189|$1191_{(3,14,17)}$|123|123|15|
|1190|$1192_{(3,14,18)}$|123|123|21|
|1191|$1193_{(3,14,19)}$|123|123|16|
|1192|$1194_{(3,14,20)}$|123|123|14|
|1193|$1195_{(3,14,21)}$|123|123|13|
|1194|$1196_{(3,14,22)}$|123|123|16|
|1195|$1197_{(3,14,23)}$|123|123|15|
|1196|$1198_{(3,14,24)}$|123|123|14|
|1197|$1199_{(3,14,25)}$|12|12|12|
|1198|$1200_{(3,14,26)}$|123|123|16|
|1199|$1201_{(3,14,27)}$|123|123|22|
|1200|$1202_{(3,15,16)}$|123|123|14|

</details>

<details>
<summary>Groups 1,201–1,350</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1201|$1203_{(3,15,17)}$|123|123|14|
|1202|$1204_{(3,15,18)}$|123|123|10|
|1203|$1205_{(3,15,19)}$|123|123|14|
|1204|$1206_{(3,15,20)}$|123|123|14|
|1205|$1207_{(3,15,21)}$|123|123|11|
|1206|$1208_{(3,15,22)}$|123|123|14|
|1207|$1209_{(3,15,23)}$|123|123|14|
|1208|$1210_{(3,15,24)}$|123|123|10|
|1209|$1211_{(3,15,25)}$|123|123|16|
|1210|$1212_{(3,15,26)}$|123|123|16|
|1211|$1213_{(3,15,27)}$|12|12|12|
|1212|$1214_{(3,16,17)}$|123|123|15|
|1213|$1215_{(3,16,18)}$|123|123|38|
|1214|$1216_{(3,16,19)}$|123|123|14|
|1215|$1217_{(3,16,20)}$|123|123|14|
|1216|$1218_{(3,16,21)}$|123|123|13|
|1217|$1219_{(3,16,22)}$|123|123|21|
|1218|$1220_{(3,16,23)}$|123|123|23|
|1219|$1221_{(3,16,24)}$|123|123|21|
|1220|$1222_{(3,16,25)}$|123|123|15|
|1221|$1223_{(3,16,26)}$|123|123|14|
|1222|$1224_{(3,16,27)}$|123|123|21|
|1223|$1225_{(3,17,18)}$|123|123|15|
|1224|$1226_{(3,17,19)}$|123|123|16|
|1225|$1227_{(3,17,20)}$|123|123|14|
|1226|$1228_{(3,17,21)}$|123|123|13|
|1227|$1229_{(3,17,22)}$|123|123|22|
|1228|$1230_{(3,17,23)}$|123|123|21|
|1229|$1231_{(3,17,24)}$|123|123|21|
|1230|$1232_{(3,17,25)}$|123|123|16|
|1231|$1233_{(3,17,26)}$|123|123|15|
|1232|$1234_{(3,17,27)}$|123|123|14|
|1233|$1235_{(3,18,19)}$|123|123|14|
|1234|$1236_{(3,18,20)}$|123|123|14|
|1235|$1237_{(3,18,21)}$|123|123|11|
|1236|$1238_{(3,18,22)}$|123|123|21|
|1237|$1239_{(3,18,23)}$|123|123|33|
|1238|$1240_{(3,18,24)}$|123|123|20|
|1239|$1241_{(3,18,25)}$|123|123|31|
|1240|$1242_{(3,18,26)}$|123|123|14|
|1241|$1243_{(3,18,27)}$|123|123|10|
|1242|$1244_{(3,19,20)}$|123|123|34|
|1243|$1245_{(3,19,21)}$|123|123|26|
|1244|$1246_{(3,19,22)}$|123|123|15|
|1245|$1247_{(3,19,23)}$|123|123|14|
|1246|$1248_{(3,19,24)}$|123|123|14|
|1247|$1249_{(3,19,25)}$|123|123|15|
|1248|$1250_{(3,19,26)}$|123|123|14|
|1249|$1251_{(3,19,27)}$|123|123|14|
|1250|$1252_{(3,20,21)}$|123|123|26|
|1251|$1253_{(3,20,22)}$|123|123|32|
|1252|$1254_{(3,20,23)}$|123|123|15|
|1253|$1255_{(3,20,24)}$|123|123|14|
|1254|$1256_{(3,20,25)}$|123|123|14|
|1255|$1257_{(3,20,26)}$|123|123|15|
|1256|$1258_{(3,20,27)}$|123|123|14|
|1257|$1259_{(3,21,22)}$|123|123|8|
|1258|$1260_{(3,21,23)}$|123|123|8|
|1259|$1261_{(3,21,24)}$|123|123|6|
|1260|$1262_{(3,21,25)}$|123|123|8|
|1261|$1263_{(3,21,26)}$|123|123|8|
|1262|$1264_{(3,21,27)}$|123|123|6|
|1263|$1265_{(3,22,23)}$|123|123|15|
|1264|$1266_{(3,22,24)}$|123|123|15|
|1265|$1267_{(3,22,25)}$|123|123|15|
|1266|$1268_{(3,22,26)}$|123|123|14|
|1267|$1269_{(3,22,27)}$|123|123|14|
|1268|$1270_{(3,23,24)}$|123|123|15|
|1269|$1271_{(3,23,25)}$|123|123|16|
|1270|$1272_{(3,23,26)}$|123|123|15|
|1271|$1273_{(3,23,27)}$|123|123|21|
|1272|$1274_{(3,24,25)}$|123|123|14|
|1273|$1275_{(3,24,26)}$|123|123|14|
|1274|$1276_{(3,24,27)}$|123|123|10|
|1275|$1277_{(3,25,26)}$|123|123|15|
|1276|$1278_{(3,25,27)}$|123|123|38|
|1277|$1279_{(3,26,27)}$|123|123|15|
|1278|$1280_{(4,5,6)}$|12|13|4|
|1279|$1281_{(4,5,7)}$|123|123|5|
|1280|$1282_{(4,5,8)}$|123|123|6|
|1281|$1283_{(4,5,9)}$|123|123|7|
|1282|$1284_{(4,5,10)}$|123|123|8|
|1283|$1285_{(4,5,11)}$|123|123|8|
|1284|$1286_{(4,5,12)}$|123|123|8|
|1285|$1287_{(4,5,13)}$|123|123|5|
|1286|$1288_{(4,5,14)}$|123|123|6|
|1287|$1289_{(4,5,15)}$|123|123|7|
|1288|$1290_{(4,5,16)}$|123|123|8|
|1289|$1291_{(4,5,17)}$|123|123|8|
|1290|$1292_{(4,5,18)}$|123|123|8|
|1291|$1293_{(4,5,19)}$|123|123|8|
|1292|$1294_{(4,5,20)}$|123|123|8|
|1293|$1295_{(4,5,21)}$|123|123|8|
|1294|$1296_{(4,5,22)}$|123|123|5|
|1295|$1297_{(4,5,23)}$|123|123|6|
|1296|$1298_{(4,5,24)}$|123|123|7|
|1297|$1299_{(4,5,25)}$|123|123|8|
|1298|$1300_{(4,5,26)}$|123|123|8|
|1299|$1301_{(4,5,27)}$|123|123|8|
|1300|$1302_{(4,6,7)}$|123|123|5|
|1301|$1303_{(4,6,8)}$|123|123|9|
|1302|$1304_{(4,6,9)}$|123|123|6|
|1303|$1305_{(4,6,10)}$|123|123|8|
|1304|$1306_{(4,6,11)}$|123|123|8|
|1305|$1307_{(4,6,12)}$|123|123|8|
|1306|$1308_{(4,6,13)}$|123|123|5|
|1307|$1309_{(4,6,14)}$|123|123|9|
|1308|$1310_{(4,6,15)}$|123|123|6|
|1309|$1311_{(4,6,16)}$|123|123|8|
|1310|$1312_{(4,6,17)}$|123|123|8|
|1311|$1313_{(4,6,18)}$|123|123|8|
|1312|$1314_{(4,6,19)}$|123|123|8|
|1313|$1315_{(4,6,20)}$|123|123|8|
|1314|$1316_{(4,6,21)}$|123|123|8|
|1315|$1317_{(4,6,22)}$|123|123|5|
|1316|$1318_{(4,6,23)}$|123|123|9|
|1317|$1319_{(4,6,24)}$|123|123|6|
|1318|$1320_{(4,6,25)}$|123|123|8|
|1319|$1321_{(4,6,26)}$|123|123|8|
|1320|$1322_{(4,6,27)}$|123|123|8|
|1321|$1323_{(4,7,8)}$|123|123|6|
|1322|$1324_{(4,7,9)}$|123|123|6|
|1323|$1325_{(4,7,10)}$|123|123|25|
|1324|$1326_{(4,7,11)}$|123|123|8|
|1325|$1327_{(4,7,12)}$|123|123|8|
|1326|$1328_{(4,7,13)}$|123|123|5|
|1327|$1329_{(4,7,14)}$|123|123|8|
|1328|$1330_{(4,7,15)}$|123|123|8|
|1329|$1331_{(4,7,16)}$|123|123|6|
|1330|$1332_{(4,7,17)}$|123|123|8|
|1331|$1333_{(4,7,18)}$|123|123|8|
|1332|$1334_{(4,7,19)}$|123|123|25|
|1333|$1335_{(4,7,20)}$|123|123|8|
|1334|$1336_{(4,7,21)}$|123|123|8|
|1335|$1337_{(4,7,22)}$|123|123|5|
|1336|$1338_{(4,7,23)}$|123|123|8|
|1337|$1339_{(4,7,24)}$|123|123|8|
|1338|$1340_{(4,7,25)}$|123|123|6|
|1339|$1341_{(4,7,26)}$|123|123|8|
|1340|$1342_{(4,7,27)}$|123|123|8|
|1341|$1343_{(4,8,9)}$|123|123|10|
|1342|$1344_{(4,8,10)}$|123|123|14|
|1343|$1345_{(4,8,11)}$|123|123|14|
|1344|$1346_{(4,8,12)}$|123|123|14|
|1345|$1347_{(4,8,13)}$|123|123|13|
|1346|$1348_{(4,8,14)}$|123|123|14|
|1347|$1349_{(4,8,15)}$|123|123|14|
|1348|$1350_{(4,8,16)}$|123|123|14|
|1349|$1351_{(4,8,17)}$|123|123|15|
|1350|$1352_{(4,8,18)}$|123|123|14|

</details>

<details>
<summary>Groups 1,351–1,500</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1351|$1353_{(4,8,19)}$|123|123|14|
|1352|$1354_{(4,8,20)}$|123|123|14|
|1353|$1355_{(4,8,21)}$|123|123|14|
|1354|$1356_{(4,8,22)}$|123|123|13|
|1355|$1357_{(4,8,23)}$|123|123|14|
|1356|$1358_{(4,8,24)}$|123|123|14|
|1357|$1359_{(4,8,25)}$|123|123|14|
|1358|$1360_{(4,8,26)}$|123|123|15|
|1359|$1361_{(4,8,27)}$|123|123|14|
|1360|$1362_{(4,9,10)}$|123|123|14|
|1361|$1363_{(4,9,11)}$|123|123|31|
|1362|$1364_{(4,9,12)}$|123|123|14|
|1363|$1365_{(4,9,13)}$|123|123|13|
|1364|$1366_{(4,9,14)}$|123|123|14|
|1365|$1367_{(4,9,15)}$|123|123|14|
|1366|$1368_{(4,9,16)}$|123|123|14|
|1367|$1369_{(4,9,17)}$|123|123|14|
|1368|$1370_{(4,9,18)}$|123|123|15|
|1369|$1371_{(4,9,19)}$|123|123|14|
|1370|$1372_{(4,9,20)}$|123|123|31|
|1371|$1373_{(4,9,21)}$|123|123|14|
|1372|$1374_{(4,9,22)}$|123|123|13|
|1373|$1375_{(4,9,23)}$|123|123|14|
|1374|$1376_{(4,9,24)}$|123|123|14|
|1375|$1377_{(4,9,25)}$|123|123|14|
|1376|$1378_{(4,9,26)}$|123|123|14|
|1377|$1379_{(4,9,27)}$|123|123|15|
|1378|$1380_{(4,10,11)}$|123|123|15|
|1379|$1381_{(4,10,12)}$|123|123|15|
|1380|$1382_{(4,10,13)}$|123|123|26|
|1381|$1383_{(4,10,14)}$|123|123|14|
|1382|$1384_{(4,10,15)}$|123|123|14|
|1383|$1385_{(4,10,16)}$|123|123|27|
|1384|$1386_{(4,10,17)}$|123|123|14|
|1385|$1387_{(4,10,18)}$|123|123|14|
|1386|$1388_{(4,10,19)}$|123|123|10|
|1387|$1389_{(4,10,20)}$|123|123|14|
|1388|$1390_{(4,10,21)}$|123|123|14|
|1389|$1391_{(4,10,22)}$|123|123|11|
|1390|$1392_{(4,10,23)}$|123|123|14|
|1391|$1393_{(4,10,24)}$|123|123|14|
|1392|$1394_{(4,10,25)}$|123|123|30|
|1393|$1395_{(4,10,26)}$|123|123|14|
|1394|$1396_{(4,10,27)}$|123|123|14|
|1395|$1397_{(4,11,12)}$|123|123|27|
|1396|$1398_{(4,11,13)}$|123|123|13|
|1397|$1399_{(4,11,14)}$|123|123|15|
|1398|$1400_{(4,11,15)}$|123|123|14|
|1399|$1401_{(4,11,16)}$|123|123|14|
|1400|$1402_{(4,11,17)}$|123|123|15|
|1401|$1403_{(4,11,18)}$|123|123|21|
|1402|$1404_{(4,11,19)}$|123|123|14|
|1403|$1405_{(4,11,20)}$|123|123|15|
|1404|$1406_{(4,11,21)}$|123|123|30|
|1405|$1407_{(4,11,22)}$|123|123|13|
|1406|$1408_{(4,11,23)}$|123|123|14|
|1407|$1409_{(4,11,24)}$|123|123|16|
|1408|$1410_{(4,11,25)}$|123|123|14|
|1409|$1411_{(4,11,26)}$|123|123|14|
|1410|$1412_{(4,11,27)}$|123|123|22|
|1411|$1413_{(4,12,13)}$|123|123|13|
|1412|$1414_{(4,12,14)}$|123|123|14|
|1413|$1415_{(4,12,15)}$|123|123|15|
|1414|$1416_{(4,12,16)}$|123|123|14|
|1415|$1417_{(4,12,17)}$|123|123|14|
|1416|$1418_{(4,12,18)}$|123|123|15|
|1417|$1419_{(4,12,19)}$|123|123|14|
|1418|$1420_{(4,12,20)}$|123|123|39|
|1419|$1421_{(4,12,21)}$|123|123|15|
|1420|$1422_{(4,12,22)}$|123|123|13|
|1421|$1423_{(4,12,23)}$|123|123|14|
|1422|$1424_{(4,12,24)}$|123|123|14|
|1423|$1425_{(4,12,25)}$|123|123|14|
|1424|$1426_{(4,12,26)}$|123|123|14|
|1425|$1427_{(4,12,27)}$|123|123|14|
|1426|$1428_{(4,13,14)}$|123|123|6|
|1427|$1429_{(4,13,15)}$|123|123|6|
|1428|$1430_{(4,13,16)}$|123|123|6|
|1429|$1431_{(4,13,17)}$|123|123|8|
|1430|$1432_{(4,13,18)}$|123|123|8|
|1431|$1433_{(4,13,19)}$|123|123|7|
|1432|$1434_{(4,13,20)}$|123|123|8|
|1433|$1435_{(4,13,21)}$|123|123|8|
|1434|$1436_{(4,13,22)}$|12|12|4|
|1435|$1437_{(4,13,23)}$|123|123|7|
|1436|$1438_{(4,13,24)}$|123|123|7|
|1437|$1439_{(4,13,25)}$|123|123|7|
|1438|$1440_{(4,13,26)}$|123|123|8|
|1439|$1441_{(4,13,27)}$|123|123|8|
|1440|$1442_{(4,14,15)}$|123|123|10|
|1441|$1443_{(4,14,16)}$|123|123|14|
|1442|$1444_{(4,14,17)}$|123|123|15|
|1443|$1445_{(4,14,18)}$|123|123|14|
|1444|$1446_{(4,14,19)}$|123|123|14|
|1445|$1447_{(4,14,20)}$|123|123|14|
|1446|$1448_{(4,14,21)}$|123|123|16|
|1447|$1449_{(4,14,22)}$|123|123|11|
|1448|$1450_{(4,14,23)}$|123|123|10|
|1449|$1451_{(4,14,24)}$|12|12|12|
|1450|$1452_{(4,14,25)}$|123|123|14|
|1451|$1453_{(4,14,26)}$|123|123|14|
|1452|$1454_{(4,14,27)}$|123|123|16|
|1453|$1455_{(4,15,16)}$|123|123|14|
|1454|$1456_{(4,15,17)}$|123|123|14|
|1455|$1457_{(4,15,18)}$|123|123|15|
|1456|$1458_{(4,15,19)}$|123|123|14|
|1457|$1459_{(4,15,20)}$|123|123|14|
|1458|$1460_{(4,15,21)}$|123|123|14|
|1459|$1461_{(4,15,22)}$|123|123|11|
|1460|$1462_{(4,15,23)}$|123|123|17|
|1461|$1463_{(4,15,24)}$|123|123|10|
|1462|$1464_{(4,15,25)}$|123|123|14|
|1463|$1465_{(4,15,26)}$|123|123|14|
|1464|$1466_{(4,15,27)}$|123|123|14|
|1465|$1467_{(4,16,17)}$|123|123|15|
|1466|$1468_{(4,16,18)}$|123|123|15|
|1467|$1469_{(4,16,19)}$|123|123|30|
|1468|$1470_{(4,16,20)}$|123|123|14|
|1469|$1471_{(4,16,21)}$|123|123|14|
|1470|$1472_{(4,16,22)}$|123|123|11|
|1471|$1473_{(4,16,23)}$|123|123|14|
|1472|$1474_{(4,16,24)}$|123|123|14|
|1473|$1475_{(4,16,25)}$|123|123|10|
|1474|$1476_{(4,16,26)}$|123|123|14|
|1475|$1477_{(4,16,27)}$|123|123|14|
|1476|$1478_{(4,17,18)}$|123|123|15|
|1477|$1479_{(4,17,19)}$|123|123|14|
|1478|$1480_{(4,17,20)}$|123|123|14|
|1479|$1481_{(4,17,21)}$|123|123|16|
|1480|$1482_{(4,17,22)}$|123|123|13|
|1481|$1483_{(4,17,23)}$|123|123|14|
|1482|$1484_{(4,17,24)}$|123|123|16|
|1483|$1485_{(4,17,25)}$|123|123|14|
|1484|$1486_{(4,17,26)}$|123|123|15|
|1485|$1487_{(4,17,27)}$|123|123|16|
|1486|$1488_{(4,18,19)}$|123|123|14|
|1487|$1489_{(4,18,20)}$|123|123|31|
|1488|$1490_{(4,18,21)}$|123|123|14|
|1489|$1491_{(4,18,22)}$|123|123|13|
|1490|$1492_{(4,18,23)}$|123|123|14|
|1491|$1493_{(4,18,24)}$|123|123|14|
|1492|$1494_{(4,18,25)}$|123|123|14|
|1493|$1495_{(4,18,26)}$|123|123|14|
|1494|$1496_{(4,18,27)}$|123|123|15|
|1495|$1497_{(4,19,20)}$|123|123|15|
|1496|$1498_{(4,19,21)}$|123|123|15|
|1497|$1499_{(4,19,22)}$|123|123|26|
|1498|$1500_{(4,19,23)}$|123|123|14|
|1499|$1501_{(4,19,24)}$|123|123|14|
|1500|$1502_{(4,19,25)}$|123|123|27|

</details>

<details>
<summary>Groups 1,501–1,650</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1501|$1503_{(4,19,26)}$|123|123|14|
|1502|$1504_{(4,19,27)}$|123|123|14|
|1503|$1505_{(4,20,21)}$|123|123|27|
|1504|$1506_{(4,20,22)}$|123|123|13|
|1505|$1507_{(4,20,23)}$|123|123|15|
|1506|$1508_{(4,20,24)}$|123|123|14|
|1507|$1509_{(4,20,25)}$|123|123|14|
|1508|$1510_{(4,20,26)}$|123|123|15|
|1509|$1511_{(4,20,27)}$|123|123|21|
|1510|$1512_{(4,21,22)}$|123|123|13|
|1511|$1513_{(4,21,23)}$|123|123|14|
|1512|$1514_{(4,21,24)}$|123|123|15|
|1513|$1515_{(4,21,25)}$|123|123|14|
|1514|$1516_{(4,21,26)}$|123|123|14|
|1515|$1517_{(4,21,27)}$|123|123|15|
|1516|$1518_{(4,22,23)}$|123|123|6|
|1517|$1519_{(4,22,24)}$|123|123|6|
|1518|$1520_{(4,22,25)}$|123|123|6|
|1519|$1521_{(4,22,26)}$|123|123|8|
|1520|$1522_{(4,22,27)}$|123|123|8|
|1521|$1523_{(4,23,24)}$|123|123|10|
|1522|$1524_{(4,23,25)}$|123|123|14|
|1523|$1525_{(4,23,26)}$|123|123|15|
|1524|$1526_{(4,23,27)}$|123|123|14|
|1525|$1527_{(4,24,25)}$|123|123|14|
|1526|$1528_{(4,24,26)}$|123|123|14|
|1527|$1529_{(4,24,27)}$|123|123|15|
|1528|$1530_{(4,25,26)}$|123|123|15|
|1529|$1531_{(4,25,27)}$|123|123|15|
|1530|$1532_{(4,26,27)}$|123|123|15|
|1531|$1533_{(5,6,7)}$|123|123|25|
|1532|$1534_{(5,6,8)}$|123|123|5|
|1533|$1535_{(5,6,9)}$|123|123|6|
|1534|$1536_{(5,6,10)}$|123|123|8|
|1535|$1537_{(5,6,11)}$|123|123|8|
|1536|$1538_{(5,6,12)}$|123|123|8|
|1537|$1539_{(5,6,13)}$|123|123|25|
|1538|$1540_{(5,6,14)}$|123|123|5|
|1539|$1541_{(5,6,15)}$|123|123|6|
|1540|$1542_{(5,6,16)}$|123|123|8|
|1541|$1543_{(5,6,17)}$|123|123|8|
|1542|$1544_{(5,6,18)}$|123|123|8|
|1543|$1545_{(5,6,19)}$|123|123|8|
|1544|$1546_{(5,6,20)}$|123|123|8|
|1545|$1547_{(5,6,21)}$|123|123|8|
|1546|$1548_{(5,6,22)}$|123|123|25|
|1547|$1549_{(5,6,23)}$|123|123|5|
|1548|$1550_{(5,6,24)}$|123|123|6|
|1549|$1551_{(5,6,25)}$|123|123|8|
|1550|$1552_{(5,6,26)}$|123|123|8|
|1551|$1553_{(5,6,27)}$|123|123|8|
|1552|$1554_{(5,7,8)}$|123|123|26|
|1553|$1555_{(5,7,9)}$|123|123|40|
|1554|$1557_{(5,7,11)}$|123|123|14|
|1555|$1558_{(5,7,12)}$|123|123|41|
|1556|$1559_{(5,7,13)}$|123|123|14|
|1557|$1560_{(5,7,14)}$|123|123|13|
|1558|$1561_{(5,7,15)}$|123|123|14|
|1559|$1562_{(5,7,16)}$|123|123|15|
|1560|$1563_{(5,7,17)}$|123|123|14|
|1561|$1564_{(5,7,18)}$|123|123|21|
|1562|$1565_{(5,7,19)}$|123|123|14|
|1563|$1566_{(5,7,20)}$|123|123|14|
|1564|$1567_{(5,7,21)}$|123|123|41|
|1565|$1568_{(5,7,22)}$|123|123|14|
|1566|$1569_{(5,7,23)}$|123|123|13|
|1567|$1570_{(5,7,24)}$|123|123|14|
|1568|$1571_{(5,7,25)}$|123|123|15|
|1569|$1572_{(5,7,26)}$|123|123|14|
|1570|$1573_{(5,7,27)}$|123|123|21|
|1571|$1574_{(5,8,9)}$|123|123|6|
|1572|$1575_{(5,8,10)}$|123|123|8|
|1573|$1576_{(5,8,11)}$|123|123|25|
|1574|$1577_{(5,8,12)}$|123|123|8|
|1575|$1578_{(5,8,13)}$|123|123|8|
|1576|$1579_{(5,8,14)}$|123|123|5|
|1577|$1580_{(5,8,15)}$|123|123|8|
|1578|$1581_{(5,8,16)}$|123|123|8|
|1579|$1582_{(5,8,17)}$|123|123|6|
|1580|$1583_{(5,8,18)}$|123|123|8|
|1581|$1584_{(5,8,19)}$|123|123|8|
|1582|$1585_{(5,8,20)}$|123|123|25|
|1583|$1586_{(5,8,21)}$|123|123|8|
|1584|$1587_{(5,8,22)}$|123|123|8|
|1585|$1588_{(5,8,23)}$|123|123|5|
|1586|$1589_{(5,8,24)}$|123|123|8|
|1587|$1590_{(5,8,25)}$|123|123|8|
|1588|$1591_{(5,8,26)}$|123|123|6|
|1589|$1592_{(5,8,27)}$|123|123|8|
|1590|$1593_{(5,9,10)}$|123|123|41|
|1591|$1594_{(5,9,11)}$|123|123|14|
|1592|$1595_{(5,9,12)}$|123|123|31|
|1593|$1596_{(5,9,13)}$|123|123|14|
|1594|$1597_{(5,9,14)}$|123|123|13|
|1595|$1598_{(5,9,15)}$|123|123|14|
|1596|$1599_{(5,9,16)}$|123|123|31|
|1597|$1600_{(5,9,17)}$|123|123|14|
|1598|$1601_{(5,9,18)}$|123|123|15|
|1599|$1602_{(5,9,19)}$|123|123|41|
|1600|$1603_{(5,9,20)}$|123|123|14|
|1601|$1604_{(5,9,21)}$|123|123|31|
|1602|$1605_{(5,9,22)}$|123|123|14|
|1603|$1606_{(5,9,23)}$|123|123|13|
|1604|$1607_{(5,9,24)}$|123|123|14|
|1605|$1608_{(5,9,25)}$|123|123|31|
|1606|$1609_{(5,9,26)}$|123|123|14|
|1607|$1610_{(5,9,27)}$|123|123|15|
|1608|$1611_{(5,10,11)}$|123|123|15|
|1609|$1612_{(5,10,12)}$|123|123|15|
|1610|$1613_{(5,10,13)}$|123|123|15|
|1611|$1614_{(5,10,14)}$|123|123|13|
|1612|$1615_{(5,10,15)}$|123|123|14|
|1613|$1616_{(5,10,16)}$|123|123|15|
|1614|$1617_{(5,10,17)}$|123|123|14|
|1615|$1618_{(5,10,18)}$|123|123|41|
|1616|$1619_{(5,10,19)}$|123|123|15|
|1617|$1620_{(5,10,20)}$|123|123|14|
|1618|$1621_{(5,10,21)}$|123|123|14|
|1619|$1622_{(5,10,22)}$|123|123|14|
|1620|$1623_{(5,10,23)}$|123|123|13|
|1621|$1624_{(5,10,24)}$|123|123|14|
|1622|$1625_{(5,10,25)}$|123|123|14|
|1623|$1626_{(5,10,26)}$|123|123|14|
|1624|$1627_{(5,10,27)}$|123|123|41|
|1625|$1628_{(5,11,12)}$|123|123|15|
|1626|$1629_{(5,11,13)}$|123|123|14|
|1627|$1630_{(5,11,14)}$|123|123|26|
|1628|$1631_{(5,11,15)}$|123|123|14|
|1629|$1632_{(5,11,16)}$|123|123|14|
|1630|$1633_{(5,11,17)}$|123|123|27|
|1631|$1634_{(5,11,18)}$|123|123|14|
|1632|$1635_{(5,11,19)}$|123|123|14|
|1633|$1636_{(5,11,20)}$|123|123|10|
|1634|$1637_{(5,11,21)}$|123|123|14|
|1635|$1638_{(5,11,22)}$|123|123|14|
|1636|$1639_{(5,11,23)}$|123|123|11|
|1637|$1640_{(5,11,24)}$|123|123|14|
|1638|$1641_{(5,11,25)}$|123|123|14|
|1639|$1642_{(5,11,26)}$|123|123|30|
|1640|$1643_{(5,11,27)}$|123|123|14|
|1641|$1644_{(5,12,13)}$|123|123|14|
|1642|$1645_{(5,12,14)}$|123|123|13|
|1643|$1646_{(5,12,15)}$|123|123|15|
|1644|$1647_{(5,12,16)}$|123|123|41|
|1645|$1648_{(5,12,17)}$|123|123|14|
|1646|$1649_{(5,12,18)}$|123|123|38|
|1647|$1650_{(5,12,19)}$|123|123|14|
|1648|$1651_{(5,12,20)}$|123|123|14|
|1649|$1652_{(5,12,21)}$|123|123|15|
|1650|$1653_{(5,12,22)}$|123|123|14|

</details>

<details>
<summary>Groups 1,651–1,800</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1651|$1654_{(5,12,23)}$|123|123|13|
|1652|$1655_{(5,12,24)}$|123|123|14|
|1653|$1656_{(5,12,25)}$|123|123|41|
|1654|$1657_{(5,12,26)}$|123|123|14|
|1655|$1658_{(5,12,27)}$|123|123|21|
|1656|$1659_{(5,13,14)}$|123|123|26|
|1657|$1660_{(5,13,15)}$|123|123|27|
|1658|$1661_{(5,13,16)}$|123|123|15|
|1659|$1662_{(5,13,17)}$|123|123|14|
|1660|$1663_{(5,13,18)}$|123|123|14|
|1661|$1664_{(5,13,19)}$|123|123|14|
|1662|$1665_{(5,13,20)}$|123|123|14|
|1663|$1666_{(5,13,21)}$|123|123|14|
|1664|$1667_{(5,13,22)}$|123|123|10|
|1665|$1668_{(5,13,23)}$|123|123|11|
|1666|$1669_{(5,13,24)}$|123|123|30|
|1667|$1670_{(5,13,25)}$|123|123|14|
|1668|$1671_{(5,13,26)}$|123|123|14|
|1669|$1672_{(5,13,27)}$|123|123|14|
|1670|$1673_{(5,14,15)}$|123|123|6|
|1671|$1674_{(5,14,16)}$|123|123|8|
|1672|$1675_{(5,14,17)}$|123|123|6|
|1673|$1676_{(5,14,18)}$|123|123|8|
|1674|$1677_{(5,14,19)}$|123|123|8|
|1675|$1678_{(5,14,20)}$|123|123|7|
|1676|$1679_{(5,14,21)}$|123|123|8|
|1677|$1680_{(5,14,22)}$|123|123|7|
|1678|$1681_{(5,14,23)}$|12|12|4|
|1679|$1682_{(5,14,24)}$|123|123|7|
|1680|$1683_{(5,14,25)}$|123|123|8|
|1681|$1684_{(5,14,26)}$|123|123|7|
|1682|$1685_{(5,14,27)}$|123|123|8|
|1683|$1686_{(5,15,16)}$|123|123|14|
|1684|$1687_{(5,15,17)}$|123|123|14|
|1685|$1688_{(5,15,18)}$|123|123|15|
|1686|$1689_{(5,15,19)}$|123|123|14|
|1687|$1690_{(5,15,20)}$|123|123|14|
|1688|$1691_{(5,15,21)}$|123|123|14|
|1689|$1692_{(5,15,22)}$|123|123|30|
|1690|$1693_{(5,15,23)}$|123|123|11|
|1691|$1694_{(5,15,24)}$|123|123|10|
|1692|$1695_{(5,15,25)}$|123|123|14|
|1693|$1696_{(5,15,26)}$|123|123|14|
|1694|$1697_{(5,15,27)}$|123|123|14|
|1695|$1698_{(5,16,17)}$|123|123|15|
|1696|$1699_{(5,16,18)}$|123|123|38|
|1697|$1700_{(5,16,19)}$|123|123|14|
|1698|$1701_{(5,16,20)}$|123|123|14|
|1699|$1702_{(5,16,21)}$|123|123|41|
|1700|$1703_{(5,16,22)}$|123|123|14|
|1701|$1704_{(5,16,23)}$|123|123|13|
|1702|$1705_{(5,16,24)}$|123|123|14|
|1703|$1706_{(5,16,25)}$|123|123|15|
|1704|$1707_{(5,16,26)}$|123|123|14|
|1705|$1708_{(5,16,27)}$|123|123|21|
|1706|$1709_{(5,17,18)}$|123|123|15|
|1707|$1710_{(5,17,19)}$|123|123|14|
|1708|$1711_{(5,17,20)}$|123|123|30|
|1709|$1712_{(5,17,21)}$|123|123|14|
|1710|$1713_{(5,17,22)}$|123|123|14|
|1711|$1714_{(5,17,23)}$|123|123|11|
|1712|$1715_{(5,17,24)}$|123|123|14|
|1713|$1716_{(5,17,25)}$|123|123|14|
|1714|$1717_{(5,17,26)}$|123|123|10|
|1715|$1718_{(5,17,27)}$|123|123|14|
|1716|$1719_{(5,18,19)}$|123|123|41|
|1717|$1720_{(5,18,20)}$|123|123|14|
|1718|$1721_{(5,18,21)}$|123|123|31|
|1719|$1722_{(5,18,22)}$|123|123|14|
|1720|$1723_{(5,18,23)}$|123|123|13|
|1721|$1724_{(5,18,24)}$|123|123|14|
|1722|$1725_{(5,18,25)}$|123|123|31|
|1723|$1726_{(5,18,26)}$|123|123|14|
|1724|$1727_{(5,18,27)}$|123|123|15|
|1725|$1728_{(5,19,20)}$|123|123|15|
|1726|$1729_{(5,19,21)}$|123|123|15|
|1727|$1730_{(5,19,22)}$|123|123|15|
|1728|$1731_{(5,19,23)}$|123|123|13|
|1729|$1732_{(5,19,24)}$|123|123|14|
|1730|$1733_{(5,19,25)}$|123|123|15|
|1731|$1734_{(5,19,26)}$|123|123|14|
|1732|$1735_{(5,19,27)}$|123|123|41|
|1733|$1736_{(5,20,21)}$|123|123|15|
|1734|$1737_{(5,20,22)}$|123|123|14|
|1735|$1738_{(5,20,23)}$|123|123|26|
|1736|$1739_{(5,20,24)}$|123|123|14|
|1737|$1740_{(5,20,25)}$|123|123|14|
|1738|$1741_{(5,20,26)}$|123|123|27|
|1739|$1742_{(5,20,27)}$|123|123|14|
|1740|$1743_{(5,21,22)}$|123|123|14|
|1741|$1744_{(5,21,23)}$|123|123|13|
|1742|$1745_{(5,21,24)}$|123|123|15|
|1743|$1746_{(5,21,25)}$|123|123|41|
|1744|$1747_{(5,21,26)}$|123|123|14|
|1745|$1748_{(5,21,27)}$|123|123|38|
|1746|$1749_{(5,22,23)}$|123|123|26|
|1747|$1750_{(5,22,24)}$|123|123|27|
|1748|$1751_{(5,22,25)}$|123|123|15|
|1749|$1752_{(5,22,26)}$|123|123|14|
|1750|$1753_{(5,22,27)}$|123|123|14|
|1751|$1754_{(5,23,24)}$|123|123|6|
|1752|$1755_{(5,23,25)}$|123|123|8|
|1753|$1756_{(5,23,26)}$|123|123|6|
|1754|$1757_{(5,23,27)}$|123|123|8|
|1755|$1758_{(5,24,25)}$|123|123|14|
|1756|$1759_{(5,24,26)}$|123|123|14|
|1757|$1760_{(5,24,27)}$|123|123|15|
|1758|$1761_{(5,25,26)}$|123|123|15|
|1759|$1762_{(5,25,27)}$|123|123|38|
|1760|$1763_{(5,26,27)}$|123|123|15|
|1761|$1764_{(6,7,8)}$|123|123|34|
|1762|$1765_{(6,7,9)}$|123|123|26|
|1763|$1766_{(6,7,10)}$|123|123|14|
|1764|$1767_{(6,7,11)}$|123|123|14|
|1765|$1768_{(6,7,12)}$|123|123|14|
|1766|$1769_{(6,7,13)}$|123|123|14|
|1767|$1770_{(6,7,14)}$|123|123|14|
|1768|$1771_{(6,7,15)}$|123|123|13|
|1769|$1772_{(6,7,16)}$|123|123|15|
|1770|$1773_{(6,7,17)}$|123|123|14|
|1771|$1774_{(6,7,18)}$|123|123|14|
|1772|$1775_{(6,7,19)}$|123|123|14|
|1773|$1776_{(6,7,20)}$|123|123|14|
|1774|$1777_{(6,7,21)}$|123|123|14|
|1775|$1778_{(6,7,22)}$|123|123|14|
|1776|$1779_{(6,7,23)}$|123|123|14|
|1777|$1780_{(6,7,24)}$|123|123|13|
|1778|$1781_{(6,7,25)}$|123|123|15|
|1779|$1782_{(6,7,26)}$|123|123|14|
|1780|$1783_{(6,7,27)}$|123|123|14|
|1781|$1784_{(6,8,9)}$|123|123|36|
|1782|$1785_{(6,8,10)}$|123|123|14|
|1783|$1786_{(6,8,11)}$|123|123|14|
|1784|$1787_{(6,8,12)}$|12|12|19|
|1785|$1788_{(6,8,13)}$|123|123|14|
|1786|$1790_{(6,8,15)}$|123|123|13|
|1787|$1792_{(6,8,17)}$|123|123|15|
|1788|$1793_{(6,8,18)}$|123|123|21|
|1789|$1794_{(6,8,19)}$|123|123|14|
|1790|$1796_{(6,8,21)}$|123|123|14|
|1791|$1798_{(6,8,23)}$|123|123|14|
|1792|$1799_{(6,8,24)}$|123|123|13|
|1793|$1800_{(6,8,25)}$|123|123|14|
|1794|$1801_{(6,8,26)}$|123|123|15|
|1795|$1802_{(6,8,27)}$|123|123|21|
|1796|$1803_{(6,9,10)}$|123|123|8|
|1797|$1804_{(6,9,11)}$|123|123|8|
|1798|$1805_{(6,9,12)}$|123|123|25|
|1799|$1806_{(6,9,13)}$|123|123|8|
|1800|$1807_{(6,9,14)}$|123|123|8|

</details>

<details>
<summary>Groups 1,801–1,950</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1801|$1808_{(6,9,15)}$|123|123|5|
|1802|$1809_{(6,9,16)}$|123|123|8|
|1803|$1810_{(6,9,17)}$|123|123|37|
|1804|$1811_{(6,9,18)}$|123|123|6|
|1805|$1812_{(6,9,19)}$|123|123|8|
|1806|$1813_{(6,9,20)}$|123|123|8|
|1807|$1814_{(6,9,21)}$|123|123|25|
|1808|$1815_{(6,9,22)}$|123|123|8|
|1809|$1816_{(6,9,23)}$|123|123|8|
|1810|$1817_{(6,9,24)}$|123|123|5|
|1811|$1818_{(6,9,25)}$|123|123|8|
|1812|$1819_{(6,9,26)}$|123|123|37|
|1813|$1820_{(6,9,27)}$|123|123|6|
|1814|$1821_{(6,10,11)}$|123|123|15|
|1815|$1822_{(6,10,12)}$|123|123|15|
|1816|$1823_{(6,10,13)}$|123|123|15|
|1817|$1824_{(6,10,14)}$|123|123|14|
|1818|$1825_{(6,10,15)}$|123|123|13|
|1819|$1826_{(6,10,16)}$|123|123|15|
|1820|$1827_{(6,10,17)}$|123|123|14|
|1821|$1828_{(6,10,18)}$|123|123|14|
|1822|$1829_{(6,10,19)}$|123|123|15|
|1823|$1830_{(6,10,20)}$|123|123|14|
|1824|$1831_{(6,10,21)}$|123|123|14|
|1825|$1832_{(6,10,22)}$|123|123|14|
|1826|$1833_{(6,10,23)}$|123|123|14|
|1827|$1834_{(6,10,24)}$|123|123|13|
|1828|$1835_{(6,10,25)}$|123|123|14|
|1829|$1836_{(6,10,26)}$|123|123|14|
|1830|$1837_{(6,10,27)}$|123|123|14|
|1831|$1838_{(6,11,12)}$|123|123|15|
|1832|$1839_{(6,11,13)}$|123|123|14|
|1833|$1840_{(6,11,14)}$|123|123|15|
|1834|$1841_{(6,11,15)}$|123|123|13|
|1835|$1842_{(6,11,16)}$|123|123|14|
|1836|$1843_{(6,11,17)}$|123|123|15|
|1837|$1844_{(6,11,18)}$|123|123|14|
|1838|$1845_{(6,11,19)}$|123|123|16|
|1839|$1846_{(6,11,20)}$|123|123|15|
|1840|$1847_{(6,11,21)}$|123|123|14|
|1841|$1848_{(6,11,22)}$|123|123|16|
|1842|$1849_{(6,11,23)}$|123|123|14|
|1843|$1850_{(6,11,24)}$|123|123|13|
|1844|$1851_{(6,11,25)}$|123|123|16|
|1845|$1852_{(6,11,26)}$|123|123|14|
|1846|$1853_{(6,11,27)}$|123|123|14|
|1847|$1854_{(6,12,13)}$|123|123|14|
|1848|$1856_{(6,12,15)}$|123|123|26|
|1849|$1858_{(6,12,17)}$|123|123|14|
|1850|$1859_{(6,12,18)}$|123|123|27|
|1851|$1860_{(6,12,19)}$|123|123|14|
|1852|$1862_{(6,12,21)}$|123|123|10|
|1853|$1864_{(6,12,23)}$|123|123|14|
|1854|$1865_{(6,12,24)}$|123|123|11|
|1855|$1866_{(6,12,25)}$|123|123|14|
|1856|$1867_{(6,12,26)}$|123|123|14|
|1857|$1868_{(6,12,27)}$|123|123|30|
|1858|$1869_{(6,13,14)}$|123|123|34|
|1859|$1870_{(6,13,15)}$|123|123|26|
|1860|$1871_{(6,13,16)}$|123|123|15|
|1861|$1872_{(6,13,17)}$|123|123|14|
|1862|$1873_{(6,13,18)}$|123|123|14|
|1863|$1874_{(6,13,19)}$|123|123|14|
|1864|$1875_{(6,13,20)}$|123|123|14|
|1865|$1876_{(6,13,21)}$|123|123|14|
|1866|$1877_{(6,13,22)}$|123|123|10|
|1867|$1878_{(6,13,23)}$|123|123|17|
|1868|$1879_{(6,13,24)}$|123|123|11|
|1869|$1880_{(6,13,25)}$|123|123|14|
|1870|$1881_{(6,13,26)}$|123|123|14|
|1871|$1882_{(6,13,27)}$|123|123|14|
|1872|$1883_{(6,14,15)}$|123|123|26|
|1873|$1885_{(6,14,17)}$|123|123|15|
|1874|$1886_{(6,14,18)}$|123|123|14|
|1875|$1887_{(6,14,19)}$|123|123|16|
|1876|$1889_{(6,14,21)}$|123|123|14|
|1877|$1890_{(6,14,22)}$|12|12|12|
|1878|$1891_{(6,14,23)}$|123|123|10|
|1879|$1892_{(6,14,24)}$|123|123|11|
|1880|$1893_{(6,14,25)}$|123|123|16|
|1881|$1894_{(6,14,26)}$|123|123|14|
|1882|$1895_{(6,14,27)}$|123|123|14|
|1883|$1896_{(6,15,16)}$|123|123|8|
|1884|$1897_{(6,15,17)}$|123|123|8|
|1885|$1898_{(6,15,18)}$|123|123|6|
|1886|$1899_{(6,15,19)}$|123|123|8|
|1887|$1900_{(6,15,20)}$|123|123|8|
|1888|$1901_{(6,15,21)}$|123|123|7|
|1889|$1902_{(6,15,22)}$|123|123|7|
|1890|$1903_{(6,15,23)}$|123|123|7|
|1891|$1904_{(6,15,24)}$|12|12|4|
|1892|$1905_{(6,15,25)}$|123|123|8|
|1893|$1906_{(6,15,26)}$|123|123|8|
|1894|$1907_{(6,15,27)}$|123|123|7|
|1895|$1908_{(6,16,17)}$|123|123|15|
|1896|$1909_{(6,16,18)}$|123|123|15|
|1897|$1910_{(6,16,19)}$|123|123|14|
|1898|$1912_{(6,16,21)}$|123|123|14|
|1899|$1914_{(6,16,23)}$|123|123|14|
|1900|$1915_{(6,16,24)}$|123|123|13|
|1901|$1916_{(6,16,25)}$|123|123|15|
|1902|$1917_{(6,16,26)}$|123|123|14|
|1903|$1918_{(6,16,27)}$|123|123|14|
|1904|$1919_{(6,17,18)}$|123|123|38|
|1905|$1920_{(6,17,19)}$|123|123|16|
|1906|$1921_{(6,17,20)}$|123|123|14|
|1907|$1922_{(6,17,21)}$|123|123|14|
|1908|$1923_{(6,17,22)}$|123|123|16|
|1909|$1924_{(6,17,23)}$|123|123|14|
|1910|$1925_{(6,17,24)}$|123|123|13|
|1911|$1926_{(6,17,25)}$|123|123|16|
|1912|$1927_{(6,17,26)}$|123|123|15|
|1913|$1928_{(6,17,27)}$|123|123|21|
|1914|$1929_{(6,18,19)}$|123|123|14|
|1915|$1930_{(6,18,20)}$|123|123|14|
|1916|$1931_{(6,18,21)}$|123|123|30|
|1917|$1932_{(6,18,22)}$|123|123|14|
|1918|$1933_{(6,18,23)}$|123|123|14|
|1919|$1934_{(6,18,24)}$|123|123|11|
|1920|$1935_{(6,18,25)}$|123|123|14|
|1921|$1936_{(6,18,26)}$|123|123|31|
|1922|$1937_{(6,18,27)}$|123|123|10|
|1923|$1938_{(6,19,20)}$|123|123|15|
|1924|$1939_{(6,19,21)}$|123|123|15|
|1925|$1940_{(6,19,22)}$|123|123|15|
|1926|$1941_{(6,19,23)}$|123|123|14|
|1927|$1942_{(6,19,24)}$|123|123|13|
|1928|$1943_{(6,19,25)}$|123|123|15|
|1929|$1944_{(6,19,26)}$|123|123|14|
|1930|$1945_{(6,19,27)}$|123|123|14|
|1931|$1946_{(6,20,21)}$|123|123|15|
|1932|$1948_{(6,20,23)}$|123|123|15|
|1933|$1949_{(6,20,24)}$|123|123|13|
|1934|$1950_{(6,20,25)}$|123|123|14|
|1935|$1951_{(6,20,26)}$|123|123|15|
|1936|$1952_{(6,20,27)}$|123|123|14|
|1937|$1953_{(6,21,22)}$|123|123|14|
|1938|$1954_{(6,21,23)}$|123|123|14|
|1939|$1955_{(6,21,24)}$|123|123|26|
|1940|$1956_{(6,21,25)}$|123|123|14|
|1941|$1957_{(6,21,26)}$|123|123|14|
|1942|$1958_{(6,21,27)}$|123|123|27|
|1943|$1959_{(6,22,23)}$|123|123|34|
|1944|$1960_{(6,22,24)}$|123|123|26|
|1945|$1961_{(6,22,25)}$|123|123|15|
|1946|$1962_{(6,22,26)}$|123|123|14|
|1947|$1963_{(6,22,27)}$|123|123|14|
|1948|$1964_{(6,23,24)}$|123|123|26|
|1949|$1965_{(6,23,25)}$|123|123|14|
|1950|$1966_{(6,23,26)}$|123|123|15|

</details>

<details>
<summary>Groups 1,951–2,100</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|1951|$1967_{(6,23,27)}$|123|123|14|
|1952|$1968_{(6,24,25)}$|123|123|8|
|1953|$1969_{(6,24,26)}$|123|123|8|
|1954|$1970_{(6,24,27)}$|123|123|6|
|1955|$1971_{(6,25,26)}$|123|123|15|
|1956|$1972_{(6,25,27)}$|123|123|15|
|1957|$1973_{(6,26,27)}$|123|123|38|
|1958|$1974_{(7,8,9)}$|12|13|4|
|1959|$1975_{(7,8,10)}$|123|123|8|
|1960|$1976_{(7,8,11)}$|123|123|8|
|1961|$1977_{(7,8,12)}$|123|123|8|
|1962|$1978_{(7,8,13)}$|123|123|8|
|1963|$1979_{(7,8,14)}$|123|123|8|
|1964|$1980_{(7,8,15)}$|123|123|8|
|1965|$1981_{(7,8,16)}$|123|123|5|
|1966|$1982_{(7,8,17)}$|123|123|6|
|1967|$1983_{(7,8,18)}$|123|123|7|
|1968|$1984_{(7,8,19)}$|123|123|8|
|1969|$1985_{(7,8,20)}$|123|123|8|
|1970|$1986_{(7,8,21)}$|123|123|8|
|1971|$1987_{(7,8,22)}$|123|123|8|
|1972|$1988_{(7,8,23)}$|123|123|8|
|1973|$1989_{(7,8,24)}$|123|123|8|
|1974|$1990_{(7,8,25)}$|123|123|5|
|1975|$1991_{(7,8,26)}$|123|123|6|
|1976|$1992_{(7,8,27)}$|123|123|7|
|1977|$1993_{(7,9,10)}$|123|123|8|
|1978|$1994_{(7,9,11)}$|123|123|8|
|1979|$1995_{(7,9,12)}$|123|123|37|
|1980|$1996_{(7,9,13)}$|123|123|8|
|1981|$1997_{(7,9,14)}$|123|123|37|
|1982|$1998_{(7,9,15)}$|123|123|8|
|1983|$1999_{(7,9,16)}$|123|123|5|
|1984|$2000_{(7,9,17)}$|123|123|9|
|1985|$2001_{(7,9,18)}$|123|123|6|
|1986|$2002_{(7,9,19)}$|123|123|8|
|1987|$2003_{(7,9,20)}$|123|123|8|
|1988|$2004_{(7,9,21)}$|123|123|37|
|1989|$2005_{(7,9,22)}$|123|123|8|
|1990|$2006_{(7,9,23)}$|123|123|37|
|1991|$2007_{(7,9,24)}$|123|123|8|
|1992|$2008_{(7,9,25)}$|123|123|5|
|1993|$2009_{(7,9,26)}$|123|123|9|
|1994|$2010_{(7,9,27)}$|123|123|6|
|1995|$2011_{(7,10,11)}$|123|123|15|
|1996|$2012_{(7,10,12)}$|123|123|15|
|1997|$2013_{(7,10,13)}$|123|123|34|
|1998|$2014_{(7,10,14)}$|123|123|14|
|1999|$2015_{(7,10,15)}$|123|123|14|
|2000|$2016_{(7,10,16)}$|123|123|26|
|2001|$2017_{(7,10,17)}$|123|123|14|
|2002|$2018_{(7,10,18)}$|123|123|14|
|2003|$2019_{(7,10,19)}$|123|123|10|
|2004|$2020_{(7,10,20)}$|123|123|14|
|2005|$2021_{(7,10,21)}$|123|123|14|
|2006|$2022_{(7,10,22)}$|123|123|17|
|2007|$2023_{(7,10,23)}$|123|123|14|
|2008|$2024_{(7,10,24)}$|123|123|14|
|2009|$2025_{(7,10,25)}$|123|123|11|
|2010|$2026_{(7,10,26)}$|123|123|14|
|2011|$2027_{(7,10,27)}$|123|123|14|
|2012|$2028_{(7,11,12)}$|123|123|15|
|2013|$2029_{(7,11,13)}$|123|123|14|
|2014|$2030_{(7,11,14)}$|123|123|15|
|2015|$2031_{(7,11,15)}$|123|123|14|
|2016|$2032_{(7,11,16)}$|123|123|13|
|2017|$2033_{(7,11,17)}$|123|123|15|
|2018|$2034_{(7,11,18)}$|123|123|14|
|2019|$2035_{(7,11,19)}$|123|123|14|
|2020|$2036_{(7,11,20)}$|123|123|15|
|2021|$2037_{(7,11,21)}$|123|123|16|
|2022|$2038_{(7,11,22)}$|123|123|14|
|2023|$2039_{(7,11,23)}$|123|123|14|
|2024|$2040_{(7,11,24)}$|123|123|16|
|2025|$2041_{(7,11,25)}$|123|123|13|
|2026|$2042_{(7,11,26)}$|123|123|14|
|2027|$2043_{(7,11,27)}$|123|123|16|
|2028|$2044_{(7,12,13)}$|123|123|14|
|2029|$2045_{(7,12,14)}$|123|123|18|
|2030|$2046_{(7,12,15)}$|123|123|15|
|2031|$2047_{(7,12,16)}$|123|123|13|
|2032|$2048_{(7,12,17)}$|123|123|14|
|2033|$2049_{(7,12,18)}$|123|123|38|
|2034|$2050_{(7,12,19)}$|123|123|14|
|2035|$2051_{(7,12,20)}$|123|123|14|
|2036|$2052_{(7,12,21)}$|123|123|15|
|2037|$2053_{(7,12,22)}$|123|123|14|
|2038|$2054_{(7,12,23)}$|123|123|18|
|2039|$2055_{(7,12,24)}$|123|123|14|
|2040|$2056_{(7,12,25)}$|123|123|13|
|2041|$2057_{(7,12,26)}$|123|123|14|
|2042|$2058_{(7,12,27)}$|123|123|21|
|2043|$2059_{(7,13,14)}$|123|123|15|
|2044|$2060_{(7,13,15)}$|123|123|15|
|2045|$2061_{(7,13,16)}$|123|123|26|
|2046|$2062_{(7,13,17)}$|123|123|14|
|2047|$2063_{(7,13,18)}$|123|123|14|
|2048|$2064_{(7,13,19)}$|12|12|12|
|2049|$2065_{(7,13,20)}$|123|123|16|
|2050|$2066_{(7,13,21)}$|123|123|16|
|2051|$2067_{(7,13,22)}$|123|123|10|
|2052|$2068_{(7,13,23)}$|123|123|14|
|2053|$2069_{(7,13,24)}$|123|123|14|
|2054|$2070_{(7,13,25)}$|123|123|11|
|2055|$2071_{(7,13,26)}$|123|123|14|
|2056|$2072_{(7,13,27)}$|123|123|14|
|2057|$2073_{(7,14,15)}$|123|123|15|
|2058|$2074_{(7,14,16)}$|123|123|13|
|2059|$2075_{(7,14,17)}$|123|123|15|
|2060|$2076_{(7,14,18)}$|123|123|21|
|2061|$2077_{(7,14,19)}$|123|123|16|
|2062|$2078_{(7,14,20)}$|123|123|16|
|2063|$2079_{(7,14,21)}$|12|12|12|
|2064|$2080_{(7,14,22)}$|123|123|14|
|2065|$2081_{(7,14,23)}$|123|123|15|
|2066|$2082_{(7,14,24)}$|123|123|16|
|2067|$2083_{(7,14,25)}$|123|123|13|
|2068|$2084_{(7,14,26)}$|123|123|14|
|2069|$2085_{(7,14,27)}$|123|123|22|
|2070|$2086_{(7,15,16)}$|123|123|13|
|2071|$2087_{(7,15,17)}$|123|123|14|
|2072|$2088_{(7,15,18)}$|123|123|15|
|2073|$2089_{(7,15,19)}$|123|123|16|
|2074|$2090_{(7,15,20)}$|123|123|16|
|2075|$2091_{(7,15,21)}$|123|123|16|
|2076|$2092_{(7,15,22)}$|123|123|14|
|2077|$2093_{(7,15,23)}$|123|123|14|
|2078|$2094_{(7,15,24)}$|123|123|15|
|2079|$2095_{(7,15,25)}$|123|123|13|
|2080|$2096_{(7,15,26)}$|123|123|14|
|2081|$2097_{(7,15,27)}$|123|123|14|
|2082|$2098_{(7,16,17)}$|123|123|6|
|2083|$2099_{(7,16,18)}$|123|123|6|
|2084|$2100_{(7,16,19)}$|123|123|7|
|2085|$2101_{(7,16,20)}$|123|123|8|
|2086|$2102_{(7,16,21)}$|123|123|8|
|2087|$2103_{(7,16,22)}$|123|123|7|
|2088|$2104_{(7,16,23)}$|123|123|8|
|2089|$2105_{(7,16,24)}$|123|123|8|
|2090|$2106_{(7,16,25)}$|12|12|4|
|2091|$2107_{(7,16,26)}$|123|123|7|
|2092|$2108_{(7,16,27)}$|123|123|7|
|2093|$2109_{(7,17,18)}$|123|123|10|
|2094|$2110_{(7,17,19)}$|123|123|14|
|2095|$2111_{(7,17,20)}$|123|123|14|
|2096|$2112_{(7,17,21)}$|123|123|16|
|2097|$2113_{(7,17,22)}$|123|123|14|
|2098|$2114_{(7,17,23)}$|123|123|14|
|2099|$2115_{(7,17,24)}$|123|123|16|
|2100|$2116_{(7,17,25)}$|123|123|11|

</details>

<details>
<summary>Groups 2,101–2,250</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2101|$2117_{(7,17,26)}$|123|123|10|
|2102|$2118_{(7,17,27)}$|12|12|12|
|2103|$2119_{(7,18,19)}$|123|123|14|
|2104|$2120_{(7,18,20)}$|123|123|14|
|2105|$2121_{(7,18,21)}$|123|123|31|
|2106|$2122_{(7,18,22)}$|123|123|14|
|2107|$2123_{(7,18,23)}$|123|123|31|
|2108|$2124_{(7,18,24)}$|123|123|14|
|2109|$2125_{(7,18,25)}$|123|123|11|
|2110|$2126_{(7,18,26)}$|123|123|17|
|2111|$2127_{(7,18,27)}$|123|123|10|
|2112|$2128_{(7,19,20)}$|123|123|15|
|2113|$2129_{(7,19,21)}$|123|123|15|
|2114|$2130_{(7,19,22)}$|123|123|34|
|2115|$2131_{(7,19,23)}$|123|123|14|
|2116|$2132_{(7,19,24)}$|123|123|14|
|2117|$2133_{(7,19,25)}$|123|123|26|
|2118|$2134_{(7,19,26)}$|123|123|14|
|2119|$2135_{(7,19,27)}$|123|123|14|
|2120|$2136_{(7,20,21)}$|123|123|15|
|2121|$2137_{(7,20,22)}$|123|123|14|
|2122|$2138_{(7,20,23)}$|123|123|15|
|2123|$2139_{(7,20,24)}$|123|123|14|
|2124|$2140_{(7,20,25)}$|123|123|13|
|2125|$2141_{(7,20,26)}$|123|123|15|
|2126|$2142_{(7,20,27)}$|123|123|14|
|2127|$2143_{(7,21,22)}$|123|123|14|
|2128|$2144_{(7,21,23)}$|123|123|18|
|2129|$2145_{(7,21,24)}$|123|123|15|
|2130|$2146_{(7,21,25)}$|123|123|13|
|2131|$2147_{(7,21,26)}$|123|123|14|
|2132|$2148_{(7,21,27)}$|123|123|38|
|2133|$2149_{(7,22,23)}$|123|123|15|
|2134|$2150_{(7,22,24)}$|123|123|15|
|2135|$2151_{(7,22,25)}$|123|123|26|
|2136|$2152_{(7,22,26)}$|123|123|14|
|2137|$2153_{(7,22,27)}$|123|123|14|
|2138|$2154_{(7,23,24)}$|123|123|15|
|2139|$2155_{(7,23,25)}$|123|123|13|
|2140|$2156_{(7,23,26)}$|123|123|15|
|2141|$2157_{(7,23,27)}$|123|123|21|
|2142|$2158_{(7,24,25)}$|123|123|13|
|2143|$2159_{(7,24,26)}$|123|123|14|
|2144|$2160_{(7,24,27)}$|123|123|15|
|2145|$2161_{(7,25,26)}$|123|123|6|
|2146|$2162_{(7,25,27)}$|123|123|6|
|2147|$2163_{(7,26,27)}$|123|123|10|
|2148|$2164_{(8,9,10)}$|123|123|8|
|2149|$2165_{(8,9,11)}$|123|123|8|
|2150|$2166_{(8,9,12)}$|123|123|8|
|2151|$2167_{(8,9,13)}$|123|123|8|
|2152|$2168_{(8,9,14)}$|123|123|8|
|2153|$2169_{(8,9,15)}$|123|123|37|
|2154|$2170_{(8,9,16)}$|123|123|25|
|2155|$2171_{(8,9,17)}$|123|123|5|
|2156|$2172_{(8,9,18)}$|123|123|6|
|2157|$2173_{(8,9,19)}$|123|123|8|
|2158|$2174_{(8,9,20)}$|123|123|8|
|2159|$2175_{(8,9,21)}$|123|123|8|
|2160|$2176_{(8,9,22)}$|123|123|8|
|2161|$2177_{(8,9,23)}$|123|123|8|
|2162|$2178_{(8,9,24)}$|123|123|37|
|2163|$2179_{(8,9,25)}$|123|123|25|
|2164|$2180_{(8,9,26)}$|123|123|5|
|2165|$2181_{(8,9,27)}$|123|123|6|
|2166|$2182_{(8,10,11)}$|123|123|15|
|2167|$2183_{(8,10,12)}$|123|123|15|
|2168|$2184_{(8,10,13)}$|123|123|15|
|2169|$2185_{(8,10,14)}$|123|123|14|
|2170|$2186_{(8,10,15)}$|123|123|14|
|2171|$2187_{(8,10,16)}$|123|123|15|
|2172|$2188_{(8,10,17)}$|123|123|13|
|2173|$2189_{(8,10,18)}$|123|123|14|
|2174|$2190_{(8,10,19)}$|123|123|15|
|2175|$2191_{(8,10,20)}$|123|123|14|
|2176|$2192_{(8,10,21)}$|123|123|14|
|2177|$2193_{(8,10,22)}$|123|123|14|
|2178|$2194_{(8,10,23)}$|123|123|14|
|2179|$2195_{(8,10,24)}$|123|123|14|
|2180|$2196_{(8,10,25)}$|123|123|14|
|2181|$2197_{(8,10,26)}$|123|123|13|
|2182|$2198_{(8,10,27)}$|123|123|14|
|2183|$2199_{(8,11,12)}$|123|123|15|
|2184|$2200_{(8,11,13)}$|123|123|14|
|2185|$2201_{(8,11,14)}$|123|123|34|
|2186|$2202_{(8,11,15)}$|123|123|14|
|2187|$2203_{(8,11,16)}$|123|123|14|
|2188|$2204_{(8,11,17)}$|123|123|26|
|2189|$2205_{(8,11,18)}$|123|123|14|
|2190|$2206_{(8,11,19)}$|123|123|14|
|2191|$2207_{(8,11,20)}$|123|123|10|
|2192|$2208_{(8,11,21)}$|123|123|14|
|2193|$2209_{(8,11,22)}$|123|123|14|
|2194|$2210_{(8,11,23)}$|123|123|17|
|2195|$2211_{(8,11,24)}$|123|123|14|
|2196|$2212_{(8,11,25)}$|123|123|14|
|2197|$2213_{(8,11,26)}$|123|123|11|
|2198|$2214_{(8,11,27)}$|123|123|14|
|2199|$2215_{(8,12,13)}$|123|123|14|
|2200|$2217_{(8,12,15)}$|123|123|15|
|2201|$2219_{(8,12,17)}$|123|123|13|
|2202|$2220_{(8,12,18)}$|123|123|15|
|2203|$2221_{(8,12,19)}$|123|123|14|
|2204|$2223_{(8,12,21)}$|123|123|15|
|2205|$2225_{(8,12,23)}$|123|123|14|
|2206|$2226_{(8,12,24)}$|123|123|14|
|2207|$2227_{(8,12,25)}$|123|123|14|
|2208|$2228_{(8,12,26)}$|123|123|13|
|2209|$2229_{(8,12,27)}$|123|123|14|
|2210|$2230_{(8,13,14)}$|123|123|15|
|2211|$2231_{(8,13,15)}$|123|123|15|
|2212|$2232_{(8,13,16)}$|123|123|15|
|2213|$2233_{(8,13,17)}$|123|123|13|
|2214|$2234_{(8,13,18)}$|123|123|14|
|2215|$2235_{(8,13,19)}$|123|123|16|
|2216|$2236_{(8,13,20)}$|123|123|16|
|2217|$2237_{(8,13,21)}$|123|123|16|
|2218|$2238_{(8,13,22)}$|123|123|15|
|2219|$2239_{(8,13,23)}$|123|123|14|
|2220|$2240_{(8,13,24)}$|123|123|14|
|2221|$2241_{(8,13,25)}$|123|123|14|
|2222|$2242_{(8,13,26)}$|123|123|13|
|2223|$2243_{(8,13,27)}$|123|123|14|
|2224|$2244_{(8,14,15)}$|123|123|15|
|2225|$2246_{(8,14,17)}$|123|123|26|
|2226|$2247_{(8,14,18)}$|123|123|14|
|2227|$2248_{(8,14,19)}$|123|123|16|
|2228|$2249_{(8,14,20)}$|12|12|12|
|2229|$2250_{(8,14,21)}$|123|123|16|
|2230|$2252_{(8,14,23)}$|123|123|10|
|2231|$2253_{(8,14,24)}$|123|123|14|
|2232|$2254_{(8,14,25)}$|123|123|14|
|2233|$2255_{(8,14,26)}$|123|123|11|
|2234|$2256_{(8,14,27)}$|123|123|14|
|2235|$2257_{(8,15,16)}$|123|123|14|
|2236|$2258_{(8,15,17)}$|123|123|13|
|2237|$2259_{(8,15,18)}$|123|123|38|
|2238|$2260_{(8,15,19)}$|123|123|16|
|2239|$2261_{(8,15,20)}$|123|123|16|
|2240|$2262_{(8,15,21)}$|123|123|16|
|2241|$2263_{(8,15,22)}$|123|123|14|
|2242|$2264_{(8,15,23)}$|123|123|14|
|2243|$2265_{(8,15,24)}$|123|123|15|
|2244|$2266_{(8,15,25)}$|123|123|14|
|2245|$2267_{(8,15,26)}$|123|123|13|
|2246|$2268_{(8,15,27)}$|123|123|21|
|2247|$2269_{(8,16,17)}$|123|123|26|
|2248|$2270_{(8,16,18)}$|123|123|27|
|2249|$2271_{(8,16,19)}$|123|123|14|
|2250|$2273_{(8,16,21)}$|123|123|14|

</details>

<details>
<summary>Groups 2,251–2,400</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2251|$2275_{(8,16,23)}$|123|123|14|
|2252|$2276_{(8,16,24)}$|123|123|14|
|2253|$2277_{(8,16,25)}$|123|123|10|
|2254|$2278_{(8,16,26)}$|123|123|11|
|2255|$2279_{(8,16,27)}$|123|123|30|
|2256|$2280_{(8,17,18)}$|123|123|6|
|2257|$2281_{(8,17,19)}$|123|123|8|
|2258|$2282_{(8,17,20)}$|123|123|7|
|2259|$2283_{(8,17,21)}$|123|123|8|
|2260|$2284_{(8,17,22)}$|123|123|8|
|2261|$2285_{(8,17,23)}$|123|123|7|
|2262|$2286_{(8,17,24)}$|123|123|8|
|2263|$2287_{(8,17,25)}$|123|123|7|
|2264|$2288_{(8,17,26)}$|12|12|4|
|2265|$2289_{(8,17,27)}$|123|123|7|
|2266|$2290_{(8,18,19)}$|123|123|14|
|2267|$2291_{(8,18,20)}$|123|123|14|
|2268|$2292_{(8,18,21)}$|123|123|14|
|2269|$2293_{(8,18,22)}$|123|123|14|
|2270|$2294_{(8,18,23)}$|123|123|14|
|2271|$2295_{(8,18,24)}$|123|123|31|
|2272|$2296_{(8,18,25)}$|123|123|30|
|2273|$2297_{(8,18,26)}$|123|123|11|
|2274|$2298_{(8,18,27)}$|123|123|10|
|2275|$2299_{(8,19,20)}$|123|123|15|
|2276|$2300_{(8,19,21)}$|123|123|15|
|2277|$2301_{(8,19,22)}$|123|123|15|
|2278|$2302_{(8,19,23)}$|123|123|14|
|2279|$2303_{(8,19,24)}$|123|123|14|
|2280|$2304_{(8,19,25)}$|123|123|15|
|2281|$2305_{(8,19,26)}$|123|123|13|
|2282|$2306_{(8,19,27)}$|123|123|14|
|2283|$2307_{(8,20,21)}$|123|123|15|
|2284|$2309_{(8,20,23)}$|123|123|34|
|2285|$2310_{(8,20,24)}$|123|123|14|
|2286|$2311_{(8,20,25)}$|123|123|14|
|2287|$2312_{(8,20,26)}$|123|123|26|
|2288|$2313_{(8,20,27)}$|123|123|14|
|2289|$2314_{(8,21,22)}$|123|123|14|
|2290|$2315_{(8,21,23)}$|123|123|14|
|2291|$2316_{(8,21,24)}$|123|123|15|
|2292|$2317_{(8,21,25)}$|123|123|14|
|2293|$2318_{(8,21,26)}$|123|123|13|
|2294|$2319_{(8,21,27)}$|123|123|15|
|2295|$2320_{(8,22,23)}$|123|123|15|
|2296|$2321_{(8,22,24)}$|123|123|15|
|2297|$2322_{(8,22,25)}$|123|123|15|
|2298|$2323_{(8,22,26)}$|123|123|13|
|2299|$2324_{(8,22,27)}$|123|123|14|
|2300|$2325_{(8,23,24)}$|123|123|15|
|2301|$2326_{(8,23,25)}$|123|123|14|
|2302|$2327_{(8,23,26)}$|123|123|26|
|2303|$2328_{(8,23,27)}$|123|123|14|
|2304|$2329_{(8,24,25)}$|123|123|14|
|2305|$2330_{(8,24,26)}$|123|123|13|
|2306|$2331_{(8,24,27)}$|123|123|38|
|2307|$2332_{(8,25,26)}$|123|123|26|
|2308|$2333_{(8,25,27)}$|123|123|27|
|2309|$2334_{(8,26,27)}$|123|123|6|
|2310|$2335_{(9,10,11)}$|123|123|15|
|2311|$2336_{(9,10,12)}$|123|123|15|
|2312|$2337_{(9,10,13)}$|123|123|15|
|2313|$2338_{(9,10,14)}$|123|123|18|
|2314|$2339_{(9,10,15)}$|123|123|14|
|2315|$2340_{(9,10,16)}$|123|123|15|
|2316|$2341_{(9,10,17)}$|123|123|14|
|2317|$2342_{(9,10,18)}$|123|123|13|
|2318|$2343_{(9,10,19)}$|123|123|15|
|2319|$2344_{(9,10,20)}$|123|123|14|
|2320|$2345_{(9,10,21)}$|123|123|14|
|2321|$2346_{(9,10,22)}$|123|123|14|
|2322|$2347_{(9,10,23)}$|123|123|18|
|2323|$2348_{(9,10,24)}$|123|123|14|
|2324|$2349_{(9,10,25)}$|123|123|14|
|2325|$2350_{(9,10,26)}$|123|123|14|
|2326|$2351_{(9,10,27)}$|123|123|13|
|2327|$2352_{(9,11,12)}$|123|123|15|
|2328|$2353_{(9,11,13)}$|123|123|42|
|2329|$2354_{(9,11,14)}$|123|123|15|
|2330|$2355_{(9,11,15)}$|123|123|14|
|2331|$2356_{(9,11,16)}$|123|123|14|
|2332|$2357_{(9,11,17)}$|123|123|15|
|2333|$2358_{(9,11,18)}$|123|123|13|
|2334|$2359_{(9,11,19)}$|123|123|16|
|2335|$2360_{(9,11,20)}$|123|123|15|
|2336|$2361_{(9,11,21)}$|123|123|14|
|2337|$2362_{(9,11,22)}$|123|123|43|
|2338|$2363_{(9,11,23)}$|123|123|14|
|2339|$2364_{(9,11,24)}$|123|123|14|
|2340|$2365_{(9,11,25)}$|123|123|16|
|2341|$2366_{(9,11,26)}$|123|123|14|
|2342|$2367_{(9,11,27)}$|123|123|13|
|2343|$2368_{(9,12,13)}$|123|123|14|
|2344|$2369_{(9,12,14)}$|123|123|42|
|2345|$2370_{(9,12,15)}$|123|123|34|
|2346|$2371_{(9,12,16)}$|123|123|42|
|2347|$2372_{(9,12,17)}$|123|123|14|
|2348|$2373_{(9,12,18)}$|123|123|26|
|2349|$2374_{(9,12,19)}$|123|123|14|
|2350|$2375_{(9,12,20)}$|123|123|14|
|2351|$2376_{(9,12,21)}$|123|123|10|
|2352|$2377_{(9,12,22)}$|123|123|14|
|2353|$2378_{(9,12,23)}$|123|123|42|
|2354|$2379_{(9,12,24)}$|123|123|17|
|2355|$2380_{(9,12,25)}$|123|123|42|
|2356|$2381_{(9,12,26)}$|123|123|14|
|2357|$2382_{(9,12,27)}$|123|123|11|
|2358|$2383_{(9,13,14)}$|123|123|15|
|2359|$2384_{(9,13,15)}$|123|123|15|
|2360|$2385_{(9,13,16)}$|123|123|15|
|2361|$2386_{(9,13,17)}$|123|123|14|
|2362|$2387_{(9,13,18)}$|123|123|13|
|2363|$2388_{(9,13,19)}$|123|123|16|
|2364|$2389_{(9,13,20)}$|123|123|43|
|2365|$2390_{(9,13,21)}$|123|123|16|
|2366|$2391_{(9,13,22)}$|123|123|15|
|2367|$2392_{(9,13,23)}$|123|123|14|
|2368|$2393_{(9,13,24)}$|123|123|14|
|2369|$2394_{(9,13,25)}$|123|123|14|
|2370|$2395_{(9,13,26)}$|123|123|14|
|2371|$2396_{(9,13,27)}$|123|123|13|
|2372|$2397_{(9,14,15)}$|123|123|15|
|2373|$2398_{(9,14,16)}$|123|123|42|
|2374|$2399_{(9,14,17)}$|123|123|15|
|2375|$2400_{(9,14,18)}$|123|123|13|
|2376|$2401_{(9,14,19)}$|12|12|12|
|2377|$2402_{(9,14,20)}$|123|123|16|
|2378|$2403_{(9,14,21)}$|123|123|43|
|2379|$2404_{(9,14,22)}$|123|123|16|
|2380|$2405_{(9,14,23)}$|123|123|15|
|2381|$2406_{(9,14,24)}$|123|123|14|
|2382|$2407_{(9,14,25)}$|123|123|43|
|2383|$2408_{(9,14,26)}$|123|123|14|
|2384|$2409_{(9,14,27)}$|123|123|13|
|2385|$2410_{(9,15,16)}$|123|123|14|
|2386|$2411_{(9,15,17)}$|123|123|42|
|2387|$2412_{(9,15,18)}$|123|123|26|
|2388|$2413_{(9,15,19)}$|123|123|16|
|2389|$2414_{(9,15,20)}$|123|123|16|
|2390|$2415_{(9,15,21)}$|12|12|12|
|2391|$2416_{(9,15,22)}$|123|123|14|
|2392|$2417_{(9,15,23)}$|123|123|14|
|2393|$2418_{(9,15,24)}$|123|123|10|
|2394|$2419_{(9,15,25)}$|123|123|14|
|2395|$2420_{(9,15,26)}$|123|123|42|
|2396|$2421_{(9,15,27)}$|123|123|11|
|2397|$2422_{(9,16,17)}$|123|123|34|
|2398|$2423_{(9,16,18)}$|123|123|26|
|2399|$2424_{(9,16,19)}$|123|123|14|
|2400|$2425_{(9,16,20)}$|123|123|14|

</details>

<details>
<summary>Groups 2,401–2,550</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2401|$2426_{(9,16,21)}$|123|123|42|
|2402|$2427_{(9,16,22)}$|123|123|14|
|2403|$2428_{(9,16,23)}$|123|123|42|
|2404|$2429_{(9,16,24)}$|123|123|14|
|2405|$2430_{(9,16,25)}$|123|123|10|
|2406|$2431_{(9,16,26)}$|123|123|17|
|2407|$2432_{(9,16,27)}$|123|123|11|
|2408|$2433_{(9,17,18)}$|123|123|26|
|2409|$2434_{(9,17,19)}$|123|123|16|
|2410|$2435_{(9,17,20)}$|123|123|14|
|2411|$2436_{(9,17,21)}$|123|123|14|
|2412|$2437_{(9,17,22)}$|123|123|16|
|2413|$2438_{(9,17,23)}$|123|123|14|
|2414|$2439_{(9,17,24)}$|123|123|42|
|2415|$2440_{(9,17,25)}$|12|12|12|
|2416|$2441_{(9,17,26)}$|123|123|10|
|2417|$2442_{(9,17,27)}$|123|123|11|
|2418|$2443_{(9,18,19)}$|123|123|8|
|2419|$2444_{(9,18,20)}$|123|123|8|
|2420|$2445_{(9,18,21)}$|123|123|7|
|2421|$2446_{(9,18,22)}$|123|123|8|
|2422|$2447_{(9,18,23)}$|123|123|8|
|2423|$2448_{(9,18,24)}$|123|123|7|
|2424|$2449_{(9,18,25)}$|123|123|7|
|2425|$2450_{(9,18,26)}$|123|123|7|
|2426|$2451_{(9,18,27)}$|12|12|4|
|2427|$2452_{(9,19,20)}$|123|123|15|
|2428|$2453_{(9,19,21)}$|123|123|15|
|2429|$2454_{(9,19,22)}$|123|123|15|
|2430|$2455_{(9,19,23)}$|123|123|18|
|2431|$2456_{(9,19,24)}$|123|123|14|
|2432|$2457_{(9,19,25)}$|123|123|15|
|2433|$2458_{(9,19,26)}$|123|123|14|
|2434|$2459_{(9,19,27)}$|123|123|13|
|2435|$2460_{(9,20,21)}$|123|123|15|
|2436|$2461_{(9,20,22)}$|123|123|42|
|2437|$2462_{(9,20,23)}$|123|123|15|
|2438|$2463_{(9,20,24)}$|123|123|14|
|2439|$2464_{(9,20,25)}$|123|123|14|
|2440|$2465_{(9,20,26)}$|123|123|15|
|2441|$2466_{(9,20,27)}$|123|123|13|
|2442|$2467_{(9,21,22)}$|123|123|14|
|2443|$2468_{(9,21,23)}$|123|123|42|
|2444|$2469_{(9,21,24)}$|123|123|34|
|2445|$2470_{(9,21,25)}$|123|123|42|
|2446|$2471_{(9,21,26)}$|123|123|14|
|2447|$2472_{(9,21,27)}$|123|123|26|
|2448|$2473_{(9,22,23)}$|123|123|15|
|2449|$2474_{(9,22,24)}$|123|123|15|
|2450|$2475_{(9,22,25)}$|123|123|15|
|2451|$2476_{(9,22,26)}$|123|123|14|
|2452|$2477_{(9,22,27)}$|123|123|13|
|2453|$2478_{(9,23,24)}$|123|123|15|
|2454|$2479_{(9,23,25)}$|123|123|42|
|2455|$2480_{(9,23,26)}$|123|123|15|
|2456|$2481_{(9,23,27)}$|123|123|13|
|2457|$2482_{(9,24,25)}$|123|123|14|
|2458|$2483_{(9,24,26)}$|123|123|42|
|2459|$2484_{(9,24,27)}$|123|123|26|
|2460|$2485_{(9,25,26)}$|123|123|34|
|2461|$2486_{(9,25,27)}$|123|123|26|
|2462|$2487_{(9,26,27)}$|123|123|26|
|2463|$2488_{(10,11,12)}$|12|13|4|
|2464|$2489_{(10,11,13)}$|123|123|5|
|2465|$2490_{(10,11,14)}$|123|123|6|
|2466|$2491_{(10,11,15)}$|123|123|7|
|2467|$2492_{(10,11,16)}$|123|123|5|
|2468|$2493_{(10,11,17)}$|123|123|6|
|2469|$2494_{(10,11,18)}$|123|123|7|
|2470|$2495_{(10,11,19)}$|123|123|5|
|2471|$2496_{(10,11,20)}$|123|123|6|
|2472|$2497_{(10,11,21)}$|123|123|7|
|2473|$2498_{(10,11,22)}$|123|123|8|
|2474|$2499_{(10,11,23)}$|123|123|8|
|2475|$2500_{(10,11,24)}$|123|123|8|
|2476|$2501_{(10,11,25)}$|123|123|8|
|2477|$2502_{(10,11,26)}$|123|123|8|
|2478|$2503_{(10,11,27)}$|123|123|8|
|2479|$2504_{(10,12,13)}$|123|123|5|
|2480|$2505_{(10,12,14)}$|123|123|9|
|2481|$2506_{(10,12,15)}$|123|123|6|
|2482|$2507_{(10,12,16)}$|123|123|5|
|2483|$2508_{(10,12,17)}$|123|123|9|
|2484|$2509_{(10,12,18)}$|123|123|6|
|2485|$2510_{(10,12,19)}$|123|123|5|
|2486|$2511_{(10,12,20)}$|123|123|9|
|2487|$2512_{(10,12,21)}$|123|123|6|
|2488|$2513_{(10,12,22)}$|123|123|8|
|2489|$2514_{(10,12,23)}$|123|123|8|
|2490|$2515_{(10,12,24)}$|123|123|8|
|2491|$2516_{(10,12,25)}$|123|123|8|
|2492|$2517_{(10,12,26)}$|123|123|8|
|2493|$2518_{(10,12,27)}$|123|123|8|
|2494|$2519_{(10,13,14)}$|123|123|6|
|2495|$2520_{(10,13,15)}$|123|123|6|
|2496|$2521_{(10,13,16)}$|12|12|4|
|2497|$2522_{(10,13,17)}$|123|123|7|
|2498|$2523_{(10,13,18)}$|123|123|7|
|2499|$2524_{(10,13,19)}$|123|123|5|
|2500|$2525_{(10,13,20)}$|123|123|8|
|2501|$2526_{(10,13,21)}$|123|123|8|
|2502|$2527_{(10,13,22)}$|123|123|6|
|2503|$2528_{(10,13,23)}$|123|123|8|
|2504|$2529_{(10,13,24)}$|123|123|8|
|2505|$2530_{(10,13,25)}$|123|123|7|
|2506|$2531_{(10,13,26)}$|123|123|8|
|2507|$2532_{(10,13,27)}$|123|123|8|
|2508|$2533_{(10,14,15)}$|123|123|10|
|2509|$2534_{(10,14,16)}$|123|123|11|
|2510|$2535_{(10,14,17)}$|123|123|10|
|2511|$2536_{(10,14,18)}$|12|12|12|
|2512|$2537_{(10,14,19)}$|123|123|13|
|2513|$2538_{(10,14,20)}$|123|123|14|
|2514|$2539_{(10,14,21)}$|123|123|14|
|2515|$2540_{(10,14,22)}$|123|123|14|
|2516|$2541_{(10,14,23)}$|123|123|15|
|2517|$2542_{(10,14,24)}$|123|123|14|
|2518|$2543_{(10,14,25)}$|123|123|14|
|2519|$2544_{(10,14,26)}$|123|123|14|
|2520|$2545_{(10,14,27)}$|123|123|16|
|2521|$2546_{(10,15,16)}$|123|123|11|
|2522|$2547_{(10,15,17)}$|123|123|17|
|2523|$2548_{(10,15,18)}$|123|123|10|
|2524|$2549_{(10,15,19)}$|123|123|13|
|2525|$2550_{(10,15,20)}$|123|123|14|
|2526|$2551_{(10,15,21)}$|123|123|14|
|2527|$2552_{(10,15,22)}$|123|123|14|
|2528|$2553_{(10,15,23)}$|123|123|14|
|2529|$2554_{(10,15,24)}$|123|123|15|
|2530|$2555_{(10,15,25)}$|123|123|14|
|2531|$2556_{(10,15,26)}$|123|123|14|
|2532|$2557_{(10,15,27)}$|123|123|14|
|2533|$2558_{(10,16,17)}$|123|123|6|
|2534|$2559_{(10,16,18)}$|123|123|6|
|2535|$2560_{(10,16,19)}$|123|123|5|
|2536|$2561_{(10,16,20)}$|123|123|8|
|2537|$2562_{(10,16,21)}$|123|123|8|
|2538|$2563_{(10,16,22)}$|123|123|9|
|2539|$2564_{(10,16,23)}$|123|123|8|
|2540|$2565_{(10,16,24)}$|123|123|8|
|2541|$2566_{(10,16,25)}$|123|123|6|
|2542|$2567_{(10,16,26)}$|123|123|8|
|2543|$2568_{(10,16,27)}$|123|123|8|
|2544|$2569_{(10,17,18)}$|123|123|10|
|2545|$2570_{(10,17,19)}$|123|123|13|
|2546|$2571_{(10,17,20)}$|123|123|14|
|2547|$2572_{(10,17,21)}$|123|123|14|
|2548|$2573_{(10,17,22)}$|123|123|14|
|2549|$2574_{(10,17,23)}$|123|123|14|
|2550|$2575_{(10,17,24)}$|123|123|14|

</details>

<details>
<summary>Groups 2,551–2,700</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2551|$2576_{(10,17,25)}$|123|123|14|
|2552|$2577_{(10,17,26)}$|123|123|15|
|2553|$2578_{(10,17,27)}$|123|123|14|
|2554|$2579_{(10,18,19)}$|123|123|13|
|2555|$2580_{(10,18,20)}$|123|123|14|
|2556|$2581_{(10,18,21)}$|123|123|14|
|2557|$2582_{(10,18,22)}$|123|123|14|
|2558|$2583_{(10,18,23)}$|123|123|18|
|2559|$2584_{(10,18,24)}$|123|123|14|
|2560|$2585_{(10,18,25)}$|123|123|14|
|2561|$2586_{(10,18,26)}$|123|123|14|
|2562|$2587_{(10,18,27)}$|123|123|15|
|2563|$2588_{(10,19,20)}$|123|123|6|
|2564|$2589_{(10,19,21)}$|123|123|6|
|2565|$2590_{(10,19,22)}$|123|123|44|
|2566|$2591_{(10,19,23)}$|123|123|9|
|2567|$2592_{(10,19,24)}$|123|123|9|
|2568|$2593_{(10,19,25)}$|123|123|45|
|2569|$2594_{(10,19,26)}$|123|123|46|
|2570|$2595_{(10,19,27)}$|123|123|46|
|2571|$2596_{(10,20,21)}$|123|123|10|
|2572|$2597_{(10,20,22)}$|123|123|32|
|2573|$2598_{(10,20,23)}$|123|123|34|
|2574|$2599_{(10,20,24)}$|123|123|32|
|2575|$2600_{(10,20,25)}$|123|123|47|
|2576|$2601_{(10,20,26)}$|123|123|48|
|2577|$2602_{(10,20,27)}$|123|123|47|
|2578|$2603_{(10,21,22)}$|123|123|32|
|2579|$2604_{(10,21,23)}$|123|123|32|
|2580|$2605_{(10,21,24)}$|123|123|34|
|2581|$2606_{(10,21,25)}$|123|123|47|
|2582|$2607_{(10,21,26)}$|123|123|47|
|2583|$2608_{(10,21,27)}$|123|123|48|
|2584|$2609_{(10,22,23)}$|123|123|15|
|2585|$2610_{(10,22,24)}$|123|123|15|
|2586|$2611_{(10,22,25)}$|123|123|49|
|2587|$2612_{(10,22,26)}$|123|123|31|
|2588|$2613_{(10,22,27)}$|123|123|31|
|2589|$2614_{(10,23,24)}$|123|123|15|
|2590|$2615_{(10,23,25)}$|123|123|31|
|2591|$2616_{(10,23,26)}$|123|123|50|
|2592|$2617_{(10,23,27)}$|123|123|51|
|2593|$2618_{(10,24,25)}$|123|123|31|
|2594|$2619_{(10,24,26)}$|123|123|31|
|2595|$2620_{(10,24,27)}$|123|123|50|
|2596|$2621_{(10,25,26)}$|123|123|15|
|2597|$2622_{(10,25,27)}$|123|123|15|
|2598|$2623_{(10,26,27)}$|123|123|15|
|2599|$2624_{(11,12,13)}$|123|123|24|
|2600|$2625_{(11,12,14)}$|123|123|5|
|2601|$2626_{(11,12,15)}$|123|123|6|
|2602|$2627_{(11,12,16)}$|123|123|25|
|2603|$2628_{(11,12,17)}$|123|123|5|
|2604|$2629_{(11,12,18)}$|123|123|6|
|2605|$2630_{(11,12,19)}$|123|123|25|
|2606|$2631_{(11,12,20)}$|123|123|5|
|2607|$2632_{(11,12,21)}$|123|123|6|
|2608|$2633_{(11,12,22)}$|123|123|9|
|2609|$2634_{(11,12,23)}$|123|123|8|
|2610|$2635_{(11,12,24)}$|123|123|8|
|2611|$2636_{(11,12,25)}$|123|123|8|
|2612|$2637_{(11,12,26)}$|123|123|8|
|2613|$2638_{(11,12,27)}$|123|123|8|
|2614|$2639_{(11,13,14)}$|123|123|26|
|2615|$2640_{(11,13,15)}$|123|123|27|
|2616|$2641_{(11,13,16)}$|123|123|10|
|2617|$2642_{(11,13,17)}$|123|123|11|
|2618|$2643_{(11,13,18)}$|123|123|28|
|2619|$2644_{(11,13,19)}$|123|123|14|
|2620|$2645_{(11,13,20)}$|123|123|13|
|2621|$2646_{(11,13,21)}$|123|123|29|
|2622|$2647_{(11,13,22)}$|123|123|15|
|2623|$2648_{(11,13,23)}$|123|123|14|
|2624|$2649_{(11,13,24)}$|123|123|14|
|2625|$2650_{(11,13,25)}$|123|123|14|
|2626|$2651_{(11,13,26)}$|123|123|14|
|2627|$2652_{(11,13,27)}$|123|123|21|
|2628|$2653_{(11,14,15)}$|123|123|6|
|2629|$2654_{(11,14,16)}$|123|123|7|
|2630|$2655_{(11,14,17)}$|12|12|4|
|2631|$2656_{(11,14,18)}$|123|123|7|
|2632|$2657_{(11,14,19)}$|123|123|8|
|2633|$2658_{(11,14,20)}$|123|123|5|
|2634|$2659_{(11,14,21)}$|123|123|8|
|2635|$2660_{(11,14,22)}$|123|123|8|
|2636|$2661_{(11,14,23)}$|123|123|6|
|2637|$2662_{(11,14,24)}$|123|123|8|
|2638|$2663_{(11,14,25)}$|123|123|8|
|2639|$2664_{(11,14,26)}$|123|123|7|
|2640|$2665_{(11,14,27)}$|123|123|8|
|2641|$2666_{(11,15,16)}$|123|123|30|
|2642|$2667_{(11,15,17)}$|123|123|11|
|2643|$2668_{(11,15,18)}$|123|123|10|
|2644|$2669_{(11,15,19)}$|123|123|14|
|2645|$2670_{(11,15,20)}$|123|123|13|
|2646|$2671_{(11,15,21)}$|123|123|14|
|2647|$2672_{(11,15,22)}$|123|123|14|
|2648|$2673_{(11,15,23)}$|123|123|14|
|2649|$2674_{(11,15,24)}$|123|123|15|
|2650|$2675_{(11,15,25)}$|123|123|14|
|2651|$2676_{(11,15,26)}$|123|123|14|
|2652|$2677_{(11,15,27)}$|123|123|14|
|2653|$2678_{(11,16,17)}$|123|123|26|
|2654|$2679_{(11,16,18)}$|123|123|27|
|2655|$2680_{(11,16,19)}$|123|123|14|
|2656|$2681_{(11,16,20)}$|123|123|13|
|2657|$2682_{(11,16,21)}$|123|123|14|
|2658|$2683_{(11,16,22)}$|123|123|14|
|2659|$2684_{(11,16,23)}$|123|123|14|
|2660|$2685_{(11,16,24)}$|123|123|14|
|2661|$2686_{(11,16,25)}$|123|123|15|
|2662|$2687_{(11,16,26)}$|123|123|14|
|2663|$2688_{(11,16,27)}$|123|123|14|
|2664|$2689_{(11,17,18)}$|123|123|6|
|2665|$2690_{(11,17,19)}$|123|123|8|
|2666|$2691_{(11,17,20)}$|123|123|5|
|2667|$2692_{(11,17,21)}$|123|123|8|
|2668|$2693_{(11,17,22)}$|123|123|8|
|2669|$2694_{(11,17,23)}$|123|123|9|
|2670|$2695_{(11,17,24)}$|123|123|8|
|2671|$2696_{(11,17,25)}$|123|123|8|
|2672|$2697_{(11,17,26)}$|123|123|6|
|2673|$2698_{(11,17,27)}$|123|123|8|
|2674|$2699_{(11,18,19)}$|123|123|14|
|2675|$2700_{(11,18,20)}$|123|123|13|
|2676|$2701_{(11,18,21)}$|123|123|14|
|2677|$2702_{(11,18,22)}$|123|123|31|
|2678|$2703_{(11,18,23)}$|123|123|14|
|2679|$2704_{(11,18,24)}$|123|123|14|
|2680|$2705_{(11,18,25)}$|123|123|14|
|2681|$2706_{(11,18,26)}$|123|123|14|
|2682|$2707_{(11,18,27)}$|123|123|15|
|2683|$2708_{(11,19,20)}$|123|123|26|
|2684|$2709_{(11,19,21)}$|123|123|52|
|2685|$2710_{(11,19,22)}$|123|123|34|
|2686|$2711_{(11,19,23)}$|123|123|32|
|2687|$2712_{(11,19,24)}$|123|123|53|
|2688|$2713_{(11,19,25)}$|123|123|48|
|2689|$2714_{(11,19,26)}$|123|123|47|
|2690|$2715_{(11,19,27)}$|123|123|54|
|2691|$2716_{(11,20,21)}$|123|123|6|
|2692|$2717_{(11,20,22)}$|123|123|9|
|2693|$2718_{(11,20,23)}$|123|123|44|
|2694|$2719_{(11,20,24)}$|123|123|9|
|2695|$2720_{(11,20,25)}$|123|123|46|
|2696|$2721_{(11,20,26)}$|123|123|45|
|2697|$2722_{(11,20,27)}$|123|123|46|
|2698|$2723_{(11,21,22)}$|12|12|55|
|2699|$2724_{(11,21,23)}$|123|123|32|
|2700|$2725_{(11,21,24)}$|123|123|34|

</details>

<details>
<summary>Groups 2,701–2,850</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2701|$2726_{(11,21,25)}$|123|123|56|
|2702|$2727_{(11,21,26)}$|123|123|47|
|2703|$2728_{(11,21,27)}$|123|123|48|
|2704|$2729_{(11,22,23)}$|123|123|15|
|2705|$2730_{(11,22,24)}$|123|123|10|
|2706|$2731_{(11,22,25)}$|123|123|50|
|2707|$2732_{(11,22,26)}$|123|123|31|
|2708|$2733_{(11,22,27)}$|123|123|57|
|2709|$2734_{(11,23,24)}$|123|123|15|
|2710|$2735_{(11,23,25)}$|123|123|31|
|2711|$2736_{(11,23,26)}$|123|123|49|
|2712|$2737_{(11,23,27)}$|123|123|31|
|2713|$2738_{(11,24,25)}$|123|123|58|
|2714|$2739_{(11,24,26)}$|123|123|31|
|2715|$2740_{(11,24,27)}$|123|123|50|
|2716|$2741_{(11,25,26)}$|123|123|15|
|2717|$2742_{(11,25,27)}$|123|123|10|
|2718|$2743_{(11,26,27)}$|123|123|15|
|2719|$2744_{(12,13,14)}$|123|123|34|
|2720|$2745_{(12,13,15)}$|123|123|26|
|2721|$2746_{(12,13,16)}$|123|123|10|
|2722|$2747_{(12,13,17)}$|123|123|17|
|2723|$2748_{(12,13,18)}$|123|123|11|
|2724|$2749_{(12,13,19)}$|123|123|14|
|2725|$2750_{(12,13,20)}$|123|123|29|
|2726|$2751_{(12,13,21)}$|123|123|13|
|2727|$2752_{(12,13,22)}$|123|123|15|
|2728|$2753_{(12,13,23)}$|123|123|14|
|2729|$2754_{(12,13,24)}$|123|123|14|
|2730|$2755_{(12,13,25)}$|123|123|14|
|2731|$2756_{(12,13,26)}$|123|123|14|
|2732|$2757_{(12,13,27)}$|123|123|14|
|2733|$2758_{(12,14,15)}$|123|123|26|
|2734|$2759_{(12,14,16)}$|12|12|12|
|2735|$2760_{(12,14,17)}$|123|123|10|
|2736|$2761_{(12,14,18)}$|123|123|35|
|2737|$2762_{(12,14,19)}$|123|123|14|
|2738|$2764_{(12,14,21)}$|123|123|13|
|2739|$2766_{(12,14,23)}$|123|123|15|
|2740|$2767_{(12,14,24)}$|123|123|14|
|2741|$2768_{(12,14,25)}$|123|123|16|
|2742|$2769_{(12,14,26)}$|123|123|14|
|2743|$2770_{(12,14,27)}$|123|123|21|
|2744|$2771_{(12,15,16)}$|123|123|7|
|2745|$2772_{(12,15,17)}$|123|123|7|
|2746|$2773_{(12,15,18)}$|12|12|4|
|2747|$2774_{(12,15,19)}$|123|123|8|
|2748|$2775_{(12,15,20)}$|123|123|8|
|2749|$2776_{(12,15,21)}$|123|123|5|
|2750|$2777_{(12,15,22)}$|123|123|8|
|2751|$2778_{(12,15,23)}$|123|123|8|
|2752|$2779_{(12,15,24)}$|123|123|6|
|2753|$2780_{(12,15,25)}$|123|123|8|
|2754|$2781_{(12,15,26)}$|123|123|8|
|2755|$2782_{(12,15,27)}$|123|123|7|
|2756|$2783_{(12,16,17)}$|123|123|34|
|2757|$2784_{(12,16,18)}$|123|123|36|
|2758|$2785_{(12,16,19)}$|123|123|14|
|2759|$2787_{(12,16,21)}$|123|123|13|
|2760|$2789_{(12,16,23)}$|123|123|18|
|2761|$2790_{(12,16,24)}$|123|123|14|
|2762|$2791_{(12,16,25)}$|123|123|15|
|2763|$2792_{(12,16,26)}$|123|123|14|
|2764|$2793_{(12,16,27)}$|123|123|21|
|2765|$2794_{(12,17,18)}$|123|123|26|
|2766|$2795_{(12,17,19)}$|123|123|14|
|2767|$2796_{(12,17,20)}$|123|123|14|
|2768|$2797_{(12,17,21)}$|123|123|13|
|2769|$2798_{(12,17,22)}$|123|123|14|
|2770|$2799_{(12,17,23)}$|123|123|14|
|2771|$2800_{(12,17,24)}$|123|123|14|
|2772|$2801_{(12,17,25)}$|123|123|14|
|2773|$2802_{(12,17,26)}$|123|123|15|
|2774|$2803_{(12,17,27)}$|123|123|14|
|2775|$2804_{(12,18,19)}$|123|123|8|
|2776|$2805_{(12,18,20)}$|123|123|8|
|2777|$2806_{(12,18,21)}$|123|123|5|
|2778|$2807_{(12,18,22)}$|123|123|8|
|2779|$2808_{(12,18,23)}$|123|123|37|
|2780|$2809_{(12,18,24)}$|123|123|9|
|2781|$2810_{(12,18,25)}$|123|123|37|
|2782|$2811_{(12,18,26)}$|123|123|8|
|2783|$2812_{(12,18,27)}$|123|123|6|
|2784|$2813_{(12,19,20)}$|123|123|59|
|2785|$2814_{(12,19,21)}$|123|123|26|
|2786|$2815_{(12,19,22)}$|123|123|34|
|2787|$2816_{(12,19,23)}$|123|123|53|
|2788|$2817_{(12,19,24)}$|123|123|32|
|2789|$2818_{(12,19,25)}$|123|123|48|
|2790|$2819_{(12,19,26)}$|123|123|54|
|2791|$2820_{(12,19,27)}$|123|123|47|
|2792|$2821_{(12,20,21)}$|123|123|26|
|2793|$2822_{(12,20,22)}$|12|12|55|
|2794|$2823_{(12,20,23)}$|123|123|34|
|2795|$2824_{(12,20,24)}$|123|123|32|
|2796|$2825_{(12,20,25)}$|123|123|56|
|2797|$2826_{(12,20,26)}$|123|123|48|
|2798|$2827_{(12,20,27)}$|123|123|47|
|2799|$2828_{(12,21,22)}$|123|123|9|
|2800|$2829_{(12,21,23)}$|123|123|9|
|2801|$2830_{(12,21,24)}$|123|123|44|
|2802|$2831_{(12,21,25)}$|123|123|46|
|2803|$2832_{(12,21,26)}$|123|123|46|
|2804|$2833_{(12,21,27)}$|123|123|45|
|2805|$2834_{(12,22,23)}$|123|123|10|
|2806|$2835_{(12,22,24)}$|123|123|15|
|2807|$2836_{(12,22,25)}$|123|123|50|
|2808|$2837_{(12,22,26)}$|123|123|60|
|2809|$2838_{(12,22,27)}$|123|123|31|
|2810|$2839_{(12,23,24)}$|123|123|15|
|2811|$2840_{(12,23,25)}$|123|123|61|
|2812|$2841_{(12,23,26)}$|123|123|50|
|2813|$2842_{(12,23,27)}$|123|123|33|
|2814|$2843_{(12,24,25)}$|123|123|31|
|2815|$2844_{(12,24,26)}$|123|123|31|
|2816|$2845_{(12,24,27)}$|123|123|49|
|2817|$2846_{(12,25,26)}$|123|123|10|
|2818|$2847_{(12,25,27)}$|123|123|38|
|2819|$2848_{(12,26,27)}$|123|123|15|
|2820|$2849_{(13,14,15)}$|12|13|4|
|2821|$2850_{(13,14,16)}$|123|123|5|
|2822|$2851_{(13,14,17)}$|123|123|6|
|2823|$2852_{(13,14,18)}$|123|123|7|
|2824|$2853_{(13,14,19)}$|123|123|8|
|2825|$2854_{(13,14,20)}$|123|123|8|
|2826|$2855_{(13,14,21)}$|123|123|8|
|2827|$2856_{(13,14,22)}$|123|123|5|
|2828|$2857_{(13,14,23)}$|123|123|6|
|2829|$2858_{(13,14,24)}$|123|123|7|
|2830|$2859_{(13,14,25)}$|123|123|8|
|2831|$2860_{(13,14,26)}$|123|123|8|
|2832|$2861_{(13,14,27)}$|123|123|8|
|2833|$2862_{(13,15,16)}$|123|123|5|
|2834|$2863_{(13,15,17)}$|123|123|9|
|2835|$2864_{(13,15,18)}$|123|123|6|
|2836|$2865_{(13,15,19)}$|123|123|8|
|2837|$2866_{(13,15,20)}$|123|123|8|
|2838|$2867_{(13,15,21)}$|123|123|8|
|2839|$2868_{(13,15,22)}$|123|123|5|
|2840|$2869_{(13,15,23)}$|123|123|9|
|2841|$2870_{(13,15,24)}$|123|123|6|
|2842|$2871_{(13,15,25)}$|123|123|8|
|2843|$2872_{(13,15,26)}$|123|123|8|
|2844|$2873_{(13,15,27)}$|123|123|8|
|2845|$2874_{(13,16,17)}$|123|123|6|
|2846|$2875_{(13,16,18)}$|123|123|6|
|2847|$2876_{(13,16,19)}$|123|123|25|
|2848|$2877_{(13,16,20)}$|123|123|8|
|2849|$2878_{(13,16,21)}$|123|123|8|
|2850|$2879_{(13,16,22)}$|123|123|5|

</details>

<details>
<summary>Groups 2,851–3,000</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|2851|$2880_{(13,16,23)}$|123|123|8|
|2852|$2881_{(13,16,24)}$|123|123|8|
|2853|$2882_{(13,16,25)}$|123|123|6|
|2854|$2883_{(13,16,26)}$|123|123|8|
|2855|$2884_{(13,16,27)}$|123|123|8|
|2856|$2885_{(13,17,18)}$|123|123|10|
|2857|$2886_{(13,17,19)}$|123|123|14|
|2858|$2887_{(13,17,20)}$|123|123|14|
|2859|$2888_{(13,17,21)}$|123|123|14|
|2860|$2889_{(13,17,22)}$|123|123|13|
|2861|$2890_{(13,17,23)}$|123|123|14|
|2862|$2891_{(13,17,24)}$|123|123|14|
|2863|$2892_{(13,17,25)}$|123|123|14|
|2864|$2893_{(13,17,26)}$|123|123|15|
|2865|$2894_{(13,17,27)}$|123|123|14|
|2866|$2895_{(13,18,19)}$|123|123|14|
|2867|$2896_{(13,18,20)}$|123|123|31|
|2868|$2897_{(13,18,21)}$|123|123|14|
|2869|$2898_{(13,18,22)}$|123|123|13|
|2870|$2899_{(13,18,23)}$|123|123|14|
|2871|$2900_{(13,18,24)}$|123|123|14|
|2872|$2901_{(13,18,25)}$|123|123|14|
|2873|$2902_{(13,18,26)}$|123|123|14|
|2874|$2903_{(13,18,27)}$|123|123|15|
|2875|$2904_{(13,19,20)}$|123|123|15|
|2876|$2905_{(13,19,21)}$|123|123|15|
|2877|$2906_{(13,19,22)}$|123|123|26|
|2878|$2907_{(13,19,23)}$|123|123|14|
|2879|$2908_{(13,19,24)}$|123|123|14|
|2880|$2909_{(13,19,25)}$|123|123|27|
|2881|$2910_{(13,19,26)}$|123|123|14|
|2882|$2911_{(13,19,27)}$|123|123|14|
|2883|$2912_{(13,20,21)}$|123|123|27|
|2884|$2913_{(13,20,22)}$|123|123|13|
|2885|$2914_{(13,20,23)}$|123|123|15|
|2886|$2915_{(13,20,24)}$|123|123|14|
|2887|$2916_{(13,20,25)}$|123|123|14|
|2888|$2917_{(13,20,26)}$|123|123|15|
|2889|$2918_{(13,20,27)}$|123|123|21|
|2890|$2919_{(13,21,22)}$|123|123|13|
|2891|$2920_{(13,21,23)}$|123|123|14|
|2892|$2921_{(13,21,24)}$|123|123|15|
|2893|$2922_{(13,21,25)}$|123|123|14|
|2894|$2923_{(13,21,26)}$|123|123|14|
|2895|$2924_{(13,21,27)}$|123|123|15|
|2896|$2925_{(13,22,23)}$|123|123|6|
|2897|$2926_{(13,22,24)}$|123|123|6|
|2898|$2927_{(13,22,25)}$|123|123|6|
|2899|$2928_{(13,22,26)}$|123|123|8|
|2900|$2929_{(13,22,27)}$|123|123|8|
|2901|$2930_{(13,23,24)}$|123|123|10|
|2902|$2931_{(13,23,25)}$|123|123|14|
|2903|$2932_{(13,23,26)}$|123|123|15|
|2904|$2933_{(13,23,27)}$|123|123|14|
|2905|$2934_{(13,24,25)}$|123|123|14|
|2906|$2935_{(13,24,26)}$|123|123|14|
|2907|$2936_{(13,24,27)}$|123|123|15|
|2908|$2937_{(13,25,26)}$|123|123|15|
|2909|$2938_{(13,25,27)}$|123|123|15|
|2910|$2939_{(13,26,27)}$|123|123|15|
|2911|$2940_{(14,15,16)}$|123|123|25|
|2912|$2941_{(14,15,17)}$|123|123|5|
|2913|$2942_{(14,15,18)}$|123|123|6|
|2914|$2943_{(14,15,19)}$|123|123|8|
|2915|$2944_{(14,15,20)}$|123|123|8|
|2916|$2945_{(14,15,21)}$|123|123|8|
|2917|$2946_{(14,15,22)}$|123|123|25|
|2918|$2947_{(14,15,23)}$|123|123|5|
|2919|$2948_{(14,15,24)}$|123|123|6|
|2920|$2949_{(14,15,25)}$|123|123|8|
|2921|$2950_{(14,15,26)}$|123|123|8|
|2922|$2951_{(14,15,27)}$|123|123|8|
|2923|$2952_{(14,16,17)}$|123|123|26|
|2924|$2953_{(14,16,18)}$|123|123|40|
|2925|$2954_{(14,16,19)}$|123|123|14|
|2926|$2956_{(14,16,21)}$|123|123|41|
|2927|$2958_{(14,16,23)}$|123|123|13|
|2928|$2959_{(14,16,24)}$|123|123|14|
|2929|$2960_{(14,16,25)}$|123|123|15|
|2930|$2961_{(14,16,26)}$|123|123|14|
|2931|$2962_{(14,16,27)}$|123|123|21|
|2932|$2963_{(14,17,18)}$|123|123|6|
|2933|$2964_{(14,17,19)}$|123|123|8|
|2934|$2965_{(14,17,20)}$|123|123|25|
|2935|$2966_{(14,17,21)}$|123|123|8|
|2936|$2967_{(14,17,22)}$|123|123|8|
|2937|$2968_{(14,17,23)}$|123|123|5|
|2938|$2969_{(14,17,24)}$|123|123|8|
|2939|$2970_{(14,17,25)}$|123|123|8|
|2940|$2971_{(14,17,26)}$|123|123|6|
|2941|$2972_{(14,17,27)}$|123|123|8|
|2942|$2973_{(14,18,19)}$|123|123|41|
|2943|$2974_{(14,18,20)}$|123|123|14|
|2944|$2975_{(14,18,21)}$|123|123|31|
|2945|$2976_{(14,18,22)}$|123|123|14|
|2946|$2977_{(14,18,23)}$|123|123|13|
|2947|$2978_{(14,18,24)}$|123|123|14|
|2948|$2979_{(14,18,25)}$|123|123|31|
|2949|$2980_{(14,18,26)}$|123|123|14|
|2950|$2981_{(14,18,27)}$|123|123|15|
|2951|$2982_{(14,19,20)}$|123|123|15|
|2952|$2983_{(14,19,21)}$|123|123|10|
|2953|$2984_{(14,19,22)}$|123|123|15|
|2954|$2985_{(14,19,23)}$|123|123|13|
|2955|$2986_{(14,19,24)}$|123|123|29|
|2956|$2987_{(14,19,25)}$|123|123|15|
|2957|$2988_{(14,19,26)}$|123|123|14|
|2958|$2989_{(14,19,27)}$|123|123|30|
|2959|$2990_{(14,20,21)}$|123|123|15|
|2960|$2992_{(14,20,23)}$|123|123|26|
|2961|$2993_{(14,20,24)}$|123|123|14|
|2962|$2994_{(14,20,25)}$|123|123|14|
|2963|$2995_{(14,20,26)}$|123|123|27|
|2964|$2996_{(14,20,27)}$|123|123|14|
|2965|$2997_{(14,21,22)}$|123|123|32|
|2966|$2998_{(14,21,23)}$|123|123|13|
|2967|$2999_{(14,21,24)}$|123|123|15|
|2968|$3000_{(14,21,25)}$|123|123|62|
|2969|$3001_{(14,21,26)}$|123|123|14|
|2970|$3002_{(14,21,27)}$|123|123|38|
|2971|$3003_{(14,22,23)}$|123|123|26|
|2972|$3004_{(14,22,24)}$|123|123|52|
|2973|$3005_{(14,22,25)}$|123|123|15|
|2974|$3006_{(14,22,26)}$|123|123|14|
|2975|$3007_{(14,22,27)}$|123|123|29|
|2976|$3008_{(14,23,24)}$|123|123|6|
|2977|$3009_{(14,23,25)}$|123|123|8|
|2978|$3010_{(14,23,26)}$|123|123|6|
|2979|$3011_{(14,23,27)}$|123|123|8|
|2980|$3012_{(14,24,25)}$|123|123|32|
|2981|$3013_{(14,24,26)}$|123|123|14|
|2982|$3014_{(14,24,27)}$|123|123|15|
|2983|$3015_{(14,25,26)}$|123|123|15|
|2984|$3016_{(14,25,27)}$|123|123|63|
|2985|$3017_{(14,26,27)}$|123|123|15|
|2986|$3018_{(15,16,17)}$|123|123|34|
|2987|$3019_{(15,16,18)}$|123|123|26|
|2988|$3020_{(15,16,19)}$|123|123|14|
|2989|$3021_{(15,16,20)}$|123|123|14|
|2990|$3022_{(15,16,21)}$|123|123|14|
|2991|$3023_{(15,16,22)}$|123|123|14|
|2992|$3024_{(15,16,23)}$|123|123|14|
|2993|$3025_{(15,16,24)}$|123|123|13|
|2994|$3026_{(15,16,25)}$|123|123|15|
|2995|$3027_{(15,16,26)}$|123|123|14|
|2996|$3028_{(15,16,27)}$|123|123|14|
|2997|$3029_{(15,17,18)}$|123|123|36|
|2998|$3030_{(15,17,19)}$|123|123|14|
|2999|$3031_{(15,17,20)}$|123|123|14|
|3000|$3032_{(15,17,21)}$|123|123|14|

</details>

<details>
<summary>Groups 3,001–3,150</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3001|$3033_{(15,17,22)}$|123|123|14|
|3002|$3034_{(15,17,23)}$|123|123|14|
|3003|$3035_{(15,17,24)}$|123|123|13|
|3004|$3036_{(15,17,25)}$|123|123|14|
|3005|$3037_{(15,17,26)}$|123|123|15|
|3006|$3038_{(15,17,27)}$|123|123|21|
|3007|$3039_{(15,18,19)}$|123|123|8|
|3008|$3040_{(15,18,20)}$|123|123|8|
|3009|$3041_{(15,18,21)}$|123|123|25|
|3010|$3042_{(15,18,22)}$|123|123|8|
|3011|$3043_{(15,18,23)}$|123|123|8|
|3012|$3044_{(15,18,24)}$|123|123|5|
|3013|$3045_{(15,18,25)}$|123|123|8|
|3014|$3046_{(15,18,26)}$|123|123|37|
|3015|$3047_{(15,18,27)}$|123|123|6|
|3016|$3048_{(15,19,20)}$|123|123|10|
|3017|$3049_{(15,19,21)}$|123|123|15|
|3018|$3050_{(15,19,22)}$|123|123|15|
|3019|$3051_{(15,19,23)}$|123|123|29|
|3020|$3052_{(15,19,24)}$|123|123|13|
|3021|$3053_{(15,19,25)}$|123|123|15|
|3022|$3054_{(15,19,26)}$|123|123|29|
|3023|$3055_{(15,19,27)}$|123|123|14|
|3024|$3056_{(15,20,21)}$|123|123|15|
|3025|$3057_{(15,20,22)}$|123|123|32|
|3026|$3058_{(15,20,23)}$|123|123|15|
|3027|$3059_{(15,20,24)}$|123|123|13|
|3028|$3060_{(15,20,25)}$|123|123|32|
|3029|$3061_{(15,20,26)}$|123|123|15|
|3030|$3062_{(15,20,27)}$|123|123|14|
|3031|$3063_{(15,21,22)}$|123|123|14|
|3032|$3064_{(15,21,23)}$|123|123|14|
|3033|$3065_{(15,21,24)}$|123|123|26|
|3034|$3066_{(15,21,25)}$|123|123|14|
|3035|$3067_{(15,21,26)}$|123|123|14|
|3036|$3068_{(15,21,27)}$|123|123|27|
|3037|$3069_{(15,22,23)}$|123|123|59|
|3038|$3070_{(15,22,24)}$|123|123|26|
|3039|$3071_{(15,22,25)}$|123|123|15|
|3040|$3072_{(15,22,26)}$|123|123|29|
|3041|$3073_{(15,22,27)}$|123|123|14|
|3042|$3074_{(15,23,24)}$|123|123|26|
|3043|$3075_{(15,23,25)}$|123|123|32|
|3044|$3076_{(15,23,26)}$|123|123|15|
|3045|$3077_{(15,23,27)}$|123|123|14|
|3046|$3078_{(15,24,25)}$|123|123|8|
|3047|$3079_{(15,24,26)}$|123|123|8|
|3048|$3080_{(15,24,27)}$|123|123|6|
|3049|$3081_{(15,25,26)}$|123|123|10|
|3050|$3082_{(15,25,27)}$|123|123|15|
|3051|$3083_{(15,26,27)}$|123|123|38|
|3052|$3084_{(16,17,18)}$|12|13|4|
|3053|$3085_{(16,17,19)}$|123|123|8|
|3054|$3086_{(16,17,20)}$|123|123|8|
|3055|$3087_{(16,17,21)}$|123|123|8|
|3056|$3088_{(16,17,22)}$|123|123|8|
|3057|$3089_{(16,17,23)}$|123|123|8|
|3058|$3090_{(16,17,24)}$|123|123|8|
|3059|$3091_{(16,17,25)}$|123|123|5|
|3060|$3092_{(16,17,26)}$|123|123|6|
|3061|$3093_{(16,17,27)}$|123|123|7|
|3062|$3094_{(16,18,19)}$|123|123|8|
|3063|$3095_{(16,18,20)}$|123|123|8|
|3064|$3096_{(16,18,21)}$|123|123|37|
|3065|$3097_{(16,18,22)}$|123|123|8|
|3066|$3098_{(16,18,23)}$|123|123|37|
|3067|$3099_{(16,18,24)}$|123|123|8|
|3068|$3100_{(16,18,25)}$|123|123|5|
|3069|$3101_{(16,18,26)}$|123|123|9|
|3070|$3102_{(16,18,27)}$|123|123|6|
|3071|$3103_{(16,19,20)}$|123|123|15|
|3072|$3104_{(16,19,21)}$|123|123|15|
|3073|$3105_{(16,19,22)}$|123|123|34|
|3074|$3106_{(16,19,23)}$|123|123|14|
|3075|$3107_{(16,19,24)}$|123|123|14|
|3076|$3108_{(16,19,25)}$|123|123|26|
|3077|$3109_{(16,19,26)}$|123|123|14|
|3078|$3110_{(16,19,27)}$|123|123|14|
|3079|$3111_{(16,20,21)}$|123|123|15|
|3080|$3113_{(16,20,23)}$|123|123|15|
|3081|$3114_{(16,20,24)}$|123|123|14|
|3082|$3115_{(16,20,25)}$|123|123|13|
|3083|$3116_{(16,20,26)}$|123|123|15|
|3084|$3117_{(16,20,27)}$|123|123|14|
|3085|$3118_{(16,21,22)}$|123|123|14|
|3086|$3119_{(16,21,23)}$|123|123|18|
|3087|$3120_{(16,21,24)}$|123|123|15|
|3088|$3121_{(16,21,25)}$|123|123|13|
|3089|$3122_{(16,21,26)}$|123|123|14|
|3090|$3123_{(16,21,27)}$|123|123|38|
|3091|$3124_{(16,22,23)}$|123|123|15|
|3092|$3125_{(16,22,24)}$|123|123|15|
|3093|$3126_{(16,22,25)}$|123|123|26|
|3094|$3127_{(16,22,26)}$|123|123|14|
|3095|$3128_{(16,22,27)}$|123|123|14|
|3096|$3129_{(16,23,24)}$|123|123|15|
|3097|$3130_{(16,23,25)}$|123|123|13|
|3098|$3131_{(16,23,26)}$|123|123|15|
|3099|$3132_{(16,23,27)}$|123|123|21|
|3100|$3133_{(16,24,25)}$|123|123|13|
|3101|$3134_{(16,24,26)}$|123|123|14|
|3102|$3135_{(16,24,27)}$|123|123|15|
|3103|$3136_{(16,25,26)}$|123|123|6|
|3104|$3137_{(16,25,27)}$|123|123|6|
|3105|$3138_{(16,26,27)}$|123|123|10|
|3106|$3139_{(17,18,19)}$|123|123|8|
|3107|$3140_{(17,18,20)}$|123|123|8|
|3108|$3141_{(17,18,21)}$|123|123|8|
|3109|$3142_{(17,18,22)}$|123|123|8|
|3110|$3143_{(17,18,23)}$|123|123|8|
|3111|$3144_{(17,18,24)}$|123|123|37|
|3112|$3145_{(17,18,25)}$|123|123|25|
|3113|$3146_{(17,18,26)}$|123|123|5|
|3114|$3147_{(17,18,27)}$|123|123|6|
|3115|$3148_{(17,19,20)}$|123|123|15|
|3116|$3149_{(17,19,21)}$|123|123|10|
|3117|$3150_{(17,19,22)}$|123|123|15|
|3118|$3151_{(17,19,23)}$|123|123|14|
|3119|$3152_{(17,19,24)}$|123|123|29|
|3120|$3153_{(17,19,25)}$|123|123|15|
|3121|$3154_{(17,19,26)}$|123|123|13|
|3122|$3155_{(17,19,27)}$|123|123|29|
|3123|$3156_{(17,20,21)}$|123|123|15|
|3124|$3157_{(17,20,22)}$|123|123|14|
|3125|$3158_{(17,20,23)}$|123|123|34|
|3126|$3159_{(17,20,24)}$|123|123|14|
|3127|$3160_{(17,20,25)}$|123|123|14|
|3128|$3161_{(17,20,26)}$|123|123|26|
|3129|$3162_{(17,20,27)}$|123|123|14|
|3130|$3163_{(17,21,22)}$|123|123|32|
|3131|$3164_{(17,21,23)}$|123|123|14|
|3132|$3165_{(17,21,24)}$|123|123|15|
|3133|$3166_{(17,21,25)}$|123|123|32|
|3134|$3167_{(17,21,26)}$|123|123|13|
|3135|$3168_{(17,21,27)}$|123|123|15|
|3136|$3169_{(17,22,23)}$|123|123|15|
|3137|$3170_{(17,22,24)}$|123|123|10|
|3138|$3171_{(17,22,25)}$|123|123|15|
|3139|$3172_{(17,22,26)}$|123|123|13|
|3140|$3173_{(17,22,27)}$|123|123|29|
|3141|$3174_{(17,23,24)}$|123|123|15|
|3142|$3175_{(17,23,25)}$|123|123|14|
|3143|$3176_{(17,23,26)}$|123|123|26|
|3144|$3177_{(17,23,27)}$|123|123|14|
|3145|$3178_{(17,24,25)}$|123|123|32|
|3146|$3179_{(17,24,26)}$|123|123|13|
|3147|$3180_{(17,24,27)}$|123|123|38|
|3148|$3181_{(17,25,26)}$|123|123|26|
|3149|$3182_{(17,25,27)}$|123|123|52|
|3150|$3183_{(17,26,27)}$|123|123|6|

</details>

<details>
<summary>Groups 3,151–3,300</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3151|$3184_{(18,19,20)}$|123|123|10|
|3152|$3185_{(18,19,21)}$|123|123|15|
|3153|$3186_{(18,19,22)}$|123|123|15|
|3154|$3187_{(18,19,23)}$|123|123|17|
|3155|$3188_{(18,19,24)}$|123|123|14|
|3156|$3189_{(18,19,25)}$|123|123|15|
|3157|$3190_{(18,19,26)}$|123|123|29|
|3158|$3191_{(18,19,27)}$|123|123|13|
|3159|$3192_{(18,20,21)}$|123|123|15|
|3160|$3193_{(18,20,22)}$|123|123|64|
|3161|$3194_{(18,20,23)}$|123|123|15|
|3162|$3195_{(18,20,24)}$|123|123|14|
|3163|$3196_{(18,20,25)}$|123|123|32|
|3164|$3197_{(18,20,26)}$|123|123|15|
|3165|$3198_{(18,20,27)}$|123|123|13|
|3166|$3199_{(18,21,22)}$|123|123|14|
|3167|$3200_{(18,21,23)}$|123|123|42|
|3168|$3201_{(18,21,24)}$|123|123|34|
|3169|$3202_{(18,21,25)}$|123|123|42|
|3170|$3203_{(18,21,26)}$|123|123|14|
|3171|$3204_{(18,21,27)}$|123|123|26|
|3172|$3205_{(18,22,23)}$|123|123|10|
|3173|$3206_{(18,22,24)}$|123|123|15|
|3174|$3207_{(18,22,25)}$|123|123|15|
|3175|$3208_{(18,22,26)}$|123|123|29|
|3176|$3209_{(18,22,27)}$|123|123|13|
|3177|$3210_{(18,23,24)}$|123|123|15|
|3178|$3211_{(18,23,25)}$|123|123|64|
|3179|$3212_{(18,23,26)}$|123|123|15|
|3180|$3213_{(18,23,27)}$|123|123|13|
|3181|$3214_{(18,24,25)}$|123|123|14|
|3182|$3215_{(18,24,26)}$|123|123|42|
|3183|$3216_{(18,24,27)}$|123|123|26|
|3184|$3217_{(18,25,26)}$|123|123|59|
|3185|$3218_{(18,25,27)}$|123|123|26|
|3186|$3219_{(18,26,27)}$|123|123|26|
|3187|$3220_{(19,20,21)}$|12|13|4|
|3188|$3221_{(19,20,22)}$|123|123|5|
|3189|$3222_{(19,20,23)}$|123|123|6|
|3190|$3223_{(19,20,24)}$|123|123|7|
|3191|$3224_{(19,20,25)}$|123|123|5|
|3192|$3225_{(19,20,26)}$|123|123|6|
|3193|$3226_{(19,20,27)}$|123|123|7|
|3194|$3227_{(19,21,22)}$|123|123|5|
|3195|$3228_{(19,21,23)}$|123|123|9|
|3196|$3229_{(19,21,24)}$|123|123|6|
|3197|$3230_{(19,21,25)}$|123|123|5|
|3198|$3231_{(19,21,26)}$|123|123|9|
|3199|$3232_{(19,21,27)}$|123|123|6|
|3200|$3233_{(19,22,23)}$|123|123|6|
|3201|$3234_{(19,22,24)}$|123|123|6|
|3202|$3235_{(19,22,25)}$|12|12|4|
|3203|$3236_{(19,22,26)}$|123|123|7|
|3204|$3237_{(19,22,27)}$|123|123|7|
|3205|$3238_{(19,23,24)}$|123|123|10|
|3206|$3239_{(19,23,25)}$|123|123|11|
|3207|$3240_{(19,23,26)}$|123|123|10|
|3208|$3241_{(19,23,27)}$|12|12|12|
|3209|$3242_{(19,24,25)}$|123|123|11|
|3210|$3243_{(19,24,26)}$|123|123|17|
|3211|$3244_{(19,24,27)}$|123|123|10|
|3212|$3245_{(19,25,26)}$|123|123|6|
|3213|$3246_{(19,25,27)}$|123|123|6|
|3214|$3247_{(19,26,27)}$|123|123|10|
|3215|$3248_{(20,21,22)}$|123|123|24|
|3216|$3249_{(20,21,23)}$|123|123|5|
|3217|$3250_{(20,21,24)}$|123|123|6|
|3218|$3251_{(20,21,25)}$|123|123|25|
|3219|$3252_{(20,21,26)}$|123|123|5|
|3220|$3253_{(20,21,27)}$|123|123|6|
|3221|$3254_{(20,22,23)}$|123|123|26|
|3222|$3255_{(20,22,24)}$|123|123|27|
|3223|$3256_{(20,22,25)}$|123|123|10|
|3224|$3257_{(20,22,26)}$|123|123|11|
|3225|$3258_{(20,22,27)}$|123|123|28|
|3226|$3259_{(20,23,24)}$|123|123|6|
|3227|$3260_{(20,23,25)}$|123|123|7|
|3228|$3261_{(20,23,26)}$|12|12|4|
|3229|$3262_{(20,23,27)}$|123|123|7|
|3230|$3263_{(20,24,25)}$|123|123|30|
|3231|$3264_{(20,24,26)}$|123|123|11|
|3232|$3265_{(20,24,27)}$|123|123|10|
|3233|$3266_{(20,25,26)}$|123|123|26|
|3234|$3267_{(20,25,27)}$|123|123|27|
|3235|$3268_{(20,26,27)}$|123|123|6|
|3236|$3269_{(21,22,23)}$|123|123|34|
|3237|$3270_{(21,22,24)}$|123|123|26|
|3238|$3271_{(21,22,25)}$|123|123|10|
|3239|$3272_{(21,22,26)}$|123|123|17|
|3240|$3273_{(21,22,27)}$|123|123|11|
|3241|$3274_{(21,23,24)}$|123|123|26|
|3242|$3275_{(21,23,25)}$|12|12|12|
|3243|$3276_{(21,23,26)}$|123|123|10|
|3244|$3277_{(21,23,27)}$|123|123|35|
|3245|$3278_{(21,24,25)}$|123|123|7|
|3246|$3279_{(21,24,26)}$|123|123|7|
|3247|$3280_{(21,24,27)}$|12|12|4|
|3248|$3281_{(21,25,26)}$|123|123|34|
|3249|$3282_{(21,25,27)}$|123|123|36|
|3250|$3283_{(21,26,27)}$|123|123|26|
|3251|$3284_{(22,23,24)}$|12|13|4|
|3252|$3285_{(22,23,25)}$|123|123|5|
|3253|$3286_{(22,23,26)}$|123|123|6|
|3254|$3287_{(22,23,27)}$|123|123|7|
|3255|$3288_{(22,24,25)}$|123|123|5|
|3256|$3289_{(22,24,26)}$|123|123|9|
|3257|$3290_{(22,24,27)}$|123|123|6|
|3258|$3291_{(22,25,26)}$|123|123|6|
|3259|$3292_{(22,25,27)}$|123|123|6|
|3260|$3293_{(22,26,27)}$|123|123|10|
|3261|$3294_{(23,24,25)}$|123|123|25|
|3262|$3295_{(23,24,26)}$|123|123|5|
|3263|$3296_{(23,24,27)}$|123|123|6|
|3264|$3297_{(23,25,26)}$|123|123|26|
|3265|$3298_{(23,25,27)}$|123|123|40|
|3266|$3299_{(23,26,27)}$|123|123|6|
|3267|$3300_{(24,25,26)}$|123|123|34|
|3268|$3301_{(24,25,27)}$|123|123|26|
|3269|$3302_{(24,26,27)}$|123|123|36|
|3270|$3303_{(25,26,27)}$|12|13|4|
|3271\*|$3304_{(1,2,3,4)}$|124|123|65|
|3272\*|$3305_{(1,2,3,5)}$|124|123|66|
|3273\*|$3306_{(1,2,3,6)}$|124|123|67|
|3274\*|$3307_{(1,2,3,7)}$|124|123|65|
|3275\*|$3308_{(1,2,3,8)}$|124|123|66|
|3276\*|$3309_{(1,2,3,9)}$|124|123|67|
|3277\*|$3310_{(1,2,3,10)}$|124|123|65|
|3278\*|$3311_{(1,2,3,11)}$|124|123|66|
|3279\*|$3312_{(1,2,3,12)}$|124|123|67|
|3280\*|$3313_{(1,2,3,13)}$|124|123|68|
|3281\*|$3314_{(1,2,3,14)}$|124|123|68|
|3282\*|$3315_{(1,2,3,15)}$|124|123|68|
|3283\*|$3316_{(1,2,3,16)}$|124|123|68|
|3284\*|$3317_{(1,2,3,17)}$|124|123|68|
|3285\*|$3318_{(1,2,3,18)}$|124|123|68|
|3286\*|$3319_{(1,2,3,19)}$|124|123|65|
|3287\*|$3320_{(1,2,3,20)}$|124|123|66|
|3288\*|$3321_{(1,2,3,21)}$|124|123|67|
|3289\*|$3322_{(1,2,3,22)}$|124|123|68|
|3290\*|$3323_{(1,2,3,23)}$|124|123|68|
|3291\*|$3324_{(1,2,3,24)}$|124|123|68|
|3292\*|$3325_{(1,2,3,25)}$|124|123|68|
|3293\*|$3326_{(1,2,3,26)}$|124|123|68|
|3294\*|$3327_{(1,2,3,27)}$|124|123|68|
|3295\*|$3328_{(1,2,4,5)}$|123|123|69|
|3296\*|$3329_{(1,2,4,6)}$|123|123|70|
|3297\*|$3330_{(1,2,4,7)}$|123|123|71|
|3298\*|$3335_{(1,2,4,12)}$|123|123|72|
|3299\*|$3351_{(1,2,5,6)}$|123|123|73|
|3300\*|$3352_{(1,2,5,7)}$|123|123|72|

</details>

<details>
<summary>Groups 3,301–3,450</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3301\*|$3353_{(1,2,5,8)}$|123|123|74|
|3302\*|$3354_{(1,2,5,9)}$|123|123|75|
|3303\*|$3375_{(1,2,6,9)}$|123|123|76|
|3304\*|$3394_{(1,2,7,8)}$|123|123|69|
|3305\*|$3395_{(1,2,7,9)}$|123|123|70|
|3306\*|$3414_{(1,2,8,9)}$|123|123|73|
|3307\*|$3451_{(1,2,10,11)}$|123|123|69|
|3308\*|$3452_{(1,2,10,12)}$|123|123|70|
|3309\*|$3459_{(1,2,10,19)}$|123|123|71|
|3310\*|$3468_{(1,2,11,12)}$|123|123|73|
|3311\*|$3475_{(1,2,11,19)}$|123|123|72|
|3312\*|$3476_{(1,2,11,20)}$|123|123|74|
|3313\*|$3477_{(1,2,11,21)}$|123|123|75|
|3314\*|$3484_{(1,2,12,13)}$|123|123|77|
|3315\*|$3492_{(1,2,12,21)}$|123|123|76|
|3316\*|$3494_{(1,2,12,23)}$|123|123|78|
|3317\*|$3495_{(1,2,12,24)}$|123|123|79|
|3318\*|$3499_{(1,2,13,14)}$|123|123|80|
|3319\*|$3500_{(1,2,13,15)}$|123|123|81|
|3320\*|$3504_{(1,2,13,19)}$|123|123|72|
|3321\*|$3505_{(1,2,13,20)}$|123|123|82|
|3322\*|$3510_{(1,2,13,25)}$|123|123|83|
|3323\*|$3511_{(1,2,13,26)}$|123|123|73|
|3324\*|$3513_{(1,2,14,15)}$|123|123|80|
|3325\*|$3523_{(1,2,14,25)}$|123|123|84|
|3326\*|$3524_{(1,2,14,26)}$|123|123|85|
|3327\*|$3525_{(1,2,14,27)}$|123|123|83|
|3328\*|$3526_{(1,2,15,16)}$|123|123|86|
|3329\*|$3527_{(1,2,15,17)}$|123|123|70|
|3330\*|$3537_{(1,2,15,27)}$|123|123|84|
|3331\*|$3538_{(1,2,16,17)}$|123|123|80|
|3332\*|$3539_{(1,2,16,18)}$|123|123|81|
|3333\*|$3549_{(1,2,17,18)}$|123|123|80|
|3334\*|$3568_{(1,2,19,20)}$|123|123|69|
|3335\*|$3569_{(1,2,19,21)}$|123|123|70|
|3336\*|$3576_{(1,2,20,21)}$|123|123|73|
|3337\*|$3589_{(1,2,22,23)}$|123|123|80|
|3338\*|$3590_{(1,2,22,24)}$|123|123|81|
|3339\*|$3594_{(1,2,23,24)}$|123|123|80|
|3340\*|$3595_{(1,2,23,25)}$|123|123|87|
|3341\*|$3601_{(1,2,25,26)}$|123|123|80|
|3342\*|$3602_{(1,2,25,27)}$|123|123|81|
|3343\*|$3603_{(1,2,26,27)}$|123|123|80|
|3344\*|$3605_{(1,3,4,6)}$|123|123|69|
|3345\*|$3606_{(1,3,4,7)}$|123|123|71|
|3346\*|$3608_{(1,3,4,9)}$|123|123|70|
|3347\*|$3610_{(1,3,4,11)}$|123|123|88|
|3348\*|$3613_{(1,3,4,14)}$|123|123|76|
|3349\*|$3616_{(1,3,4,17)}$|123|123|89|
|3350\*|$3623_{(1,3,4,24)}$|123|123|90|
|3351\*|$3626_{(1,3,4,27)}$|123|123|91|
|3352\*|$3627_{(1,3,5,6)}$|123|123|87|
|3353\*|$3628_{(1,3,5,7)}$|123|123|92|
|3354\*|$3630_{(1,3,5,9)}$|123|123|93|
|3355\*|$3631_{(1,3,5,10)}$|123|123|89|
|3356\*|$3639_{(1,3,5,18)}$|123|123|72|
|3357\*|$3651_{(1,3,6,9)}$|123|123|74|
|3358\*|$3670_{(1,3,7,8)}$|123|123|94|
|3359\*|$3671_{(1,3,7,9)}$|123|123|69|
|3360\*|$3676_{(1,3,7,14)}$|123|123|65|
|3361\*|$3690_{(1,3,8,9)}$|123|123|87|
|3362\*|$3695_{(1,3,8,14)}$|123|123|72|
|3363\*|$3728_{(1,3,10,12)}$|123|123|69|
|3364\*|$3735_{(1,3,10,19)}$|123|123|71|
|3365\*|$3737_{(1,3,10,21)}$|123|123|70|
|3366\*|$3744_{(1,3,11,12)}$|123|123|87|
|3367\*|$3751_{(1,3,11,19)}$|123|123|92|
|3368\*|$3753_{(1,3,11,21)}$|123|123|93|
|3369\*|$3761_{(1,3,12,14)}$|123|123|95|
|3370\*|$3768_{(1,3,12,21)}$|123|123|74|
|3371\*|$3775_{(1,3,13,14)}$|123|123|96|
|3372\*|$3776_{(1,3,13,15)}$|123|123|80|
|3373\*|$3786_{(1,3,13,25)}$|123|123|83|
|3374\*|$3788_{(1,3,13,27)}$|123|123|73|
|3375\*|$3789_{(1,3,14,15)}$|123|123|96|
|3376\*|$3790_{(1,3,14,16)}$|123|123|86|
|3377\*|$3792_{(1,3,14,18)}$|123|123|70|
|3378\*|$3793_{(1,3,14,19)}$|123|123|82|
|3379\*|$3799_{(1,3,14,25)}$|123|123|85|
|3380\*|$3801_{(1,3,14,27)}$|123|123|83|
|3381\*|$3811_{(1,3,15,25)}$|123|123|84|
|3382\*|$3813_{(1,3,15,27)}$|123|123|85|
|3383\*|$3814_{(1,3,16,17)}$|123|123|96|
|3384\*|$3815_{(1,3,16,18)}$|123|123|80|
|3385\*|$3820_{(1,3,16,23)}$|123|123|97|
|3386\*|$3825_{(1,3,17,18)}$|123|123|96|
|3387\*|$3829_{(1,3,17,22)}$|123|123|72|
|3388\*|$3839_{(1,3,18,23)}$|123|123|72|
|3389\*|$3845_{(1,3,19,21)}$|123|123|69|
|3390\*|$3852_{(1,3,20,21)}$|123|123|87|
|3391\*|$3865_{(1,3,22,23)}$|123|123|96|
|3392\*|$3866_{(1,3,22,24)}$|123|123|80|
|3393\*|$3870_{(1,3,23,24)}$|123|123|96|
|3394\*|$3877_{(1,3,25,26)}$|123|123|96|
|3395\*|$3878_{(1,3,25,27)}$|123|123|80|
|3396\*|$3879_{(1,3,26,27)}$|123|123|96|
|3397\*|$3880_{(1,4,5,6)}$|123|123|74|
|3398\*|$3881_{(1,4,5,7)}$|123|123|66|
|3399\*|$3882_{(1,4,5,8)}$|123|123|73|
|3400\*|$3883_{(1,4,5,9)}$|123|123|75|
|3401\*|$3902_{(1,4,6,7)}$|123|123|66|
|3402\*|$3904_{(1,4,6,9)}$|123|123|73|
|3403\*|$3923_{(1,4,7,8)}$|124|123|67|
|3404\*|$3924_{(1,4,7,9)}$|124|123|67|
|3405\*|$3925_{(1,4,7,10)}$|124|123|65|
|3406\*|$3926_{(1,4,7,11)}$|124|123|68|
|3407\*|$3927_{(1,4,7,12)}$|124|123|68|
|3408\*|$3928_{(1,4,7,13)}$|124|123|66|
|3409\*|$3929_{(1,4,7,14)}$|124|123|68|
|3410\*|$3930_{(1,4,7,15)}$|124|123|68|
|3411\*|$3931_{(1,4,7,16)}$|124|123|67|
|3412\*|$3932_{(1,4,7,17)}$|124|123|68|
|3413\*|$3933_{(1,4,7,18)}$|124|123|68|
|3414\*|$3934_{(1,4,7,19)}$|124|123|65|
|3415\*|$3935_{(1,4,7,20)}$|124|123|68|
|3416\*|$3936_{(1,4,7,21)}$|124|123|68|
|3417\*|$3937_{(1,4,7,22)}$|124|123|66|
|3418\*|$3938_{(1,4,7,23)}$|124|123|68|
|3419\*|$3939_{(1,4,7,24)}$|124|123|68|
|3420\*|$3940_{(1,4,7,25)}$|124|123|67|
|3421\*|$3941_{(1,4,7,26)}$|124|123|68|
|3422\*|$3942_{(1,4,7,27)}$|124|123|68|
|3423\*|$3943_{(1,4,8,9)}$|123|123|76|
|3424\*|$3982_{(1,4,10,13)}$|123|123|69|
|3425\*|$3985_{(1,4,10,16)}$|123|123|70|
|3426\*|$3988_{(1,4,10,19)}$|123|123|71|
|3427\*|$3999_{(1,4,11,14)}$|123|123|80|
|3428\*|$4002_{(1,4,11,17)}$|123|123|81|
|3429\*|$4006_{(1,4,11,21)}$|123|123|83|
|3430\*|$4009_{(1,4,11,24)}$|123|123|73|
|3431\*|$4015_{(1,4,12,15)}$|123|123|80|
|3432\*|$4018_{(1,4,12,18)}$|123|123|81|
|3433\*|$4030_{(1,4,13,16)}$|123|123|73|
|3434\*|$4033_{(1,4,13,19)}$|123|123|72|
|3435\*|$4036_{(1,4,13,22)}$|123|123|74|
|3436\*|$4039_{(1,4,13,25)}$|123|123|75|
|3437\*|$4044_{(1,4,14,17)}$|123|123|80|
|3438\*|$4048_{(1,4,14,21)}$|123|123|84|
|3439\*|$4051_{(1,4,14,24)}$|123|123|85|
|3440\*|$4054_{(1,4,14,27)}$|123|123|83|
|3441\*|$4057_{(1,4,15,18)}$|123|123|80|
|3442\*|$4075_{(1,4,16,25)}$|123|123|76|
|3443\*|$4081_{(1,4,17,21)}$|123|123|72|
|3444\*|$4087_{(1,4,17,27)}$|123|123|84|
|3445\*|$4099_{(1,4,19,22)}$|123|123|69|
|3446\*|$4107_{(1,4,20,23)}$|123|123|80|
|3447\*|$4110_{(1,4,20,26)}$|123|123|81|
|3448\*|$4114_{(1,4,21,24)}$|123|123|80|
|3449\*|$4117_{(1,4,21,27)}$|123|123|81|
|3450\*|$4120_{(1,4,22,25)}$|123|123|73|

</details>

<details>
<summary>Groups 3,451–3,600</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3451\*|$4125_{(1,4,23,26)}$|123|123|80|
|3452\*|$4129_{(1,4,24,27)}$|123|123|80|
|3453\*|$4135_{(1,5,6,9)}$|123|123|98|
|3454\*|$4154_{(1,5,7,8)}$|123|123|99|
|3455\*|$4155_{(1,5,7,9)}$|123|123|100|
|3456\*|$4174_{(1,5,8,9)}$|123|123|98|
|3457\*|$4193_{(1,5,9,10)}$|124|123|101|
|3458\*|$4194_{(1,5,9,11)}$|124|123|102|
|3459\*|$4195_{(1,5,9,12)}$|124|123|102|
|3460\*|$4196_{(1,5,9,13)}$|124|123|102|
|3461\*|$4197_{(1,5,9,14)}$|124|123|103|
|3462\*|$4198_{(1,5,9,15)}$|124|123|102|
|3463\*|$4199_{(1,5,9,16)}$|124|123|102|
|3464\*|$4200_{(1,5,9,17)}$|124|123|102|
|3465\*|$4201_{(1,5,9,18)}$|124|123|104|
|3466\*|$4202_{(1,5,9,19)}$|124|123|101|
|3467\*|$4203_{(1,5,9,20)}$|124|123|102|
|3468\*|$4204_{(1,5,9,21)}$|124|123|102|
|3469\*|$4205_{(1,5,9,22)}$|124|123|102|
|3470\*|$4206_{(1,5,9,23)}$|124|123|103|
|3471\*|$4207_{(1,5,9,24)}$|124|123|102|
|3472\*|$4208_{(1,5,9,25)}$|124|123|102|
|3473\*|$4209_{(1,5,9,26)}$|124|123|102|
|3474\*|$4210_{(1,5,9,27)}$|124|123|104|
|3475\*|$4214_{(1,5,10,14)}$|123|123|105|
|3476\*|$4218_{(1,5,10,18)}$|123|123|106|
|3477\*|$4219_{(1,5,10,19)}$|123|123|107|
|3478\*|$4223_{(1,5,10,23)}$|123|123|108|
|3479\*|$4231_{(1,5,11,15)}$|123|123|109|
|3480\*|$4232_{(1,5,11,16)}$|123|123|110|
|3481\*|$4237_{(1,5,11,21)}$|123|123|111|
|3482\*|$4247_{(1,5,12,16)}$|123|123|86|
|3483\*|$4254_{(1,5,12,23)}$|123|123|94|
|3484\*|$4258_{(1,5,12,27)}$|123|123|70|
|3485\*|$4262_{(1,5,13,17)}$|123|123|109|
|3486\*|$4270_{(1,5,13,25)}$|123|123|111|
|3487\*|$4276_{(1,5,14,18)}$|123|123|59|
|3488\*|$4277_{(1,5,14,19)}$|123|123|112|
|3489\*|$4281_{(1,5,14,23)}$|123|123|113|
|3490\*|$4285_{(1,5,14,27)}$|123|123|114|
|3491\*|$4286_{(1,5,15,16)}$|123|123|77|
|3492\*|$4291_{(1,5,15,21)}$|123|123|115|
|3493\*|$4296_{(1,5,15,26)}$|123|123|78|
|3494\*|$4316_{(1,5,17,25)}$|123|123|115|
|3495\*|$4319_{(1,5,18,19)}$|123|123|116|
|3496\*|$4327_{(1,5,18,27)}$|123|123|117|
|3497\*|$4331_{(1,5,19,23)}$|123|123|105|
|3498\*|$4335_{(1,5,19,27)}$|123|123|106|
|3499\*|$4339_{(1,5,20,24)}$|123|123|109|
|3500\*|$4352_{(1,5,22,26)}$|123|123|109|
|3501\*|$4357_{(1,5,23,27)}$|123|123|59|
|3502\*|$4365_{(1,6,7,9)}$|123|123|99|
|3503\*|$4367_{(1,6,7,11)}$|123|123|88|
|3504\*|$4373_{(1,6,7,17)}$|123|123|76|
|3505\*|$4383_{(1,6,7,27)}$|123|123|90|
|3506\*|$4387_{(1,6,8,12)}$|123|123|89|
|3507\*|$4425_{(1,6,10,15)}$|123|123|105|
|3508\*|$4429_{(1,6,10,19)}$|123|123|107|
|3509\*|$4434_{(1,6,10,24)}$|123|123|108|
|3510\*|$4442_{(1,6,11,16)}$|123|123|86|
|3511\*|$4447_{(1,6,11,21)}$|123|123|111|
|3512\*|$4452_{(1,6,11,26)}$|123|123|70|
|3513\*|$4467_{(1,6,12,26)}$|123|123|79|
|3514\*|$4473_{(1,6,13,18)}$|123|123|109|
|3515\*|$4480_{(1,6,13,25)}$|123|123|111|
|3516\*|$4490_{(1,6,14,22)}$|123|123|118|
|3517\*|$4495_{(1,6,14,27)}$|123|123|111|
|3518\*|$4499_{(1,6,15,19)}$|123|123|112|
|3519\*|$4504_{(1,6,15,24)}$|123|123|113|
|3520\*|$4512_{(1,6,16,21)}$|123|123|119|
|3521\*|$4535_{(1,6,18,25)}$|123|123|115|
|3522\*|$4542_{(1,6,19,24)}$|123|123|105|
|3523\*|$4563_{(1,6,22,27)}$|123|123|109|
|3524\*|$4574_{(1,7,8,9)}$|123|123|74|
|3525\*|$4616_{(1,7,10,16)}$|123|123|69|
|3526\*|$4619_{(1,7,10,19)}$|123|123|71|
|3527\*|$4625_{(1,7,10,25)}$|123|123|70|
|3528\*|$4630_{(1,7,11,14)}$|123|123|96|
|3529\*|$4633_{(1,7,11,17)}$|123|123|80|
|3530\*|$4637_{(1,7,11,21)}$|123|123|83|
|3531\*|$4643_{(1,7,11,27)}$|123|123|73|
|3532\*|$4646_{(1,7,12,15)}$|123|123|96|
|3533\*|$4649_{(1,7,12,18)}$|123|123|80|
|3534\*|$4661_{(1,7,13,16)}$|123|123|87|
|3535\*|$4664_{(1,7,13,19)}$|123|123|92|
|3536\*|$4670_{(1,7,13,25)}$|123|123|93|
|3537\*|$4675_{(1,7,14,17)}$|123|123|96|
|3538\*|$4679_{(1,7,14,21)}$|123|123|85|
|3539\*|$4685_{(1,7,14,27)}$|123|123|83|
|3540\*|$4688_{(1,7,15,18)}$|123|123|96|
|3541\*|$4706_{(1,7,16,25)}$|123|123|74|
|3542\*|$4712_{(1,7,17,21)}$|123|123|84|
|3543\*|$4718_{(1,7,17,27)}$|123|123|85|
|3544\*|$4730_{(1,7,19,22)}$|123|123|94|
|3545\*|$4733_{(1,7,19,25)}$|123|123|69|
|3546\*|$4738_{(1,7,20,23)}$|123|123|96|
|3547\*|$4741_{(1,7,20,26)}$|123|123|80|
|3548\*|$4745_{(1,7,21,24)}$|123|123|96|
|3549\*|$4748_{(1,7,21,27)}$|123|123|80|
|3550\*|$4751_{(1,7,22,25)}$|123|123|87|
|3551\*|$4756_{(1,7,23,26)}$|123|123|96|
|3552\*|$4760_{(1,7,24,27)}$|123|123|96|
|3553\*|$4788_{(1,8,10,17)}$|123|123|105|
|3554\*|$4790_{(1,8,10,19)}$|123|123|107|
|3555\*|$4797_{(1,8,10,26)}$|123|123|108|
|3556\*|$4805_{(1,8,11,18)}$|123|123|109|
|3557\*|$4808_{(1,8,11,21)}$|123|123|111|
|3558\*|$4809_{(1,8,11,22)}$|123|123|110|
|3559\*|$4841_{(1,8,13,25)}$|123|123|111|
|3560\*|$4849_{(1,8,14,20)}$|123|123|118|
|3561\*|$4856_{(1,8,14,27)}$|123|123|111|
|3562\*|$4876_{(1,8,16,24)}$|123|123|110|
|3563\*|$4881_{(1,8,17,19)}$|123|123|112|
|3564\*|$4888_{(1,8,17,26)}$|123|123|113|
|3565\*|$4892_{(1,8,18,21)}$|123|123|115|
|3566\*|$4905_{(1,8,19,26)}$|123|123|105|
|3567\*|$4913_{(1,8,20,27)}$|123|123|109|
|3568\*|$4938_{(1,9,10,14)}$|123|123|120|
|3569\*|$4942_{(1,9,10,18)}$|123|123|105|
|3570\*|$4943_{(1,9,10,19)}$|123|123|107|
|3571\*|$4951_{(1,9,10,27)}$|123|123|108|
|3572\*|$4955_{(1,9,11,15)}$|123|123|121|
|3573\*|$4961_{(1,9,11,21)}$|123|123|111|
|3574\*|$4962_{(1,9,11,22)}$|123|123|110|
|3575\*|$4986_{(1,9,13,17)}$|123|123|121|
|3576\*|$4994_{(1,9,13,25)}$|123|123|111|
|3577\*|$5000_{(1,9,14,18)}$|123|123|122|
|3578\*|$5001_{(1,9,14,19)}$|123|123|123|
|3579\*|$5009_{(1,9,14,27)}$|123|123|124|
|3580\*|$5010_{(1,9,15,16)}$|123|123|87|
|3581\*|$5015_{(1,9,15,21)}$|123|123|118|
|3582\*|$5028_{(1,9,16,23)}$|123|123|110|
|3583\*|$5040_{(1,9,17,25)}$|123|123|118|
|3584\*|$5043_{(1,9,18,19)}$|123|123|112|
|3585\*|$5051_{(1,9,18,27)}$|123|123|113|
|3586\*|$5055_{(1,9,19,23)}$|123|123|120|
|3587\*|$5059_{(1,9,19,27)}$|123|123|105|
|3588\*|$5063_{(1,9,20,24)}$|123|123|121|
|3589\*|$5076_{(1,9,22,26)}$|123|123|121|
|3590\*|$5081_{(1,9,23,27)}$|123|123|122|
|3591\*|$5088_{(1,10,11,12)}$|123|123|74|
|3592\*|$5095_{(1,10,11,19)}$|123|123|66|
|3593\*|$5096_{(1,10,11,20)}$|123|123|73|
|3594\*|$5097_{(1,10,11,21)}$|123|123|75|
|3595\*|$5105_{(1,10,12,14)}$|123|123|125|
|3596\*|$5110_{(1,10,12,19)}$|123|123|66|
|3597\*|$5112_{(1,10,12,21)}$|123|123|73|
|3598\*|$5114_{(1,10,12,23)}$|123|123|126|
|3599\*|$5116_{(1,10,12,25)}$|123|123|94|
|3600\*|$5121_{(1,10,13,16)}$|123|123|74|

</details>

<details>
<summary>Groups 3,601–3,750</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3601\*|$5124_{(1,10,13,19)}$|123|123|66|
|3602\*|$5127_{(1,10,13,22)}$|123|123|73|
|3603\*|$5130_{(1,10,13,25)}$|123|123|75|
|3604\*|$5136_{(1,10,14,18)}$|123|123|85|
|3605\*|$5137_{(1,10,14,19)}$|123|123|68|
|3606\*|$5141_{(1,10,14,23)}$|123|123|80|
|3607\*|$5145_{(1,10,14,27)}$|123|123|83|
|3608\*|$5149_{(1,10,15,19)}$|123|123|68|
|3609\*|$5154_{(1,10,15,24)}$|123|123|80|
|3610\*|$5160_{(1,10,16,19)}$|123|123|66|
|3611\*|$5166_{(1,10,16,25)}$|123|123|73|
|3612\*|$5170_{(1,10,17,19)}$|123|123|68|
|3613\*|$5177_{(1,10,17,26)}$|123|123|80|
|3614\*|$5179_{(1,10,18,19)}$|123|123|68|
|3615\*|$5187_{(1,10,18,27)}$|123|123|80|
|3616\*|$5188_{(1,10,19,20)}$|124|123|67|
|3617\*|$5189_{(1,10,19,21)}$|124|123|67|
|3618\*|$5190_{(1,10,19,22)}$|124|123|67|
|3619\*|$5191_{(1,10,19,23)}$|124|123|68|
|3620\*|$5192_{(1,10,19,24)}$|124|123|68|
|3621\*|$5193_{(1,10,19,25)}$|124|123|67|
|3622\*|$5194_{(1,10,19,26)}$|124|123|68|
|3623\*|$5195_{(1,10,19,27)}$|124|123|68|
|3624\*|$5196_{(1,10,20,21)}$|123|123|76|
|3625\*|$5211_{(1,10,22,25)}$|123|123|76|
|3626\*|$5217_{(1,10,23,27)}$|123|123|84|
|3627\*|$5232_{(1,11,12,21)}$|123|123|98|
|3628\*|$5246_{(1,11,13,21)}$|123|123|102|
|3629\*|$5248_{(1,11,13,23)}$|123|123|109|
|3630\*|$5250_{(1,11,13,25)}$|123|123|111|
|3631\*|$5255_{(1,11,14,17)}$|123|123|113|
|3632\*|$5259_{(1,11,14,21)}$|123|123|103|
|3633\*|$5262_{(1,11,14,24)}$|123|123|59|
|3634\*|$5265_{(1,11,14,27)}$|123|123|114|
|3635\*|$5271_{(1,11,15,21)}$|123|123|102|
|3636\*|$5282_{(1,11,16,21)}$|123|123|102|
|3637\*|$5287_{(1,11,16,26)}$|123|123|109|
|3638\*|$5292_{(1,11,17,21)}$|123|123|103|
|3639\*|$5298_{(1,11,17,27)}$|123|123|59|
|3640\*|$5301_{(1,11,18,21)}$|123|123|102|
|3641\*|$5308_{(1,11,19,20)}$|123|123|99|
|3642\*|$5309_{(1,11,19,21)}$|123|123|100|
|3643\*|$5316_{(1,11,20,21)}$|123|123|98|
|3644\*|$5324_{(1,11,21,23)}$|124|123|102|
|3645\*|$5325_{(1,11,21,24)}$|124|123|104|
|3646\*|$5326_{(1,11,21,25)}$|124|123|102|
|3647\*|$5327_{(1,11,21,26)}$|124|123|102|
|3648\*|$5328_{(1,11,21,27)}$|124|123|104|
|3649\*|$5335_{(1,11,23,25)}$|123|123|115|
|3650\*|$5340_{(1,11,24,27)}$|123|123|117|
|3651\*|$5353_{(1,12,13,23)}$|123|123|76|
|3652\*|$5354_{(1,12,13,24)}$|123|123|109|
|3653\*|$5355_{(1,12,13,25)}$|123|123|111|
|3654\*|$5356_{(1,12,13,26)}$|123|123|127|
|3655\*|$5359_{(1,12,14,16)}$|123|123|118|
|3656\*|$5368_{(1,12,14,25)}$|123|123|128|
|3657\*|$5370_{(1,12,14,27)}$|123|123|111|
|3658\*|$5373_{(1,12,15,18)}$|123|123|113|
|3659\*|$5393_{(1,12,16,27)}$|123|123|109|
|3660\*|$5414_{(1,12,19,21)}$|123|123|99|
|3661\*|$5416_{(1,12,19,23)}$|123|123|116|
|3662\*|$5422_{(1,12,20,22)}$|123|123|129|
|3663\*|$5440_{(1,12,23,25)}$|123|123|66|
|3664\*|$5443_{(1,12,24,25)}$|123|123|115|
|3665\*|$5447_{(1,12,25,27)}$|123|123|130|
|3666\*|$5449_{(1,13,14,15)}$|123|123|113|
|3667\*|$5459_{(1,13,14,25)}$|123|123|103|
|3668\*|$5460_{(1,13,14,26)}$|123|123|59|
|3669\*|$5461_{(1,13,14,27)}$|123|123|114|
|3670\*|$5471_{(1,13,15,25)}$|123|123|103|
|3671\*|$5473_{(1,13,15,27)}$|123|123|59|
|3672\*|$5482_{(1,13,16,25)}$|123|123|98|
|3673\*|$5492_{(1,13,17,25)}$|123|123|102|
|3674\*|$5501_{(1,13,18,25)}$|123|123|102|
|3675\*|$5506_{(1,13,19,22)}$|123|123|99|
|3676\*|$5509_{(1,13,19,25)}$|123|123|100|
|3677\*|$5516_{(1,13,20,25)}$|123|123|102|
|3678\*|$5520_{(1,13,21,23)}$|123|123|131|
|3679\*|$5522_{(1,13,21,25)}$|123|123|102|
|3680\*|$5527_{(1,13,22,25)}$|123|123|98|
|3681\*|$5531_{(1,13,23,25)}$|123|123|102|
|3682\*|$5534_{(1,13,24,25)}$|123|123|102|
|3683\*|$5537_{(1,13,25,26)}$|124|123|104|
|3684\*|$5538_{(1,13,25,27)}$|124|123|104|
|3685\*|$5539_{(1,13,26,27)}$|123|123|117|
|3686\*|$5551_{(1,14,15,27)}$|123|123|103|
|3687\*|$5562_{(1,14,16,27)}$|123|123|102|
|3688\*|$5572_{(1,14,17,27)}$|123|123|103|
|3689\*|$5581_{(1,14,18,27)}$|123|123|104|
|3690\*|$5585_{(1,14,19,23)}$|123|123|132|
|3691\*|$5589_{(1,14,19,27)}$|123|123|101|
|3692\*|$5596_{(1,14,20,27)}$|123|123|102|
|3693\*|$5599_{(1,14,21,24)}$|123|123|133|
|3694\*|$5602_{(1,14,21,27)}$|123|123|104|
|3695\*|$5607_{(1,14,22,27)}$|123|123|102|
|3696\*|$5611_{(1,14,23,27)}$|123|123|103|
|3697\*|$5612_{(1,14,24,25)}$|123|123|77|
|3698\*|$5614_{(1,14,24,27)}$|123|123|104|
|3699\*|$5615_{(1,14,25,26)}$|123|123|133|
|3700\*|$5616_{(1,14,25,27)}$|123|123|104|
|3701\*|$5617_{(1,14,26,27)}$|123|123|104|
|3702\*|$5627_{(1,15,16,26)}$|123|123|76|
|3703\*|$5652_{(1,15,19,24)}$|123|123|132|
|3704\*|$5682_{(1,15,25,27)}$|123|123|133|
|3705\*|$5684_{(1,16,17,18)}$|123|123|113|
|3706\*|$5708_{(1,16,19,25)}$|123|123|99|
|3707\*|$5722_{(1,16,21,26)}$|123|123|131|
|3708\*|$5754_{(1,17,19,26)}$|123|123|132|
|3709\*|$5768_{(1,17,21,27)}$|123|123|133|
|3710\*|$5791_{(1,18,19,27)}$|123|123|132|
|3711\*|$5820_{(1,19,20,21)}$|123|123|74|
|3712\*|$5835_{(1,19,22,25)}$|123|123|74|
|3713\*|$5841_{(1,19,23,27)}$|123|123|85|
|3714\*|$5861_{(1,20,23,26)}$|123|123|113|
|3715\*|$5875_{(1,21,23,25)}$|123|123|118|
|3716\*|$5880_{(1,21,24,27)}$|123|123|113|
|3717\*|$5884_{(1,22,23,24)}$|123|123|113|
|3718\*|$5903_{(1,25,26,27)}$|123|123|113|
|3719\*|$5904_{(2,3,4,5)}$|123|123|93|
|3720\*|$5905_{(2,3,4,6)}$|123|123|134|
|3721\*|$5906_{(2,3,4,7)}$|123|123|135|
|3722\*|$5912_{(2,3,4,13)}$|123|123|136|
|3723\*|$5914_{(2,3,4,15)}$|123|123|76|
|3724\*|$5916_{(2,3,4,17)}$|123|123|89|
|3725\*|$5926_{(2,3,4,27)}$|123|123|90|
|3726\*|$5927_{(2,3,5,6)}$|123|123|69|
|3727\*|$5928_{(2,3,5,7)}$|123|123|137|
|3728\*|$5929_{(2,3,5,8)}$|123|123|71|
|3729\*|$5951_{(2,3,6,9)}$|123|123|74|
|3730\*|$5970_{(2,3,7,8)}$|123|123|93|
|3731\*|$5971_{(2,3,7,9)}$|123|123|134|
|3732\*|$5975_{(2,3,7,13)}$|123|123|65|
|3733\*|$5976_{(2,3,7,14)}$|123|123|72|
|3734\*|$5990_{(2,3,8,9)}$|123|123|69|
|3735\*|$6027_{(2,3,10,11)}$|123|123|93|
|3736\*|$6028_{(2,3,10,12)}$|123|123|134|
|3737\*|$6035_{(2,3,10,19)}$|123|123|135|
|3738\*|$6044_{(2,3,11,12)}$|123|123|69|
|3739\*|$6051_{(2,3,11,19)}$|123|123|137|
|3740\*|$6052_{(2,3,11,20)}$|123|123|71|
|3741\*|$6068_{(2,3,12,21)}$|123|123|74|
|3742\*|$6075_{(2,3,13,14)}$|123|123|80|
|3743\*|$6076_{(2,3,13,15)}$|123|123|81|
|3744\*|$6086_{(2,3,13,25)}$|123|123|73|
|3745\*|$6089_{(2,3,14,15)}$|123|123|80|
|3746\*|$6099_{(2,3,14,25)}$|123|123|85|
|3747\*|$6100_{(2,3,14,26)}$|123|123|83|
|3748\*|$6101_{(2,3,14,27)}$|123|123|73|
|3749\*|$6112_{(2,3,15,26)}$|123|123|84|
|3750\*|$6113_{(2,3,15,27)}$|123|123|85|

</details>

<details>
<summary>Groups 3,751–3,900</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3751\*|$6114_{(2,3,16,17)}$|123|123|80|
|3752\*|$6115_{(2,3,16,18)}$|123|123|81|
|3753\*|$6119_{(2,3,16,22)}$|123|123|72|
|3754\*|$6121_{(2,3,16,24)}$|123|123|97|
|3755\*|$6125_{(2,3,17,18)}$|123|123|80|
|3756\*|$6131_{(2,3,17,24)}$|123|123|72|
|3757\*|$6144_{(2,3,19,20)}$|123|123|93|
|3758\*|$6145_{(2,3,19,21)}$|123|123|134|
|3759\*|$6152_{(2,3,20,21)}$|123|123|69|
|3760\*|$6165_{(2,3,22,23)}$|123|123|80|
|3761\*|$6166_{(2,3,22,24)}$|123|123|81|
|3762\*|$6170_{(2,3,23,24)}$|123|123|80|
|3763\*|$6177_{(2,3,25,26)}$|123|123|80|
|3764\*|$6178_{(2,3,25,27)}$|123|123|81|
|3765\*|$6179_{(2,3,26,27)}$|123|123|80|
|3766\*|$6180_{(2,4,5,6)}$|123|123|138|
|3767\*|$6181_{(2,4,5,7)}$|123|123|106|
|3768\*|$6203_{(2,4,6,8)}$|123|123|139|
|3769\*|$6205_{(2,4,6,10)}$|123|123|140|
|3770\*|$6207_{(2,4,6,12)}$|123|123|116|
|3771\*|$6263_{(2,4,9,11)}$|123|123|141|
|3772\*|$6272_{(2,4,9,20)}$|123|123|99|
|3773\*|$6280_{(2,4,10,11)}$|123|123|108|
|3774\*|$6288_{(2,4,10,19)}$|123|123|70|
|3775\*|$6298_{(2,4,11,13)}$|123|123|105|
|3776\*|$6305_{(2,4,11,20)}$|123|123|107|
|3777\*|$6307_{(2,4,11,22)}$|123|123|108|
|3778\*|$6313_{(2,4,12,13)}$|123|123|126|
|3779\*|$6314_{(2,4,12,14)}$|123|123|109|
|3780\*|$6316_{(2,4,12,16)}$|123|123|142|
|3781\*|$6320_{(2,4,12,20)}$|123|123|143|
|3782\*|$6323_{(2,4,12,23)}$|123|123|94|
|3783\*|$6324_{(2,4,12,24)}$|123|123|144|
|3784\*|$6326_{(2,4,12,26)}$|123|123|145|
|3785\*|$6334_{(2,4,13,20)}$|123|123|112|
|3786\*|$6336_{(2,4,13,22)}$|123|123|113|
|3787\*|$6343_{(2,4,14,16)}$|123|123|109|
|3788\*|$6351_{(2,4,14,24)}$|123|123|118|
|3789\*|$6353_{(2,4,14,26)}$|123|123|111|
|3790\*|$6356_{(2,4,15,17)}$|123|123|109|
|3791\*|$6358_{(2,4,15,19)}$|123|123|140|
|3792\*|$6368_{(2,4,16,18)}$|123|123|128|
|3793\*|$6376_{(2,4,16,26)}$|123|123|115|
|3794\*|$6389_{(2,4,18,20)}$|123|123|141|
|3795\*|$6406_{(2,4,20,22)}$|123|123|105|
|3796\*|$6413_{(2,4,21,23)}$|123|123|109|
|3797\*|$6415_{(2,4,21,25)}$|123|123|142|
|3798\*|$6424_{(2,4,23,25)}$|123|123|109|
|3799\*|$6428_{(2,4,24,26)}$|123|123|109|
|3800\*|$6435_{(2,5,6,9)}$|123|123|73|
|3801\*|$6475_{(2,5,8,10)}$|124|123|68|
|3802\*|$6476_{(2,5,8,11)}$|124|123|65|
|3803\*|$6477_{(2,5,8,12)}$|124|123|68|
|3804\*|$6478_{(2,5,8,13)}$|124|123|68|
|3805\*|$6479_{(2,5,8,14)}$|124|123|66|
|3806\*|$6480_{(2,5,8,15)}$|124|123|68|
|3807\*|$6481_{(2,5,8,16)}$|124|123|68|
|3808\*|$6482_{(2,5,8,17)}$|124|123|67|
|3809\*|$6483_{(2,5,8,18)}$|124|123|68|
|3810\*|$6484_{(2,5,8,19)}$|124|123|68|
|3811\*|$6485_{(2,5,8,20)}$|124|123|65|
|3812\*|$6486_{(2,5,8,21)}$|124|123|68|
|3813\*|$6487_{(2,5,8,22)}$|124|123|68|
|3814\*|$6488_{(2,5,8,23)}$|124|123|66|
|3815\*|$6489_{(2,5,8,24)}$|124|123|68|
|3816\*|$6490_{(2,5,8,25)}$|124|123|68|
|3817\*|$6491_{(2,5,8,26)}$|124|123|67|
|3818\*|$6492_{(2,5,8,27)}$|124|123|68|
|3819\*|$6513_{(2,5,10,13)}$|123|123|80|
|3820\*|$6516_{(2,5,10,16)}$|123|123|81|
|3821\*|$6530_{(2,5,11,14)}$|123|123|69|
|3822\*|$6533_{(2,5,11,17)}$|123|123|70|
|3823\*|$6536_{(2,5,11,20)}$|123|123|71|
|3824\*|$6546_{(2,5,12,15)}$|123|123|80|
|3825\*|$6549_{(2,5,12,18)}$|123|123|81|
|3826\*|$6550_{(2,5,12,19)}$|123|123|88|
|3827\*|$6553_{(2,5,12,22)}$|123|123|78|
|3828\*|$6556_{(2,5,12,25)}$|123|123|79|
|3829\*|$6561_{(2,5,13,16)}$|123|123|80|
|3830\*|$6575_{(2,5,14,17)}$|123|123|73|
|3831\*|$6578_{(2,5,14,20)}$|123|123|72|
|3832\*|$6581_{(2,5,14,23)}$|123|123|74|
|3833\*|$6584_{(2,5,14,26)}$|123|123|75|
|3834\*|$6588_{(2,5,15,18)}$|123|123|80|
|3835\*|$6595_{(2,5,15,25)}$|123|123|89|
|3836\*|$6617_{(2,5,17,26)}$|123|123|76|
|3837\*|$6630_{(2,5,19,22)}$|123|123|80|
|3838\*|$6633_{(2,5,19,25)}$|123|123|81|
|3839\*|$6638_{(2,5,20,23)}$|123|123|69|
|3840\*|$6641_{(2,5,20,26)}$|123|123|70|
|3841\*|$6645_{(2,5,21,24)}$|123|123|80|
|3842\*|$6648_{(2,5,21,27)}$|123|123|81|
|3843\*|$6651_{(2,5,22,25)}$|123|123|80|
|3844\*|$6656_{(2,5,23,26)}$|123|123|73|
|3845\*|$6660_{(2,5,24,27)}$|123|123|80|
|3846\*|$6666_{(2,6,7,10)}$|123|123|77|
|3847\*|$6670_{(2,6,7,14)}$|123|123|88|
|3848\*|$6674_{(2,6,7,18)}$|123|123|76|
|3849\*|$6724_{(2,6,10,14)}$|123|123|109|
|3850\*|$6728_{(2,6,10,18)}$|123|123|142|
|3851\*|$6732_{(2,6,10,22)}$|123|123|144|
|3852\*|$6736_{(2,6,10,26)}$|123|123|145|
|3853\*|$6741_{(2,6,11,15)}$|123|123|105|
|3854\*|$6746_{(2,6,11,20)}$|123|123|107|
|3855\*|$6750_{(2,6,11,24)}$|123|123|108|
|3856\*|$6772_{(2,6,13,17)}$|123|123|109|
|3857\*|$6786_{(2,6,14,18)}$|123|123|109|
|3858\*|$6790_{(2,6,14,22)}$|123|123|118|
|3859\*|$6794_{(2,6,14,26)}$|123|123|111|
|3860\*|$6800_{(2,6,15,20)}$|123|123|112|
|3861\*|$6804_{(2,6,15,24)}$|123|123|113|
|3862\*|$6810_{(2,6,16,19)}$|123|123|88|
|3863\*|$6814_{(2,6,16,23)}$|123|123|78|
|3864\*|$6818_{(2,6,16,27)}$|123|123|79|
|3865\*|$6836_{(2,6,18,26)}$|123|123|115|
|3866\*|$6841_{(2,6,19,23)}$|123|123|109|
|3867\*|$6845_{(2,6,19,27)}$|123|123|142|
|3868\*|$6849_{(2,6,20,24)}$|123|123|105|
|3869\*|$6862_{(2,6,22,26)}$|123|123|109|
|3870\*|$6867_{(2,6,23,27)}$|123|123|109|
|3871\*|$6874_{(2,7,8,9)}$|123|123|138|
|3872\*|$6897_{(2,7,9,14)}$|123|123|112|
|3873\*|$6909_{(2,7,9,26)}$|123|123|72|
|3874\*|$6932_{(2,7,11,16)}$|123|123|105|
|3875\*|$6936_{(2,7,11,20)}$|123|123|107|
|3876\*|$6941_{(2,7,11,25)}$|123|123|108|
|3877\*|$6948_{(2,7,12,17)}$|123|123|109|
|3878\*|$6958_{(2,7,12,27)}$|123|123|144|
|3879\*|$6963_{(2,7,13,18)}$|123|123|128|
|3880\*|$6964_{(2,7,13,19)}$|123|123|118|
|3881\*|$6969_{(2,7,13,24)}$|123|123|134|
|3882\*|$6977_{(2,7,14,19)}$|123|123|88|
|3883\*|$6979_{(2,7,14,21)}$|123|123|118|
|3884\*|$6984_{(2,7,14,26)}$|123|123|111|
|3885\*|$6992_{(2,7,15,22)}$|123|123|146|
|3886\*|$7001_{(2,7,16,20)}$|123|123|112|
|3887\*|$7006_{(2,7,16,25)}$|123|123|113|
|3888\*|$7018_{(2,7,17,27)}$|123|123|118|
|3889\*|$7019_{(2,7,18,19)}$|123|123|99|
|3890\*|$7040_{(2,7,20,25)}$|123|123|105|
|3891\*|$7047_{(2,7,21,26)}$|123|123|109|
|3892\*|$7084_{(2,8,10,13)}$|123|123|96|
|3893\*|$7087_{(2,8,10,16)}$|123|123|80|
|3894\*|$7104_{(2,8,11,17)}$|123|123|69|
|3895\*|$7107_{(2,8,11,20)}$|123|123|71|
|3896\*|$7113_{(2,8,11,26)}$|123|123|70|
|3897\*|$7117_{(2,8,12,15)}$|123|123|96|
|3898\*|$7120_{(2,8,12,18)}$|123|123|80|
|3899\*|$7132_{(2,8,13,16)}$|123|123|96|
|3900\*|$7146_{(2,8,14,17)}$|123|123|87|

</details>

<details>
<summary>Groups 3,901–4,050</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|3901\*|$7149_{(2,8,14,20)}$|123|123|92|
|3902\*|$7155_{(2,8,14,26)}$|123|123|93|
|3903\*|$7159_{(2,8,15,18)}$|123|123|96|
|3904\*|$7160_{(2,8,15,19)}$|123|123|88|
|3905\*|$7166_{(2,8,15,25)}$|123|123|78|
|3906\*|$7182_{(2,8,17,20)}$|123|123|72|
|3907\*|$7188_{(2,8,17,26)}$|123|123|74|
|3908\*|$7201_{(2,8,19,22)}$|123|123|96|
|3909\*|$7204_{(2,8,19,25)}$|123|123|80|
|3910\*|$7209_{(2,8,20,23)}$|123|123|94|
|3911\*|$7212_{(2,8,20,26)}$|123|123|69|
|3912\*|$7216_{(2,8,21,24)}$|123|123|96|
|3913\*|$7219_{(2,8,21,27)}$|123|123|80|
|3914\*|$7222_{(2,8,22,25)}$|123|123|96|
|3915\*|$7227_{(2,8,23,26)}$|123|123|87|
|3916\*|$7231_{(2,8,24,27)}$|123|123|96|
|3917\*|$7241_{(2,9,10,17)}$|123|123|109|
|3918\*|$7249_{(2,9,10,25)}$|123|123|144|
|3919\*|$7258_{(2,9,11,18)}$|123|123|105|
|3920\*|$7260_{(2,9,11,20)}$|123|123|107|
|3921\*|$7267_{(2,9,11,27)}$|123|123|108|
|3922\*|$7301_{(2,9,14,19)}$|123|123|118|
|3923\*|$7308_{(2,9,14,26)}$|123|123|111|
|3924\*|$7315_{(2,9,15,21)}$|123|123|118|
|3925\*|$7340_{(2,9,17,25)}$|123|123|118|
|3926\*|$7344_{(2,9,18,20)}$|123|123|112|
|3927\*|$7351_{(2,9,18,27)}$|123|123|113|
|3928\*|$7358_{(2,9,19,26)}$|123|123|109|
|3929\*|$7366_{(2,9,20,27)}$|123|123|105|
|3930\*|$7388_{(2,10,11,12)}$|123|123|138|
|3931\*|$7389_{(2,10,11,13)}$|123|123|125|
|3932\*|$7395_{(2,10,11,19)}$|123|123|106|
|3933\*|$7411_{(2,10,12,20)}$|123|123|139|
|3934\*|$7413_{(2,10,12,22)}$|123|123|147|
|3935\*|$7421_{(2,10,13,16)}$|123|123|113|
|3936\*|$7436_{(2,10,14,18)}$|123|123|118|
|3937\*|$7440_{(2,10,14,22)}$|123|123|109|
|3938\*|$7444_{(2,10,14,26)}$|123|123|111|
|3939\*|$7453_{(2,10,15,23)}$|123|123|109|
|3940\*|$7476_{(2,10,17,25)}$|123|123|109|
|3941\*|$7486_{(2,10,18,26)}$|123|123|109|
|3942\*|$7503_{(2,10,21,22)}$|123|123|77|
|3943\*|$7512_{(2,10,22,26)}$|123|123|115|
|3944\*|$7532_{(2,11,12,21)}$|123|123|73|
|3945\*|$7545_{(2,11,13,20)}$|123|123|68|
|3946\*|$7546_{(2,11,13,21)}$|123|123|81|
|3947\*|$7547_{(2,11,13,22)}$|123|123|80|
|3948\*|$7552_{(2,11,13,27)}$|123|123|94|
|3949\*|$7555_{(2,11,14,17)}$|123|123|74|
|3950\*|$7558_{(2,11,14,20)}$|123|123|66|
|3951\*|$7561_{(2,11,14,23)}$|123|123|73|
|3952\*|$7564_{(2,11,14,26)}$|123|123|75|
|3953\*|$7570_{(2,11,15,20)}$|123|123|68|
|3954\*|$7574_{(2,11,15,24)}$|123|123|80|
|3955\*|$7581_{(2,11,16,20)}$|123|123|68|
|3956\*|$7586_{(2,11,16,25)}$|123|123|80|
|3957\*|$7591_{(2,11,17,20)}$|123|123|66|
|3958\*|$7597_{(2,11,17,26)}$|123|123|73|
|3959\*|$7600_{(2,11,18,20)}$|123|123|68|
|3960\*|$7607_{(2,11,18,27)}$|123|123|80|
|3961\*|$7617_{(2,11,20,22)}$|124|123|68|
|3962\*|$7618_{(2,11,20,23)}$|124|123|67|
|3963\*|$7619_{(2,11,20,24)}$|124|123|68|
|3964\*|$7620_{(2,11,20,25)}$|124|123|68|
|3965\*|$7621_{(2,11,20,26)}$|124|123|67|
|3966\*|$7622_{(2,11,20,27)}$|124|123|68|
|3967\*|$7623_{(2,11,21,22)}$|123|123|148|
|3968\*|$7636_{(2,11,23,26)}$|123|123|76|
|3969\*|$7653_{(2,12,13,23)}$|123|123|109|
|3970\*|$7654_{(2,12,13,24)}$|123|123|76|
|3971\*|$7659_{(2,12,14,16)}$|123|123|118|
|3972\*|$7667_{(2,12,14,24)}$|123|123|109|
|3973\*|$7669_{(2,12,14,26)}$|123|123|111|
|3974\*|$7673_{(2,12,15,18)}$|123|123|113|
|3975\*|$7677_{(2,12,15,22)}$|123|123|134|
|3976\*|$7680_{(2,12,15,25)}$|123|123|128|
|3977\*|$7692_{(2,12,16,26)}$|123|123|109|
|3978\*|$7703_{(2,12,17,27)}$|123|123|109|
|3979\*|$7722_{(2,12,20,22)}$|123|123|149|
|3980\*|$7736_{(2,12,22,25)}$|123|123|66|
|3981\*|$7744_{(2,12,24,26)}$|123|123|115|
|3982\*|$7749_{(2,13,14,15)}$|123|123|113|
|3983\*|$7759_{(2,13,14,25)}$|123|123|59|
|3984\*|$7760_{(2,13,14,26)}$|123|123|114|
|3985\*|$7772_{(2,13,15,26)}$|123|123|59|
|3986\*|$7808_{(2,13,19,24)}$|123|123|116|
|3987\*|$7813_{(2,13,20,22)}$|123|123|132|
|3988\*|$7837_{(2,13,25,26)}$|123|123|117|
|3989\*|$7850_{(2,14,15,26)}$|123|123|103|
|3990\*|$7851_{(2,14,15,27)}$|123|123|59|
|3991\*|$7861_{(2,14,16,26)}$|123|123|102|
|3992\*|$7871_{(2,14,17,26)}$|123|123|98|
|3993\*|$7880_{(2,14,18,26)}$|123|123|102|
|3994\*|$7888_{(2,14,19,26)}$|123|123|102|
|3995\*|$7892_{(2,14,20,23)}$|123|123|99|
|3996\*|$7895_{(2,14,20,26)}$|123|123|100|
|3997\*|$7901_{(2,14,21,26)}$|123|123|102|
|3998\*|$7906_{(2,14,22,26)}$|123|123|102|
|3999\*|$7910_{(2,14,23,26)}$|123|123|98|
|4000\*|$7913_{(2,14,24,26)}$|123|123|102|
|4001\*|$7915_{(2,14,25,26)}$|123|123|104|
|4002\*|$7917_{(2,14,26,27)}$|124|123|104|
|4003\*|$7918_{(2,15,16,17)}$|123|123|127|
|4004\*|$7928_{(2,15,16,27)}$|123|123|76|
|4005\*|$7959_{(2,15,20,24)}$|123|123|132|
|4006\*|$7983_{(2,15,26,27)}$|123|123|133|
|4007\*|$7984_{(2,16,17,18)}$|123|123|113|
|4008\*|$8015_{(2,16,20,25)}$|123|123|132|
|4009\*|$8025_{(2,16,22,24)}$|123|123|150|
|4010\*|$8032_{(2,16,23,27)}$|123|123|151|
|4011\*|$8052_{(2,17,19,24)}$|123|123|110|
|4012\*|$8061_{(2,17,20,26)}$|123|123|99|
|4013\*|$8098_{(2,18,20,27)}$|123|123|132|
|4014\*|$8120_{(2,19,20,21)}$|123|123|138|
|4015\*|$8135_{(2,19,22,25)}$|123|123|113|
|4016\*|$8141_{(2,19,23,27)}$|123|123|118|
|4017\*|$8161_{(2,20,23,26)}$|123|123|74|
|4018\*|$8175_{(2,21,23,25)}$|123|123|118|
|4019\*|$8180_{(2,21,24,27)}$|123|123|113|
|4020\*|$8184_{(2,22,23,24)}$|123|123|113|
|4021\*|$8203_{(2,25,26,27)}$|123|123|113|
|4022\*|$8204_{(3,4,5,6)}$|123|123|152|
|4023\*|$8205_{(3,4,5,7)}$|123|123|153|
|4024\*|$8210_{(3,4,5,12)}$|123|123|70|
|4025\*|$8214_{(3,4,5,16)}$|123|123|154|
|4026\*|$8216_{(3,4,5,18)}$|123|123|140|
|4027\*|$8226_{(3,4,6,7)}$|123|123|106|
|4028\*|$8228_{(3,4,6,9)}$|123|123|138|
|4029\*|$8237_{(3,4,6,18)}$|123|123|99|
|4030\*|$8248_{(3,4,7,9)}$|123|123|116|
|4031\*|$8250_{(3,4,7,11)}$|123|123|155|
|4032\*|$8253_{(3,4,7,14)}$|123|123|154|
|4033\*|$8260_{(3,4,7,21)}$|123|123|70|
|4034\*|$8270_{(3,4,8,12)}$|123|123|156|
|4035\*|$8271_{(3,4,8,13)}$|123|123|154|
|4036\*|$8287_{(3,4,9,11)}$|123|123|156|
|4037\*|$8310_{(3,4,10,17)}$|123|123|156|
|4038\*|$8316_{(3,4,10,23)}$|123|123|140|
|4039\*|$8322_{(3,4,11,13)}$|123|123|126|
|4040\*|$8323_{(3,4,11,14)}$|123|123|143|
|4041\*|$8328_{(3,4,11,19)}$|123|123|111|
|4042\*|$8333_{(3,4,11,24)}$|123|123|140|
|4043\*|$8337_{(3,4,12,13)}$|123|123|105|
|4044\*|$8338_{(3,4,12,14)}$|123|123|157|
|4045\*|$8345_{(3,4,12,21)}$|123|123|107|
|4046\*|$8346_{(3,4,12,22)}$|123|123|108|
|4047\*|$8347_{(3,4,12,23)}$|123|123|78|
|4048\*|$8350_{(3,4,12,26)}$|123|123|140|
|4049\*|$8357_{(3,4,13,19)}$|123|123|87|
|4050\*|$8359_{(3,4,13,21)}$|123|123|112|

</details>

<details>
<summary>Groups 4,051–4,200</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4051\*|$8360_{(3,4,13,22)}$|123|123|113|
|4052\*|$8375_{(3,4,14,24)}$|123|123|118|
|4053\*|$8376_{(3,4,14,25)}$|123|123|111|
|4054\*|$8378_{(3,4,14,27)}$|123|123|140|
|4055\*|$8379_{(3,4,15,16)}$|123|123|109|
|4056\*|$8389_{(3,4,15,26)}$|123|123|158|
|4057\*|$8390_{(3,4,15,27)}$|123|123|111|
|4058\*|$8400_{(3,4,16,26)}$|123|123|159|
|4059\*|$8401_{(3,4,16,27)}$|123|123|115|
|4060\*|$8403_{(3,4,17,19)}$|124|123|156|
|4061\*|$8404_{(3,4,17,20)}$|124|123|156|
|4062\*|$8405_{(3,4,17,21)}$|124|123|156|
|4063\*|$8436_{(3,4,21,22)}$|123|123|105|
|4064\*|$8437_{(3,4,21,23)}$|123|123|119|
|4065\*|$8440_{(3,4,21,26)}$|123|123|99|
|4066\*|$8451_{(3,4,24,25)}$|123|123|109|
|4067\*|$8457_{(3,5,6,7)}$|123|123|160|
|4068\*|$8458_{(3,5,6,8)}$|123|123|106|
|4069\*|$8459_{(3,5,6,9)}$|123|123|138|
|4070\*|$8461_{(3,5,6,11)}$|123|123|140|
|4071\*|$8462_{(3,5,6,12)}$|123|123|116|
|4072\*|$8469_{(3,5,6,19)}$|123|123|161|
|4073\*|$8478_{(3,5,7,8)}$|124|123|98|
|4074\*|$8479_{(3,5,7,9)}$|124|123|162|
|4075\*|$8481_{(3,5,7,11)}$|124|123|102|
|4076\*|$8482_{(3,5,7,12)}$|124|123|101|
|4077\*|$8483_{(3,5,7,13)}$|124|123|102|
|4078\*|$8484_{(3,5,7,14)}$|124|123|103|
|4079\*|$8485_{(3,5,7,15)}$|124|123|102|
|4080\*|$8486_{(3,5,7,16)}$|124|123|104|
|4081\*|$8487_{(3,5,7,17)}$|124|123|102|
|4082\*|$8488_{(3,5,7,18)}$|124|123|163|
|4083\*|$8489_{(3,5,7,19)}$|124|123|102|
|4084\*|$8490_{(3,5,7,20)}$|124|123|102|
|4085\*|$8491_{(3,5,7,21)}$|124|123|101|
|4086\*|$8492_{(3,5,7,22)}$|124|123|102|
|4087\*|$8493_{(3,5,7,23)}$|124|123|103|
|4088\*|$8494_{(3,5,7,24)}$|124|123|102|
|4089\*|$8495_{(3,5,7,25)}$|124|123|104|
|4090\*|$8496_{(3,5,7,26)}$|124|123|102|
|4091\*|$8497_{(3,5,7,27)}$|124|123|163|
|4092\*|$8519_{(3,5,9,12)}$|123|123|141|
|4093\*|$8539_{(3,5,10,15)}$|124|123|156|
|4094\*|$8542_{(3,5,10,18)}$|124|123|156|
|4095\*|$8548_{(3,5,10,24)}$|124|123|156|
|4096\*|$8551_{(3,5,10,27)}$|124|123|156|
|4097\*|$8553_{(3,5,11,13)}$|123|123|109|
|4098\*|$8559_{(3,5,11,19)}$|123|123|111|
|4099\*|$8568_{(3,5,12,13)}$|123|123|143|
|4100\*|$8569_{(3,5,12,14)}$|123|123|105|
|4101\*|$8571_{(3,5,12,16)}$|123|123|106|
|4102\*|$8574_{(3,5,12,19)}$|123|123|140|
|4103\*|$8575_{(3,5,12,20)}$|123|123|146|
|4104\*|$8576_{(3,5,12,21)}$|123|123|107|
|4105\*|$8578_{(3,5,12,23)}$|123|123|108|
|4106\*|$8588_{(3,5,13,19)}$|123|123|115|
|4107\*|$8598_{(3,5,14,16)}$|123|123|59|
|4108\*|$8603_{(3,5,14,21)}$|123|123|112|
|4109\*|$8605_{(3,5,14,23)}$|123|123|113|
|4110\*|$8607_{(3,5,14,25)}$|123|123|114|
|4111\*|$8609_{(3,5,14,27)}$|123|123|70|
|4112\*|$8610_{(3,5,15,16)}$|123|123|149|
|4113\*|$8611_{(3,5,15,17)}$|123|123|109|
|4114\*|$8614_{(3,5,15,20)}$|123|123|140|
|4115\*|$8620_{(3,5,15,26)}$|123|123|89|
|4116\*|$8621_{(3,5,15,27)}$|123|123|111|
|4117\*|$8629_{(3,5,16,24)}$|123|123|78|
|4118\*|$8630_{(3,5,16,25)}$|123|123|117|
|4119\*|$8631_{(3,5,16,26)}$|123|123|79|
|4120\*|$8632_{(3,5,16,27)}$|123|123|164|
|4121\*|$8642_{(3,5,17,27)}$|123|123|115|
|4122\*|$8645_{(3,5,18,21)}$|123|123|141|
|4123\*|$8661_{(3,5,20,22)}$|123|123|109|
|4124\*|$8666_{(3,5,20,27)}$|123|123|165|
|4125\*|$8668_{(3,5,21,23)}$|123|123|105|
|4126\*|$8670_{(3,5,21,25)}$|123|123|106|
|4127\*|$8679_{(3,5,23,25)}$|123|123|59|
|4128\*|$8683_{(3,5,24,26)}$|123|123|109|
|4129\*|$8689_{(3,6,7,9)}$|123|123|67|
|4130\*|$8694_{(3,6,7,14)}$|123|123|77|
|4131\*|$8704_{(3,6,7,24)}$|123|123|94|
|4132\*|$8705_{(3,6,7,25)}$|123|123|79|
|4133\*|$8708_{(3,6,8,9)}$|123|123|67|
|4134\*|$8727_{(3,6,9,10)}$|124|123|68|
|4135\*|$8728_{(3,6,9,11)}$|124|123|68|
|4136\*|$8729_{(3,6,9,12)}$|124|123|65|
|4137\*|$8730_{(3,6,9,13)}$|124|123|68|
|4138\*|$8731_{(3,6,9,14)}$|124|123|68|
|4139\*|$8732_{(3,6,9,15)}$|124|123|66|
|4140\*|$8733_{(3,6,9,16)}$|124|123|68|
|4141\*|$8734_{(3,6,9,17)}$|124|123|68|
|4142\*|$8735_{(3,6,9,18)}$|124|123|67|
|4143\*|$8736_{(3,6,9,19)}$|124|123|68|
|4144\*|$8737_{(3,6,9,20)}$|124|123|68|
|4145\*|$8738_{(3,6,9,21)}$|124|123|65|
|4146\*|$8739_{(3,6,9,22)}$|124|123|68|
|4147\*|$8740_{(3,6,9,23)}$|124|123|68|
|4148\*|$8741_{(3,6,9,24)}$|124|123|66|
|4149\*|$8742_{(3,6,9,25)}$|124|123|68|
|4150\*|$8743_{(3,6,9,26)}$|124|123|68|
|4151\*|$8744_{(3,6,9,27)}$|124|123|67|
|4152\*|$8747_{(3,6,10,13)}$|123|123|80|
|4153\*|$8750_{(3,6,10,16)}$|123|123|81|
|4154\*|$8764_{(3,6,11,14)}$|123|123|80|
|4155\*|$8767_{(3,6,11,17)}$|123|123|81|
|4156\*|$8769_{(3,6,11,19)}$|123|123|83|
|4157\*|$8772_{(3,6,11,22)}$|123|123|73|
|4158\*|$8780_{(3,6,12,15)}$|123|123|69|
|4159\*|$8783_{(3,6,12,18)}$|123|123|70|
|4160\*|$8786_{(3,6,12,21)}$|123|123|71|
|4161\*|$8795_{(3,6,13,16)}$|123|123|80|
|4162\*|$8809_{(3,6,14,17)}$|123|123|80|
|4163\*|$8811_{(3,6,14,19)}$|123|123|84|
|4164\*|$8814_{(3,6,14,22)}$|123|123|85|
|4165\*|$8817_{(3,6,14,25)}$|123|123|83|
|4166\*|$8822_{(3,6,15,18)}$|123|123|73|
|4167\*|$8828_{(3,6,15,24)}$|123|123|74|
|4168\*|$8831_{(3,6,15,27)}$|123|123|75|
|4169\*|$8850_{(3,6,17,25)}$|123|123|84|
|4170\*|$8861_{(3,6,18,27)}$|123|123|76|
|4171\*|$8864_{(3,6,19,22)}$|123|123|80|
|4172\*|$8867_{(3,6,19,25)}$|123|123|81|
|4173\*|$8872_{(3,6,20,23)}$|123|123|80|
|4174\*|$8875_{(3,6,20,26)}$|123|123|81|
|4175\*|$8879_{(3,6,21,24)}$|123|123|69|
|4176\*|$8882_{(3,6,21,27)}$|123|123|70|
|4177\*|$8885_{(3,6,22,25)}$|123|123|80|
|4178\*|$8890_{(3,6,23,26)}$|123|123|80|
|4179\*|$8894_{(3,6,24,27)}$|123|123|73|
|4180\*|$8898_{(3,7,8,9)}$|123|123|152|
|4181\*|$8904_{(3,7,8,15)}$|123|123|112|
|4182\*|$8916_{(3,7,8,27)}$|123|123|72|
|4183\*|$8953_{(3,7,11,13)}$|123|123|121|
|4184\*|$8954_{(3,7,11,14)}$|123|123|158|
|4185\*|$8959_{(3,7,11,19)}$|123|123|111|
|4186\*|$8969_{(3,7,12,14)}$|123|123|120|
|4187\*|$8971_{(3,7,12,16)}$|123|123|105|
|4188\*|$8975_{(3,7,12,20)}$|123|123|166|
|4189\*|$8976_{(3,7,12,21)}$|123|123|107|
|4190\*|$8980_{(3,7,12,25)}$|123|123|108|
|4191\*|$8983_{(3,7,13,14)}$|123|123|158|
|4192\*|$8988_{(3,7,13,19)}$|123|123|118|
|4193\*|$8989_{(3,7,13,20)}$|123|123|159|
|4194\*|$8998_{(3,7,14,16)}$|123|123|122|
|4195\*|$9003_{(3,7,14,21)}$|123|123|123|
|4196\*|$9004_{(3,7,14,22)}$|123|123|146|
|4197\*|$9007_{(3,7,14,25)}$|123|123|124|
|4198\*|$9010_{(3,7,15,16)}$|123|123|167|
|4199\*|$9011_{(3,7,15,17)}$|123|123|121|
|4200\*|$9020_{(3,7,15,26)}$|123|123|78|

</details>

<details>
<summary>Groups 4,201–4,350</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4201\*|$9021_{(3,7,15,27)}$|123|123|111|
|4202\*|$9026_{(3,7,16,21)}$|123|123|112|
|4203\*|$9030_{(3,7,16,25)}$|123|123|113|
|4204\*|$9042_{(3,7,17,27)}$|123|123|118|
|4205\*|$9052_{(3,7,19,20)}$|123|123|158|
|4206\*|$9061_{(3,7,20,22)}$|123|123|121|
|4207\*|$9068_{(3,7,21,23)}$|123|123|120|
|4208\*|$9070_{(3,7,21,25)}$|123|123|105|
|4209\*|$9079_{(3,7,23,25)}$|123|123|122|
|4210\*|$9083_{(3,7,24,26)}$|123|123|121|
|4211\*|$9091_{(3,8,9,13)}$|123|123|112|
|4212\*|$9110_{(3,8,10,15)}$|123|123|158|
|4213\*|$9122_{(3,8,10,27)}$|123|123|165|
|4214\*|$9127_{(3,8,11,16)}$|123|123|109|
|4215\*|$9130_{(3,8,11,19)}$|123|123|111|
|4216\*|$9139_{(3,8,12,13)}$|123|123|149|
|4217\*|$9143_{(3,8,12,17)}$|123|123|105|
|4218\*|$9147_{(3,8,12,21)}$|123|123|107|
|4219\*|$9152_{(3,8,12,26)}$|123|123|108|
|4220\*|$9161_{(3,8,13,21)}$|123|123|159|
|4221\*|$9166_{(3,8,13,26)}$|123|123|158|
|4222\*|$9173_{(3,8,14,20)}$|123|123|118|
|4223\*|$9178_{(3,8,14,25)}$|123|123|111|
|4224\*|$9187_{(3,8,15,22)}$|123|123|146|
|4225\*|$9192_{(3,8,15,27)}$|123|123|111|
|4226\*|$9195_{(3,8,16,19)}$|123|123|115|
|4227\*|$9207_{(3,8,17,21)}$|123|123|112|
|4228\*|$9212_{(3,8,17,26)}$|123|123|113|
|4229\*|$9235_{(3,8,20,25)}$|123|123|109|
|4230\*|$9242_{(3,8,21,26)}$|123|123|105|
|4231\*|$9261_{(3,9,10,13)}$|123|123|96|
|4232\*|$9264_{(3,9,10,16)}$|123|123|80|
|4233\*|$9278_{(3,9,11,14)}$|123|123|96|
|4234\*|$9281_{(3,9,11,17)}$|123|123|80|
|4235\*|$9283_{(3,9,11,19)}$|123|123|83|
|4236\*|$9289_{(3,9,11,25)}$|123|123|73|
|4237\*|$9297_{(3,9,12,18)}$|123|123|69|
|4238\*|$9300_{(3,9,12,21)}$|123|123|71|
|4239\*|$9306_{(3,9,12,27)}$|123|123|70|
|4240\*|$9309_{(3,9,13,16)}$|123|123|96|
|4241\*|$9323_{(3,9,14,17)}$|123|123|96|
|4242\*|$9325_{(3,9,14,19)}$|123|123|85|
|4243\*|$9331_{(3,9,14,25)}$|123|123|168|
|4244\*|$9336_{(3,9,15,18)}$|123|123|87|
|4245\*|$9339_{(3,9,15,21)}$|123|123|92|
|4246\*|$9345_{(3,9,15,27)}$|123|123|93|
|4247\*|$9358_{(3,9,17,19)}$|123|123|84|
|4248\*|$9364_{(3,9,17,25)}$|123|123|85|
|4249\*|$9369_{(3,9,18,21)}$|123|123|72|
|4250\*|$9375_{(3,9,18,27)}$|123|123|74|
|4251\*|$9378_{(3,9,19,22)}$|123|123|96|
|4252\*|$9381_{(3,9,19,25)}$|123|123|80|
|4253\*|$9386_{(3,9,20,23)}$|123|123|96|
|4254\*|$9389_{(3,9,20,26)}$|123|123|80|
|4255\*|$9393_{(3,9,21,24)}$|123|123|94|
|4256\*|$9396_{(3,9,21,27)}$|123|123|69|
|4257\*|$9399_{(3,9,22,25)}$|123|123|96|
|4258\*|$9404_{(3,9,23,26)}$|123|123|96|
|4259\*|$9408_{(3,9,24,27)}$|123|123|87|
|4260\*|$9412_{(3,10,11,12)}$|123|123|152|
|4261\*|$9419_{(3,10,11,19)}$|123|123|153|
|4262\*|$9434_{(3,10,12,19)}$|123|123|106|
|4263\*|$9436_{(3,10,12,21)}$|123|123|138|
|4264\*|$9445_{(3,10,13,16)}$|123|123|113|
|4265\*|$9460_{(3,10,14,18)}$|123|123|118|
|4266\*|$9467_{(3,10,14,25)}$|123|123|111|
|4267\*|$9476_{(3,10,15,22)}$|123|123|109|
|4268\*|$9481_{(3,10,15,27)}$|123|123|111|
|4269\*|$9509_{(3,10,18,25)}$|123|123|109|
|4270\*|$9513_{(3,10,19,21)}$|123|123|116|
|4271\*|$9537_{(3,10,22,27)}$|123|123|115|
|4272\*|$9554_{(3,11,12,19)}$|123|123|160|
|4273\*|$9555_{(3,11,12,20)}$|123|123|106|
|4274\*|$9556_{(3,11,12,21)}$|123|123|138|
|4275\*|$9568_{(3,11,13,19)}$|123|123|102|
|4276\*|$9579_{(3,11,14,17)}$|123|123|113|
|4277\*|$9581_{(3,11,14,19)}$|123|123|103|
|4278\*|$9583_{(3,11,14,21)}$|123|123|128|
|4279\*|$9584_{(3,11,14,22)}$|123|123|59|
|4280\*|$9587_{(3,11,14,25)}$|123|123|114|
|4281\*|$9593_{(3,11,15,19)}$|123|123|102|
|4282\*|$9597_{(3,11,15,23)}$|123|123|109|
|4283\*|$9601_{(3,11,15,27)}$|123|123|111|
|4284\*|$9604_{(3,11,16,19)}$|123|123|102|
|4285\*|$9614_{(3,11,17,19)}$|123|123|103|
|4286\*|$9620_{(3,11,17,25)}$|123|123|59|
|4287\*|$9623_{(3,11,18,19)}$|123|123|102|
|4288\*|$9630_{(3,11,18,26)}$|123|123|109|
|4289\*|$9632_{(3,11,19,20)}$|124|123|98|
|4290\*|$9633_{(3,11,19,21)}$|124|123|100|
|4291\*|$9634_{(3,11,19,22)}$|124|123|104|
|4292\*|$9635_{(3,11,19,23)}$|124|123|102|
|4293\*|$9636_{(3,11,19,24)}$|124|123|102|
|4294\*|$9637_{(3,11,19,25)}$|124|123|104|
|4295\*|$9638_{(3,11,19,26)}$|124|123|102|
|4296\*|$9639_{(3,11,19,27)}$|124|123|102|
|4297\*|$9650_{(3,11,21,25)}$|123|123|169|
|4298\*|$9655_{(3,11,22,25)}$|123|123|117|
|4299\*|$9661_{(3,11,23,27)}$|123|123|115|
|4300\*|$9668_{(3,12,13,14)}$|123|123|170|
|4301\*|$9675_{(3,12,13,21)}$|123|123|68|
|4302\*|$9676_{(3,12,13,22)}$|123|123|80|
|4303\*|$9683_{(3,12,14,16)}$|123|123|85|
|4304\*|$9688_{(3,12,14,21)}$|123|123|68|
|4305\*|$9690_{(3,12,14,23)}$|123|123|80|
|4306\*|$9692_{(3,12,14,25)}$|123|123|83|
|4307\*|$9697_{(3,12,15,18)}$|123|123|74|
|4308\*|$9700_{(3,12,15,21)}$|123|123|66|
|4309\*|$9703_{(3,12,15,24)}$|123|123|73|
|4310\*|$9706_{(3,12,15,27)}$|123|123|75|
|4311\*|$9711_{(3,12,16,21)}$|123|123|68|
|4312\*|$9715_{(3,12,16,25)}$|123|123|80|
|4313\*|$9721_{(3,12,17,21)}$|123|123|68|
|4314\*|$9726_{(3,12,17,26)}$|123|123|80|
|4315\*|$9730_{(3,12,18,21)}$|123|123|66|
|4316\*|$9736_{(3,12,18,27)}$|123|123|73|
|4317\*|$9737_{(3,12,19,20)}$|123|123|135|
|4318\*|$9738_{(3,12,19,21)}$|123|123|67|
|4319\*|$9745_{(3,12,20,21)}$|123|123|67|
|4320\*|$9752_{(3,12,21,22)}$|124|123|68|
|4321\*|$9753_{(3,12,21,23)}$|124|123|68|
|4322\*|$9754_{(3,12,21,24)}$|124|123|67|
|4323\*|$9755_{(3,12,21,25)}$|124|123|68|
|4324\*|$9756_{(3,12,21,26)}$|124|123|68|
|4325\*|$9757_{(3,12,21,27)}$|124|123|67|
|4326\*|$9764_{(3,12,23,25)}$|123|123|84|
|4327\*|$9769_{(3,12,24,27)}$|123|123|76|
|4328\*|$9773_{(3,13,14,15)}$|123|123|113|
|4329\*|$9783_{(3,13,14,25)}$|123|123|114|
|4330\*|$9795_{(3,13,15,25)}$|123|123|59|
|4331\*|$9797_{(3,13,15,27)}$|123|123|114|
|4332\*|$9828_{(3,13,19,20)}$|123|123|171|
|4333\*|$9843_{(3,13,21,22)}$|123|123|132|
|4334\*|$9847_{(3,13,21,26)}$|123|123|146|
|4335\*|$9862_{(3,13,25,27)}$|123|123|117|
|4336\*|$9873_{(3,14,15,25)}$|123|123|103|
|4337\*|$9874_{(3,14,15,26)}$|123|123|59|
|4338\*|$9875_{(3,14,15,27)}$|123|123|114|
|4339\*|$9884_{(3,14,16,25)}$|123|123|104|
|4340\*|$9886_{(3,14,16,27)}$|123|123|164|
|4341\*|$9894_{(3,14,17,25)}$|123|123|103|
|4342\*|$9903_{(3,14,18,25)}$|123|123|163|
|4343\*|$9908_{(3,14,19,22)}$|123|123|133|
|4344\*|$9911_{(3,14,19,25)}$|123|123|104|
|4345\*|$9918_{(3,14,20,25)}$|123|123|102|
|4346\*|$9922_{(3,14,21,23)}$|123|123|132|
|4347\*|$9924_{(3,14,21,25)}$|123|123|101|
|4348\*|$9929_{(3,14,22,25)}$|123|123|104|
|4349\*|$9933_{(3,14,23,25)}$|123|123|103|
|4350\*|$9936_{(3,14,24,25)}$|123|123|102|

</details>

<details>
<summary>Groups 4,351–4,500</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4351\*|$9939_{(3,14,25,26)}$|124|123|104|
|4352\*|$9940_{(3,14,25,27)}$|124|123|172|
|4353\*|$9941_{(3,14,26,27)}$|123|123|117|
|4354\*|$9951_{(3,15,16,26)}$|123|123|159|
|4355\*|$9952_{(3,15,16,27)}$|123|123|102|
|4356\*|$9962_{(3,15,17,27)}$|123|123|102|
|4357\*|$9971_{(3,15,18,27)}$|123|123|98|
|4358\*|$9975_{(3,15,19,23)}$|123|123|131|
|4359\*|$9979_{(3,15,19,27)}$|123|123|102|
|4360\*|$9986_{(3,15,20,27)}$|123|123|102|
|4361\*|$9989_{(3,15,21,24)}$|123|123|99|
|4362\*|$9992_{(3,15,21,27)}$|123|123|100|
|4363\*|$9997_{(3,15,22,27)}$|123|123|102|
|4364\*|$10001_{(3,15,23,27)}$|123|123|102|
|4365\*|$10004_{(3,15,24,27)}$|123|123|98|
|4366\*|$10005_{(3,15,25,26)}$|123|123|133|
|4367\*|$10006_{(3,15,25,27)}$|123|123|104|
|4368\*|$10007_{(3,15,26,27)}$|123|123|104|
|4369\*|$10008_{(3,16,17,18)}$|123|123|113|
|4370\*|$10014_{(3,16,17,24)}$|123|123|173|
|4371\*|$10023_{(3,16,18,24)}$|123|123|99|
|4372\*|$10045_{(3,16,21,25)}$|123|123|132|
|4373\*|$10048_{(3,16,22,23)}$|123|123|150|
|4374\*|$10053_{(3,16,23,24)}$|123|123|81|
|4375\*|$10058_{(3,16,24,26)}$|123|123|151|
|4376\*|$10062_{(3,16,26,27)}$|123|123|174|
|4377\*|$10077_{(3,17,19,25)}$|123|123|133|
|4378\*|$10087_{(3,17,21,22)}$|123|123|175|
|4379\*|$10091_{(3,17,21,26)}$|123|123|132|
|4380\*|$10094_{(3,17,22,24)}$|123|123|150|
|4381\*|$10097_{(3,17,22,27)}$|123|123|151|
|4382\*|$10102_{(3,17,24,25)}$|123|123|175|
|4383\*|$10114_{(3,18,19,26)}$|123|123|131|
|4384\*|$10128_{(3,18,21,27)}$|123|123|99|
|4385\*|$10144_{(3,19,20,21)}$|123|123|152|
|4386\*|$10159_{(3,19,22,25)}$|123|123|113|
|4387\*|$10165_{(3,19,23,27)}$|123|123|118|
|4388\*|$10185_{(3,20,23,26)}$|123|123|113|
|4389\*|$10199_{(3,21,23,25)}$|123|123|85|
|4390\*|$10204_{(3,21,24,27)}$|123|123|74|
|4391\*|$10208_{(3,22,23,24)}$|123|123|113|
|4392\*|$10227_{(3,25,26,27)}$|123|123|113|
|4393\*|$10231_{(4,5,6,10)}$|124|123|68|
|4394\*|$10232_{(4,5,6,11)}$|124|123|68|
|4395\*|$10233_{(4,5,6,12)}$|124|123|68|
|4396\*|$10234_{(4,5,6,13)}$|124|123|65|
|4397\*|$10235_{(4,5,6,14)}$|124|123|66|
|4398\*|$10236_{(4,5,6,15)}$|124|123|67|
|4399\*|$10237_{(4,5,6,16)}$|124|123|68|
|4400\*|$10238_{(4,5,6,17)}$|124|123|68|
|4401\*|$10239_{(4,5,6,18)}$|124|123|68|
|4402\*|$10240_{(4,5,6,19)}$|124|123|68|
|4403\*|$10241_{(4,5,6,20)}$|124|123|68|
|4404\*|$10242_{(4,5,6,21)}$|124|123|68|
|4405\*|$10243_{(4,5,6,22)}$|124|123|65|
|4406\*|$10244_{(4,5,6,23)}$|124|123|66|
|4407\*|$10245_{(4,5,6,24)}$|124|123|67|
|4408\*|$10246_{(4,5,6,25)}$|124|123|68|
|4409\*|$10247_{(4,5,6,26)}$|124|123|68|
|4410\*|$10248_{(4,5,6,27)}$|124|123|68|
|4411\*|$10249_{(4,5,7,8)}$|123|123|69|
|4412\*|$10269_{(4,5,8,9)}$|123|123|73|
|4413\*|$10306_{(4,5,10,11)}$|123|123|80|
|4414\*|$10307_{(4,5,10,12)}$|123|123|81|
|4415\*|$10323_{(4,5,11,12)}$|123|123|80|
|4416\*|$10354_{(4,5,13,14)}$|123|123|69|
|4417\*|$10355_{(4,5,13,15)}$|123|123|70|
|4418\*|$10362_{(4,5,13,22)}$|123|123|71|
|4419\*|$10368_{(4,5,14,15)}$|123|123|73|
|4420\*|$10375_{(4,5,14,22)}$|123|123|72|
|4421\*|$10376_{(4,5,14,23)}$|123|123|74|
|4422\*|$10377_{(4,5,14,24)}$|123|123|75|
|4423\*|$10389_{(4,5,15,24)}$|123|123|76|
|4424\*|$10393_{(4,5,16,17)}$|123|123|80|
|4425\*|$10394_{(4,5,16,18)}$|123|123|81|
|4426\*|$10404_{(4,5,17,18)}$|123|123|80|
|4427\*|$10423_{(4,5,19,20)}$|123|123|80|
|4428\*|$10424_{(4,5,19,21)}$|123|123|81|
|4429\*|$10431_{(4,5,20,21)}$|123|123|80|
|4430\*|$10444_{(4,5,22,23)}$|123|123|69|
|4431\*|$10445_{(4,5,22,24)}$|123|123|70|
|4432\*|$10449_{(4,5,23,24)}$|123|123|73|
|4433\*|$10456_{(4,5,25,26)}$|123|123|80|
|4434\*|$10457_{(4,5,25,27)}$|123|123|81|
|4435\*|$10458_{(4,5,26,27)}$|123|123|80|
|4436\*|$10460_{(4,6,7,9)}$|123|123|69|
|4437\*|$10516_{(4,6,10,11)}$|123|123|96|
|4438\*|$10517_{(4,6,10,12)}$|123|123|80|
|4439\*|$10533_{(4,6,11,12)}$|123|123|96|
|4440\*|$10565_{(4,6,13,15)}$|123|123|69|
|4441\*|$10572_{(4,6,13,22)}$|123|123|71|
|4442\*|$10574_{(4,6,13,24)}$|123|123|70|
|4443\*|$10578_{(4,6,14,15)}$|123|123|87|
|4444\*|$10585_{(4,6,14,22)}$|123|123|92|
|4445\*|$10587_{(4,6,14,24)}$|123|123|93|
|4446\*|$10597_{(4,6,15,22)}$|123|123|72|
|4447\*|$10599_{(4,6,15,24)}$|123|123|74|
|4448\*|$10603_{(4,6,16,17)}$|123|123|96|
|4449\*|$10604_{(4,6,16,18)}$|123|123|80|
|4450\*|$10614_{(4,6,17,18)}$|123|123|96|
|4451\*|$10633_{(4,6,19,20)}$|123|123|96|
|4452\*|$10634_{(4,6,19,21)}$|123|123|80|
|4453\*|$10641_{(4,6,20,21)}$|123|123|96|
|4454\*|$10654_{(4,6,22,23)}$|123|123|94|
|4455\*|$10655_{(4,6,22,24)}$|123|123|69|
|4456\*|$10659_{(4,6,23,24)}$|123|123|87|
|4457\*|$10666_{(4,6,25,26)}$|123|123|96|
|4458\*|$10667_{(4,6,25,27)}$|123|123|80|
|4459\*|$10668_{(4,6,26,27)}$|123|123|96|
|4460\*|$10669_{(4,7,8,9)}$|123|123|74|
|4461\*|$10708_{(4,7,10,13)}$|123|123|93|
|4462\*|$10711_{(4,7,10,16)}$|123|123|134|
|4463\*|$10714_{(4,7,10,19)}$|123|123|135|
|4464\*|$10725_{(4,7,11,14)}$|123|123|80|
|4465\*|$10728_{(4,7,11,17)}$|123|123|81|
|4466\*|$10732_{(4,7,11,21)}$|123|123|73|
|4467\*|$10741_{(4,7,12,15)}$|123|123|80|
|4468\*|$10744_{(4,7,12,18)}$|123|123|81|
|4469\*|$10756_{(4,7,13,16)}$|123|123|69|
|4470\*|$10759_{(4,7,13,19)}$|123|123|137|
|4471\*|$10762_{(4,7,13,22)}$|123|123|71|
|4472\*|$10770_{(4,7,14,17)}$|123|123|80|
|4473\*|$10774_{(4,7,14,21)}$|123|123|85|
|4474\*|$10777_{(4,7,14,24)}$|123|123|83|
|4475\*|$10780_{(4,7,14,27)}$|123|123|73|
|4476\*|$10783_{(4,7,15,18)}$|123|123|80|
|4477\*|$10801_{(4,7,16,25)}$|123|123|74|
|4478\*|$10810_{(4,7,17,24)}$|123|123|84|
|4479\*|$10813_{(4,7,17,27)}$|123|123|85|
|4480\*|$10825_{(4,7,19,22)}$|123|123|93|
|4481\*|$10828_{(4,7,19,25)}$|123|123|134|
|4482\*|$10833_{(4,7,20,23)}$|123|123|80|
|4483\*|$10836_{(4,7,20,26)}$|123|123|81|
|4484\*|$10840_{(4,7,21,24)}$|123|123|80|
|4485\*|$10843_{(4,7,21,27)}$|123|123|81|
|4486\*|$10846_{(4,7,22,25)}$|123|123|69|
|4487\*|$10851_{(4,7,23,26)}$|123|123|80|
|4488\*|$10855_{(4,7,24,27)}$|123|123|80|
|4489\*|$10880_{(4,8,10,14)}$|123|123|109|
|4490\*|$10884_{(4,8,10,18)}$|123|123|142|
|4491\*|$10886_{(4,8,10,20)}$|123|123|144|
|4492\*|$10890_{(4,8,10,24)}$|123|123|145|
|4493\*|$10897_{(4,8,11,15)}$|123|123|109|
|4494\*|$10923_{(4,8,12,26)}$|123|123|148|
|4495\*|$10928_{(4,8,13,17)}$|123|123|105|
|4496\*|$10933_{(4,8,13,22)}$|123|123|107|
|4497\*|$10937_{(4,8,13,26)}$|123|123|108|
|4498\*|$10942_{(4,8,14,18)}$|123|123|109|
|4499\*|$10944_{(4,8,14,20)}$|123|123|118|
|4500\*|$10948_{(4,8,14,24)}$|123|123|111|

</details>

<details>
<summary>Groups 4,501–4,650</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4501\*|$10979_{(4,8,17,22)}$|123|123|112|
|4502\*|$10983_{(4,8,17,26)}$|123|123|113|
|4503\*|$10990_{(4,8,18,24)}$|123|123|115|
|4504\*|$10997_{(4,8,19,23)}$|123|123|109|
|4505\*|$11001_{(4,8,19,27)}$|123|123|142|
|4506\*|$11005_{(4,8,20,24)}$|123|123|109|
|4507\*|$11018_{(4,8,22,26)}$|123|123|105|
|4508\*|$11023_{(4,8,23,27)}$|123|123|109|
|4509\*|$11034_{(4,9,10,15)}$|123|123|109|
|4510\*|$11040_{(4,9,10,21)}$|123|123|144|
|4511\*|$11060_{(4,9,11,25)}$|123|123|148|
|4512\*|$11067_{(4,9,12,17)}$|123|123|95|
|4513\*|$11075_{(4,9,12,25)}$|123|123|87|
|4514\*|$11082_{(4,9,13,18)}$|123|123|105|
|4515\*|$11086_{(4,9,13,22)}$|123|123|107|
|4516\*|$11091_{(4,9,13,27)}$|123|123|108|
|4517\*|$11096_{(4,9,14,19)}$|123|123|118|
|4518\*|$11101_{(4,9,14,24)}$|123|123|111|
|4519\*|$11110_{(4,9,15,21)}$|123|123|118|
|4520\*|$11135_{(4,9,17,25)}$|123|123|118|
|4521\*|$11141_{(4,9,18,22)}$|123|123|112|
|4522\*|$11146_{(4,9,18,27)}$|123|123|113|
|4523\*|$11151_{(4,9,19,24)}$|123|123|109|
|4524\*|$11172_{(4,9,22,27)}$|123|123|105|
|4525\*|$11183_{(4,10,11,12)}$|123|123|113|
|4526\*|$11216_{(4,10,13,16)}$|123|123|138|
|4527\*|$11219_{(4,10,13,19)}$|123|123|106|
|4528\*|$11231_{(4,10,14,18)}$|123|123|118|
|4529\*|$11233_{(4,10,14,20)}$|123|123|109|
|4530\*|$11237_{(4,10,14,24)}$|123|123|111|
|4531\*|$11246_{(4,10,15,21)}$|123|123|109|
|4532\*|$11258_{(4,10,16,22)}$|123|123|139|
|4533\*|$11269_{(4,10,17,23)}$|123|123|109|
|4534\*|$11279_{(4,10,18,24)}$|123|123|109|
|4535\*|$11294_{(4,10,20,24)}$|123|123|115|
|4536\*|$11340_{(4,11,13,20)}$|123|123|105|
|4537\*|$11342_{(4,11,13,22)}$|123|123|107|
|4538\*|$11350_{(4,11,14,17)}$|123|123|113|
|4539\*|$11354_{(4,11,14,21)}$|123|123|59|
|4540\*|$11357_{(4,11,14,24)}$|123|123|114|
|4541\*|$11379_{(4,11,16,23)}$|123|123|109|
|4542\*|$11390_{(4,11,17,24)}$|123|123|59|
|4543\*|$11412_{(4,11,20,22)}$|123|123|112|
|4544\*|$11418_{(4,11,21,22)}$|123|123|176|
|4545\*|$11420_{(4,11,21,24)}$|123|123|117|
|4546\*|$11446_{(4,12,13,21)}$|123|123|105|
|4547\*|$11447_{(4,12,13,22)}$|123|123|107|
|4548\*|$11454_{(4,12,14,16)}$|123|123|118|
|4549\*|$11462_{(4,12,14,24)}$|123|123|111|
|4550\*|$11468_{(4,12,15,18)}$|123|123|113|
|4551\*|$11485_{(4,12,16,24)}$|123|123|109|
|4552\*|$11491_{(4,12,17,20)}$|123|123|134|
|4553\*|$11496_{(4,12,17,25)}$|123|123|128|
|4554\*|$11517_{(4,12,20,22)}$|123|123|176|
|4555\*|$11520_{(4,12,20,25)}$|123|123|66|
|4556\*|$11523_{(4,12,21,22)}$|123|123|112|
|4557\*|$11532_{(4,12,22,26)}$|123|123|65|
|4558\*|$11544_{(4,13,14,15)}$|123|123|74|
|4559\*|$11551_{(4,13,14,22)}$|123|123|66|
|4560\*|$11552_{(4,13,14,23)}$|123|123|73|
|4561\*|$11553_{(4,13,14,24)}$|123|123|75|
|4562\*|$11563_{(4,13,15,22)}$|123|123|66|
|4563\*|$11565_{(4,13,15,24)}$|123|123|73|
|4564\*|$11577_{(4,13,16,25)}$|123|123|73|
|4565\*|$11584_{(4,13,17,22)}$|123|123|68|
|4566\*|$11588_{(4,13,17,26)}$|123|123|80|
|4567\*|$11593_{(4,13,18,22)}$|123|123|68|
|4568\*|$11598_{(4,13,18,27)}$|123|123|80|
|4569\*|$11608_{(4,13,20,22)}$|123|123|68|
|4570\*|$11614_{(4,13,21,22)}$|123|123|68|
|4571\*|$11620_{(4,13,22,23)}$|124|123|67|
|4572\*|$11621_{(4,13,22,24)}$|124|123|67|
|4573\*|$11623_{(4,13,22,26)}$|124|123|68|
|4574\*|$11624_{(4,13,22,27)}$|124|123|68|
|4575\*|$11625_{(4,13,23,24)}$|123|123|76|
|4576\*|$11643_{(4,14,15,24)}$|123|123|98|
|4577\*|$11654_{(4,14,16,24)}$|123|123|102|
|4578\*|$11656_{(4,14,16,26)}$|123|123|109|
|4579\*|$11664_{(4,14,17,24)}$|123|123|103|
|4580\*|$11667_{(4,14,17,27)}$|123|123|59|
|4581\*|$11673_{(4,14,18,24)}$|123|123|102|
|4582\*|$11681_{(4,14,19,24)}$|123|123|102|
|4583\*|$11688_{(4,14,20,24)}$|123|123|102|
|4584\*|$11694_{(4,14,21,24)}$|123|123|104|
|4585\*|$11698_{(4,14,22,23)}$|123|123|99|
|4586\*|$11699_{(4,14,22,24)}$|123|123|100|
|4587\*|$11703_{(4,14,23,24)}$|123|123|98|
|4588\*|$11707_{(4,14,24,25)}$|124|123|102|
|4589\*|$11708_{(4,14,24,26)}$|124|123|102|
|4590\*|$11709_{(4,14,24,27)}$|124|123|104|
|4591\*|$11723_{(4,15,16,27)}$|123|123|109|
|4592\*|$11749_{(4,15,19,26)}$|123|123|116|
|4593\*|$11765_{(4,15,22,24)}$|123|123|99|
|4594\*|$11779_{(4,16,17,18)}$|123|123|113|
|4595\*|$11829_{(4,16,24,26)}$|123|123|131|
|4596\*|$11867_{(4,17,22,26)}$|123|123|132|
|4597\*|$11875_{(4,17,24,27)}$|123|123|133|
|4598\*|$11904_{(4,18,22,27)}$|123|123|132|
|4599\*|$11915_{(4,19,20,21)}$|123|123|113|
|4600\*|$11930_{(4,19,22,25)}$|123|123|138|
|4601\*|$11936_{(4,19,23,27)}$|123|123|118|
|4602\*|$11956_{(4,20,23,26)}$|123|123|113|
|4603\*|$11970_{(4,21,23,25)}$|123|123|118|
|4604\*|$11975_{(4,21,24,27)}$|123|123|113|
|4605\*|$11979_{(4,22,23,24)}$|123|123|74|
|4606\*|$11998_{(4,25,26,27)}$|123|123|113|
|4607\*|$11999_{(5,6,7,8)}$|123|123|93|
|4608\*|$12008_{(5,6,7,17)}$|123|123|79|
|4609\*|$12009_{(5,6,7,18)}$|123|123|78|
|4610\*|$12019_{(5,6,8,9)}$|123|123|69|
|4611\*|$12056_{(5,6,10,11)}$|123|123|80|
|4612\*|$12057_{(5,6,10,12)}$|123|123|81|
|4613\*|$12073_{(5,6,11,12)}$|123|123|80|
|4614\*|$12104_{(5,6,13,14)}$|123|123|93|
|4615\*|$12112_{(5,6,13,22)}$|123|123|135|
|4616\*|$12118_{(5,6,14,15)}$|123|123|69|
|4617\*|$12125_{(5,6,14,22)}$|123|123|137|
|4618\*|$12126_{(5,6,14,23)}$|123|123|71|
|4619\*|$12139_{(5,6,15,24)}$|123|123|74|
|4620\*|$12143_{(5,6,16,17)}$|123|123|80|
|4621\*|$12144_{(5,6,16,18)}$|123|123|81|
|4622\*|$12154_{(5,6,17,18)}$|123|123|80|
|4623\*|$12173_{(5,6,19,20)}$|123|123|80|
|4624\*|$12174_{(5,6,19,21)}$|123|123|81|
|4625\*|$12181_{(5,6,20,21)}$|123|123|80|
|4626\*|$12194_{(5,6,22,23)}$|123|123|93|
|4627\*|$12195_{(5,6,22,24)}$|123|123|134|
|4628\*|$12199_{(5,6,23,24)}$|123|123|69|
|4629\*|$12206_{(5,6,25,26)}$|123|123|80|
|4630\*|$12207_{(5,6,25,27)}$|123|123|81|
|4631\*|$12208_{(5,6,26,27)}$|123|123|80|
|4632\*|$12209_{(5,7,8,9)}$|123|123|138|
|4633\*|$12264_{(5,7,11,13)}$|123|123|109|
|4634\*|$12270_{(5,7,11,19)}$|123|123|144|
|4635\*|$12280_{(5,7,12,14)}$|123|123|177|
|4636\*|$12282_{(5,7,12,16)}$|123|123|98|
|4637\*|$12286_{(5,7,12,20)}$|123|123|146|
|4638\*|$12287_{(5,7,12,21)}$|123|123|153|
|4639\*|$12289_{(5,7,12,23)}$|123|123|178|
|4640\*|$12299_{(5,7,13,19)}$|123|123|118|
|4641\*|$12309_{(5,7,14,16)}$|123|123|105|
|4642\*|$12314_{(5,7,14,21)}$|123|123|179|
|4643\*|$12316_{(5,7,14,23)}$|123|123|107|
|4644\*|$12318_{(5,7,14,25)}$|123|123|108|
|4645\*|$12321_{(5,7,15,16)}$|123|123|180|
|4646\*|$12322_{(5,7,15,17)}$|123|123|109|
|4647\*|$12329_{(5,7,15,24)}$|123|123|72|
|4648\*|$12331_{(5,7,15,26)}$|123|123|181|
|4649\*|$12332_{(5,7,15,27)}$|123|123|144|
|4650\*|$12341_{(5,7,16,25)}$|123|123|113|

</details>

<details>
<summary>Groups 4,651–4,800</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4651\*|$12342_{(5,7,16,26)}$|123|123|81|
|4652\*|$12344_{(5,7,17,18)}$|123|123|134|
|4653\*|$12353_{(5,7,17,27)}$|123|123|118|
|4654\*|$12372_{(5,7,20,22)}$|123|123|109|
|4655\*|$12379_{(5,7,21,23)}$|123|123|177|
|4656\*|$12381_{(5,7,21,25)}$|123|123|98|
|4657\*|$12390_{(5,7,23,25)}$|123|123|105|
|4658\*|$12394_{(5,7,24,26)}$|123|123|109|
|4659\*|$12419_{(5,8,10,13)}$|123|123|80|
|4660\*|$12422_{(5,8,10,16)}$|123|123|81|
|4661\*|$12436_{(5,8,11,14)}$|123|123|93|
|4662\*|$12442_{(5,8,11,20)}$|123|123|135|
|4663\*|$12452_{(5,8,12,15)}$|123|123|80|
|4664\*|$12455_{(5,8,12,18)}$|123|123|81|
|4665\*|$12462_{(5,8,12,25)}$|123|123|148|
|4666\*|$12467_{(5,8,13,16)}$|123|123|80|
|4667\*|$12481_{(5,8,14,17)}$|123|123|69|
|4668\*|$12484_{(5,8,14,20)}$|123|123|137|
|4669\*|$12487_{(5,8,14,23)}$|123|123|71|
|4670\*|$12494_{(5,8,15,18)}$|123|123|80|
|4671\*|$12523_{(5,8,17,26)}$|123|123|74|
|4672\*|$12536_{(5,8,19,22)}$|123|123|80|
|4673\*|$12539_{(5,8,19,25)}$|123|123|81|
|4674\*|$12544_{(5,8,20,23)}$|123|123|93|
|4675\*|$12547_{(5,8,20,26)}$|123|123|134|
|4676\*|$12551_{(5,8,21,24)}$|123|123|80|
|4677\*|$12554_{(5,8,21,27)}$|123|123|81|
|4678\*|$12557_{(5,8,22,25)}$|123|123|80|
|4679\*|$12562_{(5,8,23,26)}$|123|123|69|
|4680\*|$12566_{(5,8,24,27)}$|123|123|80|
|4681\*|$12573_{(5,9,10,14)}$|123|123|177|
|4682\*|$12577_{(5,9,10,18)}$|123|123|98|
|4683\*|$12578_{(5,9,10,19)}$|123|123|153|
|4684\*|$12582_{(5,9,10,23)}$|123|123|178|
|4685\*|$12590_{(5,9,11,15)}$|123|123|109|
|4686\*|$12591_{(5,9,11,16)}$|123|123|95|
|4687\*|$12596_{(5,9,11,21)}$|123|123|144|
|4688\*|$12621_{(5,9,13,17)}$|123|123|109|
|4689\*|$12629_{(5,9,13,25)}$|123|123|144|
|4690\*|$12635_{(5,9,14,18)}$|123|123|105|
|4691\*|$12636_{(5,9,14,19)}$|123|123|179|
|4692\*|$12640_{(5,9,14,23)}$|123|123|107|
|4693\*|$12644_{(5,9,14,27)}$|123|123|108|
|4694\*|$12645_{(5,9,15,16)}$|123|123|182|
|4695\*|$12650_{(5,9,15,21)}$|123|123|118|
|4696\*|$12675_{(5,9,17,25)}$|123|123|118|
|4697\*|$12686_{(5,9,18,27)}$|123|123|113|
|4698\*|$12690_{(5,9,19,23)}$|123|123|177|
|4699\*|$12694_{(5,9,19,27)}$|123|123|98|
|4700\*|$12698_{(5,9,20,24)}$|123|123|109|
|4701\*|$12711_{(5,9,22,26)}$|123|123|109|
|4702\*|$12716_{(5,9,23,27)}$|123|123|105|
|4703\*|$12723_{(5,10,11,12)}$|123|123|113|
|4704\*|$12756_{(5,10,13,16)}$|123|123|113|
|4705\*|$12771_{(5,10,14,18)}$|123|123|179|
|4706\*|$12772_{(5,10,14,19)}$|123|123|105|
|4707\*|$12776_{(5,10,14,23)}$|123|123|107|
|4708\*|$12785_{(5,10,15,20)}$|123|123|109|
|4709\*|$12808_{(5,10,17,22)}$|123|123|109|
|4710\*|$12818_{(5,10,18,23)}$|123|123|177|
|4711\*|$12842_{(5,10,21,26)}$|123|123|116|
|4712\*|$12853_{(5,10,24,25)}$|123|123|77|
|4713\*|$12879_{(5,11,13,19)}$|123|123|109|
|4714\*|$12890_{(5,11,14,17)}$|123|123|138|
|4715\*|$12893_{(5,11,14,20)}$|123|123|106|
|4716\*|$12901_{(5,11,15,16)}$|123|123|151|
|4717\*|$12906_{(5,11,15,21)}$|123|123|109|
|4718\*|$12917_{(5,11,16,21)}$|123|123|128|
|4719\*|$12918_{(5,11,16,22)}$|123|123|109|
|4720\*|$12929_{(5,11,17,23)}$|123|123|139|
|4721\*|$12939_{(5,11,18,24)}$|123|123|109|
|4722\*|$12958_{(5,11,21,22)}$|123|123|129|
|4723\*|$12985_{(5,12,13,20)}$|123|123|109|
|4724\*|$12992_{(5,12,13,27)}$|123|123|76|
|4725\*|$12994_{(5,12,14,16)}$|123|123|179|
|4726\*|$12999_{(5,12,14,21)}$|123|123|105|
|4727\*|$13001_{(5,12,14,23)}$|123|123|107|
|4728\*|$13008_{(5,12,15,18)}$|123|123|113|
|4729\*|$13024_{(5,12,16,23)}$|123|123|177|
|4730\*|$13035_{(5,12,17,24)}$|123|123|109|
|4731\*|$13039_{(5,12,18,19)}$|123|123|134|
|4732\*|$13045_{(5,12,18,25)}$|123|123|81|
|4733\*|$13050_{(5,12,19,22)}$|123|123|128|
|4734\*|$13053_{(5,12,19,25)}$|123|123|66|
|4735\*|$13057_{(5,12,20,22)}$|123|123|129|
|4736\*|$13062_{(5,12,20,27)}$|123|123|72|
|4737\*|$13071_{(5,12,22,25)}$|123|123|65|
|4738\*|$13084_{(5,13,14,15)}$|123|123|138|
|4739\*|$13091_{(5,13,14,22)}$|123|123|106|
|4740\*|$13104_{(5,13,15,23)}$|123|123|139|
|4741\*|$13127_{(5,13,17,25)}$|123|123|109|
|4742\*|$13137_{(5,13,18,26)}$|123|123|109|
|4743\*|$13183_{(5,14,15,24)}$|123|123|73|
|4744\*|$13195_{(5,14,16,25)}$|123|123|80|
|4745\*|$13206_{(5,14,17,26)}$|123|123|73|
|4746\*|$13216_{(5,14,18,27)}$|123|123|80|
|4747\*|$13262_{(5,15,16,26)}$|123|123|109|
|4748\*|$13273_{(5,15,17,27)}$|123|123|109|
|4749\*|$13319_{(5,16,17,18)}$|123|123|113|
|4750\*|$13345_{(5,16,19,27)}$|123|123|116|
|4751\*|$13369_{(5,16,24,26)}$|123|123|112|
|4752\*|$13455_{(5,19,20,21)}$|123|123|113|
|4753\*|$13470_{(5,19,22,25)}$|123|123|113|
|4754\*|$13476_{(5,19,23,27)}$|123|123|179|
|4755\*|$13496_{(5,20,23,26)}$|123|123|138|
|4756\*|$13510_{(5,21,23,25)}$|123|123|179|
|4757\*|$13515_{(5,21,24,27)}$|123|123|113|
|4758\*|$13519_{(5,22,23,24)}$|123|123|138|
|4759\*|$13538_{(5,25,26,27)}$|123|123|113|
|4760\*|$13539_{(6,7,8,9)}$|123|123|152|
|4761\*|$13548_{(6,7,8,18)}$|123|123|70|
|4762\*|$13591_{(6,7,10,26)}$|123|123|140|
|4763\*|$13598_{(6,7,11,17)}$|123|123|143|
|4764\*|$13602_{(6,7,11,21)}$|123|123|146|
|4765\*|$13608_{(6,7,11,27)}$|123|123|140|
|4766\*|$13609_{(6,7,12,13)}$|123|123|109|
|4767\*|$13615_{(6,7,12,19)}$|123|123|144|
|4768\*|$13629_{(6,7,13,19)}$|123|123|118|
|4769\*|$13644_{(6,7,14,21)}$|123|123|118|
|4770\*|$13645_{(6,7,14,22)}$|123|123|111|
|4771\*|$13648_{(6,7,14,25)}$|123|123|181|
|4772\*|$13651_{(6,7,15,16)}$|123|123|105|
|4773\*|$13652_{(6,7,15,17)}$|123|123|182|
|4774\*|$13659_{(6,7,15,24)}$|123|123|107|
|4775\*|$13660_{(6,7,15,25)}$|123|123|108|
|4776\*|$13662_{(6,7,15,27)}$|123|123|119|
|4777\*|$13670_{(6,7,16,24)}$|123|123|112|
|4778\*|$13671_{(6,7,16,25)}$|123|123|113|
|4779\*|$13683_{(6,7,17,27)}$|123|123|118|
|4780\*|$13691_{(6,7,18,26)}$|123|123|158|
|4781\*|$13708_{(6,7,21,22)}$|123|123|109|
|4782\*|$13711_{(6,7,21,25)}$|123|123|182|
|4783\*|$13723_{(6,7,24,25)}$|123|123|105|
|4784\*|$13734_{(6,8,9,15)}$|123|123|141|
|4785\*|$13743_{(6,8,9,24)}$|123|123|99|
|4786\*|$13765_{(6,8,11,13)}$|123|123|109|
|4787\*|$13771_{(6,8,11,19)}$|123|123|140|
|4788\*|$13823_{(6,8,15,17)}$|123|123|105|
|4789\*|$13827_{(6,8,15,21)}$|123|123|140|
|4790\*|$13830_{(6,8,15,24)}$|123|123|107|
|4791\*|$13832_{(6,8,15,26)}$|123|123|108|
|4792\*|$13851_{(6,8,17,24)}$|123|123|112|
|4793\*|$13853_{(6,8,17,26)}$|123|123|113|
|4794\*|$13854_{(6,8,17,27)}$|123|123|70|
|4795\*|$13860_{(6,8,18,24)}$|123|123|141|
|4796\*|$13880_{(6,8,21,23)}$|123|123|109|
|4797\*|$13882_{(6,8,21,25)}$|123|123|142|
|4798\*|$13891_{(6,8,23,25)}$|123|123|109|
|4799\*|$13895_{(6,8,24,26)}$|123|123|105|
|4800\*|$13902_{(6,9,10,13)}$|123|123|80|

</details>

<details>
<summary>Groups 4,801–4,950</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4801\*|$13905_{(6,9,10,16)}$|123|123|81|
|4802\*|$13919_{(6,9,11,14)}$|123|123|80|
|4803\*|$13922_{(6,9,11,17)}$|123|123|81|
|4804\*|$13924_{(6,9,11,19)}$|123|123|73|
|4805\*|$13935_{(6,9,12,15)}$|123|123|93|
|4806\*|$13938_{(6,9,12,18)}$|123|123|134|
|4807\*|$13941_{(6,9,12,21)}$|123|123|135|
|4808\*|$13950_{(6,9,13,16)}$|123|123|80|
|4809\*|$13964_{(6,9,14,17)}$|123|123|80|
|4810\*|$13966_{(6,9,14,19)}$|123|123|85|
|4811\*|$13969_{(6,9,14,22)}$|123|123|83|
|4812\*|$13972_{(6,9,14,25)}$|123|123|73|
|4813\*|$13977_{(6,9,15,18)}$|123|123|69|
|4814\*|$13980_{(6,9,15,21)}$|123|123|137|
|4815\*|$13983_{(6,9,15,24)}$|123|123|71|
|4816\*|$14002_{(6,9,17,22)}$|123|123|84|
|4817\*|$14005_{(6,9,17,25)}$|123|123|85|
|4818\*|$14016_{(6,9,18,27)}$|123|123|74|
|4819\*|$14019_{(6,9,19,22)}$|123|123|80|
|4820\*|$14022_{(6,9,19,25)}$|123|123|81|
|4821\*|$14027_{(6,9,20,23)}$|123|123|80|
|4822\*|$14030_{(6,9,20,26)}$|123|123|81|
|4823\*|$14034_{(6,9,21,24)}$|123|123|93|
|4824\*|$14037_{(6,9,21,27)}$|123|123|134|
|4825\*|$14040_{(6,9,22,25)}$|123|123|80|
|4826\*|$14045_{(6,9,23,26)}$|123|123|80|
|4827\*|$14049_{(6,9,24,27)}$|123|123|69|
|4828\*|$14053_{(6,10,11,12)}$|123|123|113|
|4829\*|$14086_{(6,10,13,16)}$|123|123|113|
|4830\*|$14101_{(6,10,14,18)}$|123|123|118|
|4831\*|$14105_{(6,10,14,22)}$|123|123|111|
|4832\*|$14114_{(6,10,15,19)}$|123|123|105|
|4833\*|$14119_{(6,10,15,24)}$|123|123|107|
|4834\*|$14147_{(6,10,18,22)}$|123|123|109|
|4835\*|$14157_{(6,10,19,24)}$|123|123|112|
|4836\*|$14220_{(6,11,14,17)}$|123|123|113|
|4837\*|$14222_{(6,11,14,19)}$|123|123|59|
|4838\*|$14225_{(6,11,14,22)}$|123|123|114|
|4839\*|$14235_{(6,11,15,20)}$|123|123|105|
|4840\*|$14239_{(6,11,15,24)}$|123|123|107|
|4841\*|$14247_{(6,11,16,21)}$|123|123|159|
|4842\*|$14252_{(6,11,16,26)}$|123|123|127|
|4843\*|$14257_{(6,11,17,21)}$|123|123|128|
|4844\*|$14258_{(6,11,17,22)}$|123|123|59|
|4845\*|$14268_{(6,11,18,23)}$|123|123|109|
|4846\*|$14275_{(6,11,19,22)}$|123|123|117|
|4847\*|$14284_{(6,11,20,24)}$|123|123|112|
|4848\*|$14288_{(6,11,21,22)}$|123|123|129|
|4849\*|$14292_{(6,11,21,26)}$|123|123|116|
|4850\*|$14314_{(6,12,13,19)}$|123|123|109|
|4851\*|$14338_{(6,12,15,18)}$|123|123|138|
|4852\*|$14341_{(6,12,15,21)}$|123|123|106|
|4853\*|$14364_{(6,12,17,23)}$|123|123|109|
|4854\*|$14374_{(6,12,18,24)}$|123|123|139|
|4855\*|$14414_{(6,13,14,15)}$|123|123|152|
|4856\*|$14421_{(6,13,14,22)}$|123|123|153|
|4857\*|$14433_{(6,13,15,22)}$|123|123|106|
|4858\*|$14435_{(6,13,15,24)}$|123|123|138|
|4859\*|$14466_{(6,13,18,25)}$|123|123|109|
|4860\*|$14491_{(6,13,22,24)}$|123|123|116|
|4861\*|$14511_{(6,14,15,22)}$|123|123|160|
|4862\*|$14512_{(6,14,15,23)}$|123|123|106|
|4863\*|$14513_{(6,14,15,24)}$|123|123|138|
|4864\*|$14532_{(6,14,17,22)}$|123|123|103|
|4865\*|$14535_{(6,14,17,25)}$|123|123|59|
|4866\*|$14541_{(6,14,18,22)}$|123|123|102|
|4867\*|$14545_{(6,14,18,26)}$|123|123|109|
|4868\*|$14549_{(6,14,19,22)}$|123|123|104|
|4869\*|$14562_{(6,14,21,22)}$|123|123|102|
|4870\*|$14565_{(6,14,21,25)}$|123|123|175|
|4871\*|$14568_{(6,14,22,23)}$|124|123|98|
|4872\*|$14569_{(6,14,22,24)}$|124|123|100|
|4873\*|$14570_{(6,14,22,25)}$|124|123|104|
|4874\*|$14571_{(6,14,22,26)}$|124|123|102|
|4875\*|$14572_{(6,14,22,27)}$|124|123|102|
|4876\*|$14573_{(6,14,23,24)}$|123|123|116|
|4877\*|$14590_{(6,15,16,24)}$|123|123|68|
|4878\*|$14591_{(6,15,16,25)}$|123|123|80|
|4879\*|$14600_{(6,15,17,24)}$|123|123|68|
|4880\*|$14602_{(6,15,17,26)}$|123|123|80|
|4881\*|$14612_{(6,15,18,27)}$|123|123|73|
|4882\*|$14617_{(6,15,19,24)}$|123|123|68|
|4883\*|$14624_{(6,15,20,24)}$|123|123|68|
|4884\*|$14634_{(6,15,22,23)}$|123|123|135|
|4885\*|$14635_{(6,15,22,24)}$|123|123|67|
|4886\*|$14639_{(6,15,23,24)}$|123|123|67|
|4887\*|$14643_{(6,15,24,25)}$|124|123|68|
|4888\*|$14644_{(6,15,24,26)}$|124|123|68|
|4889\*|$14649_{(6,16,17,18)}$|123|123|113|
|4890\*|$14671_{(6,16,19,23)}$|123|123|171|
|4891\*|$14675_{(6,16,19,27)}$|123|123|165|
|4892\*|$14687_{(6,16,21,26)}$|123|123|146|
|4893\*|$14697_{(6,16,23,27)}$|123|123|112|
|4894\*|$14698_{(6,16,24,25)}$|123|123|132|
|4895\*|$14736_{(6,17,22,25)}$|123|123|133|
|4896\*|$14743_{(6,17,24,25)}$|123|123|112|
|4897\*|$14744_{(6,17,24,26)}$|123|123|132|
|4898\*|$14773_{(6,18,22,26)}$|123|123|131|
|4899\*|$14785_{(6,19,20,21)}$|123|123|113|
|4900\*|$14800_{(6,19,22,25)}$|123|123|113|
|4901\*|$14806_{(6,19,23,27)}$|123|123|118|
|4902\*|$14826_{(6,20,23,26)}$|123|123|113|
|4903\*|$14840_{(6,21,23,25)}$|123|123|118|
|4904\*|$14845_{(6,21,24,27)}$|123|123|138|
|4905\*|$14849_{(6,22,23,24)}$|123|123|152|
|4906\*|$14868_{(6,25,26,27)}$|123|123|113|
|4907\*|$14869_{(7,8,9,10)}$|124|123|68|
|4908\*|$14870_{(7,8,9,11)}$|124|123|68|
|4909\*|$14871_{(7,8,9,12)}$|124|123|68|
|4910\*|$14872_{(7,8,9,13)}$|124|123|68|
|4911\*|$14873_{(7,8,9,14)}$|124|123|68|
|4912\*|$14874_{(7,8,9,15)}$|124|123|68|
|4913\*|$14875_{(7,8,9,16)}$|124|123|65|
|4914\*|$14876_{(7,8,9,17)}$|124|123|66|
|4915\*|$14877_{(7,8,9,18)}$|124|123|67|
|4916\*|$14878_{(7,8,9,19)}$|124|123|68|
|4917\*|$14879_{(7,8,9,20)}$|124|123|68|
|4918\*|$14880_{(7,8,9,21)}$|124|123|68|
|4919\*|$14881_{(7,8,9,22)}$|124|123|68|
|4920\*|$14882_{(7,8,9,23)}$|124|123|68|
|4921\*|$14883_{(7,8,9,24)}$|124|123|68|
|4922\*|$14884_{(7,8,9,25)}$|124|123|65|
|4923\*|$14885_{(7,8,9,26)}$|124|123|66|
|4924\*|$14886_{(7,8,9,27)}$|124|123|67|
|4925\*|$14887_{(7,8,10,11)}$|123|123|80|
|4926\*|$14888_{(7,8,10,12)}$|123|123|81|
|4927\*|$14904_{(7,8,11,12)}$|123|123|80|
|4928\*|$14930_{(7,8,12,23)}$|123|123|148|
|4929\*|$14931_{(7,8,12,24)}$|123|123|70|
|4930\*|$14935_{(7,8,13,14)}$|123|123|80|
|4931\*|$14936_{(7,8,13,15)}$|123|123|81|
|4932\*|$14940_{(7,8,13,19)}$|123|123|83|
|4933\*|$14941_{(7,8,13,20)}$|123|123|73|
|4934\*|$14949_{(7,8,14,15)}$|123|123|80|
|4935\*|$14953_{(7,8,14,19)}$|123|123|84|
|4936\*|$14954_{(7,8,14,20)}$|123|123|85|
|4937\*|$14955_{(7,8,14,21)}$|123|123|83|
|4938\*|$14967_{(7,8,15,21)}$|123|123|84|
|4939\*|$14972_{(7,8,15,26)}$|123|123|94|
|4940\*|$14974_{(7,8,16,17)}$|123|123|69|
|4941\*|$14975_{(7,8,16,18)}$|123|123|70|
|4942\*|$14982_{(7,8,16,25)}$|123|123|71|
|4943\*|$14985_{(7,8,17,18)}$|123|123|73|
|4944\*|$14993_{(7,8,17,26)}$|123|123|74|
|4945\*|$14994_{(7,8,17,27)}$|123|123|75|
|4946\*|$15003_{(7,8,18,27)}$|123|123|76|
|4947\*|$15004_{(7,8,19,20)}$|123|123|80|
|4948\*|$15005_{(7,8,19,21)}$|123|123|81|
|4949\*|$15012_{(7,8,20,21)}$|123|123|80|
|4950\*|$15025_{(7,8,22,23)}$|123|123|80|

</details>

<details>
<summary>Groups 4,951–5,100</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|4951\*|$15026_{(7,8,22,24)}$|123|123|81|
|4952\*|$15030_{(7,8,23,24)}$|123|123|80|
|4953\*|$15037_{(7,8,25,26)}$|123|123|69|
|4954\*|$15038_{(7,8,25,27)}$|123|123|70|
|4955\*|$15039_{(7,8,26,27)}$|123|123|73|
|4956\*|$15040_{(7,9,10,11)}$|123|123|96|
|4957\*|$15041_{(7,9,10,12)}$|123|123|80|
|4958\*|$15057_{(7,9,11,12)}$|123|123|96|
|4959\*|$15067_{(7,9,11,22)}$|123|123|148|
|4960\*|$15069_{(7,9,11,24)}$|123|123|70|
|4961\*|$15088_{(7,9,13,14)}$|123|123|96|
|4962\*|$15089_{(7,9,13,15)}$|123|123|80|
|4963\*|$15093_{(7,9,13,19)}$|123|123|83|
|4964\*|$15095_{(7,9,13,21)}$|123|123|73|
|4965\*|$15102_{(7,9,14,15)}$|123|123|96|
|4966\*|$15106_{(7,9,14,19)}$|123|123|85|
|4967\*|$15108_{(7,9,14,21)}$|123|123|168|
|4968\*|$15118_{(7,9,15,19)}$|123|123|84|
|4969\*|$15120_{(7,9,15,21)}$|123|123|85|
|4970\*|$15128_{(7,9,16,18)}$|123|123|69|
|4971\*|$15135_{(7,9,16,25)}$|123|123|71|
|4972\*|$15137_{(7,9,16,27)}$|123|123|70|
|4973\*|$15138_{(7,9,17,18)}$|123|123|87|
|4974\*|$15145_{(7,9,17,25)}$|123|123|92|
|4975\*|$15147_{(7,9,17,27)}$|123|123|93|
|4976\*|$15154_{(7,9,18,25)}$|123|123|72|
|4977\*|$15156_{(7,9,18,27)}$|123|123|74|
|4978\*|$15157_{(7,9,19,20)}$|123|123|96|
|4979\*|$15158_{(7,9,19,21)}$|123|123|80|
|4980\*|$15165_{(7,9,20,21)}$|123|123|96|
|4981\*|$15178_{(7,9,22,23)}$|123|123|96|
|4982\*|$15179_{(7,9,22,24)}$|123|123|80|
|4983\*|$15183_{(7,9,23,24)}$|123|123|96|
|4984\*|$15190_{(7,9,25,26)}$|123|123|94|
|4985\*|$15191_{(7,9,25,27)}$|123|123|69|
|4986\*|$15192_{(7,9,26,27)}$|123|123|87|
|4987\*|$15193_{(7,10,11,12)}$|123|123|113|
|4988\*|$15203_{(7,10,11,22)}$|123|123|94|
|4989\*|$15219_{(7,10,12,23)}$|123|123|94|
|4990\*|$15226_{(7,10,13,16)}$|123|123|152|
|4991\*|$15229_{(7,10,13,19)}$|123|123|153|
|4992\*|$15241_{(7,10,14,18)}$|123|123|118|
|4993\*|$15244_{(7,10,14,21)}$|123|123|111|
|4994\*|$15265_{(7,10,16,19)}$|123|123|106|
|4995\*|$15271_{(7,10,16,25)}$|123|123|138|
|4996\*|$15276_{(7,10,17,20)}$|123|123|109|
|4997\*|$15283_{(7,10,17,27)}$|123|123|111|
|4998\*|$15286_{(7,10,18,21)}$|123|123|109|
|4999\*|$15298_{(7,10,19,25)}$|123|123|116|
|5000\*|$15307_{(7,10,20,27)}$|123|123|115|
|5001\*|$15338_{(7,11,12,22)}$|123|123|128|
|5002\*|$15349_{(7,11,13,19)}$|123|123|111|
|5003\*|$15360_{(7,11,14,17)}$|123|123|113|
|5004\*|$15364_{(7,11,14,21)}$|123|123|114|
|5005\*|$15386_{(7,11,16,20)}$|123|123|105|
|5006\*|$15391_{(7,11,16,25)}$|123|123|107|
|5007\*|$15397_{(7,11,17,21)}$|123|123|59|
|5008\*|$15403_{(7,11,17,27)}$|123|123|114|
|5009\*|$15425_{(7,11,20,25)}$|123|123|112|
|5010\*|$15428_{(7,11,21,22)}$|123|123|129|
|5011\*|$15433_{(7,11,21,27)}$|123|123|117|
|5012\*|$15454_{(7,12,13,19)}$|123|123|111|
|5013\*|$15464_{(7,12,14,16)}$|123|123|123|
|5014\*|$15469_{(7,12,14,21)}$|123|123|124|
|5015\*|$15478_{(7,12,15,18)}$|123|123|113|
|5016\*|$15492_{(7,12,16,21)}$|123|123|105|
|5017\*|$15496_{(7,12,16,25)}$|123|123|107|
|5018\*|$15508_{(7,12,17,27)}$|123|123|111|
|5019\*|$15527_{(7,12,20,22)}$|123|123|129|
|5020\*|$15529_{(7,12,20,24)}$|123|123|72|
|5021\*|$15536_{(7,12,21,25)}$|123|123|112|
|5022\*|$15539_{(7,12,22,23)}$|123|123|65|
|5023\*|$15554_{(7,13,14,15)}$|123|123|113|
|5024\*|$15558_{(7,13,14,19)}$|123|123|103|
|5025\*|$15559_{(7,13,14,20)}$|123|123|59|
|5026\*|$15560_{(7,13,14,21)}$|123|123|114|
|5027\*|$15570_{(7,13,15,19)}$|123|123|103|
|5028\*|$15572_{(7,13,15,21)}$|123|123|59|
|5029\*|$15581_{(7,13,16,19)}$|123|123|160|
|5030\*|$15584_{(7,13,16,22)}$|123|123|106|
|5031\*|$15587_{(7,13,16,25)}$|123|123|138|
|5032\*|$15591_{(7,13,17,19)}$|123|123|102|
|5033\*|$15595_{(7,13,17,23)}$|123|123|109|
|5034\*|$15599_{(7,13,17,27)}$|123|123|111|
|5035\*|$15600_{(7,13,18,19)}$|123|123|102|
|5036\*|$15605_{(7,13,18,24)}$|123|123|109|
|5037\*|$15609_{(7,13,19,20)}$|124|123|104|
|5038\*|$15610_{(7,13,19,21)}$|124|123|104|
|5039\*|$15611_{(7,13,19,22)}$|124|123|98|
|5040\*|$15612_{(7,13,19,23)}$|124|123|102|
|5041\*|$15613_{(7,13,19,24)}$|124|123|102|
|5042\*|$15614_{(7,13,19,25)}$|124|123|100|
|5043\*|$15615_{(7,13,19,26)}$|124|123|102|
|5044\*|$15616_{(7,13,19,27)}$|124|123|102|
|5045\*|$15617_{(7,13,20,21)}$|123|123|117|
|5046\*|$15638_{(7,13,23,27)}$|123|123|115|
|5047\*|$15650_{(7,14,15,21)}$|123|123|103|
|5048\*|$15661_{(7,14,16,21)}$|123|123|101|
|5049\*|$15663_{(7,14,16,23)}$|123|123|105|
|5050\*|$15665_{(7,14,16,25)}$|123|123|107|
|5051\*|$15671_{(7,14,17,21)}$|123|123|103|
|5052\*|$15674_{(7,14,17,24)}$|123|123|59|
|5053\*|$15677_{(7,14,17,27)}$|123|123|114|
|5054\*|$15680_{(7,14,18,21)}$|123|123|163|
|5055\*|$15687_{(7,14,19,20)}$|123|123|133|
|5056\*|$15688_{(7,14,19,21)}$|123|123|104|
|5057\*|$15695_{(7,14,20,21)}$|123|123|104|
|5058\*|$15702_{(7,14,21,22)}$|124|123|102|
|5059\*|$15703_{(7,14,21,23)}$|124|123|103|
|5060\*|$15704_{(7,14,21,24)}$|124|123|104|
|5061\*|$15705_{(7,14,21,25)}$|124|123|101|
|5062\*|$15706_{(7,14,21,26)}$|124|123|102|
|5063\*|$15707_{(7,14,21,27)}$|124|123|172|
|5064\*|$15714_{(7,14,23,25)}$|123|123|112|
|5065\*|$15719_{(7,14,24,27)}$|123|123|117|
|5066\*|$15730_{(7,15,16,24)}$|123|123|105|
|5067\*|$15731_{(7,15,16,25)}$|123|123|107|
|5068\*|$15743_{(7,15,17,27)}$|123|123|111|
|5069\*|$15754_{(7,15,19,21)}$|123|123|133|
|5070\*|$15783_{(7,15,24,25)}$|123|123|112|
|5071\*|$15789_{(7,16,17,18)}$|123|123|74|
|5072\*|$15796_{(7,16,17,25)}$|123|123|66|
|5073\*|$15797_{(7,16,17,26)}$|123|123|73|
|5074\*|$15798_{(7,16,17,27)}$|123|123|75|
|5075\*|$15805_{(7,16,18,25)}$|123|123|66|
|5076\*|$15807_{(7,16,18,27)}$|123|123|73|
|5077\*|$15810_{(7,16,19,22)}$|123|123|135|
|5078\*|$15813_{(7,16,19,25)}$|123|123|67|
|5079\*|$15820_{(7,16,20,25)}$|123|123|68|
|5080\*|$15824_{(7,16,21,23)}$|123|123|183|
|5081\*|$15826_{(7,16,21,25)}$|123|123|68|
|5082\*|$15831_{(7,16,22,25)}$|123|123|67|
|5083\*|$15835_{(7,16,23,25)}$|123|123|68|
|5084\*|$15838_{(7,16,24,25)}$|123|123|68|
|5085\*|$15841_{(7,16,25,26)}$|124|123|67|
|5086\*|$15842_{(7,16,25,27)}$|124|123|67|
|5087\*|$15843_{(7,16,26,27)}$|123|123|76|
|5088\*|$15852_{(7,17,18,27)}$|123|123|98|
|5089\*|$15856_{(7,17,19,23)}$|123|123|131|
|5090\*|$15860_{(7,17,19,27)}$|123|123|102|
|5091\*|$15867_{(7,17,20,27)}$|123|123|102|
|5092\*|$15870_{(7,17,21,24)}$|123|123|133|
|5093\*|$15873_{(7,17,21,27)}$|123|123|104|
|5094\*|$15878_{(7,17,22,27)}$|123|123|102|
|5095\*|$15882_{(7,17,23,27)}$|123|123|102|
|5096\*|$15885_{(7,17,24,27)}$|123|123|104|
|5097\*|$15886_{(7,17,25,26)}$|123|123|99|
|5098\*|$15887_{(7,17,25,27)}$|123|123|100|
|5099\*|$15888_{(7,17,26,27)}$|123|123|98|
|5100\*|$15893_{(7,18,19,24)}$|123|123|131|

</details>

<details>
<summary>Groups 5,101–5,250</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5101\*|$15923_{(7,18,25,27)}$|123|123|99|
|5102\*|$15925_{(7,19,20,21)}$|123|123|113|
|5103\*|$15940_{(7,19,22,25)}$|123|123|152|
|5104\*|$15946_{(7,19,23,27)}$|123|123|118|
|5105\*|$15966_{(7,20,23,26)}$|123|123|113|
|5106\*|$15980_{(7,21,23,25)}$|123|123|123|
|5107\*|$15985_{(7,21,24,27)}$|123|123|113|
|5108\*|$15989_{(7,22,23,24)}$|123|123|113|
|5109\*|$16008_{(7,25,26,27)}$|123|123|74|
|5110\*|$16009_{(8,9,10,11)}$|123|123|80|
|5111\*|$16010_{(8,9,10,12)}$|123|123|81|
|5112\*|$16026_{(8,9,11,12)}$|123|123|80|
|5113\*|$16057_{(8,9,13,14)}$|123|123|80|
|5114\*|$16058_{(8,9,13,15)}$|123|123|81|
|5115\*|$16062_{(8,9,13,19)}$|123|123|73|
|5116\*|$16071_{(8,9,14,15)}$|123|123|80|
|5117\*|$16075_{(8,9,14,19)}$|123|123|85|
|5118\*|$16076_{(8,9,14,20)}$|123|123|83|
|5119\*|$16077_{(8,9,14,21)}$|123|123|73|
|5120\*|$16088_{(8,9,15,20)}$|123|123|84|
|5121\*|$16089_{(8,9,15,21)}$|123|123|85|
|5122\*|$16096_{(8,9,16,17)}$|123|123|93|
|5123\*|$16097_{(8,9,16,18)}$|123|123|134|
|5124\*|$16104_{(8,9,16,25)}$|123|123|135|
|5125\*|$16107_{(8,9,17,18)}$|123|123|69|
|5126\*|$16114_{(8,9,17,25)}$|123|123|137|
|5127\*|$16115_{(8,9,17,26)}$|123|123|71|
|5128\*|$16125_{(8,9,18,27)}$|123|123|74|
|5129\*|$16126_{(8,9,19,20)}$|123|123|80|
|5130\*|$16127_{(8,9,19,21)}$|123|123|81|
|5131\*|$16134_{(8,9,20,21)}$|123|123|80|
|5132\*|$16147_{(8,9,22,23)}$|123|123|80|
|5133\*|$16148_{(8,9,22,24)}$|123|123|81|
|5134\*|$16152_{(8,9,23,24)}$|123|123|80|
|5135\*|$16159_{(8,9,25,26)}$|123|123|93|
|5136\*|$16160_{(8,9,25,27)}$|123|123|134|
|5137\*|$16161_{(8,9,26,27)}$|123|123|69|
|5138\*|$16162_{(8,10,11,12)}$|123|123|113|
|5139\*|$16195_{(8,10,13,16)}$|123|123|113|
|5140\*|$16210_{(8,10,14,18)}$|123|123|118|
|5141\*|$16212_{(8,10,14,20)}$|123|123|111|
|5142\*|$16244_{(8,10,17,19)}$|123|123|105|
|5143\*|$16251_{(8,10,17,26)}$|123|123|107|
|5144\*|$16254_{(8,10,18,20)}$|123|123|109|
|5145\*|$16268_{(8,10,19,26)}$|123|123|112|
|5146\*|$16329_{(8,11,14,17)}$|123|123|152|
|5147\*|$16332_{(8,11,14,20)}$|123|123|153|
|5148\*|$16354_{(8,11,16,19)}$|123|123|109|
|5149\*|$16365_{(8,11,17,20)}$|123|123|106|
|5150\*|$16371_{(8,11,17,26)}$|123|123|138|
|5151\*|$16375_{(8,11,18,21)}$|123|123|109|
|5152\*|$16376_{(8,11,18,22)}$|123|123|151|
|5153\*|$16395_{(8,11,20,26)}$|123|123|116|
|5154\*|$16397_{(8,11,21,22)}$|123|123|129|
|5155\*|$16447_{(8,12,15,18)}$|123|123|113|
|5156\*|$16471_{(8,12,17,21)}$|123|123|105|
|5157\*|$16476_{(8,12,17,26)}$|123|123|107|
|5158\*|$16506_{(8,12,21,26)}$|123|123|112|
|5159\*|$16523_{(8,13,14,15)}$|123|123|113|
|5160\*|$16527_{(8,13,14,19)}$|123|123|59|
|5161\*|$16528_{(8,13,14,20)}$|123|123|114|
|5162\*|$16540_{(8,13,15,20)}$|123|123|59|
|5163\*|$16563_{(8,13,17,22)}$|123|123|105|
|5164\*|$16567_{(8,13,17,26)}$|123|123|107|
|5165\*|$16573_{(8,13,18,23)}$|123|123|109|
|5166\*|$16578_{(8,13,19,20)}$|123|123|117|
|5167\*|$16597_{(8,13,21,26)}$|123|123|116|
|5168\*|$16602_{(8,13,22,26)}$|123|123|112|
|5169\*|$16618_{(8,14,15,20)}$|123|123|103|
|5170\*|$16619_{(8,14,15,21)}$|123|123|59|
|5171\*|$16639_{(8,14,17,20)}$|123|123|160|
|5172\*|$16642_{(8,14,17,23)}$|123|123|106|
|5173\*|$16645_{(8,14,17,26)}$|123|123|138|
|5174\*|$16648_{(8,14,18,20)}$|123|123|102|
|5175\*|$16652_{(8,14,18,24)}$|123|123|109|
|5176\*|$16656_{(8,14,19,20)}$|123|123|104|
|5177\*|$16664_{(8,14,20,21)}$|124|123|104|
|5178\*|$16666_{(8,14,20,23)}$|124|123|98|
|5179\*|$16667_{(8,14,20,24)}$|124|123|102|
|5180\*|$16668_{(8,14,20,25)}$|124|123|102|
|5181\*|$16669_{(8,14,20,26)}$|124|123|100|
|5182\*|$16670_{(8,14,20,27)}$|124|123|102|
|5183\*|$16684_{(8,14,23,26)}$|123|123|116|
|5184\*|$16698_{(8,15,16,23)}$|123|123|109|
|5185\*|$16709_{(8,15,17,24)}$|123|123|105|
|5186\*|$16711_{(8,15,17,26)}$|123|123|107|
|5187\*|$16727_{(8,15,19,25)}$|123|123|128|
|5188\*|$16730_{(8,15,20,21)}$|123|123|133|
|5189\*|$16753_{(8,15,24,26)}$|123|123|112|
|5190\*|$16758_{(8,16,17,18)}$|123|123|138|
|5191\*|$16765_{(8,16,17,25)}$|123|123|106|
|5192\*|$16775_{(8,16,18,26)}$|123|123|139|
|5193\*|$16821_{(8,17,18,27)}$|123|123|73|
|5194\*|$16828_{(8,17,19,26)}$|123|123|68|
|5195\*|$16832_{(8,17,20,23)}$|123|123|135|
|5196\*|$16835_{(8,17,20,26)}$|123|123|67|
|5197\*|$16841_{(8,17,21,26)}$|123|123|68|
|5198\*|$16846_{(8,17,22,26)}$|123|123|68|
|5199\*|$16850_{(8,17,23,26)}$|123|123|67|
|5200\*|$16853_{(8,17,24,26)}$|123|123|68|
|5201\*|$16869_{(8,18,20,24)}$|123|123|131|
|5202\*|$16894_{(8,19,20,21)}$|123|123|113|
|5203\*|$16909_{(8,19,22,25)}$|123|123|113|
|5204\*|$16915_{(8,19,23,27)}$|123|123|118|
|5205\*|$16935_{(8,20,23,26)}$|123|123|152|
|5206\*|$16949_{(8,21,23,25)}$|123|123|118|
|5207\*|$16954_{(8,21,24,27)}$|123|123|113|
|5208\*|$16958_{(8,22,23,24)}$|123|123|113|
|5209\*|$16977_{(8,25,26,27)}$|123|123|138|
|5210\*|$16978_{(9,10,11,12)}$|123|123|113|
|5211\*|$16979_{(9,10,11,13)}$|123|123|99|
|5212\*|$17004_{(9,10,12,23)}$|123|123|116|
|5213\*|$17011_{(9,10,13,16)}$|123|123|113|
|5214\*|$17026_{(9,10,14,18)}$|123|123|123|
|5215\*|$17027_{(9,10,14,19)}$|123|123|124|
|5216\*|$17041_{(9,10,15,21)}$|123|123|111|
|5217\*|$17066_{(9,10,17,25)}$|123|123|111|
|5218\*|$17069_{(9,10,18,19)}$|123|123|105|
|5219\*|$17077_{(9,10,18,27)}$|123|123|107|
|5220\*|$17085_{(9,10,19,27)}$|123|123|112|
|5221\*|$17131_{(9,11,13,16)}$|123|123|175|
|5222\*|$17135_{(9,11,13,20)}$|123|123|91|
|5223\*|$17145_{(9,11,14,17)}$|123|123|113|
|5224\*|$17147_{(9,11,14,19)}$|123|123|114|
|5225\*|$17156_{(9,11,15,16)}$|123|123|147|
|5226\*|$17161_{(9,11,15,21)}$|123|123|111|
|5227\*|$17166_{(9,11,15,26)}$|123|123|116|
|5228\*|$17180_{(9,11,17,19)}$|123|123|59|
|5229\*|$17186_{(9,11,17,25)}$|123|123|114|
|5230\*|$17190_{(9,11,18,20)}$|123|123|105|
|5231\*|$17197_{(9,11,18,27)}$|123|123|107|
|5232\*|$17203_{(9,11,19,25)}$|123|123|117|
|5233\*|$17212_{(9,11,20,27)}$|123|123|112|
|5234\*|$17213_{(9,11,21,22)}$|123|123|129|
|5235\*|$17249_{(9,12,14,16)}$|123|123|184|
|5236\*|$17252_{(9,12,14,19)}$|123|123|111|
|5237\*|$17254_{(9,12,14,21)}$|123|123|91|
|5238\*|$17263_{(9,12,15,18)}$|123|123|152|
|5239\*|$17266_{(9,12,15,21)}$|123|123|153|
|5240\*|$17275_{(9,12,16,19)}$|123|123|109|
|5241\*|$17286_{(9,12,17,20)}$|123|123|109|
|5242\*|$17288_{(9,12,17,22)}$|123|123|151|
|5243\*|$17291_{(9,12,17,25)}$|123|123|111|
|5244\*|$17296_{(9,12,18,21)}$|123|123|106|
|5245\*|$17302_{(9,12,18,27)}$|123|123|138|
|5246\*|$17312_{(9,12,20,22)}$|123|123|129|
|5247\*|$17315_{(9,12,20,25)}$|123|123|115|
|5248\*|$17323_{(9,12,21,27)}$|123|123|116|
|5249\*|$17324_{(9,12,22,23)}$|123|123|185|
|5250\*|$17325_{(9,12,22,24)}$|123|123|165|

</details>

<details>
<summary>Groups 5,251–5,400</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5251\*|$17339_{(9,13,14,15)}$|123|123|113|
|5252\*|$17343_{(9,13,14,19)}$|123|123|114|
|5253\*|$17355_{(9,13,15,19)}$|123|123|59|
|5254\*|$17357_{(9,13,15,21)}$|123|123|114|
|5255\*|$17382_{(9,13,17,25)}$|123|123|111|
|5256\*|$17388_{(9,13,18,22)}$|123|123|105|
|5257\*|$17393_{(9,13,18,27)}$|123|123|107|
|5258\*|$17395_{(9,13,19,21)}$|123|123|117|
|5259\*|$17419_{(9,13,22,27)}$|123|123|112|
|5260\*|$17433_{(9,14,15,19)}$|123|123|103|
|5261\*|$17434_{(9,14,15,20)}$|123|123|59|
|5262\*|$17435_{(9,14,15,21)}$|123|123|114|
|5263\*|$17444_{(9,14,16,19)}$|123|123|102|
|5264\*|$17454_{(9,14,17,19)}$|123|123|103|
|5265\*|$17457_{(9,14,17,22)}$|123|123|59|
|5266\*|$17460_{(9,14,17,25)}$|123|123|114|
|5267\*|$17463_{(9,14,18,19)}$|123|123|101|
|5268\*|$17467_{(9,14,18,23)}$|123|123|105|
|5269\*|$17471_{(9,14,18,27)}$|123|123|107|
|5270\*|$17472_{(9,14,19,20)}$|124|123|104|
|5271\*|$17473_{(9,14,19,21)}$|124|123|104|
|5272\*|$17474_{(9,14,19,22)}$|124|123|104|
|5273\*|$17475_{(9,14,19,23)}$|124|123|103|
|5274\*|$17476_{(9,14,19,24)}$|124|123|102|
|5275\*|$17477_{(9,14,19,25)}$|124|123|104|
|5276\*|$17478_{(9,14,19,26)}$|124|123|102|
|5277\*|$17479_{(9,14,19,27)}$|124|123|101|
|5278\*|$17480_{(9,14,20,21)}$|123|123|117|
|5279\*|$17491_{(9,14,21,26)}$|123|123|116|
|5280\*|$17495_{(9,14,22,25)}$|123|123|117|
|5281\*|$17501_{(9,14,23,27)}$|123|123|112|
|5282\*|$17512_{(9,15,16,21)}$|123|123|102|
|5283\*|$17513_{(9,15,16,22)}$|123|123|109|
|5284\*|$17522_{(9,15,17,21)}$|123|123|102|
|5285\*|$17524_{(9,15,17,23)}$|123|123|109|
|5286\*|$17525_{(9,15,17,24)}$|123|123|91|
|5287\*|$17526_{(9,15,17,25)}$|123|123|111|
|5288\*|$17531_{(9,15,18,21)}$|123|123|160|
|5289\*|$17534_{(9,15,18,24)}$|123|123|106|
|5290\*|$17537_{(9,15,18,27)}$|123|123|138|
|5291\*|$17538_{(9,15,19,20)}$|123|123|133|
|5292\*|$17539_{(9,15,19,21)}$|123|123|104|
|5293\*|$17546_{(9,15,20,21)}$|123|123|104|
|5294\*|$17550_{(9,15,20,25)}$|123|123|128|
|5295\*|$17553_{(9,15,21,22)}$|124|123|102|
|5296\*|$17554_{(9,15,21,23)}$|124|123|102|
|5297\*|$17555_{(9,15,21,24)}$|124|123|98|
|5298\*|$17556_{(9,15,21,25)}$|124|123|102|
|5299\*|$17557_{(9,15,21,26)}$|124|123|102|
|5300\*|$17558_{(9,15,21,27)}$|124|123|100|
|5301\*|$17565_{(9,15,23,25)}$|123|123|115|
|5302\*|$17570_{(9,15,24,27)}$|123|123|116|
|5303\*|$17574_{(9,16,17,18)}$|123|123|152|
|5304\*|$17581_{(9,16,17,25)}$|123|123|153|
|5305\*|$17590_{(9,16,18,25)}$|123|123|106|
|5306\*|$17592_{(9,16,18,27)}$|123|123|138|
|5307\*|$17608_{(9,16,21,22)}$|123|123|131|
|5308\*|$17627_{(9,16,25,27)}$|123|123|116|
|5309\*|$17635_{(9,17,18,25)}$|123|123|160|
|5310\*|$17636_{(9,17,18,26)}$|123|123|106|
|5311\*|$17637_{(9,17,18,27)}$|123|123|138|
|5312\*|$17640_{(9,17,19,22)}$|123|123|133|
|5313\*|$17643_{(9,17,19,25)}$|123|123|104|
|5314\*|$17650_{(9,17,20,25)}$|123|123|102|
|5315\*|$17654_{(9,17,21,23)}$|123|123|131|
|5316\*|$17656_{(9,17,21,25)}$|123|123|102|
|5317\*|$17661_{(9,17,22,25)}$|123|123|104|
|5318\*|$17665_{(9,17,23,25)}$|123|123|102|
|5319\*|$17668_{(9,17,24,25)}$|123|123|102|
|5320\*|$17671_{(9,17,25,26)}$|124|123|98|
|5321\*|$17672_{(9,17,25,27)}$|124|123|100|
|5322\*|$17673_{(9,17,26,27)}$|123|123|116|
|5323\*|$17677_{(9,18,19,23)}$|123|123|183|
|5324\*|$17681_{(9,18,19,27)}$|123|123|68|
|5325\*|$17688_{(9,18,20,27)}$|123|123|68|
|5326\*|$17691_{(9,18,21,24)}$|123|123|135|
|5327\*|$17694_{(9,18,21,27)}$|123|123|67|
|5328\*|$17699_{(9,18,22,27)}$|123|123|68|
|5329\*|$17703_{(9,18,23,27)}$|123|123|68|
|5330\*|$17706_{(9,18,24,27)}$|123|123|67|
|5331\*|$17707_{(9,18,25,26)}$|123|123|135|
|5332\*|$17708_{(9,18,25,27)}$|123|123|67|
|5333\*|$17709_{(9,18,26,27)}$|123|123|67|
|5334\*|$17710_{(9,19,20,21)}$|123|123|113|
|5335\*|$17725_{(9,19,22,25)}$|123|123|113|
|5336\*|$17731_{(9,19,23,27)}$|123|123|123|
|5337\*|$17741_{(9,20,21,25)}$|123|123|151|
|5338\*|$17751_{(9,20,23,26)}$|123|123|113|
|5339\*|$17765_{(9,21,23,25)}$|123|123|184|
|5340\*|$17770_{(9,21,24,27)}$|123|123|152|
|5341\*|$17774_{(9,22,23,24)}$|123|123|113|
|5342\*|$17793_{(9,25,26,27)}$|123|123|152|
|5343\*|$17794_{(10,11,12,13)}$|124|123|65|
|5344\*|$17795_{(10,11,12,14)}$|124|123|66|
|5345\*|$17796_{(10,11,12,15)}$|124|123|67|
|5346\*|$17797_{(10,11,12,16)}$|124|123|65|
|5347\*|$17798_{(10,11,12,17)}$|124|123|66|
|5348\*|$17799_{(10,11,12,18)}$|124|123|67|
|5349\*|$17803_{(10,11,12,22)}$|124|123|68|
|5350\*|$17804_{(10,11,12,23)}$|124|123|68|
|5351\*|$17805_{(10,11,12,24)}$|124|123|68|
|5352\*|$17806_{(10,11,12,25)}$|124|123|68|
|5353\*|$17807_{(10,11,12,26)}$|124|123|68|
|5354\*|$17808_{(10,11,12,27)}$|124|123|68|
|5355\*|$17809_{(10,11,13,14)}$|123|123|69|
|5356\*|$17810_{(10,11,13,15)}$|123|123|70|
|5357\*|$17811_{(10,11,13,16)}$|123|123|71|
|5358\*|$17823_{(10,11,14,15)}$|123|123|73|
|5359\*|$17824_{(10,11,14,16)}$|123|123|72|
|5360\*|$17825_{(10,11,14,17)}$|123|123|74|
|5361\*|$17826_{(10,11,14,18)}$|123|123|75|
|5362\*|$17838_{(10,11,15,18)}$|123|123|76|
|5363\*|$17848_{(10,11,16,17)}$|123|123|69|
|5364\*|$17849_{(10,11,16,18)}$|123|123|70|
|5365\*|$17859_{(10,11,17,18)}$|123|123|73|
|5366\*|$17878_{(10,11,19,20)}$|123|123|69|
|5367\*|$17886_{(10,11,20,21)}$|123|123|73|
|5368\*|$17893_{(10,11,21,22)}$|123|123|148|
|5369\*|$17894_{(10,11,21,23)}$|123|123|69|
|5370\*|$17899_{(10,11,22,23)}$|123|123|80|
|5371\*|$17900_{(10,11,22,24)}$|123|123|81|
|5372\*|$17904_{(10,11,23,24)}$|123|123|80|
|5373\*|$17908_{(10,11,24,25)}$|123|123|134|
|5374\*|$17911_{(10,11,25,26)}$|123|123|80|
|5375\*|$17912_{(10,11,25,27)}$|123|123|81|
|5376\*|$17913_{(10,11,26,27)}$|123|123|80|
|5377\*|$17915_{(10,12,13,15)}$|123|123|69|
|5378\*|$17916_{(10,12,13,16)}$|123|123|71|
|5379\*|$17918_{(10,12,13,18)}$|123|123|70|
|5380\*|$17928_{(10,12,14,15)}$|123|123|87|
|5381\*|$17929_{(10,12,14,16)}$|123|123|92|
|5382\*|$17931_{(10,12,14,18)}$|123|123|93|
|5383\*|$17938_{(10,12,14,25)}$|123|123|66|
|5384\*|$17941_{(10,12,15,16)}$|123|123|72|
|5385\*|$17943_{(10,12,15,18)}$|123|123|74|
|5386\*|$17953_{(10,12,16,17)}$|123|123|94|
|5387\*|$17954_{(10,12,16,18)}$|123|123|69|
|5388\*|$17964_{(10,12,17,18)}$|123|123|87|
|5389\*|$17980_{(10,12,18,25)}$|123|123|134|
|5390\*|$17984_{(10,12,19,21)}$|123|123|69|
|5391\*|$17992_{(10,12,20,22)}$|123|123|148|
|5392\*|$17994_{(10,12,20,24)}$|123|123|69|
|5393\*|$18004_{(10,12,22,23)}$|123|123|96|
|5394\*|$18005_{(10,12,22,24)}$|123|123|80|
|5395\*|$18009_{(10,12,23,24)}$|123|123|96|
|5396\*|$18010_{(10,12,23,25)}$|123|123|81|
|5397\*|$18016_{(10,12,25,26)}$|123|123|96|
|5398\*|$18017_{(10,12,25,27)}$|123|123|80|
|5399\*|$18018_{(10,12,26,27)}$|123|123|96|
|5400\*|$18019_{(10,13,14,15)}$|123|123|74|

</details>

<details>
<summary>Groups 5,401–5,550</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5401\*|$18020_{(10,13,14,16)}$|123|123|66|
|5402\*|$18021_{(10,13,14,17)}$|123|123|73|
|5403\*|$18022_{(10,13,14,18)}$|123|123|75|
|5404\*|$18032_{(10,13,15,16)}$|123|123|66|
|5405\*|$18034_{(10,13,15,18)}$|123|123|73|
|5406\*|$18044_{(10,13,16,17)}$|124|123|67|
|5407\*|$18045_{(10,13,16,18)}$|124|123|67|
|5408\*|$18047_{(10,13,16,20)}$|124|123|68|
|5409\*|$18048_{(10,13,16,21)}$|124|123|68|
|5410\*|$18050_{(10,13,16,23)}$|124|123|68|
|5411\*|$18051_{(10,13,16,24)}$|124|123|68|
|5412\*|$18053_{(10,13,16,26)}$|124|123|68|
|5413\*|$18054_{(10,13,16,27)}$|124|123|68|
|5414\*|$18055_{(10,13,17,18)}$|123|123|76|
|5415\*|$18076_{(10,13,19,22)}$|123|123|69|
|5416\*|$18084_{(10,13,20,23)}$|123|123|80|
|5417\*|$18087_{(10,13,20,26)}$|123|123|81|
|5418\*|$18091_{(10,13,21,24)}$|123|123|80|
|5419\*|$18094_{(10,13,21,27)}$|123|123|81|
|5420\*|$18097_{(10,13,22,25)}$|123|123|73|
|5421\*|$18102_{(10,13,23,26)}$|123|123|80|
|5422\*|$18106_{(10,13,24,27)}$|123|123|80|
|5423\*|$18112_{(10,14,15,18)}$|123|123|98|
|5424\*|$18122_{(10,14,16,17)}$|123|123|99|
|5425\*|$18123_{(10,14,16,18)}$|123|123|100|
|5426\*|$18133_{(10,14,17,18)}$|123|123|98|
|5427\*|$18143_{(10,14,18,19)}$|124|123|101|
|5428\*|$18144_{(10,14,18,20)}$|124|123|102|
|5429\*|$18145_{(10,14,18,21)}$|124|123|102|
|5430\*|$18146_{(10,14,18,22)}$|124|123|102|
|5431\*|$18147_{(10,14,18,23)}$|124|123|103|
|5432\*|$18148_{(10,14,18,24)}$|124|123|102|
|5433\*|$18149_{(10,14,18,25)}$|124|123|102|
|5434\*|$18150_{(10,14,18,26)}$|124|123|102|
|5435\*|$18151_{(10,14,18,27)}$|124|123|104|
|5436\*|$18155_{(10,14,19,23)}$|123|123|105|
|5437\*|$18159_{(10,14,19,27)}$|123|123|106|
|5438\*|$18163_{(10,14,20,24)}$|123|123|109|
|5439\*|$18176_{(10,14,22,26)}$|123|123|109|
|5440\*|$18181_{(10,14,23,27)}$|123|123|59|
|5441\*|$18189_{(10,15,16,18)}$|123|123|99|
|5442\*|$18222_{(10,15,19,24)}$|123|123|105|
|5443\*|$18243_{(10,15,22,27)}$|123|123|109|
|5444\*|$18254_{(10,16,17,18)}$|123|123|74|
|5445\*|$18278_{(10,16,19,25)}$|123|123|69|
|5446\*|$18283_{(10,16,20,23)}$|123|123|96|
|5447\*|$18286_{(10,16,20,26)}$|123|123|80|
|5448\*|$18290_{(10,16,21,24)}$|123|123|96|
|5449\*|$18293_{(10,16,21,27)}$|123|123|80|
|5450\*|$18301_{(10,16,23,26)}$|123|123|96|
|5451\*|$18305_{(10,16,24,27)}$|123|123|96|
|5452\*|$18324_{(10,17,19,26)}$|123|123|105|
|5453\*|$18332_{(10,17,20,27)}$|123|123|109|
|5454\*|$18357_{(10,18,19,23)}$|123|123|120|
|5455\*|$18361_{(10,18,19,27)}$|123|123|105|
|5456\*|$18365_{(10,18,20,24)}$|123|123|121|
|5457\*|$18378_{(10,18,22,26)}$|123|123|121|
|5458\*|$18383_{(10,18,23,27)}$|123|123|122|
|5459\*|$18390_{(10,19,20,21)}$|123|123|74|
|5460\*|$18445_{(10,21,23,25)}$|123|123|186|
|5461\*|$18454_{(10,22,23,24)}$|123|123|113|
|5462\*|$18473_{(10,25,26,27)}$|123|123|113|
|5463\*|$18474_{(11,12,13,14)}$|123|123|93|
|5464\*|$18476_{(11,12,13,16)}$|123|123|135|
|5465\*|$18480_{(11,12,13,20)}$|123|123|136|
|5466\*|$18484_{(11,12,13,24)}$|123|123|72|
|5467\*|$18485_{(11,12,13,25)}$|123|123|66|
|5468\*|$18488_{(11,12,14,15)}$|123|123|69|
|5469\*|$18489_{(11,12,14,16)}$|123|123|137|
|5470\*|$18490_{(11,12,14,17)}$|123|123|71|
|5471\*|$18503_{(11,12,15,18)}$|123|123|74|
|5472\*|$18513_{(11,12,16,17)}$|123|123|93|
|5473\*|$18514_{(11,12,16,18)}$|123|123|134|
|5474\*|$18524_{(11,12,17,18)}$|123|123|69|
|5475\*|$18543_{(11,12,19,20)}$|123|123|93|
|5476\*|$18564_{(11,12,22,23)}$|123|123|80|
|5477\*|$18565_{(11,12,22,24)}$|123|123|81|
|5478\*|$18569_{(11,12,23,24)}$|123|123|80|
|5479\*|$18573_{(11,12,24,25)}$|123|123|81|
|5480\*|$18576_{(11,12,25,26)}$|123|123|80|
|5481\*|$18577_{(11,12,25,27)}$|123|123|81|
|5482\*|$18578_{(11,12,26,27)}$|123|123|80|
|5483\*|$18579_{(11,13,14,15)}$|123|123|138|
|5484\*|$18580_{(11,13,14,16)}$|123|123|106|
|5485\*|$18593_{(11,13,15,17)}$|123|123|139|
|5486\*|$18643_{(11,13,20,22)}$|123|123|105|
|5487\*|$18649_{(11,13,21,22)}$|123|123|187|
|5488\*|$18650_{(11,13,21,23)}$|123|123|109|
|5489\*|$18652_{(11,13,21,25)}$|123|123|142|
|5490\*|$18659_{(11,13,22,27)}$|123|123|70|
|5491\*|$18661_{(11,13,23,25)}$|123|123|109|
|5492\*|$18665_{(11,13,24,26)}$|123|123|109|
|5493\*|$18672_{(11,14,15,18)}$|123|123|73|
|5494\*|$18714_{(11,14,19,22)}$|123|123|80|
|5495\*|$18722_{(11,14,20,23)}$|123|123|69|
|5496\*|$18729_{(11,14,21,24)}$|123|123|80|
|5497\*|$18732_{(11,14,21,27)}$|123|123|81|
|5498\*|$18735_{(11,14,22,25)}$|123|123|80|
|5499\*|$18740_{(11,14,23,26)}$|123|123|73|
|5500\*|$18744_{(11,14,24,27)}$|123|123|80|
|5501\*|$18746_{(11,14,25,27)}$|123|123|87|
|5502\*|$18752_{(11,15,16,21)}$|123|123|77|
|5503\*|$18757_{(11,15,16,26)}$|123|123|136|
|5504\*|$18781_{(11,15,19,23)}$|123|123|109|
|5505\*|$18785_{(11,15,19,27)}$|123|123|142|
|5506\*|$18789_{(11,15,20,24)}$|123|123|105|
|5507\*|$18793_{(11,15,21,22)}$|123|123|188|
|5508\*|$18797_{(11,15,21,26)}$|123|123|180|
|5509\*|$18802_{(11,15,22,26)}$|123|123|109|
|5510\*|$18807_{(11,15,23,27)}$|123|123|109|
|5511\*|$18814_{(11,16,17,18)}$|123|123|138|
|5512\*|$18845_{(11,16,20,25)}$|123|123|105|
|5513\*|$18848_{(11,16,21,22)}$|123|123|188|
|5514\*|$18852_{(11,16,21,26)}$|123|123|109|
|5515\*|$18883_{(11,17,19,25)}$|123|123|80|
|5516\*|$18891_{(11,17,20,26)}$|123|123|69|
|5517\*|$18898_{(11,17,21,27)}$|123|123|80|
|5518\*|$18920_{(11,18,19,26)}$|123|123|109|
|5519\*|$18928_{(11,18,20,27)}$|123|123|105|
|5520\*|$18929_{(11,18,21,22)}$|123|123|188|
|5521\*|$18950_{(11,19,20,21)}$|123|123|138|
|5522\*|$18999_{(11,21,22,23)}$|124|123|189|
|5523\*|$19000_{(11,21,22,24)}$|124|123|190|
|5524\*|$19003_{(11,21,22,27)}$|124|123|191|
|5525\*|$19014_{(11,22,23,24)}$|123|123|113|
|5526\*|$19033_{(11,25,26,27)}$|123|123|113|
|5527\*|$19035_{(12,13,14,16)}$|123|123|153|
|5528\*|$19047_{(12,13,15,16)}$|123|123|106|
|5529\*|$19049_{(12,13,15,18)}$|123|123|138|
|5530\*|$19060_{(12,13,16,18)}$|123|123|116|
|5531\*|$19074_{(12,13,17,22)}$|123|123|192|
|5532\*|$19078_{(12,13,17,26)}$|123|123|143|
|5533\*|$19098_{(12,13,20,22)}$|123|123|187|
|5534\*|$19104_{(12,13,21,22)}$|123|123|105|
|5535\*|$19113_{(12,13,22,26)}$|123|123|154|
|5536\*|$19116_{(12,13,23,25)}$|123|123|154|
|5537\*|$19119_{(12,13,24,25)}$|123|123|109|
|5538\*|$19120_{(12,13,24,26)}$|123|123|158|
|5539\*|$19122_{(12,13,25,26)}$|123|123|159|
|5540\*|$19124_{(12,13,26,27)}$|123|123|147|
|5541\*|$19125_{(12,14,15,16)}$|123|123|160|
|5542\*|$19126_{(12,14,15,17)}$|123|123|106|
|5543\*|$19127_{(12,14,15,18)}$|123|123|138|
|5544\*|$19137_{(12,14,16,17)}$|124|123|98|
|5545\*|$19138_{(12,14,16,18)}$|124|123|162|
|5546\*|$19139_{(12,14,16,19)}$|124|123|102|
|5547\*|$19141_{(12,14,16,21)}$|124|123|101|
|5548\*|$19143_{(12,14,16,23)}$|124|123|103|
|5549\*|$19144_{(12,14,16,24)}$|124|123|102|
|5550\*|$19145_{(12,14,16,25)}$|124|123|104|

</details>

<details>
<summary>Groups 5,551–5,700</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5551\*|$19146_{(12,14,16,26)}$|124|123|102|
|5552\*|$19147_{(12,14,16,27)}$|124|123|163|
|5553\*|$19148_{(12,14,17,18)}$|123|123|116|
|5554\*|$19158_{(12,14,18,19)}$|123|123|70|
|5555\*|$19183_{(12,14,21,23)}$|123|123|105|
|5556\*|$19185_{(12,14,21,25)}$|123|123|106|
|5557\*|$19194_{(12,14,23,25)}$|123|123|59|
|5558\*|$19198_{(12,14,24,26)}$|123|123|109|
|5559\*|$19203_{(12,15,16,17)}$|123|123|135|
|5560\*|$19204_{(12,15,16,18)}$|123|123|67|
|5561\*|$19214_{(12,15,17,18)}$|123|123|67|
|5562\*|$19215_{(12,15,17,19)}$|123|123|136|
|5563\*|$19216_{(12,15,17,20)}$|123|123|77|
|5564\*|$19224_{(12,15,18,19)}$|124|123|68|
|5565\*|$19225_{(12,15,18,20)}$|124|123|68|
|5566\*|$19227_{(12,15,18,22)}$|124|123|68|
|5567\*|$19228_{(12,15,18,23)}$|124|123|68|
|5568\*|$19230_{(12,15,18,25)}$|124|123|68|
|5569\*|$19231_{(12,15,18,26)}$|124|123|68|
|5570\*|$19235_{(12,15,19,22)}$|123|123|80|
|5571\*|$19243_{(12,15,20,23)}$|123|123|80|
|5572\*|$19246_{(12,15,20,26)}$|123|123|81|
|5573\*|$19250_{(12,15,21,24)}$|123|123|69|
|5574\*|$19256_{(12,15,22,25)}$|123|123|80|
|5575\*|$19261_{(12,15,23,26)}$|123|123|80|
|5576\*|$19265_{(12,15,24,27)}$|123|123|73|
|5577\*|$19269_{(12,16,17,18)}$|123|123|152|
|5578\*|$19291_{(12,16,19,23)}$|123|123|154|
|5579\*|$19295_{(12,16,19,27)}$|123|123|70|
|5580\*|$19304_{(12,16,21,23)}$|123|123|120|
|5581\*|$19306_{(12,16,21,25)}$|123|123|105|
|5582\*|$19315_{(12,16,23,25)}$|123|123|122|
|5583\*|$19319_{(12,16,24,26)}$|123|123|121|
|5584\*|$19324_{(12,17,18,19)}$|123|123|99|
|5585\*|$19342_{(12,17,20,22)}$|123|123|188|
|5586\*|$19345_{(12,17,20,25)}$|123|123|109|
|5587\*|$19348_{(12,17,21,22)}$|123|123|146|
|5588\*|$19352_{(12,17,21,26)}$|123|123|105|
|5589\*|$19357_{(12,17,22,26)}$|123|123|158|
|5590\*|$19371_{(12,18,19,22)}$|123|123|96|
|5591\*|$19374_{(12,18,19,25)}$|123|123|80|
|5592\*|$19378_{(12,18,20,22)}$|123|123|181|
|5593\*|$19379_{(12,18,20,23)}$|123|123|96|
|5594\*|$19382_{(12,18,20,26)}$|123|123|80|
|5595\*|$19389_{(12,18,21,27)}$|123|123|69|
|5596\*|$19392_{(12,18,22,25)}$|123|123|96|
|5597\*|$19397_{(12,18,23,26)}$|123|123|96|
|5598\*|$19405_{(12,19,20,21)}$|123|123|152|
|5599\*|$19426_{(12,19,23,27)}$|123|123|186|
|5600\*|$19440_{(12,20,22,24)}$|124|123|189|
|5601\*|$19442_{(12,20,22,26)}$|124|123|191|
|5602\*|$19443_{(12,20,22,27)}$|124|123|175|
|5603\*|$19457_{(12,21,22,26)}$|123|123|136|
|5604\*|$19469_{(12,22,23,24)}$|123|123|113|
|5605\*|$19479_{(12,23,24,25)}$|123|123|193|
|5606\*|$19488_{(12,25,26,27)}$|123|123|113|
|5607\*|$19501_{(13,14,16,17)}$|123|123|69|
|5608\*|$19512_{(13,14,17,18)}$|123|123|73|
|5609\*|$19531_{(13,14,19,20)}$|123|123|80|
|5610\*|$19532_{(13,14,19,21)}$|123|123|81|
|5611\*|$19539_{(13,14,20,21)}$|123|123|80|
|5612\*|$19552_{(13,14,22,23)}$|123|123|69|
|5613\*|$19557_{(13,14,23,24)}$|123|123|73|
|5614\*|$19564_{(13,14,25,26)}$|123|123|80|
|5615\*|$19565_{(13,14,25,27)}$|123|123|81|
|5616\*|$19566_{(13,14,26,27)}$|123|123|80|
|5617\*|$19568_{(13,15,16,18)}$|123|123|69|
|5618\*|$19598_{(13,15,19,21)}$|123|123|80|
|5619\*|$19619_{(13,15,22,24)}$|123|123|69|
|5620\*|$19631_{(13,15,25,27)}$|123|123|80|
|5621\*|$19633_{(13,16,17,18)}$|123|123|74|
|5622\*|$19654_{(13,16,19,22)}$|123|123|93|
|5623\*|$19662_{(13,16,20,23)}$|123|123|80|
|5624\*|$19665_{(13,16,20,26)}$|123|123|81|
|5625\*|$19669_{(13,16,21,24)}$|123|123|80|
|5626\*|$19672_{(13,16,21,27)}$|123|123|81|
|5627\*|$19675_{(13,16,22,25)}$|123|123|69|
|5628\*|$19680_{(13,16,23,26)}$|123|123|80|
|5629\*|$19684_{(13,16,24,27)}$|123|123|80|
|5630\*|$19700_{(13,17,19,23)}$|123|123|109|
|5631\*|$19704_{(13,17,19,27)}$|123|123|142|
|5632\*|$19708_{(13,17,20,24)}$|123|123|109|
|5633\*|$19721_{(13,17,22,26)}$|123|123|105|
|5634\*|$19726_{(13,17,23,27)}$|123|123|109|
|5635\*|$19737_{(13,18,19,24)}$|123|123|109|
|5636\*|$19758_{(13,18,22,27)}$|123|123|105|
|5637\*|$19769_{(13,19,20,21)}$|123|123|113|
|5638\*|$19784_{(13,19,22,25)}$|123|123|138|
|5639\*|$19790_{(13,19,23,27)}$|123|123|118|
|5640\*|$19810_{(13,20,23,26)}$|123|123|113|
|5641\*|$19824_{(13,21,23,25)}$|123|123|118|
|5642\*|$19829_{(13,21,24,27)}$|123|123|113|
|5643\*|$19833_{(13,22,23,24)}$|123|123|74|
|5644\*|$19852_{(13,25,26,27)}$|123|123|113|
|5645\*|$19853_{(14,15,16,17)}$|123|123|93|
|5646\*|$19864_{(14,15,17,18)}$|123|123|69|
|5647\*|$19883_{(14,15,19,20)}$|123|123|80|
|5648\*|$19884_{(14,15,19,21)}$|123|123|81|
|5649\*|$19891_{(14,15,20,21)}$|123|123|80|
|5650\*|$19904_{(14,15,22,23)}$|123|123|93|
|5651\*|$19909_{(14,15,23,24)}$|123|123|69|
|5652\*|$19916_{(14,15,25,26)}$|123|123|80|
|5653\*|$19917_{(14,15,25,27)}$|123|123|81|
|5654\*|$19918_{(14,15,26,27)}$|123|123|80|
|5655\*|$19919_{(14,16,17,18)}$|123|123|138|
|5656\*|$19954_{(14,16,21,23)}$|123|123|177|
|5657\*|$19956_{(14,16,21,25)}$|123|123|98|
|5658\*|$19965_{(14,16,23,25)}$|123|123|105|
|5659\*|$19969_{(14,16,24,26)}$|123|123|109|
|5660\*|$19985_{(14,17,19,22)}$|123|123|80|
|5661\*|$19988_{(14,17,19,25)}$|123|123|81|
|5662\*|$19993_{(14,17,20,23)}$|123|123|93|
|5663\*|$20000_{(14,17,21,24)}$|123|123|80|
|5664\*|$20003_{(14,17,21,27)}$|123|123|81|
|5665\*|$20006_{(14,17,22,25)}$|123|123|80|
|5666\*|$20011_{(14,17,23,26)}$|123|123|69|
|5667\*|$20015_{(14,17,24,27)}$|123|123|80|
|5668\*|$20022_{(14,18,19,23)}$|123|123|177|
|5669\*|$20026_{(14,18,19,27)}$|123|123|98|
|5670\*|$20030_{(14,18,20,24)}$|123|123|109|
|5671\*|$20043_{(14,18,22,26)}$|123|123|109|
|5672\*|$20048_{(14,18,23,27)}$|123|123|105|
|5673\*|$20055_{(14,19,20,21)}$|123|123|113|
|5674\*|$20070_{(14,19,22,25)}$|123|123|113|
|5675\*|$20076_{(14,19,23,27)}$|123|123|179|
|5676\*|$20096_{(14,20,23,26)}$|123|123|138|
|5677\*|$20110_{(14,21,23,25)}$|123|123|179|
|5678\*|$20115_{(14,21,24,27)}$|123|123|113|
|5679\*|$20119_{(14,22,23,24)}$|123|123|138|
|5680\*|$20138_{(14,25,26,27)}$|123|123|113|
|5681\*|$20139_{(15,16,17,18)}$|123|123|152|
|5682\*|$20173_{(15,16,21,22)}$|123|123|109|
|5683\*|$20188_{(15,16,24,25)}$|123|123|105|
|5684\*|$20189_{(15,16,24,26)}$|123|123|167|
|5685\*|$20212_{(15,17,20,22)}$|123|123|109|
|5686\*|$20219_{(15,17,21,23)}$|123|123|109|
|5687\*|$20221_{(15,17,21,25)}$|123|123|142|
|5688\*|$20230_{(15,17,23,25)}$|123|123|109|
|5689\*|$20234_{(15,17,24,26)}$|123|123|105|
|5690\*|$20241_{(15,18,19,22)}$|123|123|80|
|5691\*|$20244_{(15,18,19,25)}$|123|123|81|
|5692\*|$20249_{(15,18,20,23)}$|123|123|80|
|5693\*|$20252_{(15,18,20,26)}$|123|123|81|
|5694\*|$20255_{(15,18,21,23)}$|123|123|119|
|5695\*|$20256_{(15,18,21,24)}$|123|123|93|
|5696\*|$20262_{(15,18,22,25)}$|123|123|80|
|5697\*|$20267_{(15,18,23,26)}$|123|123|80|
|5698\*|$20271_{(15,18,24,27)}$|123|123|69|
|5699\*|$20275_{(15,19,20,21)}$|123|123|113|
|5700\*|$20290_{(15,19,22,25)}$|123|123|113|

</details>

<details>
<summary>Groups 5,701–5,850</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5701\*|$20296_{(15,19,23,27)}$|123|123|118|
|5702\*|$20306_{(15,20,21,25)}$|123|123|128|
|5703\*|$20307_{(15,20,21,26)}$|123|123|116|
|5704\*|$20316_{(15,20,23,26)}$|123|123|113|
|5705\*|$20330_{(15,21,23,25)}$|123|123|118|
|5706\*|$20335_{(15,21,24,27)}$|123|123|138|
|5707\*|$20336_{(15,21,25,26)}$|123|123|77|
|5708\*|$20339_{(15,22,23,24)}$|123|123|152|
|5709\*|$20355_{(15,24,25,26)}$|123|123|182|
|5710\*|$20358_{(15,25,26,27)}$|123|123|113|
|5711\*|$20359_{(16,17,18,19)}$|124|123|68|
|5712\*|$20360_{(16,17,18,20)}$|124|123|68|
|5713\*|$20361_{(16,17,18,21)}$|124|123|68|
|5714\*|$20362_{(16,17,18,22)}$|124|123|68|
|5715\*|$20363_{(16,17,18,23)}$|124|123|68|
|5716\*|$20364_{(16,17,18,24)}$|124|123|68|
|5717\*|$20368_{(16,17,19,20)}$|123|123|80|
|5718\*|$20369_{(16,17,19,21)}$|123|123|81|
|5719\*|$20376_{(16,17,20,21)}$|123|123|80|
|5720\*|$20389_{(16,17,22,23)}$|123|123|80|
|5721\*|$20390_{(16,17,22,24)}$|123|123|81|
|5722\*|$20394_{(16,17,23,24)}$|123|123|80|
|5723\*|$20401_{(16,17,25,26)}$|123|123|69|
|5724\*|$20403_{(16,17,26,27)}$|123|123|73|
|5725\*|$20404_{(16,18,19,20)}$|123|123|96|
|5726\*|$20405_{(16,18,19,21)}$|123|123|80|
|5727\*|$20412_{(16,18,20,21)}$|123|123|96|
|5728\*|$20425_{(16,18,22,23)}$|123|123|96|
|5729\*|$20426_{(16,18,22,24)}$|123|123|80|
|5730\*|$20430_{(16,18,23,24)}$|123|123|96|
|5731\*|$20438_{(16,18,25,27)}$|123|123|69|
|5732\*|$20440_{(16,19,20,21)}$|123|123|113|
|5733\*|$20455_{(16,19,22,25)}$|123|123|152|
|5734\*|$20461_{(16,19,23,27)}$|123|123|118|
|5735\*|$20481_{(16,20,23,26)}$|123|123|113|
|5736\*|$20495_{(16,21,23,25)}$|123|123|123|
|5737\*|$20500_{(16,21,24,27)}$|123|123|113|
|5738\*|$20504_{(16,22,23,24)}$|123|123|113|
|5739\*|$20523_{(16,25,26,27)}$|123|123|74|
|5740\*|$20524_{(17,18,19,20)}$|123|123|80|
|5741\*|$20525_{(17,18,19,21)}$|123|123|81|
|5742\*|$20532_{(17,18,20,21)}$|123|123|80|
|5743\*|$20545_{(17,18,22,23)}$|123|123|80|
|5744\*|$20546_{(17,18,22,24)}$|123|123|81|
|5745\*|$20550_{(17,18,23,24)}$|123|123|80|
|5746\*|$20557_{(17,18,25,26)}$|123|123|93|
|5747\*|$20559_{(17,18,26,27)}$|123|123|69|
|5748\*|$20560_{(17,19,20,21)}$|123|123|113|
|5749\*|$20575_{(17,19,22,25)}$|123|123|113|
|5750\*|$20581_{(17,19,23,27)}$|123|123|118|
|5751\*|$20601_{(17,20,23,26)}$|123|123|152|
|5752\*|$20612_{(17,21,22,26)}$|123|123|134|
|5753\*|$20615_{(17,21,23,25)}$|123|123|118|
|5754\*|$20620_{(17,21,24,27)}$|123|123|113|
|5755\*|$20624_{(17,22,23,24)}$|123|123|113|
|5756\*|$20643_{(17,25,26,27)}$|123|123|138|
|5757\*|$20644_{(18,19,20,21)}$|123|123|113|
|5758\*|$20659_{(18,19,22,25)}$|123|123|113|
|5759\*|$20665_{(18,19,23,27)}$|123|123|123|
|5760\*|$20684_{(18,20,23,25)}$|123|123|70|
|5761\*|$20685_{(18,20,23,26)}$|123|123|113|
|5762\*|$20696_{(18,21,22,26)}$|123|123|182|
|5763\*|$20698_{(18,21,23,24)}$|123|123|134|
|5764\*|$20699_{(18,21,23,25)}$|123|123|184|
|5765\*|$20704_{(18,21,24,27)}$|123|123|152|
|5766\*|$20708_{(18,22,23,24)}$|123|123|113|
|5767\*|$20727_{(18,25,26,27)}$|123|123|152|
|5768\*|$20728_{(19,20,21,22)}$|124|123|65|
|5769\*|$20729_{(19,20,21,23)}$|124|123|66|
|5770\*|$20730_{(19,20,21,24)}$|124|123|67|
|5771\*|$20731_{(19,20,21,25)}$|124|123|65|
|5772\*|$20732_{(19,20,21,26)}$|124|123|66|
|5773\*|$20733_{(19,20,21,27)}$|124|123|67|
|5774\*|$20734_{(19,20,22,23)}$|123|123|69|
|5775\*|$20735_{(19,20,22,24)}$|123|123|70|
|5776\*|$20739_{(19,20,23,24)}$|123|123|73|
|5777\*|$20741_{(19,20,23,26)}$|123|123|74|
|5778\*|$20742_{(19,20,23,27)}$|123|123|75|
|5779\*|$20745_{(19,20,24,27)}$|123|123|76|
|5780\*|$20746_{(19,20,25,26)}$|123|123|69|
|5781\*|$20747_{(19,20,25,27)}$|123|123|70|
|5782\*|$20748_{(19,20,26,27)}$|123|123|73|
|5783\*|$20750_{(19,21,22,24)}$|123|123|69|
|5784\*|$20753_{(19,21,22,27)}$|123|123|70|
|5785\*|$20754_{(19,21,23,24)}$|123|123|87|
|5786\*|$20755_{(19,21,23,25)}$|123|123|92|
|5787\*|$20757_{(19,21,23,27)}$|123|123|93|
|5788\*|$20760_{(19,21,24,27)}$|123|123|74|
|5789\*|$20761_{(19,21,25,26)}$|123|123|94|
|5790\*|$20762_{(19,21,25,27)}$|123|123|69|
|5791\*|$20763_{(19,21,26,27)}$|123|123|87|
|5792\*|$20764_{(19,22,23,24)}$|123|123|74|
|5793\*|$20765_{(19,22,23,25)}$|123|123|66|
|5794\*|$20766_{(19,22,23,26)}$|123|123|73|
|5795\*|$20767_{(19,22,23,27)}$|123|123|75|
|5796\*|$20768_{(19,22,24,25)}$|123|123|66|
|5797\*|$20770_{(19,22,24,27)}$|123|123|73|
|5798\*|$20771_{(19,22,25,26)}$|124|123|67|
|5799\*|$20772_{(19,22,25,27)}$|124|123|67|
|5800\*|$20773_{(19,22,26,27)}$|123|123|76|
|5801\*|$20776_{(19,23,24,27)}$|123|123|98|
|5802\*|$20777_{(19,23,25,26)}$|123|123|99|
|5803\*|$20778_{(19,23,25,27)}$|123|123|100|
|5804\*|$20779_{(19,23,26,27)}$|123|123|98|
|5805\*|$20781_{(19,24,25,27)}$|123|123|99|
|5806\*|$20783_{(19,25,26,27)}$|123|123|74|
|5807\*|$20784_{(20,21,22,23)}$|123|123|93|
|5808\*|$20785_{(20,21,22,24)}$|123|123|134|
|5809\*|$20786_{(20,21,22,25)}$|123|123|135|
|5810\*|$20789_{(20,21,23,24)}$|123|123|69|
|5811\*|$20790_{(20,21,23,25)}$|123|123|137|
|5812\*|$20791_{(20,21,23,26)}$|123|123|71|
|5813\*|$20795_{(20,21,24,27)}$|123|123|74|
|5814\*|$20796_{(20,21,25,26)}$|123|123|93|
|5815\*|$20798_{(20,21,26,27)}$|123|123|69|
|5816\*|$20799_{(20,22,23,24)}$|123|123|138|
|5817\*|$20800_{(20,22,23,25)}$|123|123|106|
|5818\*|$20804_{(20,22,24,26)}$|123|123|139|
|5819\*|$20811_{(20,23,24,27)}$|123|123|73|
|5820\*|$20818_{(20,25,26,27)}$|123|123|138|
|5821\*|$20819_{(21,22,23,24)}$|123|123|152|
|5822\*|$20820_{(21,22,23,25)}$|123|123|153|
|5823\*|$20823_{(21,22,24,25)}$|123|123|106|
|5824\*|$20825_{(21,22,24,27)}$|123|123|138|
|5825\*|$20827_{(21,22,25,27)}$|123|123|116|
|5826\*|$20829_{(21,23,24,25)}$|123|123|160|
|5827\*|$20830_{(21,23,24,26)}$|123|123|106|
|5828\*|$20831_{(21,23,24,27)}$|123|123|138|
|5829\*|$20832_{(21,23,25,26)}$|124|123|98|
|5830\*|$20833_{(21,23,25,27)}$|124|123|162|
|5831\*|$20834_{(21,23,26,27)}$|123|123|116|
|5832\*|$20835_{(21,24,25,26)}$|123|123|135|
|5833\*|$20836_{(21,24,25,27)}$|123|123|67|
|5834\*|$20837_{(21,24,26,27)}$|123|123|67|
|5835\*|$20838_{(21,25,26,27)}$|123|123|152|
|5836\*|$20842_{(22,23,25,26)}$|123|123|69|
|5837\*|$20844_{(22,23,26,27)}$|123|123|73|
|5838\*|$20846_{(22,24,25,27)}$|123|123|69|
|5839\*|$20848_{(22,25,26,27)}$|123|123|74|
|5840\*|$20849_{(23,24,25,26)}$|123|123|93|
|5841\*|$20851_{(23,24,26,27)}$|123|123|69|
|5842\*|$20852_{(23,25,26,27)}$|123|123|138|
|5843\*|$20853_{(24,25,26,27)}$|123|123|152|
|5844\*|$21065_{(1,2,3,16,18)}$|124|123|134|
|5845\*|$21116_{(1,2,3,22,24)}$|124|123|134|
|5846\*|$22787_{(1,2,13,25,26)}$|123|123|135|
|5847\*|$22867_{(1,2,14,26,27)}$|123|123|194|
|5848\*|$24812_{(1,3,13,25,27)}$|123|123|135|
|5849\*|$24890_{(1,3,14,25,27)}$|123|123|194|
|5850\*|$25694_{(1,4,7,12,18)}$|124|123|134|

</details>

<details>
<summary>Groups 5,851–5,942</summary>

|Group|Representative|$B$|$P$|$L$|
|---:|:---|:---:|:---:|---:|
|5851\*|$25786_{(1,4,7,20,26)}$|124|123|134|
|5852\*|$26370_{(1,4,11,21,24)}$|123|123|135|
|5853\*|$26659_{(1,4,14,24,27)}$|123|123|194|
|5854\*|$27527_{(1,5,9,10,18)}$|124|123|140|
|5855\*|$27546_{(1,5,9,11,21)}$|124|123|195|
|5856\*|$27579_{(1,5,9,13,25)}$|124|123|195|
|5857\*|$27644_{(1,5,9,19,27)}$|124|123|140|
|5858\*|$29107_{(1,6,10,19,24)}$|123|123|116|
|5859\*|$29522_{(1,6,14,22,27)}$|123|123|196|
|5860\*|$30383_{(1,7,11,21,27)}$|123|123|135|
|5861\*|$30657_{(1,7,14,21,27)}$|123|123|194|
|5862\*|$31218_{(1,8,10,19,26)}$|123|123|116|
|5863\*|$31620_{(1,8,14,20,27)}$|123|123|196|
|5864\*|$32429_{(1,9,14,19,27)}$|123|123|197|
|5865\*|$33101_{(1,10,14,18,27)}$|123|123|194|
|5866\*|$33602_{(1,11,13,21,25)}$|123|123|195|
|5867\*|$34097_{(1,12,14,16,27)}$|123|123|196|
|5868\*|$37539_{(2,3,14,25,26)}$|123|123|194|
|5869\*|$37541_{(2,3,14,26,27)}$|123|123|135|
|5870\*|$39308_{(2,4,14,24,26)}$|123|123|196|
|5871\*|$40022_{(2,5,8,10,16)}$|124|123|134|
|5872\*|$40139_{(2,5,8,19,25)}$|124|123|134|
|5873\*|$40154_{(2,5,8,21,27)}$|124|123|134|
|5874\*|$40671_{(2,5,12,22,25)}$|123|123|94|
|5875\*|$41884_{(2,6,11,20,24)}$|123|123|116|
|5876\*|$42171_{(2,6,14,22,26)}$|123|123|196|
|5877\*|$42297_{(2,6,16,23,27)}$|123|123|94|
|5878\*|$43025_{(2,7,11,20,25)}$|123|123|116|
|5879\*|$43306_{(2,7,14,21,26)}$|123|123|196|
|5880\*|$44812_{(2,9,11,20,27)}$|123|123|116|
|5881\*|$45078_{(2,9,14,19,26)}$|123|123|196|
|5882\*|$45750_{(2,10,14,18,26)}$|123|123|196|
|5883\*|$46746_{(2,12,14,16,26)}$|123|123|196|
|5884\*|$49933_{(3,4,14,24,25)}$|123|123|196|
|5885\*|$50496_{(3,5,7,11,19)}$|124|123|195|
|5886\*|$50558_{(3,5,7,15,27)}$|124|123|195|
|5887\*|$50607_{(3,5,7,21,25)}$|124|123|140|
|5888\*|$51595_{(3,5,16,24,26)}$|123|123|94|
|5889\*|$52131_{(3,6,9,10,16)}$|124|123|134|
|5890\*|$52256_{(3,6,9,20,26)}$|124|123|134|
|5891\*|$52501_{(3,6,11,19,22)}$|123|123|135|
|5892\*|$52796_{(3,6,14,22,25)}$|123|123|194|
|5893\*|$53931_{(3,7,14,21,25)}$|123|123|197|
|5894\*|$54732_{(3,8,12,21,26)}$|123|123|116|
|5895\*|$54894_{(3,8,14,20,25)}$|123|123|196|
|5896\*|$55429_{(3,9,11,19,25)}$|123|123|135|
|5897\*|$55703_{(3,9,14,19,25)}$|123|123|194|
|5898\*|$56375_{(3,10,14,18,25)}$|123|123|196|
|5899\*|$57011_{(3,11,15,19,27)}$|123|123|195|
|5900\*|$57371_{(3,12,14,16,25)}$|123|123|194|
|5901\*|$59138_{(4,5,6,10,12)}$|124|123|134|
|5902\*|$59225_{(4,5,6,16,18)}$|124|123|134|
|5903\*|$59255_{(4,5,6,19,21)}$|124|123|134|
|5904\*|$59288_{(4,5,6,25,27)}$|124|123|134|
|5905\*|$62785_{(4,7,14,21,24)}$|123|123|194|
|5906\*|$62800_{(4,7,14,24,27)}$|123|123|135|
|5907\*|$63683_{(4,8,13,22,26)}$|123|123|116|
|5908\*|$63748_{(4,8,14,20,24)}$|123|123|196|
|5909\*|$64500_{(4,9,13,22,27)}$|123|123|116|
|5910\*|$64557_{(4,9,14,19,24)}$|123|123|196|
|5911\*|$65229_{(4,10,14,18,24)}$|123|123|196|
|5912\*|$66225_{(4,12,14,16,24)}$|123|123|196|
|5913\*|$76083_{(6,7,14,21,22)}$|123|123|196|
|5914\*|$76164_{(6,7,15,24,25)}$|123|123|116|
|5915\*|$77855_{(6,9,14,19,22)}$|123|123|194|
|5916\*|$77876_{(6,9,14,22,25)}$|123|123|135|
|5917\*|$78527_{(6,10,14,18,22)}$|123|123|196|
|5918\*|$81236_{(7,8,9,10,12)}$|124|123|134|
|5919\*|$81374_{(7,8,9,22,24)}$|124|123|134|
|5920\*|$81804_{(7,8,13,19,20)}$|123|123|135|
|5921\*|$81890_{(7,8,14,20,21)}$|123|123|194|
|5922\*|$82621_{(7,9,13,19,21)}$|123|123|135|
|5923\*|$82699_{(7,9,14,19,21)}$|123|123|194|
|5924\*|$83371_{(7,10,14,18,21)}$|123|123|196|
|5925\*|$84367_{(7,12,14,16,21)}$|123|123|197|
|5926\*|$84930_{(7,13,17,19,27)}$|123|123|195|
|5927\*|$86574_{(8,9,14,19,20)}$|123|123|194|
|5928\*|$86582_{(8,9,14,20,21)}$|123|123|135|
|5929\*|$87246_{(8,10,14,18,20)}$|123|123|196|
|5930\*|$90305_{(9,10,14,18,19)}$|123|123|197|
|5931\*|$91301_{(9,12,14,16,19)}$|123|123|196|
|5932\*|$92383_{(9,15,17,21,25)}$|123|123|195|
|5933\*|$93107_{(10,11,12,22,24)}$|124|123|134|
|5934\*|$93119_{(10,11,12,25,27)}$|124|123|134|
|5935\*|$94207_{(10,13,16,20,26)}$|124|123|134|
|5936\*|$94214_{(10,13,16,21,27)}$|124|123|134|
|5937\*|$94568_{(10,14,18,19,27)}$|124|123|140|
|5938\*|$97448_{(12,13,17,22,26)}$|123|123|88|
|5939\*|$97683_{(12,14,16,21,25)}$|124|123|140|
|5940\*|$97979_{(12,15,18,20,26)}$|124|123|134|
|5941\*|$100793_{(16,17,18,19,21)}$|124|123|134|
|5942\*|$100814_{(16,17,18,22,24)}$|124|123|134|

</details>

## Julia

[catalogue.jl](../julia%20codes/catalogue.jl) · [example_3_12.jl](../julia%20codes/catalogues/3_cubic/example_3_12.jl) · [stopping_levels.jl](../julia%20codes/benchmark/stopping_levels.jl)
