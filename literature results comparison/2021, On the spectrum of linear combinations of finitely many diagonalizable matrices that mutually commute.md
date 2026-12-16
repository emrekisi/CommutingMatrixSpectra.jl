# On the spectrum of linear combinations of finitely many diagonalizable matrices that mutually commute

E. Kişi, M. Sarduvan, H. Özdemir, N. Kalaycı. *Spec. Matrices 9, 305–320* (2021). [Published paper](https://doi.org/10.1515/spma-2020-0138)

## Our solution

We require nonzero commuting inputs and nonzero coefficients. For the cubic problem the input roots are distinct within each list. For the fixed problems D, T and V we use Theorems 3.13, 3.14 and 3.16. Each sign on a matrix is applied to its coefficient as well. We evaluate the matrix identity on every row, then compare its coefficient set with the reduced system. For the reverse test a printed alternative must contain a whole branch. A finite union of proper affine subspaces cannot cover an affine space over $\mathbb C$. We exclude the coordinate hyperplanes in both tests. A group marked † has at least one affected member. The foldout specifies the exact systems and branches. A double dagger ‡ marks a complete solution set requiring more rows than inputs. It need not contain any new individual coefficient.

**C · two cubic matrices.** Number the nine root pairs $11,12,\ldots,33$ lexicographically within the two ordered root lists. C1–C9 are singletons. C10–C45 are their unordered pairs in lexicographic order. These are local labels since coincidences of ratios depend on the roots. For a fixed target $H$ assign a value in $H$ to every occupied row. On two independent original eigenvalue rows $(x,y),(x^\prime,y^\prime)$ with assigned values $h,k$ the solution is $(a,b)=(hy^\prime-ky,xk-x^\prime h)/(xy^\prime-x^\prime y)$. Check the remaining rows and discard zero coefficients. At rank one keep the line $ax+by=h$ if all other equations are consistent. A zero row requires output zero. Take $H=\{\alpha,\beta,\gamma\}$. † For three or more rows use the same basis and check every remaining row. For proportional rows impose all the conditions on one parameter. † In C4–C9 use $ax+by=h$ with the actual first entry $x$, so the right side after division is $h/x$. For the pairs listed below the formula above gives the corrected output. Each two-letter assignment names the first and second target in order. For example $X_1=X_2=\operatorname{diag}(1,2,3)$ and $H=\{1,2,3\}$ give the entire line $a+b=1$.

| Type | Position in the list | Assignments in row order | Correct by the row formula |
| --- | --- | --- | --- |
| C12 † | 1,2 | $\alpha \beta$, $\alpha \gamma$ | $a$ |
| C14 † | 8 | $\gamma \beta$ | $a$ |
| C17 † | 2,3,6,7,8,9 | $\alpha \beta$, $\alpha \gamma$, $\beta \gamma$, $\gamma \alpha$, $\gamma \beta$, $\gamma \gamma$ | $b$ |
| C25 † | 5 | $\beta \beta$ | $a$ |
| C26 † | 5 | $\beta \beta$ | $a$ |
| C28 † | 1 | $\alpha \alpha$ | $b$ |
| C29 † | 1 | $\alpha \alpha$ | $b$ |
| C22 † | 1–9 | All ordered pairs | The second input must use levels 2 and 1. |

**D · two quadripotents.** Put $U=\{1,\omega,\omega^2\}$ with $\omega=e^{2\pi i/3}$ and $D=U\cup\{0\}$. The rows are $(1,\omega),(1,\omega^2),(1,1),(1,0),(0,1)$.

| Group | Systems | All pairs, with $ab\ne0$ |
| --- | --- | --- |
| D1 | 1,2,3 | $a+rb\in D$, $r=\omega,\omega^2,1$, respectively. † Systems 1 and 2. |
| D2 | 6,7,10 | $a=(su-rv)/(s-r),\ b=(v-u)/(s-r)$ for the two slopes $r,s$ and $u,v\in D$. † System 6. |
| D3 | 8,11,13 | $a\in U,\ a+rb\in D$. |
| D3 | 9,12,14 | $b\in U,\ a+rb\in D$. |
| D4 | 15 | $a,b\in U$. |

**T · three tripotents.** The rows in order are $(1,1,1), (1,1,0), (1,1,-1), (1,0,1), (1,0,0), (1,0,-1), (1,-1,1), (1,-1,0), (1,-1,-1), (0,1,1), (0,1,0), (0,1,-1), (0,0,1)$. All 1,866 feasible systems occur in the [three-tripotent catalogue](../main%20results/Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md).

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| T1 | $1_{(1)}$ | 4 | $a+b+c\in\{-1,0,1\}$ |
| T2 | $14_{(1,2)}$ | 12 | $(a+b,c)\in\{(-1,1),(-1,2),(0,-1),(0,1),(1,-2),(1,-1)\}$ |
| T3 | $15_{(1,3)}$ | 6 | $(a+b,c)\in\{(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,1),(1/2,-1/2),(1/2,1/2)\}$ |
| T4 | $17_{(1,5)}$ | 12 | $(a,b+c)\in\{(-1,0),(-1,1),(-1,2),(1,-2),(1,-1),(1,0)\}$ † |
| T5 | $18_{(1,6)}$ | 12 | $(a-c,b+2c)\in\{(-1,0),(-1,1),(-1,2),(0,-1),(0,0),(0,1),(1,-2),(1,-1),(1,0)\}$ † |
| T6 | $27_{(2,4)}$ | 12 | $(a+c,b-c)\in\{(-1,0),(-1,1),(-1,2),(0,-1),(0,0),(0,1),(1,-2),(1,-1),(1,0)\}$ † |
| T7 | $36_{(2,13)}$ | 6 | $(a+b,c)\in\{(-1,-1),(-1,1),(0,-1),(0,1),(1,-1),(1,1)\}$ |
| T8 | $92_{(1,2,3)}$ | 18 | $(a+b,c)\in\{(0,-1),(0,1)\}$ |
| T9 | $93_{(1,2,4)}$ | 24 | $\pm (3,-2,-2), \pm (2,-1,-1), \pm (2,-1,-2), \pm (2,-2,-1), \pm (1,-1,-1)$ |
| T10 | $94_{(1,2,5)}$ | 24 | $\pm (1,-1,1), \pm (1,-1,-1), \pm (1,-2,2), \pm (1,-2,1)$ |
| T11 | $95_{(1,2,6)}$ | 24 | $\pm (3,-4,2), \pm (2,-2,1), \pm (2,-3,2), \pm (2,-3,1), \pm (1,-1,1), \pm (1,-2,2), \pm (1,-2,1)$ |
| T12 | $96_{(1,2,7)}$ | 24 | $\pm (2,-1,-2), \pm (3/2,-1/2,-1), \pm (3/2,-1/2,-2), \pm (1,-1,-1), \pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ |
| T13 | $97_{(1,2,8)}$ | 12 | $\pm (1/2,1/2,-1), \pm (1/2,1/2,-2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ |
| T14 | $102_{(1,2,13)}$ | 12 | $(a+b,c)\in\{(-1,1),(0,-1),(0,1),(1,-1)\}$ |
| T15 | $104_{(1,3,5)}$ | 12 | $\pm (1,-1/2,1/2), \pm (1,-1/2,-1/2), \pm (1,-1,1), \pm (1,-1,-1), \pm (1,-3/2,1/2), \pm (1,-3/2,-1/2)$ |
| T16 | $106_{(1,3,7)}$ | 4 | $\pm (1,-1/2,-1/2), \pm (1,-1,-1), \pm (1/2,-1/2,-1), \pm (1/2,-1,-1/2)$ |
| T17 | $107_{(1,3,8)}$ | 6 | $\pm (3/4,-1/4,1/2), \pm (3/4,-1/4,-1/2), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1), \pm (1/4,1/4,1/2), \pm (1/4,1/4,-1/2), \pm (1/4,-3/4,1/2), \pm (1/4,-3/4,-1/2)$ |
| T18 | $122_{(1,5,6)}$ | 24 | $\pm (1,-1,1), \pm (1,-2,2), \pm (1,-2,1), \pm (1,-3,2), \pm (1,-3,1), \pm (1,-4,2)$ |
| T19 | $127_{(1,5,11)}$ | 12 | $\pm (1,1,-1), \pm (1,1,-2), \pm (1,1,-3), \pm (1,-1,1), \pm (1,-1,-1)$ |
| T20 | $128_{(1,5,12)}$ | 12 | $\pm (1,1/2,-1/2), \pm (1,-1/2,1/2), \pm (1,-1/2,-1/2), \pm (1,-1/2,-3/2), \pm (1,-1,-1), \pm (1,-3/2,-1/2)$ |
| T21 | $131_{(1,6,8)}$ | 12 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,4/3,-2/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,4/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ |
| T22 | $168_{(2,4,5)}$ | 24 | $\pm (1,-1,-1), \pm (1,-1,-2), \pm (1,-2,-1), \pm (1,-2,-2)$ |
| T23 | $169_{(2,4,6)}$ | 12 | $\pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2), \pm (1/2,-3/2,1/2), \pm (1/2,-3/2,-1/2)$ |
| T24 | $173_{(2,4,10)}$ | 4 | $\pm (3/2,-1/2,-1/2), \pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,1/2,-3/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2), \pm (1/2,-3/2,1/2)$ |
| T25 | $174_{(2,4,11)}$ | 24 | $\pm (2,-1,-1), \pm (2,-1,-2), \pm (2,-1,-3), \pm (1,-1,-1), \pm (1,-1,-2)$ |
| T26 | $175_{(2,4,12)}$ | 4 | $(a+c,b-c)\in\{(-1,0),(-1,1),(0,-1),(0,0),(0,1),(1,-1),(1,0)\}$ |
| T27 | $184_{(2,5,13)}$ | 12 | $\pm (1,-1,1), \pm (1,-1,-1), \pm (1,-2,1), \pm (1,-2,-1)$ |
| T28 | $202_{(2,8,13)}$ | 3 | $\pm (1/2,1/2,1), \pm (1/2,1/2,-1), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ |
| T29 | $320_{(5,11,13)}$ | 1 | $\pm (1,1,1), \pm (1,1,-1), \pm (1,-1,1), \pm (1,-1,-1)$ |
| T30 | $378_{(1,2,3,4)}$ | 120 | $\pm (2,-2,-1), \pm (1,-1,-1)$ ‡ |
| T31 | $379_{(1,2,3,5)}$ | 90 | $\pm (1,-1,1), \pm (1,-1,-1)$ ‡ |
| T32 | $381_{(1,2,3,7)}$ | 36 | $\pm (1,-1,-1), \pm (1/2,-1/2,-1)$ ‡ |
| T33 | $382_{(1,2,3,8)}$ | 18 | $\pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ ‡ |
| T34 | $388_{(1,2,4,5)}$ | 868 | $\pm (1,-1,-1)$ ‡ |
| T35 | $394_{(1,2,4,11)}$ | 72 | $\pm (2,-1,-1), \pm (2,-1,-2), \pm (1,-1,-1)$ ‡ |
| T36 | $404_{(1,2,5,13)}$ | 24 | $\pm (1,-1,1), \pm (1,-1,-1), \pm (1,-2,1)$ ‡ |
| T37 | $411_{(1,2,6,13)}$ | 24 | $\pm (2,-2,1), \pm (2,-3,1), \pm (1,-1,1), \pm (1,-2,1)$ † ‡ |
| T38 | $412_{(1,2,7,8)}$ | 24 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ ‡ |
| T39 | $413_{(1,2,7,9)}$ | 48 | $\pm (1/2,1/2,-1)$ ‡ |
| T40 | $417_{(1,2,7,13)}$ | 24 | $\pm (3/2,-1/2,-1), \pm (1,-1,-1), \pm (1/2,1/2,-1), \pm (1/2,-1/2,-1)$ ‡ |
| T41 | $422_{(1,2,8,13)}$ | 12 | $\pm (1/2,1/2,-1), \pm (1/2,-1/2,1), \pm (1/2,-1/2,-1)$ ‡ |
| T42 | $520_{(1,5,6,13)}$ | 12 | $\pm (1,-1,1), \pm (1,-2,1), \pm (1,-3,1)$ ‡ |
| T43 | $540_{(1,5,11,13)}$ | 4 | $\pm (1,1,-1), \pm (1,-1,1), \pm (1,-1,-1)$ ‡ |
| T44 | $551_{(1,6,8,12)}$ | 4 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † ‡ |
| T45 | $648_{(2,4,5,11)}$ | 96 | $\pm (1,-1,-1), \pm (1,-1,-2)$ ‡ |
| T46 | $652_{(2,4,6,8)}$ | 10 | $\pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2)$ ‡ |
| T47 | $654_{(2,4,6,10)}$ | 12 | $\pm (1/2,1/2,1/2), \pm (1/2,1/2,-1/2), \pm (1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2), \pm (1/2,-3/2,1/2)$ ‡ |

