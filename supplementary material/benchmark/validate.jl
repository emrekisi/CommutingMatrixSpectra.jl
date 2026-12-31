# Untimed cross-check in a fresh Julia process, after the benchmarks.
# Usage: julia --startup-file=no --history-file=no -t 4,0 validate.jl [output.tsv]
const REPO = normpath(joinpath(@__DIR__, "..", ".."))
include(joinpath(REPO, "julia codes", "catalogue.jl"))
const SC = SpectralCatalogue
const TRIALS = joinpath(REPO, "supplementary material", "data", "benchmark", "trials.tsv")

# Both implementations use exact fields. Reduce each [R | d_1 ... d_s]
# independently of the library's elimination procedure. R has full row rank.
function canonical_family(f)
    r, m = size(f.R)
    @assert 1 <= r <= m && !isempty(f.rhs)
    A = Matrix{eltype(f.R)}(undef, r, m + length(f.rhs))
    A[:, 1:m] = f.R
    for (i, d) in enumerate(f.rhs)
        @assert length(d) == r
        A[:, m+i] = d
    end
    piv = Int[]
    for j in 1:m
        i = length(piv) + 1
        i > r && break
        p = i
        while p <= r && iszero(A[p,j])
            p += 1
        end
        p > r && continue
        push!(piv, j)
        if p != i
            A[i,:], A[p,:] = A[p,:], A[i,:]
        end
        t = A[i,j]
        if !isone(t)
            for h in j:size(A,2)
                A[i,h] /= t
            end
        end
        for k in 1:r
            k == i && continue
            x = A[k,j]
            iszero(x) && continue
            for h in j:size(A,2)
                A[k,h] -= x*A[i,h]
            end
        end
    end
    @assert length(piv) == r
    rhs = Set(A[:,h] for h in m+1:size(A,2))
    @assert length(rhs) == length(f.rhs)
    (A[:,1:m], piv, rhs)
end

bit(i) = UInt64(1) << (i-1)
function mask(ids)
    q = UInt64(0)
    lastid = 0
    for i in ids
        @assert lastid < i <= 63
        q |= bit(i)
        lastid = i
    end
    q
end

function product_sum(row, piv, d)
    x = zero(eltype(d))
    for j in eachindex(piv)
        x += row[piv[j]] * d[j]
    end
    x
end

# For a row to hold on the entire family it must be in the row space of R
# and its value on each fibre must lie in the target.
function family_closure(y, R, piv, rhs)
    free = setdiff(1:y.m, piv)
    q = UInt64(0)
    for (i, row) in enumerate(y.rows)
        all(j -> product_sum(row, piv, view(R,:,j)) == row[j], free) || continue
        all(d -> product_sum(row, piv, d) in y.target, rhs) || continue
        q |= bit(i)
    end
    q
end

# Determine the row action from the definition, independently of A2's mask table.
action_key(a) = (Tuple(a.perm), Tuple(a.units))
function row_actions(y)
    index = Dict(map(t -> u*t, r) => i for (i,r) in enumerate(y.rows) for u in y.units)
    out = Dict(action_key(a) => [
        bit(index[ntuple(j -> r[a.perm[j]] / a.units[j], y.m)]) for r in y.rows
    ] for a in y.acts)
    @assert length(out) == length(y.acts)
    @assert all(v -> length(unique(v)) == length(y.rows), values(out))
    out
end
function image(q, action)
    s = UInt64(0)
    while q != 0
        s |= action[trailing_zeros(q)+1]
        q &= q-UInt64(1)
    end
    s
end

function verify_pair(y, z, expected)
    n = length(y.rows)
    @assert n <= 63 && y.complete
    @assert y.rows == z.y.rows && y.target == z.y.target && y.units == z.y.units
    A = sort(filter(g -> !g.zmc, y.groups), by = g -> first(g.members).num)
    B = SC.catalogue_groups(z)
    @assert length(A) == length(B) == expected
    acts = row_actions(y)
    a1perms = [acts[action_key(a)] for a in y.acts]
    labels = Dict{UInt64,UInt64}()
    supports = [mask(i for i in 1:n if !iszero(y.rows[i][j])) for j in 1:y.m]
    rhs_columns = 0
    maps = 0
    systems = 0
    for (a,b) in zip(A,B)
        H = first(a.members)
        @assert H.num == b.H && H.ids == Tuple(b.rows)
        @assert SC.system_number(n, b.rows) == b.H
        @assert b.kmin == length(H.ids)
        @assert length(a.members) == b.total == sum(b.by_size)
        R, piv, rhs = canonical_family(a.full)
        @assert (R, piv, rhs) == canonical_family(b.full)
        rhs_columns += length(rhs)
        C = family_closure(y, R, piv, rhs)
        @assert C == mask(b.closure)
        orbit = Set(image(C, perm) for perm in a1perms)
        @assert length(orbit) == b.orbit_size
        cm = SC.closure_maps(z, b.index)
        @assert length(cm) == b.orbit_size
        unseen = copy(orbit)
        for item in cm
            D = mask(item.closure)
            @assert D == image(C, acts[action_key(item.tau)])
            @assert D in unseen
            delete!(unseen,D)
        end
        @assert isempty(unseen)
        maps += length(cm)
        hist = zeros(Int, count_ones(C))
        previous = 0
        for m in a.members
            @assert m.num > previous
            previous = m.num
            S = mask(m.ids)
            D = image(C, a1perms[m.action])
            @assert (S & D) == S && D in orbit
            @assert !haskey(labels,S) && all(t -> (S & t) != 0, supports)
            labels[S] = D
            hist[length(m.ids)] += 1
        end
        @assert hist == b.by_size
        @assert all(D -> get(labels,D,UInt64(0)) == D, orbit)
        systems += b.total
    end
    @assert length(labels) == systems
    # Verify monotonicity along all immediate deletions retaining nonzero
    # columns. Together with extensivity and fixed points, this checks that
    # each A1 member is assigned its least containing labelled closure.
    for (S,D) in labels
        Q = S
        while Q != 0
            T = S ⊻ (Q & (-Q))
            if all(t -> (T & t) != 0, supports)
                E = labels[T]
                @assert (D & E) == E
            end
            Q &= Q-UInt64(1)
        end
    end
    (expected, systems, rhs_columns, systems, maps)
end

function common_cases()
    groups = Dict{String,Int}()
    methods = Dict{String,Set{String}}()
    for line in Iterators.drop(eachline(TRIALS),1)
        name, method, _, n = split(line,'\t')
        g = parse(Int,n)
        @assert get!(groups,name,g) == g
        push!(get!(methods,name,Set{String}()), method)
    end
    cases = sort([name for (name,m) in methods if m == Set(["A1","A2"])])
    @assert length(cases) == 13
    [(name, groups[name]) for name in cases]
end

function run_check()
    length(ARGS) <= 1 || error("Expected at most one output path")
    output = isempty(ARGS) ? joinpath(@__DIR__, "verification.tsv") : abspath(ARGS[1])
    ispath(output) && error("Output already exists: $output")
    cases = common_cases()
    open(output, "w") do io
        println(io, "problem\tgroups\tsystems\tRHS_columns\tA1_member_actions_including_identity\tA2_closure_maps_including_identity\tstatus")
        for (name, expected) in cases
            GC.gc(true)
            result = verify_pair(SC.catalogue(name), SC.algorithm2(name;log=devnull), expected)
            row = join((name, result..., "PASS"), '\t')
            println(io,row)
            flush(io)
            println(row)
            flush(stdout)
        end
    end
end
abspath(PROGRAM_FILE)==(@__FILE__) && run_check()
