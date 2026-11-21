# Additional manuscript tables. Included inside Main2Verification.
# The single TSV records one quantity per row. Indices name the rank, size,
# orbit statistic, or ordered pair used to condition that quantity.
count_row(io, name, quantity, index, value) = println(io, join((name, quantity, index, value), '\t'))

function write_profile(io, name, problem, stats)
    count_row(io, name, "reduced_rows", "all", length(problem.rows))
    count_row(io, name, "coefficient_masks_including_empty", "all", length(stats.masks))
    count_row(io, name, "feasible_supports", "all", stats.feasible)
    count_row(io, name, "labelled_nonempty_closures", "all", stats.closed)
    count_row(io, name, "closure_orbits", "all", stats.all_orbits)
    count_row(io, name, "closure_orbits_nonzero_inputs", "all", stats.nonzero_orbits)
    count_row(io, name, "closure_orbits_nonzero_inputs_beyond_m", "all", stats.beyond_m)
    count_row(io, name, "maximum_feasible_size", "all", stats.max_size)
    if name == "three-cubic"
        for j in 1:stats.max_size
            count_row(io,name,"coefficient_masks_by_size","size=$j",count(mask -> count_ones(mask)==j, stats.masks))
        end
    end
    if name in ("three-trip","four-invol")
        # Count each canonical representative once; omit zero-column
        # orbits only for the manuscript's nonzero-input characteristic list.
        by_size = zeros(Int, stats.max_size)
        nonzero_by_size = zeros(Int, stats.max_size)
        beyond_by_size = zeros(Int, stats.max_size)
        for id in eachindex(stats.orbits.reps)
            mask = stats.orbits.reps[id]
            iszero(mask) && continue
            k = count_ones(mask)
            by_size[k] += 1
            all(col -> !iszero(col & mask), problem.columns) || continue
            nonzero_by_size[k] += 1
            beyond_by_size[k] += findfirst(>(0), stats.generators[id]) > problem.max_rank
        end
        for j in eachindex(by_size)
            count_row(io,name,"closure_orbits_by_size","size=$j",by_size[j])
            count_row(io,name,"nonzero_input_orbits_by_size","size=$j",nonzero_by_size[j])
            count_row(io,name,"nonzero_input_orbits_beyond_m_by_size","size=$j",beyond_by_size[j])
        end
    end
    for ((k,g), number) in sort!(collect(stats.profile); by=first)
        count_row(io, name, "labelled_closures_by_size_and_minimum", "size=$k,g=$g", number)
    end
    for j in 1:stats.max_size
        closed = sum((n for ((k,g),n) in stats.profile if k==j);init=0)
        first_generated = sum((n for ((k,g),n) in stats.profile if g==j);init=0)
        count_row(io, name, "feasible_by_size", "size=$j", stats.levels[j])
        count_row(io, name, "closed_by_size", "size=$j", closed)
        count_row(io, name, "closed_by_minimum", "g=$j", first_generated)
    end
end

# A row outside the span of a basis has no constant value on its affine
# solution space. Such an axis does not force its coefficient to vanish.
function cubic_assignments(io, problem)
    width = length(first(problem.rows))
    axes = BC.unit_rows(eltype(problem.target), problem.axes, width)
    for rank in 1:problem.max_rank
        bases = assignments = 0
        columns = combinations_(collect(1:width), rank)
        rhs = Iterators.product(ntuple(_->problem.target, rank)...)
        for indices in combinations_(collect(eachindex(problem.rows)), rank)
            data = BC.row_forms(BC.basis_matrix(problem.rows, indices), axes, columns)
            isnothing(data) && continue
            bases += 1
            constrained = filter(!isnothing, data.forms)
            assignments += count(b -> all(w -> !iszero(BC.bilinear(w,b)), constrained), rhs)
        end
        count_row(io, "three-cubic", "independent_bases", "rank=$rank", bases)
        count_row(io, "three-cubic", "admissible_rhs_assignments", "rank=$rank", assignments)
    end
end