**V · four involutions.** The rows in order are $(1,1,1,1), (1,1,1,-1), (1,1,-1,1), (1,1,-1,-1), (1,-1,1,1), (1,-1,1,-1), (1,-1,-1,1), (1,-1,-1,-1)$. The only infeasible support is the full one. The 254 remaining systems form 14 groups.

| Group | First system retained | Systems | Solutions of that system |
| --- | --- | --- | --- |
| V1 | $1_{(1)}$ | 8 | $a+b+c+d\in\{-1,0,1\}$ |
| V2 | $9_{(1,2)}$ | 16 | $(a+b+c,d)\in\{(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,1),(1/2,-1/2),(1/2,1/2)\}$ |
| V3 | $11_{(1,4)}$ | 12 | $(a+b,c+d)\in\{(-1,0),(-1/2,-1/2),(-1/2,1/2),(0,-1),(0,0),(0,1),(1/2,-1/2),(1/2,1/2),(1,0)\}$ |
| V4 | $37_{(1,2,3)}$ | 48 | $(a+b,c,d)\in\{(-1,1/2,1/2),(-1,1,1),(-1/2,1/2,1),(-1/2,1,1/2),(0,-1/2,-1/2),(0,-1/2,1/2),(0,1/2,-1/2),(0,1/2,1/2),(1/2,-1,-1/2),(1/2,-1/2,-1),(1,-1,-1),(1,-1/2,-1/2)\}$ |
| V5 | $49_{(1,4,6)}$ | 8 | $(a-d,b+d,c+d)\in\{(-1,0,0),(-1,1/2,1/2),(-1,1,1),(-1/2,-1/2,0),(-1/2,0,-1/2),(-1/2,0,1/2),(-1/2,1/2,0),(-1/2,1/2,1),(-1/2,1,1/2),(0,-1,0),(0,-1/2,-1/2),(0,-1/2,1/2),(0,0,-1),(0,0,0),(0,0,1),(0,1/2,-1/2),(0,1/2,1/2),(0,1,0),(1/2,-1,-1/2),(1/2,-1/2,-1),(1/2,-1/2,0),(1/2,0,-1/2),(1/2,0,1/2),(1/2,1/2,0),(1,-1,-1),(1,-1/2,-1/2),(1,0,0)\}$ † |
| V6 | $93_{(1,2,3,4)}$ | 12 | $(a+b,c,d)\in\{(0,-1/2,-1/2),(0,-1/2,1/2),(0,1/2,-1/2),(0,1/2,1/2)\}$ |
| V7 | $94_{(1,2,3,5)}$ | 32 | $\pm (2,-1,-1,-1), \pm (3/2,-1/2,-1/2,-1/2), \pm (3/2,-1/2,-1,-1), \pm (3/2,-1,-1/2,-1), \pm (3/2,-1,-1,-1/2), \pm (1,-1/2,-1/2,-1), \pm (1,-1/2,-1,-1/2), \pm (1,-1,-1/2,-1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ |
| V8 | $95_{(1,2,3,6)}$ | 24 | $\pm (1,-1/2,-1,-1/2), \pm (1,-1,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,1/2,-1,-1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,1)$ † |
| V9 | $121_{(1,4,6,7)}$ | 2 | $\pm (3/4,1/4,1/4,-1/4), \pm (3/4,1/4,-1/4,1/4), \pm (3/4,-1/4,1/4,1/4), \pm (3/4,-1/4,-1/4,-1/4), \pm (1/2,1/2,1/2,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/4,3/4,1/4,-1/4), \pm (1/4,3/4,-1/4,1/4), \pm (1/4,1/4,3/4,-1/4), \pm (1/4,1/4,1/4,1/4), \pm (1/4,1/4,1/4,-3/4), \pm (1/4,1/4,-1/4,3/4), \pm (1/4,1/4,-1/4,-1/4), \pm (1/4,1/4,-3/4,1/4), \pm (1/4,-1/4,3/4,1/4), \pm (1/4,-1/4,1/4,3/4), \pm (1/4,-1/4,1/4,-1/4), \pm (1/4,-1/4,-1/4,1/4), \pm (1/4,-1/4,-1/4,-3/4), \pm (1/4,-1/4,-3/4,-1/4), \pm (1/4,-3/4,1/4,1/4), \pm (1/4,-3/4,-1/4,-1/4)$ |
| V10 | $163_{(1,2,3,4,5)}$ | 48 | $\pm (1,-1,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † ‡ |
| V11 | $169_{(1,2,3,5,8)}$ | 8 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † ‡ |
| V12 | $219_{(1,2,3,4,5,6)}$ | 16 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † ‡ |
| V13 | $221_{(1,2,3,4,5,8)}$ | 12 | $\pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † ‡ |
| V14 | $247_{(1,2,3,4,5,6,7)}$ | 8 | $\pm (1/2,-1/2,-1/2,-1/2)$ † ‡ |

## Comparison

| Published result · page | Group / system | Condition or comparison |
| --- | --- | --- |
| 4 (a1) · 311 | C1 / 11 | Single row. |
| 4 (a2) · 311 | C2 / 12 | Single row. |
| 4 (a3) · 311 | C3 / 13 | Single row. |
| 4 (a4) · 311 | C4 / 21 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a5) · 311 | C5 / 22 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a6) · 311 | C6 / 23 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a7) · 311 | C7 / 31 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a8) · 311 | C8 / 32 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a9) · 311 | C9 / 33 | The right side must be divided by the actual first entry, not $\alpha_1$. |
| 4 (a10) · 311 | C10 / 11 and 12 | Both components agree for every assignment with nonzero determinant. |
| 4 (a11) · 311 | C11 / 11 and 13 | Both components agree for every assignment with nonzero determinant. |
| 4 (a12) · 311 | C12 / 11 and 21 | The a component differs in positions 1,2. |
| 4 (a13) · 311 | C13 / 11 and 22 | Both components agree for every assignment with nonzero determinant. |
| 4 (a14) · 311 | C14 / 11 and 23 | The a component differs in positions 8. |
| 4 (a15) · 311 | C15 / 11 and 31 | Both components agree for every assignment with nonzero determinant. |
| 4 (a16) · 311 | C16 / 11 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a17) · 311 | C17 / 11 and 33 | The b component differs in positions 2,3,6,7,8,9. |
| 4 (a18) · 311 | C18 / 12 and 13 | Both components agree for every assignment with nonzero determinant. |
| 4 (a19) · 312 | C19 / 12 and 21 | Both components agree for every assignment with nonzero determinant. |
| 4 (a20) · 312 | C20 / 12 and 22 | Both components agree for every assignment with nonzero determinant. |
| 4 (a21) · 312 | C21 / 12 and 23 | Both components agree for every assignment with nonzero determinant. |
| 4 (a22) · 312 | C22 / 12 and 31 | The coefficients use 12 and 31. The displayed blocks instead duplicate 12 and 33 of (a24). |
| 4 (a23) · 312 | C23 / 12 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a24) · 312 | C24 / 12 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a25) · 312 | C25 / 13 and 21 | The a component differs in positions 5. |
| 4 (a26) · 312 | C26 / 13 and 22 | The a component differs in positions 5. |
| 4 (a27) · 312 | C27 / 13 and 23 | Both components agree for every assignment with nonzero determinant. |
| 4 (a28) · 312 | C28 / 13 and 31 | The b component differs in positions 1. |
| 4 (a29) · 312 | C29 / 13 and 32 | The b component differs in positions 1. |
| 4 (a30) · 312 | C30 / 13 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a31) · 312 | C31 / 21 and 22 | Both components agree for every assignment with nonzero determinant. |
| 4 (a32) · 313 | C32 / 21 and 23 | Both components agree for every assignment with nonzero determinant. |
| 4 (a33) · 313 | C33 / 21 and 31 | Both components agree for every assignment with nonzero determinant. |
| 4 (a34) · 313 | C34 / 21 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a35) · 313 | C35 / 21 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a36) · 313 | C36 / 22 and 23 | Both components agree for every assignment with nonzero determinant. |
| 4 (a37) · 313 | C37 / 22 and 31 | Both components agree for every assignment with nonzero determinant. |
| 4 (a38) · 313 | C38 / 22 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a39) · 313 | C39 / 22 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a40) · 313 | C40 / 23 and 31 | Both components agree for every assignment with nonzero determinant. |
| 4 (a41) · 313 | C41 / 23 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a42) · 313 | C42 / 23 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a43) · 313 | C43 / 31 and 32 | Both components agree for every assignment with nonzero determinant. |
| 4 (a44) · 313 | C44 / 31 and 33 | Both components agree for every assignment with nonzero determinant. |
| 4 (a45) · 314 | C45 / 32 and 33 | Both components agree for every assignment with nonzero determinant. |
| 5 (b1) · 314–315 | D1 / 3 | Equal inputs. |
| 5 (b2) · 314–315 | D1 / 2 | Inverse slope needed. |
| 5 (b3) · 314–315 | D1 / 1 | Inverse slope needed. |
| 5 (b4) · 314–315 | D2 / 7,10 | Two slopes. |
| 5 (b5) · 314–315 | D3 / 13,14 | Axis and slope 1. |
| 5 (b6) · 314–315 | D1 / 3 | Repeats (b1). |
| 5 (b7) · 314–315 | D2 / 6 | Labelled (a7). The list gives this system. The polynomial lacks a factor $i$. |
| 5 (b8) · 314–315 | D3 / 8,12 | One axis and a nonreal slope. |
| 5 (b9) · 314–315 | D1 / 2 | Repeats (b2). |
| 5 (b10) · 314–315 | D3 / 9,11 | One axis and the other nonreal slope. |
| 5 (b11) · 314–315 | D1 / 1 | Repeats (b3). |
| 5 (b12) · 314–315 | D4 / 15 | Two axes. |
| 6 (d1) · 316 | T1 | Whole set on some support in T1. Allowed rows 1. |
| 6 (d2) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T3. Fails on some support. Allowed rows 1,2,3,13. |
| 6 (d3) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T2. Fails on some support. Allowed rows 1,2,3,13. |
| 6 (d4) · 316 | T5 | Whole set on some support in T5. Allowed rows 1,8. |
| 6 (d5) · 316 | T5 | Partial coverage. Fails on some support. Allowed rows 4,9. |
| 6 (d6) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T4. Fails on some support. Allowed rows 1,2,3,13. |
| 6 (d7) · 316 | T6, T26 | Partial coverage. Fails on some support. Allowed rows 4,8,10. |
| 6 (d8) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T7. Fails on some support. Allowed rows 1,2,3,13. |
| 6 (d9) · 316 | T6, T26 | Whole set on some support in T6. Fails on some support. Allowed rows 4,8,10. |
| 6 (d10) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T8. Allowed rows 1,2,3,13. |
| 6 (d11) · 316 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | Whole set on some support in T16. Fails on some support. Allowed rows 1,2,3,4,5,7,11,12,13. |
| 6 (d12) · 316 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | Whole set on some support in T17. Fails on some support. Allowed rows 1,2,3,8,9,13. |
| 6 (d13) · 316 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | Whole set on some support in T12. Fails on some support. Allowed rows 1,2,3,4,12,13. |
| 6 (d14) · 316 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | Whole set on some support in T15. Fails on some support. Allowed rows 1,2,3,5,6,9,10,11,13. |
| 6 (d15) · 316 | T13 | Whole set on some support in T13. Allowed rows 1,2,8. |
| 6 (d16) · 316 | T9, T11 | Whole set on some support in T9. Read $X_i$ as $T_i$. Allowed rows 1,2,4,12. |
| 6 (d17) · 316 | T11 | Whole set on some support in T11. Allowed rows 1,2,6. |
| 6 (d18) · 316 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | Whole set on some support in T10. Fails on some support. Allowed rows 1,2,5,6,9,10. |
| 6 (d19) · 316 | T2, T3, T4, T7, T8, T14 | Whole set on some support in T14. Fails on some support. Allowed rows 1,2,3,13. |
| 6 (d20) · 317 | T21 | Whole set on some support in T21. Allowed rows 1,6,8. |
| 6 (d21) · 317 | T18 | Whole set on some support in T18. Allowed rows 1,5,8. |
| 6 (d22) · 317 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | Whole set on some support in T20. Fails on some support. Allowed rows 1,2,3,8,9,13. |
| 6 (d23) · 317 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | Whole set on some support in T19. Fails on some support. Allowed rows 1,4,5,7,8,9,10,11,13. |
| 6 (d24) · 317 | T23, T24, T46, T47 | Whole set on some support in T23. Fails on some support. Allowed rows 2,4,6,8,10,12. |
| 6 (d25) · 317 | T12, T13, T15, T16, T17, T20, T28, T32, T33, T38, T39, T40, T41 | Whole set on some support in T28. Fails on some support. Allowed rows 2,3,7,8,9,13. |
| 6 (d26) · 317 | T9, T10, T11, T12, T18, T22, T25, T30, T35, T37 | Whole set on some support in T22. Fails on some support. Allowed rows 2,3,4,5,7,12. |
| 6 (d27) · 317 | T23, T24, T47 | Whole set on some support in T24. Fails on some support. Allowed rows 2,4,10,12. |
| 6 (d28) · 317 | T6, T26 | Partial coverage. Fails on some support. Allowed rows 4,8,10. |
| 6 (d29) · 317 | T9, T10, T11, T18, T19, T22, T25, T27, T35, T36, T37, T42, T45 | Whole set on some support in T25. Fails on some support. Allowed rows 1,2,4,11,12,13. |
| 6 (d30) · 317 | T22, T25, T27, T45 | Whole set on some support in T27. Fails on some support. Allowed rows 2,4,5,13. |
| 6 (d31) · 317 | T9, T10, T11, T12, T15, T16, T18, T19, T20, T22, T25, T27, T29, T30, T31, T32, T34, T35, T36, T37, T40, T42, T43, T45 | Whole set on some support in T29. Fails on some support. Allowed rows 3,5,6,7,8,9,11,12,13. |
| 7 (e1) · 318 | V1 | Whole set on some support in V1. Allowed rows 1. |
| 7 (e2) · 318 | V2 | Whole set on some support in V2. Allowed rows 1,8. |
| 7 (e3) · 318 | V3 | Whole set on some support in V3. Allowed rows 1,4. |
| 7 (e4) · 318 | V4, V6 | Whole set on some support in V4. Fails on some support. Allowed rows 1,2,3,4. |
| 7 (e5) · 318 | V5 | Partial coverage. Fails on some support. Allowed rows 3,5,8. |
| 7 (e6) · 318 | V4, V6 | Whole set on some support in V6. Allowed rows 1,2,3,4. |
| 7 (e7) · 318 | V7 | Whole set on some support in V7. Allowed rows 1,2,3,5. |
| 7 (e8) · 318 | V7, V8, V10 | Partial coverage. Fails on some support. The identity has fixed indices. Allowed rows 1,2,3,6,7. |
| 7 (e9) · 318 | V7, V8, V9, V10, V11, V12, V13, V14 | Whole set on some support in V9. Fails on some support. Allowed rows 1,3,4,5,6,7,8. |
| Remark 1 · 309 | All | Opposite rows can be identified for a sign-invariant target. |
| Remark 2 · 309 | All | Rank is tested on the original rows. |
| Remark 3 · 310 | T30–T47 and V10–V14 | Intersect the smaller solution sets. |
| Table 3 (1)–(7) · 319 | Problem list | Counts systems only up to the number of inputs. |

