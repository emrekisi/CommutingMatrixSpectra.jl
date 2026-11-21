module BasisCounts

using ..TripotentLC: CharacterizationInput, combinations_, lhs_vectors
using ..TripotentLC.GroupStream: apply_lut, mask_tables

# A basis is drawn from rows; one target value is assigned to each basis row.
# axes index variables required to be nonzero. columns instead tests whether
# a closed support permits every input matrix to be nonzero.
struct PatternProblem{T}
    rows::Vector{Vector{T}}
    target::Vector{T}
    axes::Vector{Int}
    max_rank::Int
    actions::Vector{Matrix{UInt64}}
    columns::Vector{UInt64}
end

rowbit(i) = UInt64(1) << (i - 1)
rowmask(indices) = foldl(|, (rowbit(i) for i in indices); init=UInt64(0))

function finite_problem(input::CharacterizationInput)
    rows, _ = lhs_vectors(input)
    length(rows) <= 64 || throw(ArgumentError("this mask counter supports up to 64 reduced rows"))
    m = length(input.spectra)
    actions = unique(mask_tables(input, rows))
    columns = [rowmask(i for i in eachindex(rows) if !iszero(rows[i][j])) for j in 1:m]
    PatternProblem(rows, input.target, collect(1:m), m, actions, columns)
end

# Each generic quadratic root is a labelled parameter. The extra affine
# coordinate e is free before taking the generic hyperplane section.
function generic_quadratic(m)
    m in (3, 4) || throw(ArgumentError("this generic quadratic certificate covers three or four inputs"))
    rows = [vcat(1, collect(x)) for x in vec(collect(Iterators.product(ntuple(_ -> 0:1, m)...)))]
    PatternProblem(rows, [0, 1], collect(2:m+1), m, Matrix{UInt64}[], UInt64[])
end

# Each determinant monomial uses at most one root per column family. Its base-4
# exponent records those roots, and its coefficient has magnitude at most 4!.
# At base 32 a nonzero leading coefficient survives every lower power.
function generic_cubic(m)
    m in (2, 3) || throw(ArgumentError("this generic cubic certificate covers two or three inputs"))
    roots = [[big(32)^((t+1)*4^j) for t in 0:2] for j in 0:m]
    rows = [collect(x) for x in vec(collect(Iterators.product(roots[1:m]...)))]
    PatternProblem(rows, roots[end], collect(1:m), m, Matrix{UInt64}[], UInt64[])
end

# Minors have order at most four in the nine cases. No floating-point
# determinant or conjugate dot product is used, including over Q(omega).
function minor_det(A)
    n = size(A, 1)
    n == 1 && return A[1, 1]
    n == 2 && return A[1, 1]*A[2, 2] - A[1, 2]*A[2, 1]
    if n == 3
        return A[1,1]*(A[2,2]*A[3,3] - A[2,3]*A[3,2]) -
               A[1,2]*(A[2,1]*A[3,3] - A[2,3]*A[3,1]) +
               A[1,3]*(A[2,1]*A[3,2] - A[2,2]*A[3,1])
    end
    total = zero(eltype(A))
    for j in axes(A, 2)
        iszero(A[1,j]) && continue
        term = A[1,j] * minor_det(A[2:end, [h for h in axes(A, 2) if h != j]])
        total += isodd(j) ? term : -term
    end
    total
end

bilinear(v, w) = sum(v[i] * w[i] for i in eachindex(v))
basis_matrix(rows, indices) = [rows[i][j] for i in indices, j in eachindex(first(rows))]

# Return Cramer numerators for every test row in the row span, and nothing
# for rows outside it. w*B = den*test is checked also off the pivot columns.
function row_forms(B::Matrix{T}, tests, column_choices) where T
    for piv in column_choices
        square = B[:, piv]
        den = minor_det(square)
        iszero(den) && continue
        other = setdiff(axes(B, 2), piv)
        forms = Vector{Union{Nothing,Vector{T}}}(undef, length(tests))
        for (i, v) in pairs(tests)
            w = Vector{T}(undef, size(B, 1))
            for h in eachindex(w)
                square[h, :] = v[piv]
                w[h] = minor_det(square)
                square[h, :] = B[h, piv]
            end
            in_span = all(j -> bilinear(w, view(B, :, j)) == den*v[j], other)
            forms[i] = in_span ? w : nothing
        end
        return (; den, forms)
    end
    nothing
end

function add_orbit!(destination, mask, actions)
    push!(destination, mask)
    for action in actions
        push!(destination, apply_lut(action, mask))
    end
    destination
end

unit_rows(::Type{T}, indices, width) where T =
    [T[i == j ? one(T) : zero(T) for j in 1:width] for i in indices]

