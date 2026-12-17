# From the repository root:
# julia --startup-file=no -t 4 "supplementary material/benchmark/stopping_levels.jl"
# Standard output is the exact TSV. Counts include feasible zero-column systems.
include(joinpath(@__DIR__, "..", "..", "julia codes", "catalogue.jl"))
using .SpectralCatalogue

# Accept the repository layout and the local author-review layout.
const ARCHIVE = let
    root = normpath(joinpath(@__DIR__, "..", ".."))
    paths = [joinpath(root, "backup", "results"),
             joinpath(root, "..", "backup", "main2_julia", "results"),
             joinpath(@__DIR__, "reference")]
    get(ENV, "LAA_REFERENCE_DIR", paths[something(findfirst(isdir, paths), 1)])
end
const U = (one(Eis), ω, ω^2)
const D = (zero(Eis), U...)
const SIGNED_UNITS = (U..., map(-, U)...)

function generic_instance(m, d)
    # Encode the generic minors as in the reference verification. A determinant
    # monomial uses at most one root per column; the exponent digits separate
    # the monomials and the base exceeds the sum of their coefficient magnitudes.
    base = big(nextpow(2, factorial(m + 1) + 2))
    alphabets = [[base^(t * (d + 1)^j) for t in 1:d] for j in 0:m]
    return alphabets[1:m], alphabets[end], [1]
end

function reported_counts(name, N)
    counts = zeros(BigInt, N)
    for line in Iterators.drop(eachline(joinpath(ARCHIVE, "main2_verification.tsv")), 1)
        prob, quantity, index, value = split(line, '\t')
        if prob == name && quantity == "feasible_by_size"
            counts[parse(Int, split(index, '=')[2])] = parse(BigInt, value)
        end
    end
    @assert counts[1] == N
    return counts
end

function direct(instance, reference=nothing)
    s = catalogue(instance...)
    @assert s.complete
    N = length(s.rows)
    counts = zeros(BigInt, N)
    for level in s.counts
        counts[level.k] = level.feasible
    end
    if !isnothing(reference)
        @assert counts == reported_counts(reference, N)
    end
    k = last(s.counts).k
    largest = findlast(!iszero, counts)
    return (; N, k, n=counts[k], largest, top=counts[largest], source="level_run")
end

function census(N, file, column; reference=nothing)
    counts = zeros(BigInt, N)
    for line in Iterators.drop(eachline(file), 1)
        fields = split(line, '\t')
        counts[parse(Int, fields[1])] = parse(BigInt, fields[column])
    end
    @assert counts[1] == N
    if !isnothing(reference)
        @assert counts == reported_counts(reference, N)
    end
    k = something(findfirst(j -> counts[j] < j + 1, 1:N-1), N)
    largest = findlast(!iszero, counts)
    return (; N, k, n=counts[k], largest, top=counts[largest], source="level_counts")
end

function sum_histogram(alphabet, m)
    histogram = Dict{Int,Int}()
    for x in Iterators.product(ntuple(_ -> alphabet, m)...)
        s = sum(x)
        histogram[s] = get(histogram, s, 0) + 1
    end
    return histogram
end

function ternary_bound()
    T = (-1, 0, 1)
    # If a,b are nonzero and a != +/-b, the nine sums ax+by are distinct
    # except when a/b or b/a is +/-2. In that case two sums have multiplicity
    # two and all others are simple. This follows from (x-x')/(y'-y).
    doubled = [x+2y for x in T for y in T]
    @assert sort([count(==(s), doubled) for s in unique(doubled)]) == [1,1,1,1,1,2,2]
    equal_five = maximum(values(sum_histogram(T, 5)))
    # If five weights are not all equal up to sign, fixing the other three
    # allows at most 3^3 base choices plus two exceptional fibres of size
    # at most 3^2 each. For equal weights, use the actual five-fold histogram.
    bound_five = max(3^3 + 2*3^2, equal_five)
    equal_seven = sum_histogram(T, 7)[0]
    @assert 3^5 + 2*bound_five < equal_seven
    # Only equal weights up to sign can attain this bound for seven entries.
    return equal_seven
end

function projective(v)
    p = first(x for x in v if !iszero(x))
    return map(x -> x/p, v)
end

function cross(u,v)
    return (u[2]*v[3]-u[3]*v[2], u[3]*v[1]-u[1]*v[3], u[1]*v[2]-u[2]*v[1])
end