## Verification

**C.** A two-row solution must give one of the ordered target pairs. Substitution in the inverse system proves the converse. For (a10)–(a45) we read the two simultaneous block decompositions and the 270 pairs of fractions on pp. 311–314. If the rows share a coordinate, only six ordered target assignments are admissible. Otherwise there are nine candidates. For every pair we cleared denominators and compared both components as polynomials for all admissible assignments. On the intended supports 257 pairs agree identically and 13 differ in one component. The block discrepancy in (a22) is separate. These are identities for a nonzero determinant. A special substitution can eliminate a discrepancy or force a coefficient to be zero. For determinant zero, including a possible zero row, the original row equations take precedence. For example in (a12) the first pair combines $\alpha-\gamma$ in its first numerator with a second component for the assignment $(\alpha,\beta)$. The row test detects this mismatch. The diagonal example needs three blocks. It is absent from the displayed alternatives but follows from the intersection principle in Remark 3.

**D.** If $Q_1=\omega Q_2$, then the test is $\omega a+b\in D$, equivalently $a+\omega^2 b\in D$. † With $Q_2=I$, $a=-\omega^2,b=1$ give zero and fail the printed slope equation. Interchange the two roots for (b3),(b11). For two slopes solve the two equations for their two assigned values. There are nine admissible pairs for each two-row system. Ordered systems reverse when the columns are interchanged. The table for (a7) uses its coefficient list. For (b4), (b5), (a7), (b8), (b10) and (b12) the nine pairs in each list give exactly the solutions of systems 7, 13, 6, 8, 9 and 15 in the order $(j,k)$. On the five rows the corresponding polynomial vanishes precisely on the two required rows, except in (a7). There the coefficient of $Q_j$ is printed as $(-5+\sqrt3)/9$. Replacing $\sqrt3$ by $i\sqrt3$ makes the residual at $(1,r)$ equal to $(-3+3i\sqrt3)(1+r+r^2)/9$ for $r^3=1$. † The printed residual is nonzero for both nonreal slopes. Take $Q_j=I_2$, $Q_k=\operatorname{diag}(\omega,\omega^2)$, $a=b=-1$. The result is quadripotent and the printed polynomial fails. The other alternatives do not contain this support.

