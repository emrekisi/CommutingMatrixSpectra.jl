# Feasible closed supports and the five-tripotent census

The five-input count over the 121 normalized tripotent directions is complete. The counts in `five_tripotent_census.tsv` exclude the empty support.

| Quantity | Count |
|---|---:|
| Feasible labelled supports | 18,892,714,736,370,551,799,757 |
| Labelled closed supports | 9,087,905,006 |
| Full-column closure orbits under signed input permutations | 4,972,981 |
| Full-column closure orbits whose smallest generating support has more than five rows | 4,861,106 |
| Maximum feasible support size | 70 |
| Feasible labelled supports with all columns nonzero | 18,892,714,736,369,155,858,512 |
| Labelled closed supports with all columns nonzero | 9,085,831,131 |

For a fixed labelled support, `closed_support(p, indices)` obtains its disjoint affine coefficient fibres, then tests every normalized direction on every fibre. The row belongs to the closure exactly when it is constant and takes a target value on each fibre. A constant may differ between fibres. Restricting a nonempty affine space to nonzero coefficient coordinates does not change its constant linear forms. An infeasible system returns `nothing`. The empty support and a feasible empty closure are valid. Normalized row indices refer to the order in `p.rows` returned by the package. All direction sets in this oracle use arbitrary-length `BitSet`/bit vectors.

```julia
include("scripts/closed_supports.jl")
p=ClosedSupports.Problem("tripotent",5)
c=ClosedSupports.closed_support(p,[1,4,9])
result=ClosedSupports.enumerate_closed(p;limit=100) do closed
    println(join(closed,','))
end
ClosedSupports.enumerate_closed(println,p;after=result.last,limit=100)
```

The lectic successor scans missing row indices in descending order. It closes the current prefix and the proposed row, accepting the result only when no earlier row is added. Infeasible trials are skipped. Formally their closure is an added greatest element; this occurs last and is omitted from output. Each nonempty feasible closed support occurs exactly once in an uncapped run. A checkpoint is a copy of the last visited set, in the same row order; resuming starts strictly afterwards.

```sh
julia --startup-file=no scripts/closed_supports.jl query tripotent 5 1,4,9
julia --startup-file=no scripts/closed_supports.jl list tripotent 5 100
julia --startup-file=no scripts/closed_supports.jl bench results/closure_prefix.tsv
julia --startup-file=no scripts/five_tripotent_masks.jl results
julia --startup-file=no scripts/five_tripotent_masks.jl tail 25 results
julia --startup-file=no scripts/five_tripotent_levels.jl 5 results
julia --startup-file=no scripts/five_tripotent_meet_generators.jl results
julia --startup-file=no --threads=2 scripts/five_tripotent_feasible.jl results
julia --startup-file=no scripts/verify_five_tripotent_six_rows.jl results
julia --startup-file=no --threads=5 --heap-size-hint=4G scripts/five_tripotent_anchors.jl results 1 with-orbits
julia --startup-file=no scripts/verify_five_tripotent_census.jl results
```

The four complete small controls independently match the original mask-based classifier. The five- and six-input lectic runs in `closure_prefix.tsv` deliberately stop after 100 outputs. These timings include method specialization as used by the run and do not estimate full running time.

## Minimum generator size for five inputs

For a nonempty closed support $C$, let $g(C)$ be the smallest number of joint rows that determine its coefficient set. The table counts orbits under signed input permutations, restricted to closures that meet all five columns.

| $g(C)$ | Orbits | $g(C)$ | Orbits | $g(C)$ | Orbits |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 6 | 664,432 | 11 | 161,017 |
| 2 | 18 | 7 | 1,329,879 | 12 | 43,774 |
| 3 | 326 | 8 | 1,346,952 | 13 | 7,060 |
| 4 | 6,107 | 9 | 879,576 | 14 | 543 |
| 5 | 105,423 | 10 | 427,858 | 15 | 15 |

The first five entries sum to 111,875. The other ten sum to 4,861,106. A generating support with $j$ rows can be placed on a joint diagonal in dimension $j$, and rows can be repeated to reach any larger dimension. Thus 15 is the least matrix order in which each of the 4,972,981 classes has a realization. [Counts for all 70 support sizes (TSV)](../results/five_tripotent_generator_levels.tsv)

The [Julia reproduction archive](../scripts/five_tripotent_generator_reproduction.zip) contains the recursive square-subsystem intersection solver and its driver. From the extracted directory, run

~~~sh
julia --startup-file=no --threads=auto scripts/run_frontier_fast.jl five-trip 7200 8000000
~~~

The solver groups closures into signed-permutation orbits and counts their generating subsets by size. It assigns $g(C)$ at the first level with a positive count. A completed run writes `results/frontier/five_trip_levels.tsv` and sets `completed` to `true` in `five_trip_summary.tsv`. The time limit is in seconds.

## Complete generating masks

`five_tripotent_masks.tsv` records one representative of **every** row set $H(c)$, including the empty set, under permutations and sign changes of the five inputs. The hexadecimal mask has bit $j-1$ set for row $j$ of `ClosedSupports.Problem("tripotent",5).rows`. Orbit sizes are determined from stabilizers in the induced group of order 1,920. Every $H(c)$ is a feasible closed system. All feasible closed supports are precisely intersections of one or more of these masks after independently choosing the labelled orbit images. Different supports may have the same closure.