# Greedily retain independent rows, using nonzero pivot minors as the exact
# rank criterion. These matrices consist of at most four rows of signs.
function independent_indices(rows, indices)
    width = length(first(rows))
    selected = Int[]
    for i in indices
        choice = [selected; i]
        mat = BC.basis_matrix(rows, choice)
        pivots = combinations_(collect(1:width), length(choice))
        any(p -> !iszero(BC.minor_det(mat[:,p])), pivots) || continue
        push!(selected, i)
        length(selected) == width && break
    end
    selected
end

# A full-rank four-row basis determines one rational point per admissible RHS.
# On a closure of smaller rank all its nonempty affine components have
# positive dimension, so it contributes zero isolated points.
function closure_points(rows, indices, target)
    m = length(first(rows))
    selected = independent_indices(rows,indices)
    length(selected) == m || return NTuple{4,Rational{Int}}[]
    axes = BC.unit_rows(Int, 1:m, m)
    data = BC.row_forms(BC.basis_matrix(rows,selected),axes,[collect(1:m)])
    allowed = data.den .* target
    points = NTuple{4,Rational{Int}}[]
    for b in Iterators.product(ntuple(_->target,m)...)
        x = ntuple(i->BC.bilinear(data.forms[i],b),4)
        any(iszero,x) && continue
        all(i->BC.bilinear(rows[i],x) in allowed,indices) || continue
        push!(points, ntuple(i->x[i]//data.den,4))
    end
    points
end

function point_orbit_size(ordered_abs)
    # Sign changes are free since every coordinate is nonzero. Equal
    # absolute values give the stabilizing coordinate permutations.
    m = length(ordered_abs)
    stabilizer = prod(factorial(count(==(v),ordered_abs)) for v in unique(ordered_abs))
    (2^m * factorial(m)) ÷ stabilizer
end

function four_tripotent_details(io, problem, stats)
    name = "four-trip"
    m = problem.max_rank
    rows = [Int.(row) for row in problem.rows]
    target = Int.(problem.target)
    point_classes = Set{NTuple{4,Rational{Int}}}()
    feasible_without_zero = zeros(Int,m)
    short_orbits = short_nonzero_orbits = 0
    support_point = closure_point = row_point = Int128(0)
    for id in eachindex(stats.orbits.reps)
        mask = stats.orbits.reps[id]
        iszero(mask) && continue
        indices = [i for i in eachindex(rows) if !iszero(mask & BC.rowbit(i))]
        systems = stats.generators[id]
        copies = length(stats.orbits.members[id])
        g = findfirst(>(0),systems)
        nonzero = all(col -> !iszero(mask & col), problem.columns)
        short_orbits += g <= m
        short_nonzero_orbits += nonzero && g <= m
        if nonzero
            # S and cl(S) have the same row span: every forced row must have
            # finite image on every admissible affine component of S.
            for j in 1:min(m,length(systems))
                feasible_without_zero[j] += copies*systems[j]
            end
        end
        points = closure_points(rows,indices,target)
        for c in points
            push!(point_classes, Tuple(sort!(abs.(collect(c)))))
        end
        pairs = copies * length(points)
        closure_point += pairs
        row_point += length(indices)*pairs
        support_point += sum(systems)*pairs
    end
    count_row(io,name,"closure_orbits_generated_through_m","all",short_orbits)
    count_row(io,name,"closure_orbits_generated_through_m","nonzero_inputs",short_nonzero_orbits)
    count_row(io,name,"distinct_isolated_coefficients","all",sum(point_orbit_size,point_classes))
    count_row(io,name,"support_point_incidences","all",support_point)
    count_row(io,name,"closure_point_incidences","all",closure_point)
    count_row(io,name,"closure_row_point_incidences","all",row_point)

    # Count candidate supports before any target test by direct enumeration.
    through = zeros(Int128,4)
    for j in 1:m
        subsets = combinations_(collect(eachindex(rows)), j)
        good = count(subsets) do ids
            all(col->!iszero(BC.rowmask(ids) & col),problem.columns)
        end
        data = [length(subsets)-good, stats.levels[j]-feasible_without_zero[j],
                good, feasible_without_zero[j]]
        through .+= data
        short_counts(io,name,"size=$j",data)
    end
    short_counts(io,name,"sizes=1:$m",through)
end

function short_counts(io,name,index,values)
    labels = ("candidates_with_zero_column","feasible_with_zero_column",
              "candidates_without_zero_column","feasible_without_zero_column")
    for (label,n) in zip(labels,values)
        count_row(io,name,label,index,n)
    end
    count_row(io,name,"candidate_supports",index,values[1]+values[3])
end

function feasible_three(rows,indices,target)
    m = length(first(rows))
    basis = independent_indices(rows, indices)
    axes = BC.unit_rows(Int, 1:m, m)
    tests = vcat(axes,[rows[i] for i in indices])
    cols = combinations_(collect(1:m),length(basis))
    data = BC.row_forms(BC.basis_matrix(rows,basis),tests,cols)
    axes_in_span = filter(!isnothing,data.forms[1:m])
    prescribed = data.forms[m+1:end]
    allowed = data.den .* target
    any(Iterators.product(ntuple(_->target,length(basis))...)) do b
        all(w->!iszero(BC.bilinear(w,b)),axes_in_span) &&
            all(w->BC.bilinear(w,b) in allowed,prescribed)
    end
end

function five_tripotent_details(io)
    name = "five-trip"
    m = 5
    input = CMS.problem(fill(CMS.TRIPOTENT,m),CMS.TRIPOTENT)
    signedrows, _ = CMS.lhs_vectors(input)
    rows = [Int.(v) for v in signedrows]
    c = (1,1,1,1,-1)
    multiplicity = Dict(t=>0 for t in -1:1)
    for x in Iterators.product(ntuple(_->-1:1,m)...)
        value = BC.bilinear(x,c)
        haskey(multiplicity,value) && (multiplicity[value] += 1)
    end
    for t in -1:1
        count_row(io,name,"oriented_row_values_at_1_1_1_1_minus1","target=$t",multiplicity[t])
    end
    admitted = count(v->BC.bilinear(v,c) in -1:1,rows)
    count_row(io,name,"reduced_rows","all",length(rows))
    count_row(io,name,"admitted_directions_at_1_1_1_1_minus1","all",admitted)
    count_row(io,name,"nonempty_support_lower_bound","all",big(2)^admitted-1)

    # Test every triple up to the full signed-permutation group; a UInt64
    # cannot store the 121 directions, so store sorted index triples.
    actions = unique(CMS.TripotentLC.symmetry_group(input,signedrows))
    seen = Set{NTuple{3,Int}}()
    rejected = Set{NTuple{3,Int}}()
    n = length(rows)
    for i in 1:n-2, j in i+1:n-1, k in j+1:n
        (i,j,k) in seen && continue
        valid = feasible_three(rows,(i,j,k),-1:1)
        for p in actions
            triple = Tuple(sort!([p[i],p[j],p[k]]))
            push!(seen,triple)
            valid || push!(rejected,triple)
        end
    end
    length(seen)==binomial(n,3) || error("incomplete level-three orbit cover")
    count_row(io,name,"candidate_supports","size=3",length(seen))
    count_row(io,name,"feasible_by_size","size=3",length(seen)-length(rejected))
    count_row(io,name,"infeasible_by_size","size=3",length(rejected))

    # Match the exhaustive exception list to its claimed ordered-axis form.
    lookup = Dict(Tuple(v)=>i for (i,v) in pairs(rows))
    axis = BC.unit_rows(Int,1:m,m)
    rowindex(v) = lookup[Tuple(CMS.TripotentLC.canon_unit(v,(-1,1)))]
    expected = Set{NTuple{3,Int}}()
    for i in 1:m, j in 1:m
        i==j && continue
        triple = Tuple(sort!([rowindex(axis[i]),rowindex(axis[i]+axis[j]),rowindex(axis[i]-axis[j])]))
        push!(expected,triple)
        count_row(io,name,"exception_row_indices","i=$i,j=$j",join(triple,","))
    end
    rejected==expected || error("five-tripotent triples differ from the ordered-axis list")
end