**T and V.** The group column records a whole branch in common in the displayed orientation. A point on a larger affine branch is insufficient for that column. Allowed rows are the zero set of the printed identity before signs and permutations, with the stated inequalities still to be imposed. The third column distinguishes equality of complete sets on a support from a failure on another. We use chained inequalities consecutively. For (e8) signs and permutations in the tuple leave the unbarred matrix equation fixed. For (d5) choose rows 4,9. Then $x+2y=z$. Take $(-3,-2,2)$, for which the effective pair is $(-1,2)$ and the value on row 9 is $-3$.

† System $551_{(1,6,8,12)}$ of T44 has 14 triples and no complete branch supplied by the printed alternatives. Its solution is the intersection of those of $131_{(1,6,8)}$ and $135_{(1,6,12)}$, each with 18 triples. For four involutions the 92 systems with more than four rows give five further complete sets up to symmetry. Every individual quadruple on those systems already occurs on a four-row member of V7 up to the prescribed transformations. For (e5), rows 3,5,8 satisfy $x+y+z=t$. The allowed effective triple $(-1,1,1)$ gives $-3$ on row 8. Thus the conditions and the solution set must be checked in both directions. The foldouts refer to the explicit alternatives only, before applying Remark 3.

<details>
<summary>Counterexamples in the indicated orientation</summary>

Each row specifies diagonal inputs. Read their diagonals down the columns of the indicated rows of the problem. The coefficients meet the alternative under the sign and index conventions above. The last column gives a value outside the target. The group refers to the actual solution of that system.

| Item | Group / system | Rows | Coefficients | Failing row | Value |
| --- | --- | --- | --- | --- | --- |
| d2 | T8 / 387 | 1,2,3,13 | $(-1/2,1,1/2)$ | 2 | $1/2$ |
| d3 | T8 / 387 | 1,2,3,13 | $(2,-1,-1)$ | 3 | $2$ |
| d5 | T5 / 51 | 4,9 | $(2,1,-1)$ | 9 | $2$ |
| d6 | T8 / 387 | 1,2,3,13 | $(1,1,-1)$ | 2 | $2$ |
| d7 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d8 | T8 / 387 | 1,2,3,13 | $(2,-1,1)$ | 1 | $2$ |
| d9 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d11 | T34 / 7153 | 1,2,3,4,5,7,11,12,13 | $(1,-1/2,-1/2)$ | 2 | $1/2$ |
| d12 | T39 / 2483 | 1,2,3,8,9,13 | $(3/4,-1/4,1/2)$ | 2 | $1/2$ |
| d13 | T30 / 2415 | 1,2,3,4,12,13 | $(3/2,-1,-1/2)$ | 2 | $1/2$ |
| d14 | T34 / 7256 | 1,2,3,5,6,9,10,11,13 | $(1,-1/2,1/2)$ | 2 | $1/2$ |
| d18 | T30 / 2595 | 1,2,5,6,9,10 | $(1,-1,-1)$ | 6 | $2$ |
| d19 | T8 / 387 | 1,2,3,13 | $(2,-1,-1)$ | 3 | $2$ |
| d22 | T39 / 2483 | 1,2,3,8,9,13 | $(3/2,1/2,-1)$ | 2 | $2$ |
| d23 | T34 / 7571 | 1,4,5,7,8,9,10,11,13 | $(1,1,-2)$ | 7 | $-2$ |
| d24 | T46 / 3458 | 2,4,6,8,10,12 | $(1/2,1/2,-3/2)$ | 6 | $2$ |
| d25 | T39 / 3350 | 2,3,7,8,9,13 | $(1/2,1/2,-1)$ | 3 | $2$ |
| d26 | T30 / 3183 | 2,3,4,5,7,12 | $(1,-1,-2)$ | 3 | $2$ |
| d27 | T47 / 674 | 2,4,10,12 | $(1/2,1/2,-3/2)$ | 12 | $2$ |
| d28 | T26 / 280 | 4,8,10 | $(-1,-3,2)$ | 8 | $2$ |
| d29 | T45 / 2583 | 1,2,4,11,12,13 | $(2,-1,-2)$ | 13 | $-2$ |
| d30 | T45 / 650 | 2,4,5,13 | $(1,-1,1)$ | 4 | $2$ |
| d31 | T34 / 7798 | 3,5,6,7,8,9,11,12,13 | $(1,1,-1)$ | 3 | $3$ |
| e4 | V6 / 93 | 1,2,3,4 | $(2,-1,-1/2,-1/2)$ | 4 | $2$ |
| e5 | V5 / 79 | 3,5,8 | $(2,1/2,1/2,-1)$ | 8 | $2$ |
| e8 | V10 / 170 | 1,2,3,6,7 | $(1,1,1/2,1/2)$ | 1 | $3$ |
| e9 | V14 / 253 | 1,3,4,5,6,7,8 | $(3/4,1/4,1/4,-1/4)$ | 3 | $1/2$ |

</details>