function quadripotent_bound()
    # E(a,b,c) counts pairs of triples in D^3 with equal weighted sum.
    # Nonzero differences orthogonal to a full-support triple span at most
    # a plane. For rank one their total weight is bounded by the heaviest
    # direction. For rank two, two independent directions determine the
    # coefficient triple up to scalar, even if complex weights are allowed.
    diff = Dict{Eis,Int}()
    for x in D, y in D
        diff[x-y] = get(diff, x-y, 0) + 1
    end
    zero_weight = diff[zero(Eis)]^3
    weights = Dict{NTuple{3,Eis},Int}()
    for row in Iterators.product(ntuple(_ -> keys(diff), 3)...)
        count(!iszero, row) >= 2 || continue
        direction = projective(row)
        weights[direction] = get(weights, direction, 0) + prod(x -> diff[x], row)
    end
    rows = collect(keys(weights))
    planes = Dict{NTuple{3,Eis},BitSet}()
    for j in 2:length(rows), i in 1:j-1
        normal = cross(rows[i], rows[j])
        any(iszero, normal) && continue
        incident = get!(BitSet, planes, projective(normal))
        push!(incident, i, j)
    end
    energies = Dict(normal => zero_weight + sum(i -> weights[rows[i]], incident)
                    for (normal, incident) in planes)
    peak = maximum(values(energies))
    @assert zero_weight + maximum(values(weights)) < peak
    @assert all(all(in(SIGNED_UNITS), normal) for (normal, e) in energies if e == peak)
    # For any partition of the six weights into two triples the number of
    # zero sums is the inner product of their sum histograms, with one
    # histogram reflected. Cauchy-Schwarz bounds it by peak. Equality
    # requires both triple energies to equal peak. Choosing triples that
    # contain the target coefficient -1 therefore restricts all five input
    # coefficients to SIGNED_UNITS.
    return peak
end

function extremal_supports(alphabet, choices, upper, phases)
    # Each nonzero input row admits at most one target value. Remove the
    # all-zero augmented row and identify the common scalar phases.
    m = length(choices)
    @assert rem(upper-1, phases) == 0
    largest = div(upper-1, phases)
    rows = [r for r in Iterators.product(ntuple(_ -> alphabet, m)...)
            if any(!iszero,r) && first(x for x in r if !iszero(x)) == one(first(r))]
    masks = Set{BitSet}()
    for c in Iterators.product(choices...)
        mask = BitSet(i for (i,r) in enumerate(rows) if sum(j -> r[j]*c[j], 1:m) in alphabet)
        @assert length(mask) <= largest
        length(mask) == largest && push!(masks, mask)
    end
    top = length(masks)
    @assert top > 0
    # Every subset of a largest support is feasible, so no smaller level
    # can trigger the lemma. If top >= largest+1, the next level is empty.
    k = min(length(rows), largest + (top >= largest+1))
    return (; N=length(rows), k, n=(k == largest ? top : 0), largest, top, source="extremal_count")
end

function emit(name, row)
    N, k = row.N, row.k
    skipped = sum((binomial(big(N), h) for h in k+1:N); init=big(0))
    @assert skipped + sum(binomial(big(N), h) for h in 1:k) == big(2)^N-1
    first_omitted = k == N ? "-" : string(k+1)
    last_omitted = k == N ? "-" : string(N)
    println(join((name,N,k,row.n,first_omitted,last_omitted,skipped,row.largest,row.top,row.source),'\t'))
    flush(stdout)
end

function main()
    println("problem\tN\tk\tn_k\tfirst_omitted_size\tlast_omitted_size\tsystems_omitted\tlargest_feasible_size\tfeasible_at_largest_size\tevidence")
    emit("2_cubic_numerical", direct(problem("2_cubic"; with_units=true)))
    emit("2_cubic_generic", direct(generic_instance(2,3), "two-cubic"))
    emit("3_cubic_generic", direct(generic_instance(3,3), "three-cubic"))
    emit("3_quadratic_generic", direct(generic_instance(3,2), "three-quadratic"))
    emit("4_quadratic_generic", direct(generic_instance(4,2), "four-quadratic"))
    workload = joinpath(@__DIR__, "..", "data", "benchmark", "workload.tsv")
    emit("3_idempotent", direct((fill([1,0],3), [1,0], [1])))
    emit("2_quadripotent", direct(problem("2_quadripotent"; with_units=true), "two-quadpot"))
    emit("3_quadripotent", direct(problem("3_quadripotent"; with_units=true), "three-quadpot"))
    emit("4_quadripotent", census(85, workload, 3))
    emit("5_quadripotent", extremal_supports(D, ntuple(_ -> SIGNED_UNITS, 5), quadripotent_bound(), 3))
    emit("2_tripotent", direct(problem("2_tripotent"; with_units=true)))
    emit("3_tripotent", direct(problem("3_tripotent"; with_units=true), "three-trip"))
    emit("4_tripotent", census(40, workload, 2; reference="four-trip"))
    five_counts = if haskey(ENV, "LAA_REFERENCE_DIR")
        joinpath(ARCHIVE, "five_tripotent_feasible.tsv")
    else
        joinpath(@__DIR__, "..", "data", "5_tripotent", "levels.tsv")
    end
    emit("5_tripotent", census(121, five_counts, 2))
    T = (-1,0,1)
    emit("6_tripotent", extremal_supports(T, ntuple(_ -> (-1,1), 6), ternary_bound(), 2))
    emit("4_involutive", direct(problem("4_involutive"; with_units=true), "four-invol"))
end

abspath(PROGRAM_FILE) == (@__FILE__) && main()
