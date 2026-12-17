# Run with Julia 1.12.1 from any directory. The Markdown goes to standard output.
include(joinpath(@__DIR__, "..", "..", "..", "julia codes", "catalogue.jl"))
using .SpectralCatalogue
const SC = SpectralCatalogue

# For this choice of roots the only admissible action is the identity.
# The union of the supports of a group therefore gives its closure.
indices(ids) = join(ids, ",")
sys(num, ids) = SC.mathwrap(SC.idtex(num, ids))
equation(r) = SC.mathwrap(SC.tupletex(r))
function members(g, k)
    filter(t -> length(t.ids) == k, g.members)
end
closure(g) = sort!(unique!([i for t in g.members for i in t.ids]))
function write_example(io)
    y = catalogue("2_cubic_example_3_5")
    @assert y.complete && length(y.acts) == 1 && all(g -> !g.zmc, y.groups)
    groups = y.groups
    numbers = Dict(Int(v.num) => j for (j,g) in enumerate(groups) for v in g.members)
    @assert length(numbers) == sum(length(g.members) for g in groups) == 155
    @assert all(i -> haskey(numbers,i) != (i in y.ns), 1:511)
    @assert length(groups) == 59 && numbers[494] == numbers[75] == 52
    @assert length(groups[52].members) == 95 && only(groups[52].full.rhs) == [1,1]
    @assert [length(members(groups[52], k)) for k in 3:7] == [31,35,21,7,1]
    @assert all(g -> any(v -> collect(v.ids) == closure(g),g.members), groups)
    @assert all(g -> issorted([v.num for v in g.members]), groups)
    @assert issorted([first(g.members).num for g in groups])

    print(io, raw"""
# Cubicity of a linear combination of two commuting cubic matrices

[Example 3.5](#example-35) · [Solution sets](#solution-sets) · [All 511 systems](#index-of-all-511-systems) · [Arbitrary roots](#arbitrary-roots) · [Julia](#reproducing-the-catalogue)

## Example 3.5

Fix $\Lambda_1=\{1,2,3\}$, $\Lambda_2=\{10,11,12\}$ and $\Gamma=\{12,13,14\}$. For each joint support $\mathcal R\subseteq\Lambda_1\times\Lambda_2$, we determine all pairs $(c_1,c_2)\in(\mathbb C^\times)^2$ for which $xc_1+yc_2\in\Gamma$ for every $(x,y)\in\mathcal R$. We allow each input spectrum to be a subset of its prescribed set.

Of the 511 possible nonempty supports, **155 are feasible and form 59 groups**. Of the 155 feasible systems, 110 are overdetermined. Exactly 14 groups consist entirely of overdetermined systems. For [algebraically independent roots](#generic-roots), there are 45 groups.

The matrices in Example 3.5 have all pairs except $(1,10)$ and $(3,12)$ in their joint support. Thus, the corresponding system is $494_{(2,3,4,5,6,7,8)}$. Its only admissible pair is $(1,1)$. The same solution set occurs for 94 other systems in [group 52](#groups-with-several-systems). Its representative is $75_{(2,3,5)}$.

## Counts by number of equations

Algorithm 1 solves the one- and two-row systems directly and intersects the solution sets of subsystems at subsequent levels. The column headed *First appearances* counts groups whose smallest system has exactly $k$ rows. Algorithm 2 gives the same groups and the same counts for each group at each level.

| Rows $k$ | Possible | Direct reductions | Intersections | Feasible | First appearances |
|---:|---:|---:|---:|---:|---:|
""")
    @assert [s.feasible for s in y.counts] == [9,36,45,36,21,7,1]
    counts = zeros(Int,9)
    for s in y.counts
        counts[s.k] = s.evaluated
    end
    for k in 1:9
        feasible = sum(length(members(g,k)) for g in groups)
        newgroups = count(g -> length(first(g.members).ids) == k, groups)
        direct, intersections = k <= 2 ? (counts[k],0) : (0,counts[k])
        println(io, "| $k | $(binomial(9,k)) | $direct | $intersections | $feasible | $newgroups |")
    end
    println(io, "| **Total** | **511** | **$(sum(counts[1:2]))** | **$(sum(counts[3:end]))** | **155** | **59** |")
    println(io, "\nPruning and the stopping criterion exclude $(511-sum(counts)) systems without a separate solution.\n")
    println(io, "## One-row equations\n")
    println(io, raw"Row $i$ stands for $xc_1+yc_2\in\Gamma$ with the pair $(x,y)$ in position $i$. A system is numbered first by its size and then lexicographically by its increasing list of row indices.")
    println(io, "\n| Row | Pair | Row | Pair | Row | Pair |\n|---:|---|---:|---|---:|---|")
    for j in 1:3
        println(io, "| ", join(["$i | $(equation(y.rows[i]))" for i in j:3:9], " | "), " |")
    end
    println(io, "\n**ZMC** is empty since both entries in each row are nonzero.\n")
    println(io, "**NS** consists of the 356 systems with no admissible pair. Ranges include both endpoints.\n")
    println(io, SC.intervals([i for i in 1:511 if i in y.ns]), ".\n")
    print(io, raw"""
## Solution sets

For these roots the only transformation is the identity. Two systems are in the same group precisely when their complete solution sets coincide. A representative is the member with the smallest system number. The subscript specifies its row indices.

### Groups 1 to 9

Group $i$ consists of the single system $i_{(i)}$. If the pair in row $i$ is $(x,y)$, its solution set is

$$
\left\{\left(\frac{h-yt}{x},t\right)\,\middle|\,h\in\{12,13,14\},\quad t\in\mathbb C^\times,\quad t\ne h/y\right\}.
$$

""")
    for i in 1:9
        g = groups[i]
        x,z = y.rows[i]
        @assert only(g.members).num == i && g.full.R == [1 z/x]
        @assert sort(only.(g.full.rhs)) == sort(y.target ./ x)
    end
    for (lo,hi) in ((10,45),(46,59))
        println(io, "### Groups $lo to $hi\n")
        if lo == 10
            println(io, "Each group in this table consists of one two-row system.\n")
        else
            println(io, raw"An asterisk $(\ast)$ indicates a group whose members all have more than two equations.")
            println(io)
        end
        println(io, "| Group | Representative | Members | All admissible pairs |\n|---:|---|---:|---|")
        for j in lo:hi
            g = groups[j]
            t = first(g.members)
            @assert length(g.full.pivots) == 2 && all(b -> all(!iszero,b),g.full.rhs)
            @assert length(t.ids) == (j <= 45 ? 2 : 3)
            mark = j > 45 ? raw" $(\ast)$" : ""
            pairs = join(equation.(sort(g.full.rhs, by=Tuple)), ", ")
            println(io, "| $j$mark | $(sys(t.num,t.ids)) | $(length(g.members)) | $pairs |")
        end
        println(io)
    end
    println(io, "### Groups with several systems\n")
    println(io, "The closure consists of all rows satisfied by every pair in the solution set. The transformation is the identity for every member. Every other group has just one member, which coincides with its closure.\n")
    println(io, "| Group | Closure (row indices) | Rows | Systems | Member numbers |\n|---:|---|---:|---:|---|")
    for (i,g) in enumerate(groups)
        length(g.members) > 1 || continue
        for k in 1:9
            ids = [m.num for m in members(g,k)]
            isempty(ids) && continue
            println(io, "| $i | $(indices(closure(g))) | $k | $(length(ids)) | $(join(ids,", ")) |")
        end
    end
    print(io, raw"""

## Arbitrary roots

Write $\Lambda_1=\{x_1,x_2,x_3\}$ and $\Lambda_2=\{y_1,y_2,y_3\}$. Assume that each of the three prescribed sets has three distinct elements. Roots may be zero or may coincide across sets. In the index below, row $3(i-1)+j$ denotes $(x_i,y_j)$. The row indices are fixed before any reduction. The numerical group numbers apply only to the roots of Example 3.5.

A zero input column is excluded when both matrices are required to be nonzero. A zero row requires $0\in\Gamma$. In all cases retain only pairs with $c_1c_2\ne0$.

**Rank one.** Choose a nonzero row $p$ and write the rows as $t_i p$. For each $h\in\Gamma$ such that $t_i h\in\Gamma$ for all the listed rows, take the line $pc=h$ with the coordinate axes removed.

**Rank two.** Choose independent rows $p=(a,b)$ and $q=(d,e)$ and put $\Delta=ae-bd$. For each $(h_1,h_2)\in\Gamma^2$ form

$$
(c_1,c_2)=\left(\frac{eh_1-bh_2}{\Delta},\frac{ah_2-dh_1}{\Delta}\right).
$$

Retain a pair with nonzero entries precisely when every remaining row $(x,y)$ satisfies $xc_1+yc_2\in\Gamma$. Rank zero cannot occur for two nonzero inputs. For exact input spectra, compare each projection of the joint support with its prescribed set. For an exact target spectrum, require the set of attained values to equal $\Gamma$.

## Index of all 511 systems

For arbitrary roots, use the row indices in the second column and the rank test above. For Example 3.5, the last column gives the group in the solution tables or NS for an infeasible system.

""")
    seen = 0
    for k in 1:9
        lo = seen+1
        hi = seen+binomial(9,k)
        caption = k == 1 ? "1 equation" : "$k equations"
        println(io, "<details>\n<summary>Systems $lo to $hi ($caption)</summary>\n")
        println(io, "| System | Row indices | Group for Example 3.5 |\n|---:|---|---:|")
        SC.each_subset(9,k) do rows
            seen += 1
            @assert system_number(9, rows) == seen
            println(io, "| $seen | $(indices(rows)) | $(get(numbers,seen,"NS")) |")
            true
        end
        @assert seen == hi
        println(io, "\n</details>\n")
    end
    @assert seen == 511
    print(io, raw"""
## Reproducing the catalogue

Run [example_3_5.jl](../supplementary%20material/data/2_cubic/example_3_5.jl) from the repository root with Julia 1.12.1. The script passes the three sets of roots directly to the [Julia solver](../julia%20codes/catalogue.jl) and prints the catalogue. The named problem `2_cubic` retains the different roots used in the [stopping table](../supplementary%20material/data/benchmark/stopping_levels.tsv).

~~~sh
julia --startup-file=no --history-file=no "supplementary material/data/2_cubic/example_3_5.jl"
~~~
""")
end

write_example(stdout)