<details>
<summary>† T · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| T4 | 46 | $(a+b,c)\in\{(-2,-1),(2,1)\}$ † |
| T4 | 74 | $(a+c,b)\in\{(-2,-1),(2,1)\}$ † |
| T4 | 59 | $(a,b+c)\in\{(-1,-2),(1,2)\}$ † |
| T5 | 73 | $(a+2c,b+c)\in\{(-2,-1),(-1,-1),(1,1),(2,1)\}$ † |
| T5 | 24 | $(a+2c,b-c)\in\{(-2,1),(-1,1),(1,-1),(2,-1)\}$ † |
| T5 | 51 | $(a+c,b+2c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}$ † |
| T5 | 37 | $(a+c,b-2c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}$ † |
| T5 | 43 | $(a-2c,b+c)\in\{(-2,1),(-1,1),(1,-1),(2,-1)\}$ † |
| T5 | 84 | $(a-2c,b-c)\in\{(-2,-1),(-1,-1),(1,1),(2,1)\}$ † |
| T5 | 18 | $(a-c,b+2c)\in\{(-1,1),(-1,2),(1,-2),(1,-1)\}$ † |
| T5 | 64 | $(a-c,b-2c)\in\{(-1,-2),(-1,-1),(1,1),(1,2)\}$ † |
| T6 | 50 | $(a+c,b+c)\in\{(-1,-2),(1,2)\}$ † |
| T6 | 78 | $(a+c,b+c)\in\{(-2,-1),(2,1)\}$ † |
| T6 | 27 | $(a+c,b-c)\in\{(-1,2),(1,-2)\}$ † |
| T6 | 35 | $(a+c,b-c)\in\{(-2,1),(2,-1)\}$ † |
| T6 | 29 | $(a-c,b+c)\in\{(-1,2),(1,-2)\}$ † |
| T6 | 33 | $(a-c,b+c)\in\{(-2,1),(2,-1)\}$ † |
| T6 | 65 | $(a-c,b-c)\in\{(-1,-2),(1,2)\}$ † |
| T6 | 80 | $(a-c,b-c)\in\{(-2,-1),(2,1)\}$ † |
| T37 | 690 | $\pm (1,-2,-3)$ † |
| T37 | 697 | $\pm (1,-2,3)$ † |
| T37 | 769 | $\pm (1,-3,-2)$ † |
| T37 | 517 | $\pm (1,-3,2)$ † |
| T37 | 528 | $\pm (1,2,-3)$ † |
| T37 | 815 | $\pm (1,2,3)$ † |
| T37 | 901 | $\pm (1,3,-2)$ † |
| T37 | 971 | $\pm (1,3,2)$ † |
| T37 | 661 | $\pm (2,-1,-3)$ † |
| T37 | 719 | $\pm (2,-1,3)$ † |
| T37 | 606 | $\pm (2,-3,-1)$ † |
| T37 | 411 | $\pm (2,-3,1)$ † |
| T37 | 501 | $\pm (2,1,-3)$ † |
| T37 | 835 | $\pm (2,1,3)$ † |
| T37 | 950 | $\pm (2,3,-1)$ † |
| T37 | 1027 | $\pm (2,3,1)$ † |
| T37 | 511 | $\pm (3,-1,-2)$ † |
| T37 | 842 | $\pm (3,-1,2)$ † |
| T37 | 432 | $\pm (3,-2,-1)$ † |
| T37 | 639 | $\pm (3,-2,1)$ † |
| T37 | 941 | $\pm (3,1,-2)$ † |
| T37 | 1051 | $\pm (3,1,2)$ † |
| T37 | 1064 | $\pm (3,2,-1)$ † |
| T37 | 1083 | $\pm (3,2,1)$ † |
| T44 | 671 | $\pm (2/3,1/3,1/3), \pm (2/3,1/3,-2/3), \pm (2/3,-2/3,1/3), \pm (1/3,2/3,2/3), \pm (1/3,2/3,-1/3), \pm (1/3,-1/3,2/3), \pm (1/3,-1/3,-1/3)$ † |
| T44 | 709 | $\pm (2/3,1/3,2/3), \pm (2/3,1/3,-1/3), \pm (2/3,-2/3,-1/3), \pm (1/3,2/3,1/3), \pm (1/3,2/3,-2/3), \pm (1/3,-1/3,1/3), \pm (1/3,-1/3,-2/3)$ † |
| T44 | 551 | $\pm (2/3,2/3,-1/3), \pm (2/3,-1/3,2/3), \pm (2/3,-1/3,-1/3), \pm (1/3,1/3,1/3), \pm (1/3,1/3,-2/3), \pm (1/3,-2/3,1/3), \pm (1/3,-2/3,-2/3)$ † |
| T44 | 785 | $\pm (2/3,2/3,1/3), \pm (2/3,-1/3,1/3), \pm (2/3,-1/3,-2/3), \pm (1/3,1/3,2/3), \pm (1/3,1/3,-1/3), \pm (1/3,-2/3,2/3), \pm (1/3,-2/3,-1/3)$ † |

</details>

<details>
<summary>† V · branches absent from the indicated alternatives</summary>

