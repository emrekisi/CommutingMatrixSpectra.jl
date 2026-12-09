# Main results

Each problem has one Markdown file. It gives the statistics, the numbered one-row equations, the sets ZMC and NS, and the solution groups, in that order. All numbers in a file refer to that problem.

## System numbers

Suppose the file lists $N$ one-row equations. Each nonempty subset of these equations defines a system. Number all $2^N-1$ systems starting at 1, first by the number of equations and then in lexicographic order of their increasing equation indices. Every system keeps its number, including those ruled out before an intersection is computed.

In $129_{(1,5,13)}$, **129** is the system number. The subscript lists the equations that must hold together. For three tripotent matrices, equations 1, 5 and 13 require

$$
c_1+c_2+c_3\in\Gamma,\qquad c_1\in\Gamma,\qquad c_3\in\Gamma,
\qquad \Gamma=\{-1,0,1\}.
$$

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
<summary>Julia lookup for any system number</summary>

The function below uses only Base Julia. It works with integer system numbers of arbitrary size and returns the equation indices without listing the other systems.

~~~julia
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

equation_ids(13, 129)  # [1, 5, 13]
equation_ids(13, 179)  # [2, 5, 8]
~~~

</details>

## ZMC and NS

| Set | Which system numbers does it contain? |
|---|---|
| ZMC | The coefficient matrix has at least one column consisting entirely of zeros. |
| NS | No coefficient vector satisfies all the equations with every $c_i\ne 0$. |

For example, equation 2 alone requires $c_1+c_2\in\Gamma$. Its $c_3$ column is zero, and $(1,-1,1)$ satisfies the equation. Thus $2\in\mathrm{ZMC}$ and $2\notin\mathrm{NS}$. Solvable ZMC systems are available for intersections. Adding an equation can make a zero column nonzero. Only systems without a zero column enter the final groups for nonzero input matrices.

The two sets may overlap. The first entry in NS for three tripotents is $179_{(2,5,8)}$. Its equations require $c_1+c_2,\ c_1,\ c_1-c_2\in\Gamma$. Since $c_1\ne0$, we have $c_1=\pm1$. The two values $c_1+c_2$ and $c_1-c_2$ sum to $2c_1$, so both must equal $c_1$. This forces $c_2=0$. Hence $179\in\mathrm{NS}$. All three equations omit $c_3$, so $179\in\mathrm{ZMC}$ as well. System $399_{(1,2,5,8)}$ adds equation 1 and still has no admissible solution, although it now has no zero column.

## Groups and transformations

Groups are ordered by the system number of their first representative. The representative is printed first with its entire solution set, including any parameter restrictions. Each subsequent line gives the member system and a transformation $\tau$ from the representative to that member.

In group 19 of the three-tripotent example, the representative is $127_{(1,5,11)}$. One member is printed as

$$
129_{(1,5,13)}\colon\quad \tau=(1,3,2).
$$

The three entries give the positions to read from each representative solution. Here $(c_1,c_2,c_3)$ becomes $(c_1,c_3,c_2)$. For instance, the solution $(1,1,-3)$ of system 127 gives $(1,-3,1)$ for system 129. Apply the same transformation to every solution of system 127 to obtain the full solution set of system 129.

For tripotents a negative index changes the sign of that coordinate. For example, $(3,-1,2)$ gives $(c_3,-c_1,c_2)$. In general, a transformation permutes inputs with the same allowed spectrum and multiplies coordinates by the indicated units. For quadripotents these units are $1,\omega,\omega^2$, where $\omega=e^{2\pi i/3}$. A displayed $\pm$ in front of a coefficient tuple changes all its signs together.