For positive-dimensional fibres, use the stored augmented row space $W$ and choose each of the six coordinates as target. A direction occurs in the generic mask of the resulting fibre precisely when some augmentation by an admissible right-hand side lies in $W$. For point fibres use the primitive positive integer vector of six weights. Designating weight $w_d$ as target gives directions whose signed scalar product with the other weights lies in $\{0,\pm w_d\}$. The complete affine and isolated catalogues therefore give all the masks. Conversely for any $c$ take the assigned equations on a basis of $H(c)$. The corresponding fibre has generic mask exactly $H(c)$: the basis spans all those rows and $c$ prevents any inadmissible extra constraint. Canonicalization in the original input group is performed after the target coordinate is chosen.

## Cardinality levels

For a lower cutoff $t$, a closed system of size at least $t$ is an intersection of masks each of size at least $t$. The high-level run closes these masks under intersections, discarding intersections below the cutoff and storing one queue entry per symmetry orbit. For each remaining closure $C$ and each $j\ge t$, subtract from $\binom{|C|}{j}$ the counts of $j$-row generators of all proper closed subsets. Weighting by the labelled orbit sizes gives the exact totals for all the displayed levels. For $56\le j\le70$, each feasible $j$-row support lies in exactly one of the sixteen 70-row closures, and their common counting formula is $16\binom{70}{j}$. The closed sets in this range all have size 70.

For small levels, each $k$-subset receives a combinadic index and one group element carrying it into its orbit representative. For every mask orbit and every $k$-subset it contains, transport the mask to that representative; then intersect the transported masks and all its stabilizer images. This gives the exact closure of the representative whenever at least one transported mask exists. The feasible, closed, and full-column subtotals in `five_tripotent_small_levels.tsv` use the orbit sizes as weights.

## Counting above five fixed rows

The $\binom{121}{5}=198{,}792{,}594$ possible five-row sets form 123,914 input-symmetry orbits. For each representative $U$, form the family $\mathcal M_U$ of **labelled** generating masks containing it. The total number of such incidences across representatives is 13,147,124. Every feasible support containing $U$ lies inside one of these masks. Inclusion–exclusion over their maximal members counts the feasible $j$-row extensions. Equal intersections share a single signed coefficient; an intersection $I$ contributes that coefficient times $\binom{|I|-5}{j-5}$. The closed extensions are the distinct intersections of one or more members of $\mathcal M_U$. Weight each local count by the orbit size of $U$, then divide by $\binom{j}{5}$ to obtain the number of labelled supports or closures of size $j$.

Only 153 mask orbits, containing 111,504 labelled masks, are maximal. Their subsets give all 18,892,714,736,370,551,799,757 feasible nonempty labelled supports. The independent union count in `five_tripotent_feasible.tsv` uses these masks directly. On the reported two-thread run, finding the maximal masks took 0.42 s, indexing the five-row representatives 39.65 s, constructing the 2,468,845 incidences 12.47 s, and computing the union 77.04 s. The process peak was 1,733,947,392 bytes.

The family for computing intersections can also be reduced. For each mask $H$ of size at least five, take the intersection of all admissibility masks properly containing $H$. Discard $H$ when this recovers $H$. All discarded masks are intersections of retained ones by descending induction on size. Exactly 2,241 of the 38,274 mask orbits in this range are indispensable, comprising 2,776,808 labelled masks. `five_tripotent_meet_generators.tsv` stores them in the same format as the complete mask file. They give 8,838,351 labelled incidences above the five-row representatives. The five-anchor count uses this reduction when the file is present. It processes masks in increasing size to limit the number of intermediate intersections.

To count full-column closure orbits once, choose five rows of least Hamming weight from the closure, resolving ties by the least five-row orbit index. Among all group elements taking such a five-row selection to its orbit representative, choose the least numerical image of the entire closure. The row weights, and the set of eligible five-row selections, are invariant under signed input permutations.

The five-anchor calculation stores one `UInt32` transport entry per five-row set (795,170,376 bytes). Workers share that index and the mask incidences, and keep the current local intersection family in memory. Set the environment variable `TRIPOTENT_CHECKPOINT` to a writable directory to save and resume completed blocks of 32 five-row representatives. Checkpoints include the Julia version and source and input hashes in their directory key. The `STEP` argument is `1` for a census. A larger stride computes a sample of representatives and writes no census. `with-orbits` gives all three columns of `five_tripotent_anchor_levels.tsv`.

The complete five-thread run on Windows x86-64 with Julia 1.12.1 used 608.058 seconds from start to exit and a process peak of 4,038,852,608 bytes. The index took 36.7 s, incidence construction 16.6 s and the count with checkpoint writes 535.84 s. Of the 123,914 five-row anchor orbits, 119,400 are feasible. The run visited 3,264,574,097 local closed sets across those representatives. The largest local family contained 11,295,394 closed sets. `five_tripotent_benchmarks.tsv` records both the maximal-mask and complete five-anchor runs. These timings assume the supplied generating masks are present.

The verification program compares size five against `five_tripotent_small_levels.tsv`, size six against `five_tripotent_six_rows.tsv`, and sizes 25 through 70 against `five_tripotent_upper_levels.tsv`. It also compares the feasible counts at every size against the separate maximal-mask union count. The size-six check fixes five rows and intersects all masks admitting a given sixth row. It uses the least five-row orbit among all six deletions to count the full-column orbits. The small-level run also lists every larger full-column closure orbit generated by at most five rows in `five_tripotent_short_generators.tsv`. There are 104,593 full-column closure orbits of size at most five and 7,282 larger ones with a generator of size at most five. Thus the number of full-column closure orbits whose least generator has more than five rows is the full orbit count minus 111,875. Removing zero columns recovers the corresponding lower-input classification and gives the full-column labelled totals by inclusion–exclusion.