| Group | Systems | Missing points or equations |
| --- | --- | --- |
| V5 | 79 | $(a+d,b+d,c+d)\in\{(-1,-1,-1),(-1,-1/2,-1/2),(-1/2,-1,-1/2),(-1/2,-1/2,-1),(1/2,1/2,1),(1/2,1,1/2),(1,1/2,1/2),(1,1,1)\}$ † |
| V5 | 55 | $(a+d,b+d,c-d)\in\{(-1,-1,1),(-1,-1/2,1/2),(-1/2,-1,1/2),(-1/2,-1/2,1),(1/2,1/2,-1),(1/2,1,-1/2),(1,1/2,-1/2),(1,1,-1)\}$ † |
| V5 | 50 | $(a+d,b-d,c+d)\in\{(-1,1/2,-1/2),(-1,1,-1),(-1/2,1/2,-1),(-1/2,1,-1/2),(1/2,-1,1/2),(1/2,-1/2,1),(1,-1,1),(1,-1/2,1/2)\}$ † |
| V5 | 59 | $(a+d,b-d,c-d)\in\{(-1,1/2,1/2),(-1,1,1),(-1/2,1/2,1),(-1/2,1,1/2),(1/2,-1,-1/2),(1/2,-1/2,-1),(1,-1,-1),(1,-1/2,-1/2)\}$ † |
| V5 | 49 | $(a-d,b+d,c+d)\in\{(-1,1/2,1/2),(-1,1,1),(-1/2,1/2,1),(-1/2,1,1/2),(1/2,-1,-1/2),(1/2,-1/2,-1),(1,-1,-1),(1,-1/2,-1/2)\}$ † |
| V5 | 62 | $(a-d,b+d,c-d)\in\{(-1,1/2,-1/2),(-1,1,-1),(-1/2,1/2,-1),(-1/2,1,-1/2),(1/2,-1,1/2),(1/2,-1/2,1),(1,-1,1),(1,-1/2,1/2)\}$ † |
| V5 | 69 | $(a-d,b-d,c+d)\in\{(-1,-1,1),(-1,-1/2,1/2),(-1/2,-1,1/2),(-1/2,-1/2,1),(1/2,1/2,-1),(1/2,1,-1/2),(1,1/2,-1/2),(1,1,-1)\}$ † |
| V5 | 86 | $(a-d,b-d,c-d)\in\{(-1,-1,-1),(-1,-1/2,-1/2),(-1/2,-1,-1/2),(-1/2,-1/2,-1),(1/2,1/2,1),(1/2,1,1/2),(1,1/2,1/2),(1,1,1)\}$ † |
| V8 | 98 | $\pm (1,-1/2,-1,1/2), \pm (1,-1,-1/2,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V8 | 101 | $\pm (1,-1/2,-1/2,1), \pm (1,-1,1/2,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1,-1/2)$ † |
| V8 | 111 | $\pm (1,-1/2,1,-1/2), \pm (1,-1,1/2,1/2), \pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1/2,1)$ † |
| V8 | 130 | $\pm (1,-1/2,1,1/2), \pm (1,-1,1/2,-1/2), \pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V8 | 108 | $\pm (1,-1/2,1/2,-1), \pm (1,-1,-1/2,-1/2), \pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V8 | 129 | $\pm (1,-1/2,1/2,1), \pm (1,-1,-1/2,1/2), \pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V8 | 125 | $\pm (1,1,-1/2,-1/2), \pm (1,1/2,-1,1/2), \pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1,1)$ † |
| V8 | 126 | $\pm (1,1,-1/2,-1/2), \pm (1,1/2,1/2,-1), \pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V8 | 144 | $\pm (1,1,-1/2,1/2), \pm (1,1/2,-1,-1/2), \pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V8 | 147 | $\pm (1,1,-1/2,1/2), \pm (1,1/2,1/2,1), \pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V8 | 154 | $\pm (1,1,1/2,-1/2), \pm (1,1/2,-1/2,-1), \pm (1/2,1,1,1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V8 | 157 | $\pm (1,1,1/2,-1/2), \pm (1,1/2,1,1/2), \pm (1/2,1,-1/2,-1), \pm (1/2,-1/2,1,1)$ † |
| V8 | 159 | $\pm (1,1,1/2,1/2), \pm (1,1/2,-1/2,1), \pm (1/2,1,1,-1/2), \pm (1/2,-1/2,-1,1)$ † |
| V8 | 160 | $\pm (1,1,1/2,1/2), \pm (1,1/2,1,-1/2), \pm (1/2,1,-1/2,1), \pm (1/2,-1/2,1,-1)$ † |
| V8 | 103 | $\pm (1,1/2,-1,-1/2), \pm (1,-1/2,-1/2,-1), \pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V8 | 106 | $\pm (1,1/2,-1,1/2), \pm (1,-1/2,-1/2,1), \pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1/2,1)$ † |
| V8 | 112 | $\pm (1,1/2,-1/2,-1), \pm (1,-1/2,-1,-1/2), \pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V8 | 138 | $\pm (1,1/2,-1/2,1), \pm (1,-1/2,-1,1/2), \pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V8 | 149 | $\pm (1,1/2,1,-1/2), \pm (1,-1/2,1/2,-1), \pm (1/2,1,1,1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V8 | 152 | $\pm (1,1/2,1,1/2), \pm (1,-1/2,1/2,1), \pm (1/2,1,1,-1/2), \pm (1/2,-1,-1/2,1)$ † |
| V8 | 117 | $\pm (1,1/2,1/2,-1), \pm (1,-1/2,1,-1/2), \pm (1/2,1,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,1/2)$ † |
| V8 | 143 | $\pm (1,1/2,1/2,1), \pm (1,-1/2,1,1/2), \pm (1/2,1,-1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1,1,-1/2)$ † |
| V10 | 163 | $\pm (1,-1,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 164 | $\pm (1,-1,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 165 | $\pm (1,-1,1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 166 | $\pm (1,-1,1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 167 | $\pm (1,-1/2,-1,-1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 173 | $\pm (1,-1/2,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 168 | $\pm (1,-1/2,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 177 | $\pm (1,-1/2,-1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 188 | $\pm (1,-1/2,1,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 203 | $\pm (1,-1/2,1,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 184 | $\pm (1,-1/2,1/2,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 202 | $\pm (1,-1/2,1/2,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 197 | $\pm (1,1,-1/2,-1/2), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 212 | $\pm (1,1,-1/2,1/2), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 217 | $\pm (1,1,1/2,-1/2)$ † |
| V10 | 218 | $\pm (1,1,1/2,1/2)$ † |
| V10 | 179 | $\pm (1,1/2,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 180 | $\pm (1,1/2,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 189 | $\pm (1,1/2,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 209 | $\pm (1,1/2,-1/2,1), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 215 | $\pm (1,1/2,1,-1/2)$ † |
| V10 | 216 | $\pm (1,1/2,1,1/2)$ † |
| V10 | 191 | $\pm (1,1/2,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 211 | $\pm (1,1/2,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 198 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1,-1/2)$ † |
| V10 | 199 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,-1/2,-1)$ † |
| V10 | 204 | $\pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1/2,-1,-1)$ † |
| V10 | 183 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1,1/2)$ † |
| V10 | 187 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,-1/2,1)$ † |
| V10 | 194 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1,1)$ † |
| V10 | 195 | $\pm (1/2,-1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 207 | $\pm (1/2,-1/2,1,1), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 182 | $\pm (1/2,1,-1,-1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V10 | 181 | $\pm (1/2,1,-1,1/2), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V10 | 192 | $\pm (1/2,1,-1/2,-1), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V10 | 210 | $\pm (1/2,1,-1/2,1), \pm (1/2,1/2,-1/2,1/2)$ † |
| V10 | 214 | $\pm (1/2,1,1,-1/2)$ † |
| V10 | 213 | $\pm (1/2,1,1,1/2)$ † |
| V10 | 190 | $\pm (1/2,1,1/2,-1), \pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 208 | $\pm (1/2,1,1/2,1), \pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V10 | 171 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1,1/2,1)$ † |
| V10 | 172 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,1/2)$ † |
| V10 | 174 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2), \pm (1/2,-1,1/2,-1)$ † |
| V10 | 178 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1,1,-1/2)$ † |
| V10 | 175 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1,1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 185 | $\pm (1/2,1/2,1,-1), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V10 | 201 | $\pm (1/2,1/2,1,1), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V11 | 169 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V11 | 176 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 240 | $\pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 235 | $\pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 219 | $\pm (1/2,-1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 236 | $\pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 220 | $\pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 243 | $\pm (1/2,-1/2,1/2,1/2)$ † |
| V12 | 223 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 224 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 238 | $\pm (1/2,1/2,-1/2,-1/2)$ † |
| V12 | 225 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V12 | 228 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V12 | 245 | $\pm (1/2,1/2,-1/2,1/2)$ † |
| V12 | 230 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V12 | 231 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V12 | 233 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,1/2,-1/2,-1/2)$ † |
| V13 | 221 | $\pm (1/2,-1/2,1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V13 | 222 | $\pm (1/2,-1/2,1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V13 | 226 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,-1/2,1/2)$ † |
| V13 | 227 | $\pm (1/2,1/2,-1/2,-1/2), \pm (1/2,-1/2,1/2,-1/2)$ † |
| V13 | 229 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,-1/2,-1/2)$ † |
| V13 | 232 | $\pm (1/2,1/2,-1/2,1/2), \pm (1/2,-1/2,1/2,1/2)$ † |
| V14 | 247 | $\pm (1/2,-1/2,-1/2,-1/2)$ † |
| V14 | 248 | $\pm (1/2,-1/2,-1/2,1/2)$ † |
| V14 | 249 | $\pm (1/2,-1/2,1/2,-1/2)$ † |
| V14 | 250 | $\pm (1/2,-1/2,1/2,1/2)$ † |
| V14 | 251 | $\pm (1/2,1/2,-1/2,-1/2)$ † |
| V14 | 252 | $\pm (1/2,1/2,-1/2,1/2)$ † |

</details>

<details>
<summary>V · systems and coefficient transformations</summary>

The transformation acts on the displayed solution in the group. For example, $(2,-1,3)$ sends $(a,b,c)$ to $(b,-a,c)$. The subscript lists the row indices.

| Group | Map | Systems |
| --- | --- | --- |
| V1 | $(1,2,3,4)$ | $1_{(1)}$ |
| V1 | $(-1,-2,-3,4)$ | $2_{(2)}$ |
| V1 | $(1,2,-3,4)$ | $3_{(3)}$ |
| V1 | $(-1,-2,3,4)$ | $4_{(4)}$ |
| V1 | $(1,-2,3,4)$ | $5_{(5)}$ |
| V1 | $(-1,2,-3,4)$ | $6_{(6)}$ |
| V1 | $(1,-2,-3,4)$ | $7_{(7)}$ |
| V1 | $(-1,2,3,4)$ | $8_{(8)}$ |
| V2 | $(1,2,3,4)$ | $9_{(1,2)}$ |
| V2 | $(1,2,4,3)$ | $10_{(1,3)}$ |
| V2 | $(1,4,2,3)$ | $12_{(1,5)}$ |
| V2 | $(4,1,2,3)$ | $15_{(1,8)}$ |
| V2 | $(-1,-2,4,3)$ | $17_{(2,4)}$ |
| V2 | $(-1,4,-2,3)$ | $19_{(2,6)}$ |
| V2 | $(4,-1,-2,3)$ | $20_{(2,7)}$ |
| V2 | $(-1,-2,3,4)$ | $22_{(3,4)}$ |
| V2 | $(4,1,-2,3)$ | $24_{(3,6)}$ |
| V2 | $(1,4,-2,3)$ | $25_{(3,7)}$ |
| V2 | $(4,-1,2,3)$ | $27_{(4,5)}$ |
| V2 | $(-1,4,2,3)$ | $30_{(4,8)}$ |
| V2 | $(1,-2,3,4)$ | $31_{(5,6)}$ |
| V2 | $(1,-2,4,3)$ | $32_{(5,7)}$ |
| V2 | $(-1,2,4,3)$ | $35_{(6,8)}$ |
| V2 | $(-1,2,3,4)$ | $36_{(7,8)}$ |
| V3 | $(1,2,3,4)$ | $11_{(1,4)}$ |
| V3 | $(1,3,2,4)$ | $13_{(1,6)}$ |
| V3 | $(1,3,4,2)$ | $14_{(1,7)}$ |
| V3 | $(1,2,-3,4)$ | $16_{(2,3)}$ |
| V3 | $(1,-3,2,4)$ | $18_{(2,5)}$ |
| V3 | $(-1,3,4,2)$ | $21_{(2,8)}$ |
| V3 | $(1,-3,4,2)$ | $23_{(3,5)}$ |
| V3 | $(-1,3,2,4)$ | $26_{(3,8)}$ |
| V3 | $(-1,-3,4,2)$ | $28_{(4,6)}$ |
| V3 | $(-1,-3,2,4)$ | $29_{(4,7)}$ |
| V3 | $(-1,2,3,4)$ | $33_{(5,8)}$ |
| V3 | $(-1,2,-3,4)$ | $34_{(6,7)}$ |
| V4 | $(1,2,3,4)$ | $37_{(1,2,3)}$ |
| V4 | $(-1,-2,-3,4)$ | $38_{(1,2,4)}$ |
| V4 | $(1,3,2,4)$ | $39_{(1,2,5)}$ |
| V4 | $(-1,-3,-2,4)$ | $40_{(1,2,6)}$ |
| V4 | $(-3,-1,-2,4)$ | $41_{(1,2,7)}$ |
| V4 | $(3,1,2,4)$ | $42_{(1,2,8)}$ |
| V4 | $(1,2,-3,4)$ | $43_{(1,3,4)}$ |
| V4 | $(1,3,4,2)$ | $44_{(1,3,5)}$ |
| V4 | $(3,1,-4,2)$ | $45_{(1,3,6)}$ |
| V4 | $(1,3,-4,2)$ | $46_{(1,3,7)}$ |
| V4 | $(3,1,4,2)$ | $47_{(1,3,8)}$ |
| V4 | $(3,-4,1,2)$ | $48_{(1,4,5)}$ |
| V4 | $(-3,4,1,2)$ | $51_{(1,4,8)}$ |
| V4 | $(1,-3,2,4)$ | $52_{(1,5,6)}$ |
| V4 | $(1,-3,4,2)$ | $53_{(1,5,7)}$ |
| V4 | $(3,4,1,2)$ | $54_{(1,5,8)}$ |
| V4 | $(-3,1,4,2)$ | $56_{(1,6,8)}$ |
| V4 | $(-3,1,2,4)$ | $57_{(1,7,8)}$ |
| V4 | $(-1,-2,3,4)$ | $58_{(2,3,4)}$ |
| V4 | $(-3,4,-1,2)$ | $60_{(2,3,6)}$ |
| V4 | $(3,-4,-1,2)$ | $61_{(2,3,7)}$ |
| V4 | $(-3,-1,4,2)$ | $63_{(2,4,5)}$ |
| V4 | $(-1,-3,-4,2)$ | $64_{(2,4,6)}$ |
| V4 | $(-3,-1,-4,2)$ | $65_{(2,4,7)}$ |
| V4 | $(-1,-3,4,2)$ | $66_{(2,4,8)}$ |
| V4 | $(-1,3,-2,4)$ | $67_{(2,5,6)}$ |
| V4 | $(3,-1,-4,2)$ | $68_{(2,5,7)}$ |
| V4 | $(-3,-4,-1,2)$ | $70_{(2,6,7)}$ |
| V4 | $(-1,3,-4,2)$ | $71_{(2,6,8)}$ |
| V4 | $(3,-1,-2,4)$ | $72_{(2,7,8)}$ |
| V4 | $(-3,-1,2,4)$ | $73_{(3,4,5)}$ |
| V4 | $(3,1,-2,4)$ | $74_{(3,4,6)}$ |
| V4 | $(1,3,-2,4)$ | $75_{(3,4,7)}$ |
| V4 | $(-1,-3,2,4)$ | $76_{(3,4,8)}$ |
| V4 | $(-3,1,-2,4)$ | $77_{(3,5,6)}$ |
| V4 | $(1,-3,-4,2)$ | $78_{(3,5,7)}$ |
| V4 | $(3,4,-1,2)$ | $80_{(3,6,7)}$ |
| V4 | $(-3,1,-4,2)$ | $81_{(3,6,8)}$ |
| V4 | $(1,-3,-2,4)$ | $82_{(3,7,8)}$ |
| V4 | $(3,-1,2,4)$ | $83_{(4,5,6)}$ |
| V4 | $(3,-1,4,2)$ | $84_{(4,5,7)}$ |
| V4 | $(-3,-4,1,2)$ | $85_{(4,5,8)}$ |
| V4 | $(-1,3,4,2)$ | $87_{(4,6,8)}$ |
| V4 | $(-1,3,2,4)$ | $88_{(4,7,8)}$ |
| V4 | $(1,-2,3,4)$ | $89_{(5,6,7)}$ |
| V4 | $(-1,2,-3,4)$ | $90_{(5,6,8)}$ |
| V4 | $(1,-2,-3,4)$ | $91_{(5,7,8)}$ |
| V4 | $(-1,2,3,4)$ | $92_{(6,7,8)}$ |
| V5 | $(1,2,3,4)$ | $49_{(1,4,6)}$ |
| V5 | $(-1,-2,3,4)$ | $50_{(1,4,7)}$ |
| V5 | $(-1,2,-3,4)$ | $55_{(1,6,7)}$ |
| V5 | $(-1,-2,-3,4)$ | $59_{(2,3,5)}$ |
| V5 | $(1,2,-3,4)$ | $62_{(2,3,8)}$ |
| V5 | $(1,-2,3,4)$ | $69_{(2,5,8)}$ |
| V5 | $(-1,2,3,4)$ | $79_{(3,5,8)}$ |
| V5 | $(1,-2,-3,4)$ | $86_{(4,6,7)}$ |
| V6 | $(1,2,3,4)$ | $93_{(1,2,3,4)}$ |
| V6 | $(1,3,2,4)$ | $102_{(1,2,5,6)}$ |
| V6 | $(3,1,2,4)$ | $107_{(1,2,7,8)}$ |
| V6 | $(1,3,4,2)$ | $113_{(1,3,5,7)}$ |
| V6 | $(3,1,4,2)$ | $116_{(1,3,6,8)}$ |
| V6 | $(3,4,1,2)$ | $120_{(1,4,5,8)}$ |
| V6 | $(3,4,-1,2)$ | $135_{(2,3,6,7)}$ |
| V6 | $(3,-1,4,2)$ | $139_{(2,4,5,7)}$ |
| V6 | $(-1,3,4,2)$ | $142_{(2,4,6,8)}$ |
| V6 | $(3,-1,2,4)$ | $148_{(3,4,5,6)}$ |
| V6 | $(-1,3,2,4)$ | $153_{(3,4,7,8)}$ |
| V6 | $(-1,2,3,4)$ | $162_{(5,6,7,8)}$ |
| V7 | $(1,2,3,4)$ | $94_{(1,2,3,5)}$ |
| V7 | $(2,1,3,4)$ | $97_{(1,2,3,8)}$ |
| V7 | $(-1,-2,-3,4)$ | $99_{(1,2,4,6)}$ |
| V7 | $(-2,-1,-3,4)$ | $100_{(1,2,4,7)}$ |
| V7 | $(2,3,1,4)$ | $104_{(1,2,5,8)}$ |
| V7 | $(-2,-3,-1,4)$ | $105_{(1,2,6,7)}$ |
| V7 | $(2,1,-3,4)$ | $109_{(1,3,4,6)}$ |
| V7 | $(1,2,-3,4)$ | $110_{(1,3,4,7)}$ |
| V7 | $(2,3,4,1)$ | $114_{(1,3,5,8)}$ |
| V7 | $(2,3,-4,1)$ | $115_{(1,3,6,7)}$ |
| V7 | $(2,-3,1,4)$ | $118_{(1,4,5,6)}$ |
| V7 | $(2,-3,4,1)$ | $119_{(1,4,5,7)}$ |
| V7 | $(-2,3,4,1)$ | $122_{(1,4,6,8)}$ |
| V7 | $(-2,3,1,4)$ | $123_{(1,4,7,8)}$ |
| V7 | $(1,-2,3,4)$ | $124_{(1,5,6,7)}$ |
| V7 | $(-2,1,3,4)$ | $127_{(1,6,7,8)}$ |
| V7 | $(-2,-1,3,4)$ | $128_{(2,3,4,5)}$ |
| V7 | $(-1,-2,3,4)$ | $131_{(2,3,4,8)}$ |
| V7 | $(-2,3,-1,4)$ | $132_{(2,3,5,6)}$ |
| V7 | $(2,-3,-4,1)$ | $133_{(2,3,5,7)}$ |
| V7 | $(-2,3,-4,1)$ | $136_{(2,3,6,8)}$ |
| V7 | $(2,-3,-1,4)$ | $137_{(2,3,7,8)}$ |
| V7 | $(-2,-3,4,1)$ | $140_{(2,4,5,8)}$ |
| V7 | $(-2,-3,-4,1)$ | $141_{(2,4,6,7)}$ |
| V7 | $(-1,2,-3,4)$ | $145_{(2,5,6,8)}$ |
| V7 | $(2,-1,-3,4)$ | $146_{(2,5,7,8)}$ |
| V7 | $(-2,-3,1,4)$ | $150_{(3,4,5,8)}$ |
| V7 | $(2,3,-1,4)$ | $151_{(3,4,6,7)}$ |
| V7 | $(-2,1,-3,4)$ | $155_{(3,5,6,8)}$ |
| V7 | $(1,-2,-3,4)$ | $156_{(3,5,7,8)}$ |
| V7 | $(2,-1,3,4)$ | $158_{(4,5,6,7)}$ |
| V7 | $(-1,2,3,4)$ | $161_{(4,6,7,8)}$ |
| V8 | $(1,2,3,4)$ | $95_{(1,2,3,6)}$ |
| V8 | $(1,2,4,3)$ | $96_{(1,2,3,7)}$ |
| V8 | $(-1,-2,-3,4)$ | $98_{(1,2,4,5)}$ |
| V8 | $(-1,-2,-4,3)$ | $101_{(1,2,4,8)}$ |
| V8 | $(1,4,2,3)$ | $103_{(1,2,5,7)}$ |
| V8 | $(-1,-4,-2,3)$ | $106_{(1,2,6,8)}$ |
| V8 | $(1,2,-4,3)$ | $108_{(1,3,4,5)}$ |
| V8 | $(1,2,-3,4)$ | $111_{(1,3,4,8)}$ |
| V8 | $(1,-4,2,3)$ | $112_{(1,3,5,6)}$ |
| V8 | $(1,-4,-2,3)$ | $117_{(1,3,7,8)}$ |
| V8 | $(-1,2,-3,4)$ | $125_{(1,5,6,8)}$ |
| V8 | $(1,-2,-4,3)$ | $126_{(1,5,7,8)}$ |
| V8 | $(-1,-2,4,3)$ | $129_{(2,3,4,6)}$ |
| V8 | $(-1,-2,3,4)$ | $130_{(2,3,4,7)}$ |
| V8 | $(-1,4,-2,3)$ | $138_{(2,4,5,6)}$ |
| V8 | $(-1,4,2,3)$ | $143_{(2,4,7,8)}$ |
| V8 | $(1,-2,3,4)$ | $144_{(2,5,6,7)}$ |
| V8 | $(-1,2,4,3)$ | $147_{(2,6,7,8)}$ |
| V8 | $(1,4,-2,3)$ | $149_{(3,4,5,7)}$ |
| V8 | $(-1,-4,2,3)$ | $152_{(3,4,6,8)}$ |
| V8 | $(1,-2,4,3)$ | $154_{(3,5,6,7)}$ |
| V8 | $(-1,2,3,4)$ | $157_{(3,6,7,8)}$ |
| V8 | $(-1,2,-4,3)$ | $159_{(4,5,6,8)}$ |
| V8 | $(1,-2,-3,4)$ | $160_{(4,5,7,8)}$ |
| V9 | $(1,2,3,4)$ | $121_{(1,4,6,7)}$ |
| V9 | $(-1,2,3,4)$ | $134_{(2,3,5,8)}$ |
| V10 | $(1,2,3,4)$ | $163_{(1,2,3,4,5)}$ |
| V10 | $(-1,-2,-3,4)$ | $164_{(1,2,3,4,6)}$ |
| V10 | $(1,2,-3,4)$ | $165_{(1,2,3,4,7)}$ |
| V10 | $(-1,-2,3,4)$ | $166_{(1,2,3,4,8)}$ |
| V10 | $(1,3,2,4)$ | $167_{(1,2,3,5,6)}$ |
| V10 | $(1,3,4,2)$ | $168_{(1,2,3,5,7)}$ |
| V10 | $(-3,-4,-1,2)$ | $170_{(1,2,3,6,7)}$ |
| V10 | $(3,1,4,2)$ | $171_{(1,2,3,6,8)}$ |
| V10 | $(3,1,2,4)$ | $172_{(1,2,3,7,8)}$ |
| V10 | $(-1,-3,-2,4)$ | $173_{(1,2,4,5,6)}$ |
| V10 | $(-3,-1,-4,2)$ | $174_{(1,2,4,5,7)}$ |
| V10 | $(3,4,1,2)$ | $175_{(1,2,4,5,8)}$ |
| V10 | $(-1,-3,-4,2)$ | $177_{(1,2,4,6,8)}$ |
| V10 | $(-3,-1,-2,4)$ | $178_{(1,2,4,7,8)}$ |
| V10 | $(1,-3,2,4)$ | $179_{(1,2,5,6,7)}$ |
| V10 | $(-1,3,-2,4)$ | $180_{(1,2,5,6,8)}$ |
| V10 | $(3,-1,-2,4)$ | $181_{(1,2,5,7,8)}$ |
| V10 | $(-3,1,2,4)$ | $182_{(1,2,6,7,8)}$ |
| V10 | $(3,1,-2,4)$ | $183_{(1,3,4,5,6)}$ |
| V10 | $(1,3,-4,2)$ | $184_{(1,3,4,5,7)}$ |
| V10 | $(-3,-4,1,2)$ | $185_{(1,3,4,5,8)}$ |
| V10 | $(3,1,-4,2)$ | $187_{(1,3,4,6,8)}$ |
| V10 | $(1,3,-2,4)$ | $188_{(1,3,4,7,8)}$ |
| V10 | $(1,-3,4,2)$ | $189_{(1,3,5,6,7)}$ |
| V10 | $(-3,1,-4,2)$ | $190_{(1,3,5,6,8)}$ |
| V10 | $(1,-3,-4,2)$ | $191_{(1,3,5,7,8)}$ |
| V10 | $(-3,1,4,2)$ | $192_{(1,3,6,7,8)}$ |
| V10 | $(3,-4,1,2)$ | $194_{(1,4,5,6,8)}$ |
| V10 | $(-3,4,1,2)$ | $195_{(1,4,5,7,8)}$ |
| V10 | $(1,-2,3,4)$ | $197_{(1,5,6,7,8)}$ |
| V10 | $(-3,-1,2,4)$ | $198_{(2,3,4,5,6)}$ |
| V10 | $(-3,-1,4,2)$ | $199_{(2,3,4,5,7)}$ |
| V10 | $(3,4,-1,2)$ | $201_{(2,3,4,6,7)}$ |
| V10 | $(-1,-3,4,2)$ | $202_{(2,3,4,6,8)}$ |
| V10 | $(-1,-3,2,4)$ | $203_{(2,3,4,7,8)}$ |
| V10 | $(-3,4,-1,2)$ | $204_{(2,3,5,6,7)}$ |
| V10 | $(3,-4,-1,2)$ | $207_{(2,3,6,7,8)}$ |
| V10 | $(3,-1,4,2)$ | $208_{(2,4,5,6,7)}$ |
| V10 | $(-1,3,-4,2)$ | $209_{(2,4,5,6,8)}$ |
| V10 | $(3,-1,-4,2)$ | $210_{(2,4,5,7,8)}$ |
| V10 | $(-1,3,4,2)$ | $211_{(2,4,6,7,8)}$ |
| V10 | $(-1,2,-3,4)$ | $212_{(2,5,6,7,8)}$ |
| V10 | $(3,-1,2,4)$ | $213_{(3,4,5,6,7)}$ |
| V10 | $(-3,1,-2,4)$ | $214_{(3,4,5,6,8)}$ |
| V10 | $(1,-3,-2,4)$ | $215_{(3,4,5,7,8)}$ |
| V10 | $(-1,3,2,4)$ | $216_{(3,4,6,7,8)}$ |
| V10 | $(1,-2,-3,4)$ | $217_{(3,5,6,7,8)}$ |
| V10 | $(-1,2,3,4)$ | $218_{(4,5,6,7,8)}$ |
| V11 | $(1,2,3,4)$ | $169_{(1,2,3,5,8)}$ |
| V11 | $(-1,-2,-3,4)$ | $176_{(1,2,4,6,7)}$ |
| V11 | $(1,2,-3,4)$ | $186_{(1,3,4,6,7)}$ |
| V11 | $(1,-2,3,4)$ | $193_{(1,4,5,6,7)}$ |
| V11 | $(-1,2,3,4)$ | $196_{(1,4,6,7,8)}$ |
| V11 | $(-1,-2,3,4)$ | $200_{(2,3,4,5,8)}$ |
| V11 | $(-1,2,-3,4)$ | $205_{(2,3,5,6,8)}$ |
| V11 | $(1,-2,-3,4)$ | $206_{(2,3,5,7,8)}$ |
| V12 | $(1,2,3,4)$ | $219_{(1,2,3,4,5,6)}$ |
| V12 | $(1,2,4,3)$ | $220_{(1,2,3,4,5,7)}$ |
| V12 | $(-1,-2,4,3)$ | $223_{(1,2,3,4,6,8)}$ |
| V12 | $(-1,-2,3,4)$ | $224_{(1,2,3,4,7,8)}$ |
| V12 | $(1,4,2,3)$ | $225_{(1,2,3,5,6,7)}$ |
| V12 | $(4,1,2,3)$ | $228_{(1,2,3,6,7,8)}$ |
| V12 | $(-1,4,-2,3)$ | $230_{(1,2,4,5,6,8)}$ |
| V12 | $(4,-1,-2,3)$ | $231_{(1,2,4,5,7,8)}$ |
| V12 | $(1,-2,3,4)$ | $233_{(1,2,5,6,7,8)}$ |
| V12 | $(4,1,-2,3)$ | $235_{(1,3,4,5,6,8)}$ |
| V12 | $(1,4,-2,3)$ | $236_{(1,3,4,5,7,8)}$ |
| V12 | $(1,-2,4,3)$ | $238_{(1,3,5,6,7,8)}$ |
| V12 | $(4,-1,2,3)$ | $240_{(2,3,4,5,6,7)}$ |
| V12 | $(-1,4,2,3)$ | $243_{(2,3,4,6,7,8)}$ |
| V12 | $(-1,2,4,3)$ | $245_{(2,4,5,6,7,8)}$ |
| V12 | $(-1,2,3,4)$ | $246_{(3,4,5,6,7,8)}$ |
| V13 | $(1,2,3,4)$ | $221_{(1,2,3,4,5,8)}$ |
| V13 | $(1,2,-3,4)$ | $222_{(1,2,3,4,6,7)}$ |
| V13 | $(1,3,2,4)$ | $226_{(1,2,3,5,6,8)}$ |
| V13 | $(1,3,4,2)$ | $227_{(1,2,3,5,7,8)}$ |
| V13 | $(1,-3,2,4)$ | $229_{(1,2,4,5,6,7)}$ |
| V13 | $(-1,3,4,2)$ | $232_{(1,2,4,6,7,8)}$ |
| V13 | $(1,-3,4,2)$ | $234_{(1,3,4,5,6,7)}$ |
| V13 | $(-1,3,2,4)$ | $237_{(1,3,4,6,7,8)}$ |
| V13 | $(-1,2,3,4)$ | $239_{(1,4,5,6,7,8)}$ |
| V13 | $(-1,-3,4,2)$ | $241_{(2,3,4,5,6,8)}$ |
| V13 | $(-1,-3,2,4)$ | $242_{(2,3,4,5,7,8)}$ |
| V13 | $(-1,2,-3,4)$ | $244_{(2,3,5,6,7,8)}$ |
| V14 | $(1,2,3,4)$ | $247_{(1,2,3,4,5,6,7)}$ |
| V14 | $(-1,-2,-3,4)$ | $248_{(1,2,3,4,5,6,8)}$ |
| V14 | $(1,2,-3,4)$ | $249_{(1,2,3,4,5,7,8)}$ |
| V14 | $(-1,-2,3,4)$ | $250_{(1,2,3,4,6,7,8)}$ |
| V14 | $(1,-2,3,4)$ | $251_{(1,2,3,5,6,7,8)}$ |
| V14 | $(-1,2,-3,4)$ | $252_{(1,2,4,5,6,7,8)}$ |
| V14 | $(1,-2,-3,4)$ | $253_{(1,3,4,5,6,7,8)}$ |
| V14 | $(-1,2,3,4)$ | $254_{(2,3,4,5,6,7,8)}$ |

</details>

[Comparison index](README.md)
