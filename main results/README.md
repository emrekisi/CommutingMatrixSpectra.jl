# Main results

Each of the 14 problems has its own file. All row numbers and system numbers refer to the selected file. The first four entries follow Theorems 4–7 of the [2021 paper](https://doi.org/10.1515/spma-2020-0138). The [stopping levels](../supplementary%20material/benchmark/README.md#stopping-levels) and [performance comparison](../supplementary%20material/benchmark/README.md#algorithms-1-and-2) use separate lists of test cases. One catalogue may include several choices of roots.

## Catalogues

| Problem | Result |
|---|---|
| [Two cubic matrices](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md) | For Example 3.5, 155 feasible systems form 59 groups. Of these groups, 14 contain only overdetermined systems. The index covers all 511 supports for arbitrary roots. For [generic roots](Cubicity%20of%20linear%20combinations%20of%202%20cubic%20matrices.md#generic-roots), there are 45 groups. |
| [Two quadripotents](Quadripotency%20of%20linear%20combinations%20of%202%20quadripotent%20matrices.md) | 4 groups. |
| [Three tripotents](Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md) | 47 groups. System 551 is the representative of group 44. |
| [Four involutions](Tripotency%20of%20linear%20combinations%20of%204%20involutive%20matrices.md) | 14 groups with tripotent target. |
| [Three cubic matrices](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md) | [Generic roots](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#generic-roots) give 3,438 groups. In Example 3.12 the [first case](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#example-312a) gives 549,392 feasible systems in 6,011 groups and the [second](Cubicity%20of%20linear%20combinations%20of%203%20cubic%20matrices.md#example-312b) gives 551,240 in 5,942 groups. Of these groups, 2,783 and 2,672, respectively, contain only overdetermined systems. |
| [Three quadratic matrices, generic roots](Quadraticity%20of%20linear%20combinations%20of%203%20quadratic%20matrices.md) | 98 groups. |
| [Four quadratic matrices, generic roots](Quadraticity%20of%20linear%20combinations%20of%204%20quadratic%20matrices.md) | 2,612 groups for 3,572 feasible systems. |
| [Two tripotents](Tripotency%20of%20linear%20combinations%20of%202%20tripotent%20matrices.md) | 5 groups. |
| [Three quadripotents](Quadripotency%20of%20linear%20combinations%20of%203%20quadripotent%20matrices.md) | 14,737 feasible systems with no zero column form 98 groups. Of these, 56 contain only overdetermined systems. |
| [Four quadripotents](Quadripotency%20of%20linear%20combinations%20of%204%20quadripotent%20matrices.md) | 7,257,012,907 feasible systems with no zero column form 33,841 groups. Of these, 30,351 contain only overdetermined systems. [Look up a group](Quadripotency%20of%20linear%20combinations%20of%204%20quadripotent%20matrices.md#find-a-system) by system number or by indices of the 85 equations. |

The generic tables give the full families by an inverse submatrix formula and lists of admissible right-hand sides. For three quadratic inputs, the overdetermined case of Theorem 3.6(ii) applies when the six input roots and the two target roots are algebraically independent over $\mathbb Q$. For the generic three-cubic problem, each feasible system equals its closure and only the identity transformation is allowed. This yields 3,438 separate groups.

## Counting feasible systems

The counts $n_k$ in Sections 2.3 and 3.5 include feasible systems with a zero column. Such systems can be used in intermediate intersections. The final groups for nonzero input matrices count only systems with no zero column.

| Inputs | All feasible systems | With no zero column | Groups for nonzero inputs |
|---|---:|---:|---:|
| Two tripotents | 12 | 10 | 5 |
| Three tripotents | 1,899 | 1,866 | 47 |
| Four tripotents | 279,192,024 | 279,184,496 | 3,005 |
| Five tripotents | 18,892,714,736,370,551,799,757 | 18,892,714,736,369,155,858,512 | 4,972,981 |
| Two quadripotents | 15 | 13 | 4 |
| Three quadripotents | 14,779 | 14,737 | 98 |
| Four quadripotents | 7,257,071,937 | 7,257,012,907 | 33,841 |

The [five-tripotent program](../supplementary%20material/counts/five_tripotent.jl) gives the counts by size for Section 3.3. For six tripotents and five quadripotents, the [coefficient catalogues](../supplementary%20material/benchmark/README.md#coefficient-catalogues-without-grouping) cover affine families and isolated vectors up to symmetry. The full grouping remains open.

## Solutions by row number

The files below list each one-row equation once. Use the [Julia query](../julia%20codes/query.jl) to recover all solutions of any specified system. The checks compare the solutions with direct enumeration on a row basis.

| Problem | Equations | Output |
|---|---:|---|
| [Four tripotents](Tripotency%20of%20linear%20combinations%20of%204%20tripotent%20matrices.md) | 40 | [All 3,005 representatives](Tripotency%20of%20linear%20combinations%20of%204%20tripotent%20matrices.md#groups), their coefficient sets and solutions by row number. |
| [Five tripotents](Tripotency%20of%20linear%20combinations%20of%205%20tripotent%20matrices.md) | 121 | [Counts by size](../supplementary%20material/data/5_tripotent/levels.tsv), individual solutions or groups within a requested collection. |
| [Six tripotents](Tripotency%20of%20linear%20combinations%20of%206%20tripotent%20matrices.md) | 364 | All vectors or parametric families for the supplied rows. |
| [Five quadripotents](Quadripotency%20of%20linear%20combinations%20of%205%20quadripotent%20matrices.md) | 341 | All vectors or parametric families for the supplied rows. |

For four or five tripotents and for four quadripotents, `group_queries` numbers groups within the requested collection. For four quadripotents, `lookup.jl` also gives the global group number. The individual system numbers always refer to the full list. The last two files give the one-row families and provide individual solutions by row number.

## System numbers

Suppose the file lists $N$ one-row equations. Each nonempty subset of these equations defines a system. Number all $2^N-1$ systems starting at 1, first by the number of equations and then in lexicographic order of their increasing equation indices. Every system keeps its number, including those ruled out before an intersection is computed.

In $129_{(1,5,13)}$, **129** is the system number. The subscript lists the equations that must hold together. For three tripotent matrices, equations 1, 5 and 13 require

```math
c_1+c_2+c_3\in\Gamma,\qquad c_1\in\Gamma,\qquad c_3\in\Gamma,
\qquad \Gamma=\{-1,0,1\}.
```

### Computing a system number

Let $1\le i_1<\cdots<i_k\le N$ be the equation indices. The last system with $k$ equations has number $B_k=\sum_{h=1}^k\binom{N}{h}$. The number of the given system is

```math
\mathrm{ID}_N(i_1,\ldots,i_k)
=B_k-\sum_{p=1}^{k}\binom{N-i_p}{k-p+1}.
```

A later $k$-tuple whose first difference occurs at position $p$ has the same first $p-1$ indices. Its remaining $k-p+1$ indices are chosen from $i_p+1,\ldots,N$. This gives the corresponding term in the sum, with $\binom{a}{b}=0$ when $b>a$. For example,

```math
\mathrm{ID}_{13}(1,5,13)
=377-\left[\binom{12}{3}+\binom{8}{2}+\binom{0}{1}\right]
=377-220-28=129.
```

### Recovering the equations from the number

Only $N$ and the system number are needed to recover the indices. Use the one-row equation list of the same problem to read the equations themselves. For $N=13$, the first 13 systems contain one equation each, and the next $\binom{13}{2}=78$ contain two. Three-equation systems therefore start at 92.

| Prefix of the equation indices | Possible last index | System numbers |
|---|---|---|
| $(1,2,\ldots)$ | 3 through 13 | 92–102 |
| $(1,3,\ldots)$ | 4 through 13 | 103–112 |
| $(1,4,\ldots)$ | 5 through 13 | 113–121 |
| $(1,5,\ldots)$ | 6 through 13 | 122–129 |

The last system in the fourth row is $129_{(1,5,13)}$. The same rule decodes any entry in ZMC or NS. In general there are $\binom Nk$ systems with $k$ equations. If a candidate next index is $j$ and another $r$ indices must follow, $\binom{N-j}{r}$ systems share that prefix. These counts let us skip whole blocks.

<details>
<summary>Julia lookup in both directions</summary>

These functions use Base Julia and support arbitrary-size system numbers.

~~~julia
function system_number(N::Int, ids)
    k = length(ids)
    1 <= k <= N || throw(ArgumentError("expected 1 to N equation indices"))
    n = big(N)
    number = sum(binomial(n, h) for h in 1:k)
    previous = 0
    for (p, j) in enumerate(ids)
        j isa Integer && previous < j <= N ||
            throw(ArgumentError("equation indices must increase within 1:N"))
        number -= binomial(n - j, k - p + 1)
        previous = j
    end
    return number
end

function equation_ids(N::Int, system::Integer)
    N >= 1 || throw(ArgumentError("N must be positive"))
    n = big(N)
    r = big(system)
    1 <= r < (big(1) << N) || throw(ArgumentError("system number out of range"))

    k = 1
    while r > binomial(n, k)
        r -= binomial(n, k)
        k += 1
    end

    ids = Int[]
    j = 1
    for remaining in (k-1):-1:0
        while true
            count = binomial(n - j, remaining)
            if r <= count
                push!(ids, j)
                j += 1
                break
            end
            r -= count
            j += 1
        end
    end
    return ids
end

system_number(13, (1, 5, 13))  # 129
equation_ids(13, 129)          # [1, 5, 13]
equation_ids(13, 179)          # [2, 5, 8]
~~~

</details>

To read a range of system numbers lazily in Julia, use a generator such as the following.

~~~julia
systems = ((s, equation_ids(13, s)) for s in 128:130)
~~~

For a sequential pass through a whole level, start with $(1,\ldots,k)$. To advance, find the rightmost position $p$ with $i_p<N-k+p$, increase $i_p$ by one, and fill the suffix with consecutive indices. For example, $(1,5,12)$ is followed by $(1,5,13)$ and then $(1,6,7)$. The last tuple is $(N-k+1,\ldots,N)$. This traversal stores only the current $k$ indices and increments the system number at each step.

At levels generated by joining feasible subsystems, a candidate's equation indices give its number in the full ordering through $\mathrm{ID}_N$. All candidates at that level share the same $B_k$.

## ZMC and NS

| Set | Which system numbers does it contain? |
|---|---|
| ZMC | The coefficient matrix has at least one column consisting entirely of zeros. |
| NS | No coefficient vector satisfies all the equations with every $c_i\ne 0$. |

For example, equation 2 alone requires $c_1+c_2\in\Gamma$. Its $c_3$ column is zero, and $(1,-1,1)$ satisfies the equation. Thus $2\in\mathrm{ZMC}$ and $2\notin\mathrm{NS}$. Solvable ZMC systems are available for intersections. Adding an equation can make a zero column nonzero. Only systems without a zero column enter the final groups for nonzero input matrices.

The two sets may overlap. The first entry in NS for three tripotents is $179_{(2,5,8)}$. Its equations require $c_1+c_2,\ c_1,\ c_1-c_2\in\Gamma$. Since $c_1\ne0$, we have $c_1=\pm1$. The two values $c_1+c_2$ and $c_1-c_2$ sum to $2c_1$, so both must equal $c_1$. This forces $c_2=0$. Hence $179\in\mathrm{NS}$. All three equations omit $c_3$, so $179\in\mathrm{ZMC}$ as well. System $399_{(1,2,5,8)}$ adds equation 1 and still has no admissible solution, although it now has no zero column.

## Groups and transformations

Groups are ordered by the system number of their first representative. The representative is printed first with its entire solution set, including any parameter restrictions. Each member table gives the system and a transformation $\tau$ from the representative to that member.

In group 19 of the three-tripotent example, the representative is $127_{(1,5,11)}$. One member is printed as

```math
129_{(1,5,13)}\colon\quad \tau=(1,3,2).
```

The three entries give the positions to read from each representative solution. Here $(c_1,c_2,c_3)$ becomes $(c_1,c_3,c_2)$. For instance, the solution $(1,1,-3)$ of system 127 gives $(1,-3,1)$ for system 129. Apply the same transformation to every solution of system 127 to obtain the full solution set of system 129.

For tripotents a negative index changes the sign of that coordinate. For example, $(3,-1,2)$ gives $(c_3,-c_1,c_2)$. In general, a transformation permutes inputs with the same allowed spectrum and multiplies coordinates by the indicated units. For quadripotents these units are $1,\omega,\omega^2$, where $\omega=e^{2\pi i/3}$. A displayed $\pm$ in front of a coefficient tuple changes all its signs together.

In the quadripotent catalogues we write $\tau=(p,e)$, where the digits of $p$ give the permutation $\pi$ and those of $e$ give the exponents $e_j$. Thus $`\tau(c)_j=\omega^{e_j}c_{\pi(j)}`$. For example, $\tau=(312,120)$ gives $(\omega c_3,\omega^2c_1,c_2)$. Leading zeros in the second string are retained.