function coefficient_masks(problem::PatternProblem{T}) where T
    rows, target = problem.rows, problem.target
    isempty(rows) && return Set([UInt64(0)])
    width = length(first(rows))
    n_axes = length(problem.axes)
    tests = vcat(unit_rows(T, problem.axes, width), rows)
    masks = Set([UInt64(0)])
    for r in 1:min(problem.max_rank, width, length(rows))
        seen_bases = Set{UInt64}()
        choices = combinations_(collect(1:width), r)
        for indices in combinations_(collect(eachindex(rows)), r)
            if !isempty(problem.actions)
                basis_mask = rowmask(indices)
                basis_mask in seen_bases && continue
                add_orbit!(seen_bases, basis_mask, problem.actions)
            end
            data = row_forms(basis_matrix(rows, indices), tests, choices)
            isnothing(data) && continue
            axis_forms = Vector{T}[w for w in data.forms[1:n_axes] if !isnothing(w)]
            row_tests = [(rowbit(i), w::Vector{T}) for (i, w) in enumerate(data.forms[n_axes+1:end])
                         if !isnothing(w)]
            scaled = [data.den*t for t in target]
            for b in Iterators.product(ntuple(_ -> target, r)...)
                any(w -> iszero(bilinear(w, b)), axis_forms) && continue
                mask = UInt64(0)
                for (bit, w) in row_tests
                    bilinear(w, b) in scaled && (mask |= bit)
                end
                mask in masks || add_orbit!(masks, mask, problem.actions)
            end
        end
    end
    masks
end

# Starting at the empty closure, close all feasible one-row extensions.
# Keeping one representative for expansion suffices by equivariance.
function closed_orbits(masks, actions, nrows)
    full = nrows == 64 ? typemax(UInt64) : (UInt64(1) << nrows) - UInt64(1)
    reps = UInt64[0]
    members = [UInt64[0]]
    owner = Dict(UInt64(0) => 1)
    profiles = collect(masks)
    head = 1
    while head <= length(reps)
        rep = reps[head]
        head += 1
        extent = filter(mask -> (mask & rep) == rep, profiles)
        for i in 1:nrows
            bit = rowbit(i)
            iszero(rep & bit) || continue
            child = rep | bit
            haskey(owner, child) && continue
            closed = full
            feasible = false
            for mask in extent
                iszero(mask & bit) && continue
                feasible = true
                closed &= mask
                closed == child && break
            end
            (!feasible || haskey(owner, closed)) && continue
            copies = collect(add_orbit!(Set{UInt64}(), closed, actions))
            push!(reps, closed)
            push!(members, copies)
            for copy in copies
                owner[copy] = length(reps)
            end
        end
    end
    (; reps, members, owner)
end

function suborbit_counts(rep, owner, previous)
    hits = Dict{Int,Int}()
    # A dense enumeration of all submasks is cheapest for small closures.
    # For large closures there are fewer labelled closed sets to check.
    if (Int128(1) << count_ones(rep)) <= length(previous)
        s = (rep - UInt64(1)) & rep
        while !iszero(s)
            id = get(owner, s, 0)
            id > 0 && (hits[id] = get(hits, id, 0) + 1)
            s = (s - UInt64(1)) & rep
        end
    else
        for (s, id) in previous
            (s & rep) == s && (hits[id] = get(hits, id, 0) + 1)
        end
    end
    hits
end

"""Count feasible supports on closure orbits. With `keep_generators=true`, retain the masks, orbits and counts `N_j(C)` by orbit."""
function classify(problem::PatternProblem; keep_generators=false)
    m, nrows = problem.max_rank, length(problem.rows)
    nrows <= 64 || throw(ArgumentError("this counter supports up to 64 reduced rows"))
    masks = coefficient_masks(problem)
    orbits = closed_orbits(masks, problem.actions, nrows)
    exact = Vector{Vector{Int128}}(undef, length(orbits.reps))
    exact[1] = Int128[]              # the empty closure represents no nonempty generators
    earlier = Tuple{UInt64,Int}[]
    profile = Dict{Tuple{Int,Int},Int}()
    levels = zeros(Int128, nrows)
    nonzero_orbits = 0
    beyond_m = 0
    for id in sortperm(count_ones.(orbits.reps))
        rep = orbits.reps[id]
        k = count_ones(rep)
        iszero(k) && continue
        counts = [binomial(Int128(k), j) for j in 1:k]
        for (sub, copies) in suborbit_counts(rep, orbits.owner, earlier)
            for (j, n) in pairs(exact[sub])
                counts[j] -= copies*n
            end
        end
        all(>=(0), counts) || error("negative generator count for closure $rep")
        g = findfirst(>(0), counts)::Int
        exact[id] = counts
        copies = orbits.members[id]
        profile[(k, g)] = get(profile, (k, g), 0) + length(copies)
        for j in eachindex(counts)
            levels[j] += length(copies)*counts[j]
        end
        if all(col -> !iszero(col & rep), problem.columns)
            nonzero_orbits += 1
            beyond_m += g > m
        end
        append!(earlier, ((s, id) for s in copies))
    end
    summary = (; feasible=sum(levels), closed=length(orbits.owner)-1, nonzero_orbits, beyond_m,
               max_size=maximum(count_ones, masks), all_orbits=length(orbits.reps)-1, profile, levels)
    return keep_generators ? (; summary..., masks, orbits, generators=exact) : summary
end

end # module BasisCounts

